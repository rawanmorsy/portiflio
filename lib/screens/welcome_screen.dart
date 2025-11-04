import 'package:flutter/material.dart';
import 'package:portfilio/screens/portfolio_screen.dart';
import 'package:portfilio/widget/custom_elevated_button.dart';
import 'package:portfilio/widget/custom_form_field.dart';

class WelcomeScreen extends StatelessWidget {
  WelcomeScreen({super.key});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController passController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 16,
            children: [
              Text(
                'Welcome to the Portfolio App',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff21243D),
                  fontFamily: 'Heebo',
                ),
              ),
              CustomFormField(
                controller: nameController,
                hintText: 'Enter your name',
                icon: Icons.person,
                validator: (val) {
                  if (val == null || val.isEmpty) {
                    return 'Please enter your name';
                  }
                },
              ),
              CustomFormField(
                icon: Icons.password,
                isObscure: true,
                hintText: 'Enter your password',
                controller: passController,
                validator: (val) {
                  if (val == null || val.isEmpty || val.length < 6) {
                    return 'Please enter your password';
                  }
                },
              ),
              CustomElevatedButton(
                text: 'Get Started',
                buttonWidth: double.infinity,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            PortfolioScreen(name: nameController.text),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

