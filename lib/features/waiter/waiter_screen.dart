import 'package:flutter/material.dart';
import 'package:fooddeliveryapp/core/constants/colors.dart';

class WaiterScreen extends StatelessWidget {
  const WaiterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA), // Назик боз-ак фон
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "GourmetGo",
          style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 22),
        ),
        centerTitle: true,
        leading: const Icon(Icons.menu, color: AppColors.textDark),
        actions: [
          Container(
            margin: const EdgeInsets.all(12),
            width: 32,
            height: 32,
            decoration: const BoxDecoration(color: AppColors.textDark, shape: BoxShape.circle),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Столы", style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textDark)),
            const SizedBox(height: 4),
            const Text("Управление зонами обслуживания.", style: TextStyle(color: Colors.grey, fontSize: 14)),
            const SizedBox(height: 16),

            // Зоналарды тандоо (Все, Главный зал, Терраса)
            Row(
              children: [
                _buildZoneTab("Все", isActive: true),
                _buildZoneTab("Главный зал"),
                _buildZoneTab("Терраса"),
              ],
            ),
            const SizedBox(height: 24),

            // Т1 Столу (Свободен)
            _buildTableCard(
              tableName: "Т1",
              seats: "4 места",
              statusText: "Свободен",
              statusColor: Colors.green,
              isOccupied: false,
            ),
            const SizedBox(height: 16),

            // Т2 Столу (Занят - Готовится)
            _buildTableCard(
              tableName: "Т2",
              seats: "2 / 2 места",
              statusText: "Занят",
              statusColor: Colors.orange,
              isOccupied: true,
              totalPrice: "\$84.50",
              items: [
                {"name": "1x Ризотто с трюфелем", "price": "\$42.00", "time": "12м", "status": "Готовится", "isReady": false},
                {"name": "1x Рибай Шато", "price": "\$42.50", "time": "15м", "status": "Готовится", "isReady": false},
              ],
            ),
            const SizedBox(height: 16),

            // Т3 Столу (Оплата - Подано)
            _buildTableCard(
              tableName: "Т3",
              seats: "4 / 4 места",
              statusText: "Оплата",
              statusColor: Colors.blue,
              isOccupied: true,
              totalPrice: "\$142.00",
              items: [
                {"name": "2x Паста с лобстером", "price": "\$114.00", "time": "", "status": "Подано", "isReady": true},
                {"name": "2x Салат Цезарь", "price": "\$28.00", "time": "", "status": "Подано", "isReady": true},
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Зоналарды терүүчү өтмөк (Tab)
  Widget _buildZoneTab(String title, {bool isActive = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isActive ? AppColors.textDark : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.black12, width: 0.5),
      ),
      child: Text(
        title,
        style: TextStyle(color: isActive ? Colors.white : Colors.grey, fontWeight: FontWeight.w500),
      ),
    );
  }

  // Столдордун карточкасы
  Widget _buildTableCard({
    required String tableName,
    required String seats,
    required String statusText,
    required Color statusColor,
    required bool isOccupied,
    String? totalPrice,
    List<Map<String, dynamic>>? items,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Үстүңкү бөлүгү (Столдун аты жана статусу)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Text(tableName, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.textDark)),
                  const SizedBox(width: 8),
                  Container(width: 8, height: 8, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Статус", style: TextStyle(color: Colors.grey, fontSize: 11)),
                  Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 14)),
                ],
              )
            ],
          ),
          Text(seats, style: const TextStyle(color: Colors.grey, fontSize: 13)),

          if (!isOccupied) ...[
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 12.0),
              child: Text("Нет активных заказов", style: TextStyle(color: Colors.grey, fontStyle: FontStyle.italic)),
            )
          ],

          // Эгер столдо заказ бар болсо, тамактардын тизмесин чыгарабыз
          if (isOccupied && items != null) ...[
            const Divider(height: 24),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              itemBuilder: (context, idx) {
                final item = items[idx];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12.0),
                  child: Row(
                    children: [
                      Container(
                        width: 48, height: 48,
                        decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(12)),
                        child: const Icon(Icons.fastfood, color: Colors.grey, size: 24),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item["name"], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                            Text(item["price"], style: const TextStyle(color: Colors.grey, fontSize: 13)),
                          ],
                        ),
                      ),
                      // Оң жактагы убакыт/тегерек статус
                      Column(
                        children: [
                          if (!item["isReady"]) ...[
                            Container(
                              padding: const EdgeInsets.all(6),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.primary, width: 1.5),
                              ),
                              child: Text(item["time"], style: const TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(height: 4),
                            Text(item["status"], style: const TextStyle(color: AppColors.primary, fontSize: 11)),
                          ] else ...[
                            const Icon(Icons.check_circle, color: Colors.blue, size: 28),
                            const SizedBox(height: 2),
                            Text(item["status"], style: const TextStyle(color: Colors.blue, fontSize: 11)),
                          ]
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
            const Divider(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(statusText, style: TextStyle(color: statusColor, fontWeight: FontWeight.bold)),
                Text(totalPrice ?? "", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textDark)),
              ],
            )
          ]
        ],
      ),
    );
  }
}