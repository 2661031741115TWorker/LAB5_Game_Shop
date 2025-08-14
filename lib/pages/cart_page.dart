import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    // ดึงข้อมูลตะกร้าจาก Provider
    final cart = Provider.of<CartProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('ตะกร้าสินค้าของคุณ'),
      ),
      body: Column(
        children: [
          Card(
            margin: const EdgeInsets.all(15),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('ราคารวม', style: TextStyle(fontSize: 20)),
                  const Spacer(),
                  Chip(
                    label: Text(
                      '${cart.totalAmount.toStringAsFixed(2)} บาท',
                      style: const TextStyle(color: Colors.white),
                    ),
                    backgroundColor: Theme.of(context).primaryColor,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.builder(
              itemCount: cart.itemCount,
              itemBuilder: (ctx, i) {
                final cartItem = cart.items[i];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: AssetImage(cartItem.imagePath),
                  ),
                  title: Text(cartItem.name),
                  subtitle: Text('ราคา: ${cartItem.price}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cart.removeItem(cartItem.id);
                    },
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 15),
                ),
                child: const Text(
                  'ยืนยันการสั่งซื้อ',
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: (cart.itemCount <= 0)
                    ? null // ปิดปุ่มถ้าไม่มีของในตะกร้า
                    : () {
                        // แสดง Dialog ยืนยัน
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('สั่งซื้อสำเร็จ!'),
                            content: const Text(
                                'ขอบคุณที่ใช้บริการร้านค้าของเรา'),
                            actions: [
                              TextButton(
                                child: const Text('ตกลง'),
                                onPressed: () {
                                  // ล้างข้อมูลในตะกร้า
                                  cart.clearCart();
                                  // ปิด Dialog
                                  Navigator.of(ctx).pop();
                                  // กลับไปหน้าแรก
                                  Navigator.of(context).pop();
                                },
                              ),
                            ],
                          ),
                        );
                      },
              ),
            ),
          )
        ],
      ),
    );
  }
}