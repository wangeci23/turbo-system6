import 'package:flutter/material.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _idController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _pinController = TextEditingController();
  final _confirmPinController = TextEditingController();
  bool _obscurePin = true;
  bool _obscureConfirm = true;
  bool _isLoading = false;

  void _register() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      await Future.delayed(const Duration(seconds: 2));
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Registration successful! Please login.'),
            backgroundColor: Color(0xFF1B5E20),
          ),
        );
        Navigator.pushReplacementNamed(context, '/login');
      }
    }
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    bool obscure = false,
    bool showToggle = false,
    VoidCallback? onToggle,
    String? Function(String?)? validator,
    int? maxLength,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: Color(0xFF333333))),
        const SizedBox(height: 8),
        TextFormField(
          controller: controller,
          obscureText: obscure,
          keyboardType: keyboardType,
          maxLength: maxLength,
          decoration: InputDecoration(
            hintText: hint,
            counterText: '',
            prefixIcon: Icon(icon, color: const Color(0xFF1B5E20)),
            suffixIcon: showToggle
                ? IconButton(
                    icon: Icon(obscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                    onPressed: onToggle,
                  )
                : null,
            filled: true, fillColor: Colors.white,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
            enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
            focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFF1B5E20), width: 2)),
          ),
          validator: validator,
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _idController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _pinController.dispose();
    _confirmPinController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1B5E20),
        foregroundColor: Colors.white,
        title: const Text('Create Account'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Join Biashara SACCO',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1B5E20))),
                const SizedBox(height: 4),
                const Text('Fill in your details to register as a member',
                    style: TextStyle(color: Colors.grey, fontSize: 13)),
                const SizedBox(height: 24),
                _buildField(controller: _nameController, label: 'Full Name', hint: 'e.g. John Kamau', icon: Icons.person_outline,
                    validator: (v) => v!.isEmpty ? 'Please enter your full name' : null),
                _buildField(controller: _idController, label: 'National ID Number', hint: 'e.g. 12345678', icon: Icons.credit_card_outlined,
                    keyboardType: TextInputType.number, validator: (v) => v!.isEmpty ? 'Please enter your ID number' : null),
                _buildField(controller: _phoneController, label: 'Phone Number', hint: 'e.g. 0712345678', icon: Icons.phone_outlined,
                    keyboardType: TextInputType.phone, validator: (v) {
                      if (v!.isEmpty) return 'Please enter your phone number';
                      if (v.length < 10) return 'Enter a valid phone number';
                      return null;
                    }),
                _buildField(controller: _emailController, label: 'Email Address (Optional)', hint: 'e.g. john@email.com',
                    icon: Icons.email_outlined, keyboardType: TextInputType.emailAddress),
                _buildField(controller: _pinController, label: 'Create PIN', hint: 'Enter 4-6 digit PIN',
                    icon: Icons.lock_outline, obscure: _obscurePin, showToggle: true,
                    onToggle: () => setState(() => _obscurePin = !_obscurePin),
                    keyboardType: TextInputType.number, maxLength: 6,
                    validator: (v) {
                      if (v!.isEmpty) return 'Please create a PIN';
                      if (v.length < 4) return 'PIN must be at least 4 digits';
                      return null;
                    }),
                _buildField(controller: _confirmPinController, label: 'Confirm PIN', hint: 'Re-enter your PIN',
                    icon: Icons.lock_outline, obscure: _obscureConfirm, showToggle: true,
                    onToggle: () => setState(() => _obscureConfirm = !_obscureConfirm),
                    keyboardType: TextInputType.number, maxLength: 6,
                    validator: (v) {
                      if (v!.isEmpty) return 'Please confirm your PIN';
                      if (v != _pinController.text) return 'PINs do not match';
                      return null;
                    }),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity, height: 52,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _register,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1B5E20),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator(color: Colors.white, strokeWidth: 2)
                        : const Text('Register', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text('Already a member? ', style: TextStyle(color: Colors.grey)),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text('Login',
                          style: TextStyle(color: Color(0xFF1B5E20), fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}