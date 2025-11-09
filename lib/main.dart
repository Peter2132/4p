import 'package:flutter/material.dart';

void main() => runApp(const MyEWalletApp());

class MyEWalletApp extends StatelessWidget {
  const MyEWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyEWalletScreen(),
    );
  }
}

class StatusBar extends StatelessWidget {
  const StatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    const barColor = Color(0xFF09101D);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          '9:41',
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: barColor,
          ),
        ),
        Row(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(4, (i) {
                return Container(
                  width: 3,
                  height: 4.0 + i * 3,
                  margin: const EdgeInsets.symmetric(horizontal: 1),
                  color: barColor,
                );
              }),
            ),
            const SizedBox(width: 6),
            const Icon(Icons.wifi, size: 18, color: barColor),
            const SizedBox(width: 6),
            Container(
              width: 24,
              height: 11,
              decoration: BoxDecoration(
                border: Border.all(color: barColor, width: 1),
                borderRadius: BorderRadius.circular(3),
              ),
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 1.0,
                child: Container(
                  margin: const EdgeInsets.all(2),
                  color: barColor,
                ),
              ),
            ),
            Container(
              width: 2,
              height: 5,
              margin: const EdgeInsets.only(left: 1),
              color: barColor,
            ),
          ],
        ),
      ],
    );
  }
}

class MyEWalletScreen extends StatelessWidget {
  const MyEWalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const StatusBar(),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {},
                    child: SizedBox(
                      width: 44,
                      height: 44,
                      child: Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(0xFF09101D),
                                borderRadius: BorderRadius.all(Radius.circular(2)),
                              ),
                              child: SizedBox(width: 18, height: 4),
                            ),
                            SizedBox(height: 4),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(0xFF09101D),
                                borderRadius: BorderRadius.all(Radius.circular(2)),
                              ),
                              child: SizedBox(width: 12, height: 4),
                            ),
                            SizedBox(height: 4),
                            DecoratedBox(
                              decoration: BoxDecoration(
                                color: Color(0xFF09101D),
                                borderRadius: BorderRadius.all(Radius.circular(2)),
                              ),
                              child: SizedBox(width: 6, height: 4),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  const Text(
                    'My E-Wallet',
                    style: TextStyle(
                      fontFamily: 'Source Sans Pro',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: Color(0xFF09101D),
                    ),
                  ),

                  Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(Icons.search, color: Color(0xFF09101D)),
                      ),
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          border: Border.all(color: Color(0xFF09101D), width: 1.5),
                          shape: BoxShape.circle, 
                        ),
                        child: const Center(
                          child: Icon(Icons.more_horiz, color: Color(0xFF09101D)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  image: const DecorationImage(
                    image: AssetImage('assets/card.png'),
                    fit: BoxFit.cover,
                  ),
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Andrew Ainsley',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        ...List.generate(3, (_) {
                          return Row(
                            children: const [
                              Text('•••• ', style: TextStyle(color: Colors.white, fontSize: 16, letterSpacing: 2)),
                            ],
                          );
                        }),
                        const Text('3629', style: TextStyle(color: Colors.white, fontSize: 16)),
                      ],
                    ),
                    const Spacer(),
                    const Text(
                      'Your balance',
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          '\$9,379',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          height: 40,
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          child: Row(
                            children: [
                              Container(
                                width: 24,
                                height: 24,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF09101D),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Icon(Icons.arrow_downward, color: Colors.white, size: 16),
                              ),
                              const SizedBox(width: 8),
                              const Text(
                                'Top Up',
                                style: TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Color(0xFF09101D),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    'Transaction History',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF09101D),
                    ),
                  ),
                  Text(
                    'See All',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700, 
                      color: Color(0xFF09101D),   
                    ),
                  ),
                ],
              ),

              Expanded(
                child: ListView(
                  children: const [
                    TransactionItem(
                      imagePath: 'assets/chair.png',
                      title: 'Lawson Chair',
                      date: 'Dec 15, 2024 | 10:00 AM',
                      amount: '\$120',
                      type: 'Orders',
                      isTopUp: false,
                    ),
                    TransactionItem(
                      imagePath: 'assets/wallet.png',
                      title: 'Top Up Wallet',
                      date: 'Dec 14, 2024 | 16:42 PM',
                      amount: '\$400',
                      type: 'Top Up',
                      isTopUp: true,
                    ),
                    TransactionItem(
                      imagePath: 'assets/lamp.png',
                      title: 'Parabolic Reflector',
                      date: 'Dec 14, 2024 | 11:39 AM',
                      amount: '\$170',
                      type: 'Orders',
                      isTopUp: false,
                    ),
                    TransactionItem(
                      imagePath: 'assets/table.png',
                      title: 'Mini Wooden Table',
                      date: 'Dec 13, 2024 | 14:46 PM',
                      amount: '\$165',
                      type: 'Orders',
                      isTopUp: false,
                    ),
                    TransactionItem(
                      imagePath: 'assets/wallet.png',
                      title: 'Top Up Wallet',
                      date: 'Dec 12, 2024 | 09:27 AM',
                      amount: '\$300',
                      type: 'Top Up',
                      isTopUp: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        decoration: const BoxDecoration(color: Colors.white),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            BottomItem(icon: Icons.home_outlined, label: 'Home', isActive: false),
            BottomItem(icon: Icons.shopping_bag_outlined, label: 'Cart', isActive: false),
            BottomItem(icon: Icons.list_alt_outlined, label: 'Orders', isActive: false),
            BottomItem(icon: Icons.account_balance_wallet_rounded, label: 'Wallet', isActive: true),
            BottomItem(icon: Icons.person_outline, label: 'Profile', isActive: false),
          ],
        ),
      ),
    );
  }
}

class TransactionItem extends StatelessWidget {
  final String imagePath, title, date, amount, type;
  final bool isTopUp;
  const TransactionItem({
    super.key,
    required this.imagePath,
    required this.title,
    required this.date,
    required this.amount,
    required this.type,
    required this.isTopUp,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: AssetImage(imagePath),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF09101D),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    date,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                amount,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF09101D),
                ),
              ),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    type,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6B7280),
                    ),
                  ),
                  const SizedBox(width: 6),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: isTopUp ? const Color(0xFF5265FF) : const Color(0xFFF43F5E),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Icon(
                      isTopUp ? Icons.arrow_downward : Icons.arrow_upward,
                      color: Colors.white,
                      size: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class BottomItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isActive;
  const BottomItem({super.key, required this.icon, required this.label, required this.isActive});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: isActive ? Colors.black : const Color(0xFF9CA3AF), size: 26),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(
            color: isActive ? Colors.black : const Color(0xFF9CA3AF),
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
