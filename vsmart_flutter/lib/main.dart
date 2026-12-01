import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:vsmart_client/vsmart_client.dart';

import 'client.dart';
import 'screens/sign_in_screen.dart';
import 'screens/app_shell.dart';
import 'theme/vsmart_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ),
  );
  await initializeClient();
  runApp(const VSmartApp());
}

class VSmartApp extends StatelessWidget {
  const VSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VSmart',
      theme: VSmartTheme.light,
      darkTheme: VSmartTheme.dark,
      themeMode: ThemeMode.light,
      home: SignInScreen(child: const ProfileGate()),
    );
  }
}

class ProfileGate extends StatefulWidget {
  const ProfileGate({super.key});

  @override
  State<ProfileGate> createState() => _ProfileGateState();
}

class _ProfileGateState extends State<ProfileGate> {
  User? _profile;
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  Future<void> _loadProfile() async {
    setState(() {
      _loading = true;
    });
    try {
      final profile = await client.user.getMyProfile();
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
    }
  }

  Future<void> _createProfile(String name, String role) async {
    setState(() {
      _loading = true;
    });
    try {
      final profile = await client.user.createProfile(
        displayName: name,
        role: role,
      );
      if (!mounted) return;
      setState(() {
        _profile = profile;
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(),
        ),
      );
    }
    if (_profile == null) {
      return ProfileSetupScreen(onCreate: _createProfile);
    }
    return AppShell(profile: _profile!);
  }
}

class ProfileSetupScreen extends StatefulWidget {
  const ProfileSetupScreen({super.key, required this.onCreate});

  final Future<void> Function(String name, String role) onCreate;

  @override
  State<ProfileSetupScreen> createState() => _ProfileSetupScreenState();
}

class _ProfileSetupScreenState extends State<ProfileSetupScreen> {
  final _nameController = TextEditingController();
  String _role = 'user';

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 520),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.visibility_rounded, size: 72),
                  const SizedBox(height: 16),
                  Text(
                    'Bienvenue sur VSmart',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Créez votre profil pour commencer.',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge,
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    controller: _nameController,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      labelText: 'Nom affiché',
                      hintText: 'Votre prénom',
                    ),
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<String>(
                    segments: const [
                      ButtonSegment(
                        value: 'user',
                        label: Text('Personne accompagnée'),
                        icon: Icon(Icons.person_outline),
                      ),
                      ButtonSegment(
                        value: 'tutor',
                        label: Text('Tuteur'),
                        icon: Icon(Icons.support_agent),
                      ),
                    ],
                    selected: {_role},
                    onSelectionChanged: (values) {
                      setState(() => _role = values.first);
                    },
                  ),
                  const SizedBox(height: 24),
                  FilledButton(
                    onPressed: _nameController.text.trim().isEmpty
                        ? null
                        : () => widget.onCreate(
                            _nameController.text.trim(),
                            _role,
                          ),
                    child: const Text('Créer mon profil'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
