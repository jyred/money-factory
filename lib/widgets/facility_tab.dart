import 'package:flutter/material.dart';
import '../models/game_state.dart';
import '../utils/number_formatter.dart';

class FacilityTab extends StatelessWidget {
  final GameState gameState;
  final VoidCallback onBuy;

  const FacilityTab({
    super.key,
    required this.gameState,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final facilities = [
      {'id': 'intern', 'icon': '👨‍💼', 'color': Colors.blue},
      {'id': 'printer', 'icon': '🖨️', 'color': Colors.green},
      {'id': 'atm', 'icon': '🏧', 'color': Colors.orange},
      {'id': 'mint', 'icon': '🏭', 'color': Colors.purple},
      {'id': 'bank', 'icon': '🏦', 'color': Colors.red},
    ];

    return Container(
      color: const Color(0xFF1a1a2e),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            '🏭 자동 수익 시설',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            '시설을 구매하여 자동으로 돈을 벌어보세요!',
            style: TextStyle(
              fontSize: 14,
              color: Colors.white60,
            ),
          ),
          const SizedBox(height: 20),
          
          ...facilities.map((facilityData) {
            final facility = gameState.facilities[facilityData['id']]!;
            final canAfford = gameState.money >= facility.getCurrentCost();
            
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: _buildFacilityCard(
                context,
                facility: facility,
                emoji: facilityData['icon'] as String,
                color: facilityData['color'] as Color,
                canAfford: canAfford,
                onBuy: () {
                  if (gameState.buyFacility(facility.id)) {
                    onBuy();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${facility.name} 구매 완료!')),
                    );
                  }
                },
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFacilityCard(
    BuildContext context, {
    required Facility facility,
    required String emoji,
    required Color color,
    required bool canAfford,
    required VoidCallback onBuy,
  }) {
    final totalIncome = facility.getTotalIncome() * gameState.prestigeMultiplier;
    
    return Card(
      color: const Color(0xFF16213e),
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: canAfford ? onBuy : null,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon
              Container(
                width: 60,
                height: 60,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: color, width: 2),
                ),
                child: Center(
                  child: Text(
                    emoji,
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
              ),
              
              const SizedBox(width: 16),
              
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      facility.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '보유: ${facility.count}개',
                      style: const TextStyle(
                        fontSize: 14,
                        color: Colors.white60,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Icon(Icons.trending_up, size: 16, color: Colors.greenAccent),
                        const SizedBox(width: 4),
                        Text(
                          '${formatMoneyPerSecond(facility.baseIncome * gameState.prestigeMultiplier)} 개당',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.greenAccent,
                          ),
                        ),
                      ],
                    ),
                    if (facility.count > 0) ...[
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.attach_money, size: 16, color: Colors.amber),
                          const SizedBox(width: 4),
                          Text(
                            '총 수익: ${formatMoneyPerSecond(totalIncome)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.amber,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              
              // Buy button
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: canAfford ? Colors.green : Colors.grey,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '\$${formatMoney(facility.getCurrentCost())}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    canAfford ? '구매 가능' : '자금 부족',
                    style: TextStyle(
                      fontSize: 12,
                      color: canAfford ? Colors.greenAccent : Colors.red,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
