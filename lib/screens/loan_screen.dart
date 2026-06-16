import 'package:flutter/material.dart';

class LoanScreen extends StatefulWidget {
  const LoanScreen({super.key});

  @override
  State<LoanScreen> createState() => _LoanScreenState();
}

class _LoanScreenState extends State<LoanScreen> {
  final _formKey = GlobalKey<FormState>();
  final _amountController = TextEditingController();
  final _purposeController = TextEditingController();
  String _selectedLoanType = 'Emergency Loan';
  String _selectedPeriod = '6 months';
  bool _isLoading = false;

  final List<String> _loanTypes = ['Emergency Loan', 'Development Loan', 'School Fees Loan', 'Business Loan', 'Asset Financing'];
  final List<String> _repaymentPeriods = ['3 months', '6 months', '12 months', '24 months', '36 months'];

  void _submitLoan() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
      if (mounted) {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: const Row(
              children: [
                Icon(Icons.check_circle, color: Color(0xFF1B5E20)),
                SizedBox(width: 8),
                Text('Application Submitted'),
              ],
            ),
            content: const Text('Your loan application has been submitted successfully. You will be notified within 24 hours.'),
            actions: [
              ElevatedButton(
                onPressed: () { Navigator.pop(ctx); Navigator.pop(context); },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _purposeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Loan Application'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF1B5E20).withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF1B5E20).withOpacity(0.3)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.info_outline, color: Color(0xFF1B5E20)),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Your Loan Limit', style: TextStyle(color: Color(0xFF1B5E20), fontSize: 12)),
                      Text('KES 96,000', style: TextStyle(color: Color(0xFF1B5E20), fontSize: 20, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Loan Type', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF333333))),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE0E0E0))),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true, value: _selectedLoanType,
                        items: _loanTypes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                        onChanged: (v) => setState(() => _selectedLoanType = v!),
                        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1B5E20)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Loan Amount (KES)', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF333333))),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _amountController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(
                      hintText: 'e.g. 50000',
                      prefixIcon: const Icon(Icons.attach_money, color: Color(0xFF1B5E20)),
                      filled: true, fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2)),
                    ),
                    validator: (v) {
                      if (v!.isEmpty) return 'Please enter loan amount';
                      final amount = int.tryParse(v);
                      if (amount == null) return 'Enter a valid amount';
                      if (amount < 1000) return 'Minimum loan is KES 1,000';
                      if (amount > 96000) return 'Exceeds your loan limit';
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  const Text('Repayment Period', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF333333))),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFE0E0E0))),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true, value: _selectedPeriod,
                        items: _repaymentPeriods.map((p) => DropdownMenuItem(value: p, child: Text(p))).toList(),
                        onChanged: (v) => setState(() => _selectedPeriod = v!),
                        icon: const Icon(Icons.keyboard_arrow_down, color: Color(0xFF1B5E20)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text('Loan Purpose', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF333333))),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _purposeController,
                    maxLines: 3,
                    decoration: InputDecoration(
                      hintText: 'Briefly describe the purpose of this loan...',
                      filled: true, fillColor: Colors.white,
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2)),
                    ),
                    validator: (v) => v!.isEmpty ? 'Please state the loan purpose' : null,
                  ),
                  const SizedBox(height: 24),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.amber.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.amber.withOpacity(0.4)),
                    ),
                    child: const Row(
                      children: [
                        Icon(Icons.warning_amber_outlined, color: Colors.orange, size: 20),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text('Interest rate: 1% per month on reducing balance. Subject to credit review.',
                              style: TextStyle(fontSize: 12, color: Colors.orange)),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity, height: 52,
                    child: ElevatedButton(
                      onPressed: _isLoading ? null : _submitLoan,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1B5E20), foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isLoading
                          ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                          : const Text('Submit Application', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}