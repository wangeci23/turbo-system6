import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;

  final List<Map<String, dynamic>> _transactions = [
    {'type': 'Deposit', 'amount': '+KES 5,000', 'date': 'Today, 09:30 AM', 'icon': Icons.arrow_downward, 'color': Colors.green},
    {'type': 'Loan Repayment', 'amount': '-KES 2,500', 'date': 'Yesterday, 02:15 PM', 'icon': Icons.arrow_upward, 'color': Colors.red},
    {'type': 'Monthly Savings', 'amount': '+KES 3,000', 'date': '12 Jun 2025', 'icon': Icons.savings_outlined, 'color': Colors.blue},
    {'type': 'Dividend', 'amount': '+KES 1,200', 'date': '10 Jun 2025', 'icon': Icons.monetization_on_outlined, 'color': Colors.orange},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(8)),
              child: const Icon(Icons.account_balance, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            const Text('Biashara SACCO', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(icon: const Icon(Icons.notifications_outlined), onPressed: () {}),
          IconButton(icon: const Icon(Icons.logout), onPressed: () => Navigator.pushReplacementNamed(context, '/login')),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Hello, John Kamau 👋',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
            const Text('Member No: BS-001234', style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 20),

            // Balance Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF4CAF50)],
                  begin: Alignment.topLeft, end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: const Color(0xFF1B5E20).withOpacity(0.3), blurRadius: 16, offset: const Offset(0, 6))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total Savings', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 6),
                  const Text('KES 48,500.00',
                      style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _balanceStat('Shares', 'KES 20,000'),
                      _balanceStat('Deposits', 'KES 28,500'),
                      _balanceStat('Loan Limit', 'KES 96,000'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text('Quick Actions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _quickAction(icon: Icons.add_circle_outline, label: 'Deposit', color: Colors.green),
                _quickAction(icon: Icons.request_page_outlined, label: 'Apply Loan', color: Colors.blue,
                    onTap: () => Navigator.pushNamed(context, '/loan')),
                _quickAction(icon: Icons.swap_horiz_outlined, label: 'Transfer', color: Colors.orange),
                _quickAction(icon: Icons.receipt_long_outlined, label: 'Statement', color: Colors.purple),
              ],
            ),
            const SizedBox(height: 24),

            Row(
              children: [
                Expanded(child: _summaryCard(title: 'Active Loans', value: '1', subtitle: 'KES 30,000 balance', color: Colors.orange, icon: Icons.monetization_on_outlined)),
                const SizedBox(width: 12),
                Expanded(child: _summaryCard(title: 'Dividends', value: 'KES 4,200', subtitle: 'This year', color: Colors.blue, icon: Icons.trending_up)),
              ],
            ),
            const SizedBox(height: 24),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Recent Transactions', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF333333))),
                TextButton(onPressed: () {}, child: const Text('See All', style: TextStyle(color: Color(0xFF1B5E20)))),
              ],
            ),
            const SizedBox(height: 8),
            ..._transactions.map((t) => _transactionItem(t)),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (i) => setState(() => _selectedIndex = i),
        selectedItemColor: const Color(0xFF1B5E20),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.savings_outlined), label: 'Savings'),
          BottomNavigationBarItem(icon: Icon(Icons.request_page_outlined), label: 'Loans'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }

  Widget _balanceStat(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(color: Colors.white60, fontSize: 11)),
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _quickAction({required IconData icon, required String label, required Color color, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 58, height: 58,
            decoration: BoxDecoration(color: color.withOpacity(0.12), borderRadius: BorderRadius.circular(14)),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 11, color: Color(0xFF555555))),
        ],
      ),
    );
  }

  Widget _summaryCard({required String title, required String value, required String subtitle, required Color color, required IconData icon}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Color(0xFF333333))),
          Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 11)),
        ],
      ),
    );
  }

  Widget _transactionItem(Map<String, dynamic> t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 6, offset: const Offset(0, 2))],
      ),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(color: (t['color'] as Color).withOpacity(0.12), borderRadius: BorderRadius.circular(10)),
            child: Icon(t['icon'] as IconData, color: t['color'] as Color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t['type'], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                Text(t['date'], style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Text(t['amount'],
              style: TextStyle(
                fontWeight: FontWeight.bold, fontSize: 14,
                color: (t['amount'] as String).startsWith('+') ? Colors.green : Colors.red,
              )),
        ],
      ),
    );
  }
}