import 'package:flutter/material.dart';
import '../models/game_state.dart';
import '../utils/number_formatter.dart';

class UpgradeTab extends StatelessWidget {
  final GameState gameState;
  final VoidCallback onUpgrade;

  const UpgradeTab({
    super.key,
    required this.gameState,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF1a1a2e),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '💪 터치 강화',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 20),
          
          _buildUpgradeCard(
            context,
            icon: Icons.touch_app,
            title: '터치 파워',
            currentLevel: gameState.tapUpgradeLevel,
            currentValue: gameState.moneyPerTap * gameState.prestigeMultiplier,
            nextValue: (gameState.moneyPerTap + 0.5) * gameState.prestigeMultiplier,
            cost: gameState.tapUpgradeCost,
            canAfford: gameState.money >= gameState.tapUpgradeCost,
            onBuy: () {
              if (gameState.upgradeTap()) {
                onUpgrade();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('터치 파워 업그레이드!')),
                );
              }
            },
          ),
          
          const SizedBox(height: 20),
          
          const Divider(color: Colors.white24),
          
          const SizedBox(height: 20),
          
          const Text(
            '📊 현재 능력치',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 16),
          
          _buildStatCard(
            icon: Icons.monetization_on,
            label: '터치당 수익',
            value: '\$${(gameState.moneyPerTap * gameState.prestigeMultiplier).toStringAsFixed(1)}',
          ),
          
          const SizedBox(height: 12),
          
          _buildStatCard(
            icon: Icons.auto_awesome,
            label: '초당 자동 수익',
            value: '${(gameState.moneyPerSecond).toStringAsFixed(1)}/s',
          ),
          
          const SizedBox(height: 12),
          
          _buildStatCard(
            icon: Icons.star,
            label: '환생 보너스',
            value: 'x${gameState.prestigeMultiplier.toStringAsFixed(1)}',
          ),
        ],
      ),
    );
  }

  Widget _buildUpgradeCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required int currentLevel,
    required double currentValue,
    required double nextValue,
    required double cost,
    required bool canAfford,
    required VoidCallback onBuy,
  }) {
    return Card(
      color: const Color(0xFF16213e),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.amber, size: 32),
                const SizedBox(width: 12),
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
                      Text(
                        'Level $currentLevel',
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
            
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        '현재',
                        style: TextStyle(fontSize: 12, color: Colors.white60),
                      ),
                      Text(
                        '\$${currentValue.toStringAsFixed(1)}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const Icon(Icons.arrow_forward, color: Colors.amber),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const Text(
                        '다음',
                        style: TextStyle(fontSize: 12, color: Colors.white60),
                      ),
                      Text(
                        '\$${nextValue.toStringAsFixed(1)}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.greenAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: canAfford ? onBuy : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: canAfford ? Colors.green : Colors.grey,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  canAfford 
                    ? '구매 - \$${formatMoney(cost)}'
                    : '자금 부족 (\$${formatMoney(cost)})',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF16213e),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white24),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.amber, size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white70,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
