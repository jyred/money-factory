import 'package:flutter/material.dart';

class ShopTab extends StatelessWidget {
  final VoidCallback onBoostAd;
  final VoidCallback onTimeWarpAd;
  final bool isBoostActive;

  const ShopTab({
    super.key,
    required this.onBoostAd,
    required this.onTimeWarpAd,
    required this.isBoostActive,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1a1a2e),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '🛍️ 상점',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '광고를 시청하고 특별한 보상을 받으세요!',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white60,
            ),
          ),
          const SizedBox(height: 20),
          
          _buildAdCard(
            context,
            icon: Icons.rocket_launch,
            title: '수익 2배 부스터',
            description: '5분간 모든 수익이 2배로 증가합니다',
            buttonText: isBoostActive ? '부스터 활성화 중' : '광고 보고 활성화',
            color: Colors.orange,
            onTap: isBoostActive ? null : onBoostAd,
          ),
          
          const SizedBox(height: 16),
          
          _buildAdCard(
            context,
            icon: Icons.fast_forward,
            title: '타임 워프',
            description: '1시간치 수익을 즉시 받습니다',
            buttonText: '광고 보고 받기',
            color: Colors.purple,
            onTap: onTimeWarpAd,
          ),
          
          const SizedBox(height: 32),
          
          const Divider(color: Colors.white24),
          
          const SizedBox(height: 16),
          
          const Text(
            '💡 게임 팁',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildTipCard(
            icon: Icons.touch_app,
            title: '초반 전략',
            description: '처음에는 터치로 돈을 모으고 빠르게 업그레이드하세요.',
          ),
          
          const SizedBox(height: 12),
          
          _buildTipCard(
            icon: Icons.factory,
            title: '자동화',
            description: '시설을 구매하면 터치 없이도 돈이 모입니다.',
          ),
          
          const SizedBox(height: 12),
          
          _buildTipCard(
            icon: Icons.refresh,
            title: '환생',
            description: '\$1M 이상 모으면 환생으로 영구 보너스를 받을 수 있습니다.',
          ),
          
          const SizedBox(height: 12),
          
          _buildTipCard(
            icon: Icons.videocam,
            title: '광고 활용',
            description: '광고를 보면 성장 속도가 크게 빨라집니다.',
          ),
        ],
      ),
    );
  }

  Widget _buildAdCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String description,
    required String buttonText,
    required Color color,
    required VoidCallback? onTap,
  }) {
    return Card(
      color: const Color(0xFF16213e),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: color, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.white60,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onTap,
                icon: const Icon(Icons.play_arrow),
                label: Text(
                  buttonText,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: onTap != null ? color : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTipCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213e),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
