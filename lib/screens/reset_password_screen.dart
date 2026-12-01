import 'package:flutter/material.dart';

class ResetPasswordScreen extends StatefulWidget{
  const ResetPasswordScreen({super.key});
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState() ;
  }

  class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
    final _formkey = GlobalKey<FormState>();

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: const Color(0xFFF5F7F7),
        appBar: AppBar(
                backgroundColor: const Color(0xFFF5F7F7) ,
        ),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child:Form(
            key: _formkey,
            child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 4,
                    height: 28,
                    decoration: BoxDecoration(
                      color: Color(0xFF00695C),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  SizedBox(width: 8),
                  Icon(Icons.build, size: 40, color: Color(0xFF00695C)),
                ],
              ),
              SizedBox(
                height: 20,
              ),
              const Text('Reset password',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(
                height: 12,
              ),
              const Text('Enter your email to receive a reset link.'),
              const SizedBox(
                height: 28,
              ),
              TextFormField(
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (email.isEmpty) {
                    return 'Enter your email';
                  }
                  final parts = email.split('@');
                  if (parts.length != 2) {
                    return 'Enter a valid email address';
                  }
                  if (parts[0].isEmpty ||
                      parts[1].isEmpty ||
                      email.contains(' ')) {
                    return 'Enter a valid email address';
                  }

                  return null;
                },
                keyboardType: TextInputType.emailAddress,
                decoration: InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
              SizedBox(
                height: 32,
              ),
              FilledButton(
                  onPressed: () {
                    final isValid = _formkey.currentState?.validate() ?? false;
                    if(isValid){
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Form looks good')),
                      );
                    }
                    },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF00695C),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(0, 48),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: const Text('Send reset link'),
              ),
            ],
          ),
        ),
      )
      );
    }
  }