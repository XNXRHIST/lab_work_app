import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/models/user_profile.dart';
import '../../../core/services/settings_storage.dart';
import '../../../core/services/auth_service.dart';
import '../../../routes/routes.dart';

class RegistrationScreen extends StatefulWidget {
  const RegistrationScreen({super.key});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> with RestorationMixin {
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();
  String? _error;

  @override
  String? get restorationId => 'registration_screen';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    // section
  }

  @override
  void initState() {
    super.initState();
    SettingsStorage.loadUserProfile().then((UserProfile? p) {
      if (p != null) {
        setState(() {
          _name.text = p.name;
          _email.text = p.email;
        });
      }
    });
  }

  Future<void> _submit() async {
    final String name = _name.text.trim();
    final String email = _email.text.trim();
    final String password = _password.text;
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      setState(() => _error = 'All fields are required');
      return;
    }
    final bool emailValid = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
    if (!emailValid) {
      setState(() => _error = 'Invalid email');
      return;
    }
    if (password.length < 6) {
      setState(() => _error = 'Password must be at least 6 characters');
      return;
    }
    final AuthService auth = Get.find<AuthService>();
    final bool ok = await auth.register(name: name, email: email, password: password);
    if (!ok) return;
    await SettingsStorage.saveUserProfile(UserProfile(name: name, email: email));
    Get.offAllNamed(AppRoutes.home);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Registration')),
      body: OrientationBuilder(
        builder: (BuildContext context, Orientation orientation) {
          final bool isPortrait = orientation == Orientation.portrait;
          final Widget form = Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TextField(
                controller: _name,
                decoration: const InputDecoration(labelText: 'Name'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _email,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _password,
                decoration: const InputDecoration(labelText: 'Password'),
                obscureText: true,
              ),
              if (_error != null) ...<Widget>[
                const SizedBox(height: 8),
                Text(_error!, style: const TextStyle(color: Colors.red)),
              ],
              const Spacer(),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Register & Continue'),
              ),
              TextButton(
                onPressed: () => Get.toNamed(AppRoutes.lab4Login),
                child: const Text('Already have an account? Login'),
              ),
            ],
          );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: isPortrait
                ? form
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(child: form),
                    ],
                  ),
          );
        },
      ),
    );
  }
}
