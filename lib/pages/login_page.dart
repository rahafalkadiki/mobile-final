import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/app_logo.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit(Future<bool> Function() signIn) async {
    final success = await signIn();
    if (!success || !mounted) return;
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (_) => const HomePage()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 40),
            const Center(child: AppLogo()),
            const SizedBox(height: 20),
            Text(context.tr('welcome_back'),
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            CustomTextField(
                controller: _email,
                hintText: context.tr('email'),
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress),
            const SizedBox(height: 16),
            CustomTextField(
                controller: _password,
                hintText: context.tr('password'),
                prefixIcon: Icons.lock_outline,
                obscureText: true),
            if (auth.errorKey != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(context.tr(auth.errorKey!),
                    style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            const SizedBox(height: 24),
            CustomButton(
                text: context.tr('login'),
                isLoading: auth.isLoading,
                onPressed: () => _submit(() => auth.login(_email.text, _password.text))),
            const SizedBox(height: 12),
            OutlinedButton.icon(
                icon: const Icon(Icons.g_mobiledata, size: 30),
                label: Text(context.tr('google')),
                onPressed: auth.isLoading ? null : () => _submit(auth.signInWithGoogle)),
            TextButton(
              child: Text(context.tr('no_account')),
              onPressed: () {
                auth.clearError();
                Navigator.push(context, MaterialPageRoute(builder: (_) => const SignupPage()));
              },
            ),
          ],
        ),
      ),
    );
  }
}
