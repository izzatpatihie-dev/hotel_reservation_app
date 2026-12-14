import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Page 1: Signup (UI only, no real registration).
class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  bool _hidePassword = true;
  bool _hideConfirm = true;
  bool _agreeTerms = false;

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      header: const BrandHeader(
        title: 'Create Your Account',
        subtitle: 'Join us and enjoy members-only room rates',
      ),
      form: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            textCapitalization: TextCapitalization.words,
            decoration: appInputDecoration(
              label: 'Full Name',
              icon: Icons.person_outline_rounded,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            keyboardType: TextInputType.emailAddress,
            decoration: appInputDecoration(
              label: 'Email Address',
              icon: Icons.mail_outline_rounded,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            obscureText: _hidePassword,
            decoration: appInputDecoration(
              label: 'Password',
              icon: Icons.lock_outline_rounded,
              suffix: IconButton(
                icon: Icon(_hidePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined),
                onPressed: () => setState(() => _hidePassword = !_hidePassword),
              ),
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            obscureText: _hideConfirm,
            decoration: appInputDecoration(
              label: 'Confirm Password',
              icon: Icons.lock_reset_rounded,
              suffix: IconButton(
                icon: Icon(_hideConfirm
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined),
                onPressed: () => setState(() => _hideConfirm = !_hideConfirm),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Checkbox(
                value: _agreeTerms,
                activeColor: AppColors.primary,
                onChanged: (v) => setState(() => _agreeTerms = v ?? false),
              ),
              const Expanded(
                child: Text(
                  'I agree to the Terms & Privacy Policy',
                  style: TextStyle(color: AppColors.textMuted, fontSize: 13),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            icon: const Icon(Icons.person_add_alt_1_rounded),
            label: const Text('Sign Up'),
            // UI only: just move to the Login page.
            onPressed: () => Navigator.pushReplacementNamed(context, '/login'),
          ),
          const SizedBox(height: 18),
          Wrap(
            alignment: WrapAlignment.center,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              const Text(
                'Already have an account?',
                style: TextStyle(color: AppColors.textMuted),
              ),
              TextButton(
                onPressed: () =>
                    Navigator.pushReplacementNamed(context, '/login'),
                child: const Text(
                  'Log In',
                  style: TextStyle(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
