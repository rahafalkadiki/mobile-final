import 'package:material_ui/material_ui.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../widgets/custom_button.dart';
import '../widgets/custom_text_field.dart';
import 'home_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signUp() async {
    final auth = context.read<AuthProvider>();
    final success = await auth.signUp(_name.text, _email.text, _password.text);
    if (!success || !mounted) return;
    Navigator.pushAndRemoveUntil(
        context, MaterialPageRoute(builder: (_) => const HomePage()), (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(title: Text(context.tr('create_account'))),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          CustomTextField(
              controller: _name,
              hintText: context.tr('name'),
              prefixIcon: Icons.person_outline),
          const SizedBox(height: 16),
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
              text: context.tr('create_account'), isLoading: auth.isLoading, onPressed: _signUp),
        ],
      ),
    );
  }
}
