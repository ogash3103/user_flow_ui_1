import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Onboarding App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'sans-serif',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2B3FD4)),
      ),
      home: const SplashScreen(),
    );
  }
}

// ─── COLORS ────────────────────────────────────────────────────────────────────
const kBlue = Color(0xFF2B3FD4);
const kGreen = Color(0xFF2ECC71);
const kDark = Color(0xFF1A2580);
const kWhite = Colors.white;

// ─── HELPER WIDGETS ────────────────────────────────────────────────────────────
class AppScaffold extends StatelessWidget {
  final Widget child;
  const AppScaffold({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBlue,
      body: SafeArea(child: child),
    );
  }
}

class GreenButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double width;
  const GreenButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width = 160,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 48,
        decoration: BoxDecoration(
          color: kGreen,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: kWhite,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class DarkButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double width;
  const DarkButton({
    super.key,
    required this.label,
    required this.onTap,
    this.width = 160,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width,
        height: 48,
        decoration: BoxDecoration(
          color: kDark,
          borderRadius: BorderRadius.circular(30),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: const TextStyle(
            color: kWhite,
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class AppTextField extends StatelessWidget {
  final String hint;
  final bool obscure;
  final TextEditingController? controller;
  const AppTextField({
    super.key,
    this.hint = '',
    this.obscure = false,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: kWhite,
        borderRadius: BorderRadius.circular(30),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          hintText: hint,
          border: InputBorder.none,
          hintStyle: TextStyle(color: Colors.grey[400]),
        ),
      ),
    );
  }
}

// ─── SCREEN 1: SPLASH ──────────────────────────────────────────────────────────
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OnboardingScreen(step: 0)),
        );
      }
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Center(
        child: RotationTransition(
          turns: _ctrl,
          child: const Icon(
            Icons.refresh_rounded,
            color: kGreen,
            size: 64,
          ),
        ),
      ),
    );
  }
}

// ─── SCREENS 2-4: ONBOARDING ───────────────────────────────────────────────────
const List<String> kOnboardingTexts = [
  'Enjoy a seamless\nexperience.',
  'Simplify your\ndaily life.',
  'Access benefits.',
];

class OnboardingScreen extends StatelessWidget {
  final int step; // 0,1,2
  const OnboardingScreen({super.key, required this.step});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              kOnboardingTexts[step],
              style: const TextStyle(
                color: kWhite,
                fontSize: 28,
                fontWeight: FontWeight.w700,
                height: 1.3,
              ),
            ),
            const Spacer(),
            Center(
              child: GreenButton(
                label: 'Next',
                onTap: () {
                  Widget next;
                  if (step < 2) {
                    next = OnboardingScreen(step: step + 1);
                  } else {
                    next = const WelcomeScreen();
                  }
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => next),
                  );
                },
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 5: WELCOME ─────────────────────────────────────────────────────────
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Text(
              'Welcome',
              style: TextStyle(
                color: kWhite,
                fontSize: 36,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Spacer(),
            GreenButton(
              label: 'Login',
              width: double.infinity,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                );
              },
            ),
            const SizedBox(height: 12),
            DarkButton(
              label: 'Register',
              width: double.infinity,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const UsernameScreen(),
                  ),
                );
              },
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

// ─── LOGIN SCREEN (bonus) ──────────────────────────────────────────────────────
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 32),
            const Text(
              'Username',
              style: TextStyle(
                  color: kWhite, fontSize: 20, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 12),
            const AppTextField(hint: 'name'),
            const SizedBox(height: 24),
            Center(
              child: GreenButton(
                label: 'Login',
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const HomeScreen()),
                        (_) => false,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 6-7: USERNAME ─────────────────────────────────────────────────────
class UsernameScreen extends StatefulWidget {
  const UsernameScreen({super.key});

  @override
  State<UsernameScreen> createState() => _UsernameScreenState();
}

class _UsernameScreenState extends State<UsernameScreen> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            const Text(
              'Username',
              style: TextStyle(
                  color: kWhite, fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            AppTextField(hint: 'name', controller: _ctrl),
            const SizedBox(height: 24),
            Center(
              child: DarkButton(
                label: 'Register',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => PasswordScreen(username: _ctrl.text)),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 8-9: PASSWORD ─────────────────────────────────────────────────────
class PasswordScreen extends StatefulWidget {
  final String username;
  const PasswordScreen({super.key, required this.username});

  @override
  State<PasswordScreen> createState() => _PasswordScreenState();
}

class _PasswordScreenState extends State<PasswordScreen> {
  final _pass1 = TextEditingController();
  final _pass2 = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            const Text(
              'Password',
              style: TextStyle(
                  color: kWhite, fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            AppTextField(hint: '••••••', obscure: true, controller: _pass1),
            const SizedBox(height: 12),
            AppTextField(
                hint: '••••••', obscure: true, controller: _pass2),
            const SizedBox(height: 24),
            Center(
              child: GreenButton(
                label: 'Done',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EmailScreen(username: widget.username),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 10-11: EMAIL ──────────────────────────────────────────────────────
class EmailScreen extends StatefulWidget {
  final String username;
  const EmailScreen({super.key, required this.username});

  @override
  State<EmailScreen> createState() => _EmailScreenState();
}

class _EmailScreenState extends State<EmailScreen> {
  final _ctrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 48),
            const Text(
              'Email',
              style: TextStyle(
                  color: kWhite, fontSize: 22, fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 16),
            AppTextField(
                hint: 'name@email.com',
                controller: _ctrl,
                obscure: false),
            const SizedBox(height: 24),
            Center(
              child: DarkButton(
                label: 'Register',
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const EmailSentScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 12: EMAIL SENT ────────────────────────────────────────────────────
class EmailSentScreen extends StatelessWidget {
  const EmailSentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            const Text(
              'We sent you a link.',
              style: TextStyle(
                color: kWhite,
                fontSize: 24,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Resend',
                style: TextStyle(
                  color: kWhite,
                  fontSize: 16,
                  decoration: TextDecoration.underline,
                  decorationColor: kWhite,
                ),
              ),
            ),
            const Spacer(),
            GreenButton(
              label: 'Go to Email',
              width: double.infinity,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CongratsScreen()),
                );
              },
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 13: CONGRATS ──────────────────────────────────────────────────────
class CongratsScreen extends StatelessWidget {
  const CongratsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Congrats!',
              style: TextStyle(
                color: kWhite,
                fontSize: 36,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 32),
            GreenButton(
              label: 'Choose your\npreferences',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const PreferencesScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 14: PREFERENCES ───────────────────────────────────────────────────
class PreferencesScreen extends StatefulWidget {
  const PreferencesScreen({super.key});

  @override
  State<PreferencesScreen> createState() => _PreferencesScreenState();
}

class _PreferencesScreenState extends State<PreferencesScreen> {
  final Set<int> _selected = {};

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          children: [
            const SizedBox(height: 32),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: List.generate(6, (i) {
                  final selected = _selected.contains(i);
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        if (selected) {
                          _selected.remove(i);
                        } else {
                          _selected.add(i);
                        }
                      });
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      decoration: BoxDecoration(
                        color: selected
                            ? kWhite.withOpacity(0.9)
                            : kWhite.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: 16),
            GreenButton(
              label: 'Done',
              width: double.infinity,
              onTap: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomeScreen()),
                      (_) => false,
                );
              },
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

// ─── SCREEN 15: HOME ──────────────────────────────────────────────────────────
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AppScaffold(
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: const [
            Icon(Icons.home_rounded, color: kWhite, size: 96),
          ],
        ),
      ),
    );
  }
}