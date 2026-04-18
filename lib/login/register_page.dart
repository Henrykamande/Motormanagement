import 'package:flutter/material.dart';
import 'package:vehiclemanagement/reusable/themeColors.dart';
import '../services/userRegistration.dart';

class RegisterUserPage extends StatefulWidget {
  @override
  _RegisterUserPageState createState() => _RegisterUserPageState();
}

class _RegisterUserPageState extends State<RegisterUserPage> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _nameController = TextEditingController();
  bool _isLoading = false;

  void _registerUser() async {
    if (!_formKey.currentState!.validate()) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();
    //final role = _roleController.text.trim();
    final name = _nameController.text.trim();

    setState(() {
      _isLoading = true;
    });

    try {
      final response = await UserService().registerUser(email, password, name);
      if (response) {
        Navigator.of(context).pop();
      }
      // Go back on successful registration
    } catch (error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to register user: ${error.toString()}')),
      );
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = appTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Register User'),
        backgroundColor: theme.colorScheme.primary, // Dark Blue
        iconTheme: IconThemeData(color: theme.colorScheme.onPrimary), // White
        titleTextStyle: theme.textTheme.headlineSmall?.copyWith(
          color: theme.colorScheme.onPrimary,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter an email';
                  }
                  if (!RegExp(r'\S+@\S+\.\S+').hasMatch(value)) {
                    return 'Please enter a valid email';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
                obscureText: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a password';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              _isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : ElevatedButton(
                      onPressed: _registerUser,
                      child: Text('Register'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFF009688)
                            .withOpacity(0.5), // Teal with 80% opacity
                        minimumSize: const Size(double.infinity,
                            50), // Full width button with height of 50
                        padding: const EdgeInsets.symmetric(
                            vertical: 15), // Padding for vertical spacing
                        textStyle: const TextStyle(fontSize: 18), //
                      ),
                    ),
            ],
          ),
        ),
      ),
    );
  }
}
