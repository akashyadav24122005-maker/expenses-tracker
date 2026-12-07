import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:third_projects/pages/auth_page/auth_widgets.dart';
import 'package:third_projects/pages/manager_page/details_screen.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key, this.initialEmail = ''});

  /// Email already typed on the login screen, so the user does not retype it.
  final String initialEmail;

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;

  bool _loading = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _sendResetLink() async {
    if (!_formKey.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => _loading = true);

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: _emailController.text.trim(),
      );

      if (!mounted) return;
      // Firebase may report success even for an unknown email (to stop people
      // from checking which emails are registered), so the message says "if".
      showAuthMessage(
        context,
        'If this email is registered, a reset link has been sent. '
        'Check your inbox and spam folder.',
      );
      Navigator.of(context).pop();
    } on FirebaseAuthException catch (e) {
      if (mounted) showAuthMessage(context, authErrorMessage(e));
    } catch (_) {
      if (mounted) {
        showAuthMessage(context, 'Something went wrong. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthScaffold(
      showBack: true,
      heading: 'Forgot password?',
      subheading: "Enter your email and we'll send you a link to reset it",
      children: [
        Form(
          key: _formKey,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.email],
                onFieldSubmitted: (_) => _sendResetLink(),
                style: const TextStyle(color: kManagerDark),
                cursorColor: kManagerGreen,
                decoration: authInputDecoration(
                  label: 'Email',
                  icon: Icons.email_outlined,
                ),
                validator: validateEmail,
              ),
              const SizedBox(height: 22),
              AuthButton(
                label: 'Send Reset Link',
                loading: _loading,
                onPressed: _sendResetLink,
              ),
            ],
          ),
        ),
      ],
      footer: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Remember your password?'),
          TextButton(
            onPressed: _loading ? null : () => Navigator.of(context).pop(),
            child: const Text(
              'Login',
              style: TextStyle(
                color: kManagerGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
