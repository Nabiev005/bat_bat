import 'package:bat_bat/screens/Splash_Sceen.dart';
import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  const PaymentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF3F3F3),
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 60),

            // Сүрөт (ортодо)
            Center(
              child: Image.asset(
                'assets/images/payment_image.png',
                height: size.height * 0.3,
                fit: BoxFit.contain,
              ),
            ),

            const SizedBox(height: 40),

            // Негизги текст
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Новые способы оплаты',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Астындагы түшүндүрмө текст
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                'Делайте покупки на много быстрее и удобнее при помощи оплаты картой либо платёжной системой Balance.kg',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  height: 1.5,
                  color: Colors.black54,
                ),
              ),
            ),

            const Spacer(),

            // Төмөнкү навигация тилкеси (назад/далее + индикатор)
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // ← Назад
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const SplashScreen()),
                      );
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.arrow_back_ios, size: 14),
                        SizedBox(width: 4),
                        Text(
                          'Назад',
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),

                  // Индикаторлор
                  Row(
                    children: [
                      _buildDot(false),
                      _buildDot(true), // активдүү чекит
                      _buildDot(false),
                    ],
                  ),

                  // Далее →
                  GestureDetector(
                    onTap: () {
                      // Кийинки бетке өтүү логикасы ушул жерге кошулат
                    },
                    child: Row(
                      children: const [
                        Text(
                          'Далее',
                          style: TextStyle(fontSize: 16, color: Colors.black87),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward_ios, size: 14),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Индикатор чекиттер (эллипс формасында)
  static Widget _buildDot(bool isActive) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(horizontal: 4),
      height: 8,
      width: isActive ? 24 : 8,
      decoration: BoxDecoration(
        color: isActive ? Colors.red : Colors.grey[400],
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}
