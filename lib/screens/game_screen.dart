import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'dart:async';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import '../models/game_state.dart';
import '../utils/number_formatter.dart';
import '../utils/ad_helper.dart';
import '../widgets/money_button.dart';
import '../widgets/upgrade_tab.dart';
import '../widgets/facility_tab.dart';
import '../widgets/shop_tab.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  final GameState _gameState = GameState();
  Timer? _gameTimer;
  Timer? _saveTimer;
  int _currentTabIndex = 0;
  
  BannerAd? _bannerAd;
  InterstitialAd? _interstitialAd;
  RewardedAd? _rewardedAd;
  
  bool _isLoading = true;
  
  @override
  void initState() {
    super.initState();
    _initializeGame();
    _loadBannerAd();
  }
  
  Future<void> _initializeGame() async {
    await _gameState.load();
    
    // Check for offline earnings
    final offlineEarnings = _gameState.calculateOfflineEarnings();
    if (offlineEarnings > 0 && mounted) {
      _showOfflineEarningsDialog(offlineEarnings);
    }
    
    setState(() {
      _isLoading = false;
    });
    
    // Start game loop
    _gameTimer = Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        _gameState.money += _gameState.moneyPerSecond * 0.1;
        _gameState.checkBoost();
      });
    });
    
    // Auto-save every 30 seconds
    _saveTimer = Timer.periodic(const Duration(seconds: 30), (timer) {
      _gameState.save();
    });
  }
  
  void _loadBannerAd() {
    if (kIsWeb) {
      debugPrint('Banner ads not supported on web');
      return;
    }
    
    _bannerAd = BannerAd(
      adUnitId: AdHelper.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          debugPrint('Banner ad loaded');
          setState(() {});
        },
        onAdFailedToLoad: (ad, error) {
          debugPrint('Banner ad failed to load: ${error.message}');
          ad.dispose();
          _bannerAd = null;
        },
      ),
    )..load();
  }
  
  void _loadInterstitialAd() {
    if (kIsWeb) {
      debugPrint('Interstitial ads not supported on web');
      return;
    }
    
    InterstitialAd.load(
      adUnitId: AdHelper.interstitialAdUnitId,
      request: const AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('Interstitial ad loaded');
          _interstitialAd = ad;
        },
        onAdFailedToLoad: (error) {
          debugPrint('Interstitial ad failed to load: ${error.message}');
          _interstitialAd = null;
        },
      ),
    );
  }
  
  void _loadRewardedAd() {
    if (kIsWeb) {
      debugPrint('Rewarded ads not supported on web');
      return;
    }
    
    RewardedAd.load(
      adUnitId: AdHelper.rewardedAdUnitId,
      request: const AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          debugPrint('Rewarded ad loaded');
          setState(() {
            _rewardedAd = ad;
          });
        },
        onAdFailedToLoad: (error) {
          debugPrint('Rewarded ad failed to load: ${error.message}');
          setState(() {
            _rewardedAd = null;
          });
        },
      ),
    );
  }
  
  void _showOfflineEarningsDialog(double earnings) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF16213e),
        title: const Text('오프라인 수익!', style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.access_time, size: 64, color: Colors.amber),
            const SizedBox(height: 16),
            Text(
              '당신이 없는 동안\n\$${formatMoney(earnings)} 벌었습니다!',
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white, fontSize: 18),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _gameState.money += earnings;
              });
              Navigator.pop(context);
            },
            child: const Text('받기', style: TextStyle(color: Colors.white)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
            ),
            onPressed: () {
              if (kIsWeb) {
                // 웹에서는 즉시 2배 보상
                setState(() {
                  _gameState.money += earnings * 2;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('2배 보상 획득! (테스트 모드)')),
                );
                Navigator.pop(context);
                return;
              }
              
              _loadRewardedAd();
              if (_rewardedAd != null) {
                _rewardedAd!.show(
                  onUserEarnedReward: (ad, reward) {
                    setState(() {
                      _gameState.money += earnings * 2;
                    });
                    Navigator.pop(context);
                  },
                );
                _rewardedAd = null;
              } else {
                setState(() {
                  _gameState.money += earnings * 2;
                });
                Navigator.pop(context);
              }
            },
            child: const Text('광고 보고 2배 받기'),
          ),
        ],
      ),
    );
  }
  
  void _onTap() {
    setState(() {
      _gameState.money += _gameState.moneyPerTap * _gameState.prestigeMultiplier;
    });
  }
  
  void _showRewardedAdForBoost(String rewardType) {
    if (kIsWeb) {
      // 웹에서는 광고 없이 즉시 보상 제공
      setState(() {
        if (rewardType == 'boost') {
          _gameState.activateBoost(5);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('5분간 수익 2배 활성화! (테스트 모드)')),
          );
        } else if (rewardType == 'timewarp') {
          final earnings = _gameState.moneyPerSecond * 3600;
          _gameState.money += earnings;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('1시간치 수익 \$${formatMoney(earnings)} 획득! (테스트 모드)')),
          );
        }
      });
      return;
    }
    
    _loadRewardedAd();
    
    // 광고 로드 대기
    Future.delayed(const Duration(milliseconds: 500), () {
      if (_rewardedAd != null) {
        _rewardedAd!.show(
          onUserEarnedReward: (ad, reward) {
            setState(() {
              if (rewardType == 'boost') {
                _gameState.activateBoost(5);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('5분간 수익 2배 활성화!')),
                );
              } else if (rewardType == 'timewarp') {
                final earnings = _gameState.moneyPerSecond * 3600;
                _gameState.money += earnings;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('1시간치 수익 \$${formatMoney(earnings)} 획득!')),
                );
              }
            });
          },
        );
        _rewardedAd = null;
        _loadRewardedAd(); // 다음 광고 미리 로드
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('광고를 불러오는 중입니다...')),
        );
      }
    });
  }
  
  void _performPrestige() {
    if (_gameState.money >= 1000000) {
      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: const Color(0xFF16213e),
          title: const Text('환생하시겠습니까?', style: TextStyle(color: Colors.white)),
          content: Text(
            '모든 진행상황이 초기화되지만\n영구적인 수익 보너스를 얻습니다!\n\n현재 보너스: ${(_gameState.prestigeMultiplier * 100).toStringAsFixed(0)}%\n획득 후: ${((_gameState.prestigeMultiplier + (_gameState.money / 1000000).floor() * 0.1) * 100).toStringAsFixed(0)}%',
            textAlign: TextAlign.center,
            style: const TextStyle(color: Colors.white),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('취소', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.purple),
              onPressed: () {
                Navigator.pop(context);
                
                // Show interstitial ad
                if (_interstitialAd != null) {
                  _interstitialAd!.show();
                  _interstitialAd = null;
                  _loadInterstitialAd();
                }
                
                setState(() {
                  _gameState.prestige();
                });
                
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('환생 완료! 더 빠르게 성장합니다!')),
                );
              },
              child: const Text('환생'),
            ),
          ],
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('환생하려면 최소 \$1M이 필요합니다')),
      );
    }
  }
  
  @override
  void dispose() {
    _gameTimer?.cancel();
    _saveTimer?.cancel();
    _gameState.save();
    _bannerAd?.dispose();
    _interstitialAd?.dispose();
    _rewardedAd?.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0f3460),
        title: const Text('💰 Money Factory'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: _performPrestige,
            tooltip: '환생',
          ),
        ],
      ),
      body: Column(
        children: [
          // Header - Money Display
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xFF0f3460),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 10,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Text(
                  '\$${formatMoney(_gameState.money)}',
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.amber,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '초당 수익: ${formatMoneyPerSecond(_gameState.moneyPerSecond)}',
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.white70,
                      ),
                    ),
                    if (_gameState.isBoostActive) ...[
                      const SizedBox(width: 8),
                      const Icon(Icons.rocket_launch, color: Colors.orange, size: 20),
                      const Text(
                        ' 2x BOOST',
                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
                if (_gameState.prestigeMultiplier > 1.0) ...[
                  const SizedBox(height: 4),
                  Text(
                    '환생 보너스: ${(_gameState.prestigeMultiplier * 100).toStringAsFixed(0)}%',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.purpleAccent,
                    ),
                  ),
                ],
              ],
            ),
          ),
          
          // Main Content
          Expanded(
            child: _buildTabContent(),
          ),
          
          // Banner Ad
          if (_bannerAd != null)
            Container(
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentTabIndex,
        onTap: (index) {
          setState(() {
            _currentTabIndex = index;
          });
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: const Color(0xFF0f3460),
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.white70,
        selectedFontSize: 14,
        unselectedFontSize: 12,
        selectedIconTheme: const IconThemeData(size: 30),
        unselectedIconTheme: const IconThemeData(size: 24),
        elevation: 8,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.touch_app),
            label: '생산',
            backgroundColor: Color(0xFF0f3460),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.upgrade),
            label: '강화',
            backgroundColor: Color(0xFF0f3460),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.factory),
            label: '시설',
            backgroundColor: Color(0xFF0f3460),
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shop),
            label: '상점',
            backgroundColor: Color(0xFF0f3460),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTabContent() {
    switch (_currentTabIndex) {
      case 0:
        return MoneyButton(
          onTap: _onTap,
          moneyPerTap: _gameState.moneyPerTap * _gameState.prestigeMultiplier,
        );
      case 1:
        return UpgradeTab(
          gameState: _gameState,
          onUpgrade: () => setState(() {}),
        );
      case 2:
        return FacilityTab(
          gameState: _gameState,
          onBuy: () => setState(() {}),
        );
      case 3:
        return ShopTab(
          onBoostAd: () => _showRewardedAdForBoost('boost'),
          onTimeWarpAd: () => _showRewardedAdForBoost('timewarp'),
          isBoostActive: _gameState.isBoostActive,
        );
      default:
        return const SizedBox();
    }
  }
}
