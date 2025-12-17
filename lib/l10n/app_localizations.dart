import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'app_title': 'Money Factory',
      'money': 'Money',
      'per_second': '/s',
      'tap': 'TAP!',
      'per_tap': 'Per Tap',
      
      // Tabs
      'tab_production': 'Production',
      'tab_upgrade': 'Upgrade',
      'tab_facility': 'Facility',
      'tab_shop': 'Shop',
      
      // Upgrade
      'upgrade_title': '💪 Tap Upgrade',
      'tap_power': 'Tap Power',
      'level': 'Level',
      'current': 'Current',
      'next': 'Next',
      'buy': 'Buy',
      'insufficient_funds': 'Insufficient Funds',
      'stats_title': '📊 Current Stats',
      'income_per_tap': 'Income per Tap',
      'auto_income': 'Auto Income',
      'prestige_bonus': 'Prestige Bonus',
      'tap_upgrade_success': 'Tap power upgraded!',
      
      // Facility
      'facility_title': '🏭 Auto Income Facilities',
      'facility_subtitle': 'Buy facilities to earn money automatically!',
      'owned': 'Owned',
      'per_unit': 'per unit',
      'total_income': 'Total Income',
      'can_buy': 'Available',
      'facility_purchased': 'purchased!',
      
      // Facility names
      'facility_intern': 'Intern',
      'facility_printer': 'Printer',
      'facility_atm': 'ATM Machine',
      'facility_mint': 'Mint Factory',
      'facility_bank': 'Bank Acquisition',
      
      // Shop
      'shop_title': '🛍️ Shop',
      'shop_subtitle': 'Watch ads and get special rewards!',
      'boost_title': 'Income 2x Boost',
      'boost_description': 'All income doubled for 5 minutes',
      'boost_active': 'Boost Active',
      'boost_watch': 'Watch Ad to Activate',
      'timewarp_title': 'Time Warp',
      'timewarp_description': 'Get 1 hour worth of income instantly',
      'timewarp_watch': 'Watch Ad to Claim',
      'tips_title': '💡 Game Tips',
      'tip_early': 'Early Strategy',
      'tip_early_desc': 'Start by tapping to earn money and quickly upgrade.',
      'tip_automation': 'Automation',
      'tip_automation_desc': 'Buy facilities to earn money without tapping.',
      'tip_prestige': 'Prestige',
      'tip_prestige_desc': 'Earn \$1M+ to prestige for permanent bonuses.',
      'tip_ads': 'Use Ads',
      'tip_ads_desc': 'Watching ads greatly speeds up your growth.',
      
      // Messages
      'boost_activated': '2x boost activated for 5 minutes!',
      'timewarp_claimed': '1 hour income claimed!',
      'ad_loading': 'Loading ad...',
      'prestige_title': 'Prestige?',
      'prestige_message': 'All progress will be reset but you\'ll get permanent income bonus!\n\nCurrent Bonus: {current}%\nAfter Prestige: {after}%',
      'prestige_confirm': 'Prestige',
      'prestige_cancel': 'Cancel',
      'prestige_success': 'Prestige complete! Grow faster now!',
      'prestige_requirement': 'Prestige requires at least \$1M',
      'offline_title': 'Offline Earnings!',
      'offline_message': 'You earned while away\n\${amount}',
      'claim': 'Claim',
      'watch_ad_2x': 'Watch Ad for 2x',
    },
    'ko': {
      'app_title': 'Money Factory',
      'money': '돈',
      'per_second': '/초',
      'tap': '터치!',
      'per_tap': '터치당',
      
      // Tabs
      'tab_production': '생산',
      'tab_upgrade': '강화',
      'tab_facility': '시설',
      'tab_shop': '상점',
      
      // Upgrade
      'upgrade_title': '💪 터치 강화',
      'tap_power': '터치 파워',
      'level': '레벨',
      'current': '현재',
      'next': '다음',
      'buy': '구매',
      'insufficient_funds': '자금 부족',
      'stats_title': '📊 현재 능력치',
      'income_per_tap': '터치당 수익',
      'auto_income': '초당 자동 수익',
      'prestige_bonus': '환생 보너스',
      'tap_upgrade_success': '터치 파워 업그레이드!',
      
      // Facility
      'facility_title': '🏭 자동 수익 시설',
      'facility_subtitle': '시설을 구매하여 자동으로 돈을 벌어보세요!',
      'owned': '보유',
      'per_unit': '개당',
      'total_income': '총 수익',
      'can_buy': '구매 가능',
      'facility_purchased': '구매 완료!',
      
      // Facility names
      'facility_intern': '알바생',
      'facility_printer': '프린터',
      'facility_atm': 'ATM 기계',
      'facility_mint': '조폐공장',
      'facility_bank': '은행 인수',
      
      // Shop
      'shop_title': '🛍️ 상점',
      'shop_subtitle': '광고를 시청하고 특별한 보상을 받으세요!',
      'boost_title': '수익 2배 부스터',
      'boost_description': '5분간 모든 수익이 2배로 증가합니다',
      'boost_active': '부스터 활성화 중',
      'boost_watch': '광고 보고 활성화',
      'timewarp_title': '타임 워프',
      'timewarp_description': '1시간치 수익을 즉시 받습니다',
      'timewarp_watch': '광고 보고 받기',
      'tips_title': '💡 게임 팁',
      'tip_early': '초반 전략',
      'tip_early_desc': '처음에는 터치로 돈을 모으고 빠르게 업그레이드하세요.',
      'tip_automation': '자동화',
      'tip_automation_desc': '시설을 구매하면 터치 없이도 돈이 모입니다.',
      'tip_prestige': '환생',
      'tip_prestige_desc': '\$1M 이상 모으면 환생으로 영구 보너스를 받을 수 있습니다.',
      'tip_ads': '광고 활용',
      'tip_ads_desc': '광고를 보면 성장 속도가 크게 빨라집니다.',
      
      // Messages
      'boost_activated': '5분간 수익 2배 활성화!',
      'timewarp_claimed': '1시간치 수익 \${amount} 획득!',
      'ad_loading': '광고를 불러오는 중입니다...',
      'prestige_title': '환생하시겠습니까?',
      'prestige_message': '모든 진행상황이 초기화되지만\n영구적인 수익 보너스를 얻습니다!\n\n현재 보너스: {current}%\n획득 후: {after}%',
      'prestige_confirm': '환생',
      'prestige_cancel': '취소',
      'prestige_success': '환생 완료! 더 빠르게 성장합니다!',
      'prestige_requirement': '환생하려면 최소 \$1M이 필요합니다',
      'offline_title': '오프라인 수익!',
      'offline_message': '당신이 없는 동안\n\${amount} 벌었습니다!',
      'claim': '받기',
      'watch_ad_2x': '광고 보고 2배 받기',
    },
    'ja': {
      'app_title': 'Money Factory',
      'money': 'お金',
      'per_second': '/秒',
      'tap': 'タップ!',
      'per_tap': 'タップ毎',
      
      // Tabs
      'tab_production': '生産',
      'tab_upgrade': '強化',
      'tab_facility': '施設',
      'tab_shop': 'ショップ',
      
      // Upgrade
      'upgrade_title': '💪 タップ強化',
      'tap_power': 'タップパワー',
      'level': 'レベル',
      'current': '現在',
      'next': '次へ',
      'buy': '購入',
      'insufficient_funds': '資金不足',
      'stats_title': '📊 現在の能力',
      'income_per_tap': 'タップ毎の収入',
      'auto_income': '自動収入',
      'prestige_bonus': '転生ボーナス',
      'tap_upgrade_success': 'タップパワー強化！',
      
      // Facility
      'facility_title': '🏭 自動収入施設',
      'facility_subtitle': '施設を購入して自動的にお金を稼ぎましょう！',
      'owned': '所有',
      'per_unit': '個当たり',
      'total_income': '合計収入',
      'can_buy': '購入可能',
      'facility_purchased': '購入完了！',
      
      // Facility names
      'facility_intern': 'アルバイト',
      'facility_printer': 'プリンター',
      'facility_atm': 'ATM機',
      'facility_mint': '造幣工場',
      'facility_bank': '銀行買収',
      
      // Shop
      'shop_title': '🛍️ ショップ',
      'shop_subtitle': '広告を視聴して特別な報酬をゲット！',
      'boost_title': '収入2倍ブースト',
      'boost_description': '5分間すべての収入が2倍になります',
      'boost_active': 'ブースト発動中',
      'boost_watch': '広告を見て発動',
      'timewarp_title': 'タイムワープ',
      'timewarp_description': '1時間分の収入を即座に獲得',
      'timewarp_watch': '広告を見て受け取る',
      'tips_title': '💡 ゲームのヒント',
      'tip_early': '序盤戦略',
      'tip_early_desc': '最初はタップでお金を貯めて素早くアップグレード。',
      'tip_automation': '自動化',
      'tip_automation_desc': '施設を買うとタップなしでもお金が貯まります。',
      'tip_prestige': '転生',
      'tip_prestige_desc': '\$1M以上貯めて転生で永久ボーナスゲット。',
      'tip_ads': '広告活用',
      'tip_ads_desc': '広告を見ると成長速度が大幅にアップ。',
      
      // Messages
      'boost_activated': '5分間収入2倍発動！',
      'timewarp_claimed': '1時間分の収入\${amount}獲得！',
      'ad_loading': '広告を読み込んでいます...',
      'prestige_title': '転生しますか？',
      'prestige_message': 'すべての進行状況がリセットされますが\n永久的な収入ボーナスを獲得します！\n\n現在のボーナス: {current}%\n獲得後: {after}%',
      'prestige_confirm': '転生',
      'prestige_cancel': 'キャンセル',
      'prestige_success': '転生完了！より速く成長します！',
      'prestige_requirement': '転生には最低\$1Mが必要です',
      'offline_title': 'オフライン収入！',
      'offline_message': '留守中に\n\${amount}稼ぎました！',
      'claim': '受け取る',
      'watch_ad_2x': '広告を見て2倍',
    },
    'zh': {
      'app_title': 'Money Factory',
      'money': '金钱',
      'per_second': '/秒',
      'tap': '点击!',
      'per_tap': '每次点击',
      
      // Tabs
      'tab_production': '生产',
      'tab_upgrade': '升级',
      'tab_facility': '设施',
      'tab_shop': '商店',
      
      // Upgrade
      'upgrade_title': '💪 点击升级',
      'tap_power': '点击力量',
      'level': '等级',
      'current': '当前',
      'next': '下一级',
      'buy': '购买',
      'insufficient_funds': '资金不足',
      'stats_title': '📊 当前能力',
      'income_per_tap': '每次点击收入',
      'auto_income': '自动收入',
      'prestige_bonus': '转生奖励',
      'tap_upgrade_success': '点击力量已升级！',
      
      // Facility
      'facility_title': '🏭 自动收入设施',
      'facility_subtitle': '购买设施自动赚钱！',
      'owned': '拥有',
      'per_unit': '每个',
      'total_income': '总收入',
      'can_buy': '可购买',
      'facility_purchased': '购买成功！',
      
      // Facility names
      'facility_intern': '实习生',
      'facility_printer': '打印机',
      'facility_atm': 'ATM机',
      'facility_mint': '造币厂',
      'facility_bank': '银行收购',
      
      // Shop
      'shop_title': '🛍️ 商店',
      'shop_subtitle': '观看广告获得特殊奖励！',
      'boost_title': '收入2倍加速',
      'boost_description': '5分钟内所有收入翻倍',
      'boost_active': '加速激活中',
      'boost_watch': '观看广告激活',
      'timewarp_title': '时间跳跃',
      'timewarp_description': '立即获得1小时收入',
      'timewarp_watch': '观看广告领取',
      'tips_title': '💡 游戏提示',
      'tip_early': '初期策略',
      'tip_early_desc': '先点击赚钱然后快速升级。',
      'tip_automation': '自动化',
      'tip_automation_desc': '购买设施后无需点击也能赚钱。',
      'tip_prestige': '转生',
      'tip_prestige_desc': '赚够\$1M后转生获得永久奖励。',
      'tip_ads': '使用广告',
      'tip_ads_desc': '观看广告大幅提升成长速度。',
      
      // Messages
      'boost_activated': '5分钟收入2倍已激活！',
      'timewarp_claimed': '获得1小时收入\${amount}！',
      'ad_loading': '广告加载中...',
      'prestige_title': '确定转生吗？',
      'prestige_message': '所有进度将被重置但您将获得\n永久收入奖励！\n\n当前奖励: {current}%\n转生后: {after}%',
      'prestige_confirm': '转生',
      'prestige_cancel': '取消',
      'prestige_success': '转生完成！成长更快了！',
      'prestige_requirement': '转生需要至少\$1M',
      'offline_title': '离线收入！',
      'offline_message': '您不在时赚了\n\${amount}',
      'claim': '领取',
      'watch_ad_2x': '观看广告获得2倍',
    },
  };

  String translate(String key) {
    return _localizedValues[locale.languageCode]?[key] ?? key;
  }

  String get appTitle => translate('app_title');
  String get money => translate('money');
  String get perSecond => translate('per_second');
  String get tap => translate('tap');
  String get perTap => translate('per_tap');
  
  // Tabs
  String get tabProduction => translate('tab_production');
  String get tabUpgrade => translate('tab_upgrade');
  String get tabFacility => translate('tab_facility');
  String get tabShop => translate('tab_shop');
  
  // Add more getters as needed...
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) {
    return ['en', 'ko', 'ja', 'zh'].contains(locale.languageCode);
  }

  @override
  Future<AppLocalizations> load(Locale locale) async {
    return AppLocalizations(locale);
  }

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}
