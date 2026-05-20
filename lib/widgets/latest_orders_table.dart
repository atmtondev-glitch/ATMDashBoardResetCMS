import 'package:dashboard_web_app/models/order.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class LatestOrdersTable extends StatelessWidget {
  const LatestOrdersTable({super.key});

  

  @override
  Widget build(BuildContext context) {
    final orders = Order.sampleOrders;
    
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.withOpacity(0.1)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Latest orders',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            // ໃຊ້ Table ແທນ DataTable ເພື່ອຄວບຄຸມໄດ້ງ່າຍກວ່າ
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header Row
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 60, child: Text('ID', style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 140, child: Text('Order Status', style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 160, child: Text('Delivery Date', style: TextStyle(fontWeight: FontWeight.bold))),
                        SizedBox(width: 100, child: Text('Courier Type', style: TextStyle(fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                  
                  // Data Rows
                  ...orders.map((order) => Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(color: Colors.grey.withOpacity(0.1)),
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(
                          width: 60,
                          child: Text(order.id, style: const TextStyle(fontWeight: FontWeight.w500)),
                        ),
                        SizedBox(
                          width: 140,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: order.status.color.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(order.status.icon, size: 14, color: order.status.color),
                                const SizedBox(width: 4),
                                Text(
                                  order.status.stringValue,
                                  style: TextStyle(color: order.status.color, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          width: 160,
                          child: Text(
                            DateFormat('yyyy-MM-dd HH:mm').format(order.deliveryDate),
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                        SizedBox(
                          width: 100,
                          child: Text(
                            order.courierType.stringValue,
                            style: const TextStyle(fontSize: 13),
                          ),
                        ),
                      ],
                    ),
                  )).toList(),
                ],
              ),
            ),
            
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text('View details'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
