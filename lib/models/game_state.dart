import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class GameState {
  double money = 0.0;
  double moneyPerTap = 1.0;
  double moneyPerSecond = 0.0;
  
  int tapUpgradeLevel = 0;
  double tapUpgradeCost = 10.0;
  
  // Automation facilities
  Map<String, Facility> facilities = {
    'intern': Facility(
      id: 'intern',
      name: '알바생',
      baseCost: 50,
      baseIncome: 0.5,
      count: 0,
    ),
    'printer': Facility(
      id: 'printer',
      name: '프린터',
      baseCost: 500,
      baseIncome: 5,
      count: 0,
    ),
    'atm': Facility(
      id: 'atm',
      name: 'ATM 기계',
      baseCost: 5000,
      baseIncome: 50,
      count: 0,
    ),
    'mint': Facility(
      id: 'mint',
      name: '조폐공장',
      baseCost: 50000,
      baseIncome: 500,
      count: 0,
    ),
    'bank': Facility(
      id: 'bank',
      name: '은행 인수',
      baseCost: 500000,
      baseIncome: 5000,
      count: 0,
    ),
  };
  
  // Prestige system
  int prestigePoints = 0;
  double prestigeMultiplier = 1.0;
  
  // Boosts
  bool isBoostActive = false;
  DateTime? boostEndTime;
  
  // Offline earnings
  DateTime lastSaveTime = DateTime.now();
  
  GameState();
  
  // Calculate current money per second
  void updateMoneyPerSecond() {
    moneyPerSecond = 0;
    facilities.forEach((key, facility) {
      moneyPerSecond += facility.getTotalIncome();
    });
    moneyPerSecond *= prestigeMultiplier;
    if (isBoostActive && boostEndTime != null && DateTime.now().isBefore(boostEndTime!)) {
      moneyPerSecond *= 2;
    }
  }
  
  // Upgrade tap power
  bool upgradeTap() {
    if (money >= tapUpgradeCost) {
      money -= tapUpgradeCost;
      tapUpgradeLevel++;
      moneyPerTap = 1 + (tapUpgradeLevel * 0.5);
      tapUpgradeCost = (10 * (1.15 * tapUpgradeLevel)).toDouble();
      return true;
    }
    return false;
  }
  
  // Buy facility
  bool buyFacility(String facilityId) {
    final facility = facilities[facilityId];
    if (facility != null && money >= facility.getCurrentCost()) {
      money -= facility.getCurrentCost();
      facility.count++;
      updateMoneyPerSecond();
      return true;
    }
    return false;
  }
  
  // Activate boost
  void activateBoost(int durationMinutes) {
    isBoostActive = true;
    boostEndTime = DateTime.now().add(Duration(minutes: durationMinutes));
    updateMoneyPerSecond();
  }
  
  // Check if boost is still active
  void checkBoost() {
    if (isBoostActive && boostEndTime != null && DateTime.now().isAfter(boostEndTime!)) {
      isBoostActive = false;
      updateMoneyPerSecond();
    }
  }
  
  // Prestige (reset with bonuses)
  void prestige() {
    if (money >= 1000000) {
      int newPoints = (money / 1000000).floor();
      prestigePoints += newPoints;
      prestigeMultiplier = 1.0 + (prestigePoints * 0.1);
      
      // Reset everything
      money = 0;
      moneyPerTap = 1.0;
      moneyPerSecond = 0.0;
      tapUpgradeLevel = 0;
      tapUpgradeCost = 10.0;
      
      facilities.forEach((key, facility) {
        facility.count = 0;
      });
      
      updateMoneyPerSecond();
    }
  }
  
  // Calculate offline earnings
  double calculateOfflineEarnings() {
    final now = DateTime.now();
    final difference = now.difference(lastSaveTime);
    final hours = difference.inHours;
    
    if (hours > 0) {
      // Cap offline earnings at 4 hours
      final cappedHours = hours > 4 ? 4 : hours;
      return moneyPerSecond * cappedHours * 3600;
    }
    return 0;
  }
  
  // Save game state
  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    lastSaveTime = DateTime.now();
    
    final data = {
      'money': money,
      'moneyPerTap': moneyPerTap,
      'tapUpgradeLevel': tapUpgradeLevel,
      'tapUpgradeCost': tapUpgradeCost,
      'prestigePoints': prestigePoints,
      'prestigeMultiplier': prestigeMultiplier,
      'lastSaveTime': lastSaveTime.toIso8601String(),
      'facilities': facilities.map((key, value) => MapEntry(key, value.toJson())),
    };
    
    await prefs.setString('gameState', jsonEncode(data));
  }
  
  // Load game state
  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    final dataString = prefs.getString('gameState');
    
    if (dataString != null) {
      final data = jsonDecode(dataString);
      money = data['money'] ?? 0.0;
      moneyPerTap = data['moneyPerTap'] ?? 1.0;
      tapUpgradeLevel = data['tapUpgradeLevel'] ?? 0;
      tapUpgradeCost = data['tapUpgradeCost'] ?? 10.0;
      prestigePoints = data['prestigePoints'] ?? 0;
      prestigeMultiplier = data['prestigeMultiplier'] ?? 1.0;
      
      if (data['lastSaveTime'] != null) {
        lastSaveTime = DateTime.parse(data['lastSaveTime']);
      }
      
      if (data['facilities'] != null) {
        (data['facilities'] as Map<String, dynamic>).forEach((key, value) {
          if (facilities.containsKey(key)) {
            facilities[key] = Facility.fromJson(value);
          }
        });
      }
      
      updateMoneyPerSecond();
    }
  }
}

class Facility {
  final String id;
  final String name;
  final double baseCost;
  final double baseIncome;
  int count;
  
  Facility({
    required this.id,
    required this.name,
    required this.baseCost,
    required this.baseIncome,
    required this.count,
  });
  
  double getCurrentCost() {
    return baseCost * (1.15 * (count + 1));
  }
  
  double getTotalIncome() {
    return baseIncome * count;
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'baseCost': baseCost,
      'baseIncome': baseIncome,
      'count': count,
    };
  }
  
  factory Facility.fromJson(Map<String, dynamic> json) {
    return Facility(
      id: json['id'],
      name: json['name'],
      baseCost: json['baseCost'],
      baseIncome: json['baseIncome'],
      count: json['count'],
    );
  }
}
