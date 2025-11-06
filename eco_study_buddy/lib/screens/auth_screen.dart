import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import '../utils/eco_colors.dart';
import '../widgets/eco_app_bar.dart';
import 'home_screen.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool _isLogin = true;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  final _universityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: EcoColors.ecoGradient,
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24),
              child: Card(
                elevation: 8,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.eco,
                          size: 64,
                          color: EcoColors.primaryGreen,
                        ),
                        SizedBox(height: 16),
                        Text(
                          'Eco Study Buddy',
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: EcoColors.textPrimary,
                          ),
                        ),
                        Text(
                          'Sustainable Learning Community',
                          style: TextStyle(
                            fontSize: 16,
                            color: EcoColors.textSecondary,
                          ),
                        ),
                        SizedBox(height: 32),
                        if (!_isLogin) ...[
                          TextFormField(
                            controller: _nameController,
                            decoration: InputDecoration(
                              labelText: 'Full Name',
                              prefixIcon: Icon(Icons.person, color: EcoColors.primaryGreen),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            validator: (value) => value?.isEmpty == true ? 'Enter your name' : null,
                          ),
                          SizedBox(height: 16),
                          TextFormField(
                            controller: _universityController,
                            decoration: InputDecoration(
                              labelText: 'University',
                              prefixIcon: Icon(Icons.school, color: EcoColors.primaryGreen),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                            ),
                            validator: (value) => value?.isEmpty == true ? 'Enter your university' : null,
                          ),
                          SizedBox(height: 16),
                        ],
                        TextFormField(
                          controller: _emailController,
                          decoration: InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email, color: EcoColors.primaryGreen),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (value) => value?.contains('@') != true ? 'Enter valid email' : null,
                        ),
                        SizedBox(height: 16),
                        TextFormField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: Icon(Icons.lock, color: EcoColors.primaryGreen),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                          ),
                          validator: (value) => value?.length != null && value!.length < 6 ? 'Password too short' : null,
                        ),
                        SizedBox(height: 24),
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                            onPressed: _authenticate,
                            child: Text(_isLogin ? 'Login' : 'Sign Up'),
                          ),
                        ),
                        SizedBox(height: 16),
                        TextButton(
                          onPressed: () => setState(() => _isLogin = !_isLogin),
                          child: Text(
                            _isLogin ? 'Need an account? Sign Up' : 'Have an account? Login',
                            style: TextStyle(color: EcoColors.primaryGreen),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _authenticate() {
    if (_formKey.currentState!.validate()) {
      final userProvider = context.read<UserProvider>();
      
      if (_isLogin) {
        // Mock login
        userProvider.loadMockData();
      } else {
        // Mock signup
        userProvider.createUser(
          name: _nameController.text,
          email: _emailController.text,
          university: _universityController.text,
        );
      }
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    _universityController.dispose();
    super.dispose();
  }
}