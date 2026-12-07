import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const SentinelGateApp());

const Color teal = Color(0xFF006B64);
const Color tealDark = Color(0xFF004E49);
const Color tealSoft = Color(0xFFE7F3F1);
const Color ink = Color(0xFF172B2A);
const Color muted = Color(0xFF617270);
const Color line = Color(0xFFE2E9E8);
const Color canvas = Color(0xFFF7F9F9);
const Color amber = Color(0xFF945600);
const Color amberSoft = Color(0xFFFFF3D6);
const Color red = Color(0xFFB42318);
const Color redSoft = Color(0xFFFDECEC);
const Color green = Color(0xFF176B45);
const Color greenSoft = Color(0xFFE8F5EE);

const List<Map<String, String>> countryDialCodes = [
  {'country': 'Pakistan', 'code': '+92'},
  {'country': 'United States', 'code': '+1'},
  {'country': 'Canada', 'code': '+1'},
  {'country': 'United Kingdom', 'code': '+44'},
  {'country': 'United Arab Emirates', 'code': '+971'},
  {'country': 'Saudi Arabia', 'code': '+966'},
  {'country': 'India', 'code': '+91'},
  {'country': 'Afghanistan', 'code': '+93'},
  {'country': 'Australia', 'code': '+61'},
  {'country': 'New Zealand', 'code': '+64'},
  {'country': 'China', 'code': '+86'},
  {'country': 'Japan', 'code': '+81'},
  {'country': 'South Korea', 'code': '+82'},
  {'country': 'Malaysia', 'code': '+60'},
  {'country': 'Singapore', 'code': '+65'},
  {'country': 'Indonesia', 'code': '+62'},
  {'country': 'Thailand', 'code': '+66'},
  {'country': 'Turkey', 'code': '+90'},
  {'country': 'Germany', 'code': '+49'},
  {'country': 'France', 'code': '+33'},
  {'country': 'Italy', 'code': '+39'},
  {'country': 'Spain', 'code': '+34'},
  {'country': 'Netherlands', 'code': '+31'},
  {'country': 'Switzerland', 'code': '+41'},
  {'country': 'Sweden', 'code': '+46'},
  {'country': 'Norway', 'code': '+47'},
  {'country': 'Denmark', 'code': '+45'},
  {'country': 'Ireland', 'code': '+353'},
  {'country': 'South Africa', 'code': '+27'},
  {'country': 'Nigeria', 'code': '+234'},
  {'country': 'Egypt', 'code': '+20'},
  {'country': 'Qatar', 'code': '+974'},
  {'country': 'Kuwait', 'code': '+965'},
  {'country': 'Bahrain', 'code': '+973'},
  {'country': 'Oman', 'code': '+968'},
  {'country': 'Bangladesh', 'code': '+880'},
  {'country': 'Sri Lanka', 'code': '+94'},
  {'country': 'Nepal', 'code': '+977'},
  {'country': 'Brazil', 'code': '+55'},
  {'country': 'Mexico', 'code': '+52'},
  {'country': 'Argentina', 'code': '+54'},
  {'country': 'Russia', 'code': '+7'},
];

class SentinelGateApp extends StatelessWidget {
  const SentinelGateApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SentinelGate AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: teal),
        fontFamily: 'Roboto',
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: const BorderSide(color: line),
          ),
        ),
      ),
      home: const WelcomePage(),
    );
  }
}


class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  void _openAuth(BuildContext context, {bool signUp = false}) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LoginPage(startWithSignUp: signUp),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          final wide = constraints.maxWidth >= 760;
          return Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
              child: Row(children: [
                const Icon(Icons.shield_outlined, color: teal, size: 30),
                const SizedBox(width: 10),
                const Text('SentinelGate AI', style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800, color: tealDark)),
                const Spacer(),
              ]),
            ),
            const Divider(height: 1, color: line),
            Expanded(child: Center(child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: wide
                    ? Row(children: [
                  Expanded(child: _welcomeIntro(context, crossAxis: CrossAxisAlignment.start)),
                  const SizedBox(width: 55),
                  Expanded(child: _welcomeFeatures()),
                ])
                    : SingleChildScrollView(child: Column(children: [
                  _welcomeIntro(context, crossAxis: CrossAxisAlignment.center),
                  const SizedBox(height: 30),
                  _welcomeFeatures(),
                ])),
              ),
            ))),
          ]);
        }),
      ),
    );
  }

  Widget _welcomeIntro(BuildContext context, {required CrossAxisAlignment crossAxis}) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final showMascotBesideActions = constraints.maxWidth >= 470;

        final mascot = SizedBox(
          width: showMascotBesideActions ? 205 : 190,
          height: showMascotBesideActions ? 235 : 205,
          child: Image.asset(
            'assets/Cheerful Robot Waving Animation Grid.gif',
            fit: BoxFit.contain,
            gaplessPlayback: true,
          ),
        );

        final actionButtons = Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton.icon(
              onPressed: () => _openAuth(context, signUp: true),
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Get started'),
              style: FilledButton.styleFrom(
                backgroundColor: teal,
                padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 15),
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                OutlinedButton.icon(
                  onPressed: () => _openAuth(context, signUp: true),
                  icon: const Icon(Icons.person_add_alt_1, size: 18),
                  label: const Text('Sign up'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: tealDark,
                    side: const BorderSide(color: teal),
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () => _openAuth(context, signUp: false),
                  icon: const Icon(Icons.login, size: 18),
                  label: const Text('Log in'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: tealDark,
                    side: const BorderSide(color: teal),
                    padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
                  ),
                ),
              ],
            ),
          ],
        );

        return Column(
          crossAxisAlignment: crossAxis,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
              decoration: BoxDecoration(
                color: tealSoft,
                borderRadius: BorderRadius.circular(30),
              ),
              child: const Text(
                'ZERO-TRUST SECURITY PLATFORM',
                style: TextStyle(
                  color: tealDark,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1,
                ),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Secure access.\nZero assumptions.',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontSize: 38,
                height: 1.12,
                fontWeight: FontWeight.w800,
                color: ink,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Protect your organization with adaptive access control, '
              'continuous verification, and intelligent user behaviour monitoring.',
              style: TextStyle(fontSize: 15, height: 1.6, color: muted),
            ),
            const SizedBox(height: 24),
            if (showMascotBesideActions)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(child: actionButtons),
                  const SizedBox(width: 8),
                  mascot,
                ],
              )
            else ...[
              actionButtons,
              const SizedBox(height: 8),
              mascot,
            ],
            const SizedBox(height: 18),
            const Text(
              'Continuous verification  •  Risk-aware access  •  Behaviour insights',
              style: TextStyle(fontSize: 11, color: muted),
            ),
          ],
        );
      },
    );
  }

  Widget _welcomeFeatures() => Container(
    padding: const EdgeInsets.all(24),
    decoration: BoxDecoration(color: const Color(0xFFF5FAF9), borderRadius: BorderRadius.circular(18), border: Border.all(color: line)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('A safer way to access your workspace', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: ink)),
      const SizedBox(height: 20),
      _feature(Icons.verified_user_outlined, 'Verify every access', 'Identity and context are checked before access is granted.'),
      _feature(Icons.insights_outlined, 'Understand user behaviour', 'Identify unusual activity and changing risk patterns.'),
      _feature(Icons.phonelink_lock_outlined, 'Add another layer of security', 'Use mobile-based two-step verification.'),
      _feature(Icons.admin_panel_settings_outlined, 'Make informed decisions', 'Review access requests and respond to potential risks.'),
    ]),
  );

  Widget _feature(IconData icon, String title, String description) => Padding(
    padding: const EdgeInsets.only(top: 15),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 38, height: 38, decoration: BoxDecoration(color: tealSoft, borderRadius: BorderRadius.circular(10)), child: Icon(icon, color: teal, size: 21)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ink)),
        const SizedBox(height: 4),
        Text(description, style: const TextStyle(fontSize: 11, height: 1.4, color: muted)),
      ])),
    ]),
  );
}


class LoginPage extends StatefulWidget {
  final bool startWithSignUp;
  const LoginPage({super.key, this.startWithSignUp = false});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _phone = TextEditingController();
  final _otp = TextEditingController();
  late bool _signUp = widget.startWithSignUp;
  bool _showPassword = false;
  bool _showConfirmPassword = false;
  int _step = 0;
  String _message = '';
  String _countryCode = 'Pakistan|+92';

  // Demo OTP session: a fresh six-digit code expires after 30 seconds.
  String? _generatedOtp;
  DateTime? _otpExpiresAt;
  Timer? _otpTimer;
  int _otpSecondsRemaining = 30;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    _phone.dispose();
    _otp.dispose();
    _otpTimer?.cancel();
    super.dispose();
  }

  bool _isStrongPassword(String value) {
    return value.length == 8 &&
        RegExp(r'[A-Z]').hasMatch(value) &&
        RegExp(r'[a-z]').hasMatch(value) &&
        RegExp(r'\d').hasMatch(value) &&
        RegExp(r'[^A-Za-z0-9]').hasMatch(value);
  }

  Widget _passwordRule(String label, bool passed) {
    return Padding(
      padding: const EdgeInsets.only(top: 4),
      child: Row(
        children: [
          Icon(passed ? Icons.check_circle : Icons.radio_button_unchecked,
              size: 14, color: passed ? green : muted),
          const SizedBox(width: 7),
          Text(label, style: TextStyle(
            fontSize: 11,
            color: passed ? green : muted,
            fontWeight: passed ? FontWeight.w600 : FontWeight.normal,
          )),
        ],
      ),
    );
  }

  void _startOtpSession() {
    _otpTimer?.cancel();
    final random = math.Random.secure();
    _generatedOtp = (100000 + random.nextInt(900000)).toString();
    _otpExpiresAt = DateTime.now().add(const Duration(seconds: 30));
    _otpSecondsRemaining = 30;
    _otp.clear();

    _otpTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }

      final expiresAt = _otpExpiresAt;
      final remaining = expiresAt == null
          ? 0
          : expiresAt.difference(DateTime.now()).inSeconds;

      setState(() {
        _otpSecondsRemaining = remaining.clamp(0, 30).toInt();
        if (_otpSecondsRemaining == 0) {
          _generatedOtp = null;
          _otp.clear();
          _message = 'Your verification code has expired. Request a new code.';
          timer.cancel();
        }
      });
    });
  }

  void _resendOtp() {
    setState(() {
      _message = '';
      _startOtpSession();
    });
  }

  void _invalidateOtpSession() {
    _otpTimer?.cancel();
    _generatedOtp = null;
    _otpExpiresAt = null;
    _otpSecondsRemaining = 30;
    _otp.clear();
  }

  void _continue() {
    if (_step == 0) {
      final email = _email.text.trim();
      if (!email.contains('@') || !email.contains('.')) {
        setState(() => _message = 'Enter a valid work email address.');
        return;
      }
      if (_signUp && !_isStrongPassword(_password.text)) {
        setState(() => _message =
        'Password must contain at least 8 characters, an uppercase letter, a lowercase letter, a number, and a special character.');
        return;
      }
      if (!_signUp && _password.text.isEmpty) {
        setState(() => _message = 'Enter your password.');
        return;
      }
      if (_signUp && _name.text.trim().isEmpty) {
        setState(() => _message = 'Enter your full name.');
        return;
      }
      if (_signUp && _password.text != _confirmPassword.text) {
        setState(() => _message = 'Passwords do not match.');
        return;
      }
      setState(() { _step = 1; _message = ''; });
    } else if (_step == 1) {
      if (!RegExp(r'^\d{10}$').hasMatch(_phone.text)) {
        setState(() => _message = 'Enter exactly 10 digits. Letters and special characters are not allowed.');
        return;
      }
      setState(() { _step = 2; _message = ''; });
      _startOtpSession();
    } else {
      final expiresAt = _otpExpiresAt;
      final isExpired = _generatedOtp == null ||
          expiresAt == null || DateTime.now().isAfter(expiresAt);

      if (isExpired) {
        setState(() => _message =
            'Your verification code has expired. Request a new code.');
        return;
      }

      if (_otp.text.trim() != _generatedOtp) {
        // A wrong OTP is treated as a denied access attempt. Invalidate the
        // current code before showing the denial result so it cannot be reused.
        _invalidateOtpSession();
        Navigator.of(context).pushReplacement(MaterialPageRoute(
          builder: (_) => const AccessResultPage(granted: false),
        ));
        return;
      }

      // OTPs are single-use: invalidate the code before leaving this screen.
      _invalidateOtpSession();
      Navigator.of(context).pushReplacement(MaterialPageRoute(
        builder: (_) => AccessResultPage(granted: true),
      ));
    }
  }

  InputDecoration _decoration(String label, IconData icon) => InputDecoration(
    labelText: label, prefixIcon: Icon(icon, color: teal), filled: true,
    fillColor: canvas, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: line)),
  );

  @override
  Widget build(BuildContext context) {
    final heading = _step == 0
        ? (_signUp ? 'Create your employee account' : 'Login')
        : (_step == 1 ? 'Verify your mobile number' : 'Confirm it’s you');
    final subtitle = _step == 0
        ? (_signUp
        ? 'Register with your organization work email.'
        : 'Sign in with your organizational email and password.')
        : (_step == 1
        ? 'Add a mobile number for two-step verification.'
        : 'Enter the six-digit code sent to your mobile number.');

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: LayoutBuilder(builder: (context, constraints) {
          final wide = constraints.maxWidth >= 820;
          final sidePanel = Container(
            width: wide ? constraints.maxWidth * .34 : double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 34),
            decoration: const BoxDecoration(color: Color(0xFFEDF7F5)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('ADAPTIVE ZERO-TRUST DEFENSE',
                    style: TextStyle(color: teal, fontSize: 10,
                        fontWeight: FontWeight.w800, letterSpacing: 1)),
                const SizedBox(height: 22),
                const Text('The right access.\nFor the right person.',
                    style: TextStyle(fontSize: 30, height: 1.2,
                        fontWeight: FontWeight.w800, color: ink)),
                const SizedBox(height: 16),
                const Text(
                    'An employee-first gateway that verifies identity, device and context — every time.',
                    style: TextStyle(color: muted, height: 1.6, fontSize: 13)),
                const SizedBox(height: 28),
                _authStep(Icons.person_outline, 'Your account',
                    'Organizational credentials', _step == 0),
                _authStep(Icons.phone_android, 'Your identity',
                    'A secure mobile verification step', _step == 1),
                _authStep(Icons.verified_user_outlined, 'Your trust context',
                    'Device, session and access policy', _step == 2),
                const Spacer(),
                const Icon(Icons.shield_outlined, color: teal, size: 22),
                const SizedBox(height: 8),
                const Text('Never trust. Always verify.',
                    style: TextStyle(fontWeight: FontWeight.w700, color: ink)),
                const SizedBox(height: 5),
                const Text(
                    'Your organization’s security policies help protect every sign-in and access request.',
                    style: TextStyle(fontSize: 11, height: 1.5, color: muted)),
              ],
            ),
          );

          final formPanel = Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(28),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(_step == 0 ? (_signUp ? 'EMPLOYEE REGISTRATION' : 'EMPLOYEE ACCESS') : 'ACCOUNT VERIFICATION',
                        style: const TextStyle(color: teal, fontSize: 10,
                            fontWeight: FontWeight.w800, letterSpacing: 1)),
                    const SizedBox(height: 16),
                    Text(heading, style: const TextStyle(fontSize: 25,
                        fontWeight: FontWeight.w800, color: ink)),
                    const SizedBox(height: 8),
                    Text(subtitle, style: const TextStyle(fontSize: 12, color: muted)),
                    const SizedBox(height: 28),
                    if (_step == 0) ...[
                      if (_signUp) ...[
                        TextField(controller: _name,
                            textCapitalization: TextCapitalization.words,
                            decoration: _decoration('Full name', Icons.person_outline)),
                        const SizedBox(height: 14),
                      ],
                      TextField(controller: _email,
                          keyboardType: TextInputType.emailAddress,
                          decoration: _decoration('Work email address', Icons.email_outlined)),
                      const SizedBox(height: 14),
                      TextField(
                        controller: _password,
                        obscureText: !_showPassword,
                        maxLength: 8,
                        inputFormatters: [LengthLimitingTextInputFormatter(8)],
                        decoration: _decoration('Password (exactly 8 characters)', Icons.lock_outline)
                            .copyWith(
                          counterText: '',
                          suffixIcon: IconButton(
                            tooltip: _showPassword ? 'Hide password' : 'Show password',
                            onPressed: () => setState(() => _showPassword = !_showPassword),
                            icon: Icon(_showPassword ? Icons.visibility_off : Icons.visibility),
                          ),
                        ),
                      ),
                      if (_signUp) ...[
                        const SizedBox(height: 14),
                        TextField(
                          controller: _confirmPassword,
                          obscureText: !_showConfirmPassword,
                          maxLength: 8,
                          inputFormatters: [LengthLimitingTextInputFormatter(8)],
                          decoration: _decoration('Confirm password', Icons.lock_reset_outlined)
                              .copyWith(
                            counterText: '',
                            suffixIcon: IconButton(
                              tooltip: _showConfirmPassword ? 'Hide password' : 'Show password',
                              onPressed: () => setState(() =>
                              _showConfirmPassword = !_showConfirmPassword),
                              icon: Icon(_showConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                            ),
                          ),
                        ),
                      ],
                      if (!_signUp)
                        Align(alignment: Alignment.centerRight,
                          child: TextButton(
                              onPressed: () => setState(() => _message = 'Password recovery can be connected to your organization email service.'),
                              child: const Text('Forgot password?')),
                        )
                      else
                        ValueListenableBuilder<TextEditingValue>(
                          valueListenable: _password,
                          builder: (context, value, child) {
                            final password = value.text;
                            return Padding(
                              padding: const EdgeInsets.only(top: 8),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('Password must include:',
                                      style: TextStyle(fontSize: 11,
                                          fontWeight: FontWeight.w700, color: ink)),
                                  _passwordRule('Exactly 8 characters', password.length == 8),
                                  _passwordRule('One uppercase letter (A–Z)', RegExp(r'[A-Z]').hasMatch(password)),
                                  _passwordRule('One lowercase letter (a–z)', RegExp(r'[a-z]').hasMatch(password)),
                                  _passwordRule('One number (0–9)', RegExp(r'\d').hasMatch(password)),
                                  _passwordRule('One special character (e.g. !@#\$%)', RegExp(r'[^A-Za-z0-9]').hasMatch(password)),
                                ],
                              ),
                            );
                          },
                        ),
                    ] else if (_step == 1) ...[
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 155,
                            child: DropdownButtonFormField<String>(
                              value: _countryCode,
                              isExpanded: true,
                              decoration: _decoration('Country code', Icons.public),
                              items: countryDialCodes.map((item) {
                                return DropdownMenuItem<String>(
                                  value: '${item['country']}|${item['code']}',
                                  child: Text('${item['code']}  ${item['country']}',
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(fontSize: 12)),
                                );
                              }).toList(),
                              onChanged: (value) {
                                if (value != null) setState(() => _countryCode = value);
                              },
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: TextField(
                              controller: _phone,
                              keyboardType: TextInputType.number,
                              maxLength: 10,
                              inputFormatters: [
                                FilteringTextInputFormatter.digitsOnly,
                                LengthLimitingTextInputFormatter(10),
                              ],
                              decoration: _decoration('10-digit mobile number', Icons.phone_android)
                                  .copyWith(counterText: ''),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('Selected country code: ${_countryCode.split('|').last}. Enter exactly 10 digits; no spaces, letters or special characters.',
                          style: const TextStyle(fontSize: 12, color: muted)),
                    ] else ...[
                      TextField(
                        controller: _otp,
                        keyboardType: TextInputType.number,
                        maxLength: 6,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(6),
                        ],
                        decoration: _decoration(
                          'Six-digit verification code',
                          Icons.verified_user_outlined,
                        ).copyWith(counterText: ''),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.timer_outlined, size: 15, color: muted),
                          const SizedBox(width: 6),
                          Text(
                            _otpSecondsRemaining > 0
                                ? 'Code expires in $_otpSecondsRemaining seconds'
                                : 'Code expired',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: _otpSecondsRemaining > 0 ? amber : red,
                            ),
                          ),
                          const Spacer(),
                          TextButton(
                            onPressed: _resendOtp,
                            child: const Text('Resend code'),
                          ),
                        ],
                      ),
                      if (_generatedOtp != null)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: amberSoft,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'DEMO ONLY — OTP: $_generatedOtp\n'
                            'This prototype generates the code locally; no SMS is sent.',
                            style: const TextStyle(
                              fontSize: 11,
                              height: 1.5,
                              color: amber,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                    if (_message.isNotEmpty)
                      Padding(padding: const EdgeInsets.only(top: 12),
                          child: Text(_message, style: const TextStyle(color: red, fontSize: 12))),
                    const SizedBox(height: 20),
                    SizedBox(height: 48,
                        child: FilledButton(
                          onPressed: _continue,
                          style: FilledButton.styleFrom(backgroundColor: teal,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                          child: Text(_step == 2 ? 'Verify and continue'
                              : (_step == 1 ? 'Continue' : (_signUp ? 'Create account' : 'Sign in'))),
                        )),
                    if (_step > 0)
                      TextButton(onPressed: () {
                        if (_step == 2) _invalidateOtpSession();
                        setState(() { _step--; _message = ''; });
                      }, child: const Text('Back')),
                    if (_step == 0) ...[
                      const SizedBox(height: 12),
                      Center(child: Wrap(
                        alignment: WrapAlignment.center,
                        children: [
                          Text(_signUp ? 'Already registered? ' : 'New to SentinelGate? ',
                              style: const TextStyle(fontSize: 12, color: muted)),
                          GestureDetector(
                            onTap: () => setState(() { _signUp = !_signUp; _message = ''; }),
                            child: Text(_signUp ? 'Log in' : 'Create an account',
                                style: const TextStyle(fontSize: 12, color: teal,
                                    fontWeight: FontWeight.w800)),
                          ),
                        ],
                      )),
                    ],
                    const SizedBox(height: 24),
                    const Text('SECURE ACCESS  •  MULTI-FACTOR AUTHENTICATION',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 9, letterSpacing: .7, color: muted)),
                  ],
                ),
              ),
            ),
          );

          return Column(children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 26, vertical: 15),
              child: Row(children: [
                const Icon(Icons.shield_outlined, color: teal, size: 23),
                const SizedBox(width: 8),
                const Text('SentinelGate AI', style: TextStyle(
                    color: ink, fontWeight: FontWeight.w800, fontSize: 15)),
                const Spacer(),
                TextButton(onPressed: () {},
                    child: const Text('Contact administrator',
                        style: TextStyle(fontSize: 11, color: teal))),
                const SizedBox(width: 8),
                const Icon(Icons.lock_outline, size: 14, color: teal),
                const SizedBox(width: 4),
                const Text('Secure connection',
                    style: TextStyle(fontSize: 10, color: teal)),
                const SizedBox(width: 10),
                TextButton.icon(
                  onPressed: () {
                    if (_step > 0) {
                      if (_step == 2) _invalidateOtpSession();
                      setState(() { _step--; _message = ''; });
                    } else {
                      Navigator.of(context).maybePop();
                    }
                  },
                  icon: const Icon(Icons.arrow_back, size: 16),
                  label: const Text('Back'),
                ),
              ]),
            ),
            const Divider(height: 1, color: line),
            Expanded(
              child: wide
                  ? Row(
                      children: [
                        sidePanel,
                        Expanded(child: formPanel),
                      ],
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: 330, child: sidePanel),
                          formPanel,
                        ],
                      ),
                    ),
            ),
            const Divider(height: 1, color: line),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 26, vertical: 9),
              child: Row(children: [
                Text('© 2026 SentinelGate AI',
                    style: TextStyle(fontSize: 9, color: muted)),
                Spacer(),
                Text('Privacy policy     Terms & conditions',
                    style: TextStyle(fontSize: 9, color: muted)),
              ]),
            ),
          ]);
        }),
      ),
    );
  }

  Widget _authStep(IconData icon, String title, String description, bool active) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Row(children: [
        Container(width: 28, height: 28,
            decoration: BoxDecoration(
                color: active ? teal : Colors.white,
                border: Border.all(color: active ? teal : line),
                borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, size: 16, color: active ? Colors.white : muted)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 12,
                  fontWeight: FontWeight.w700, color: ink)),
              Text(description, style: const TextStyle(fontSize: 10, color: muted)),
            ])),
      ]),
    );
  }
}

class AccessResultPage extends StatelessWidget {
  final bool granted;
  const AccessResultPage({super.key, required this.granted});

  @override
  Widget build(BuildContext context) {
    final statusColor = granted ? green : red;
    final statusBackground = granted ? greenSoft : redSoft;
    final title = granted ? 'Access Granted' : 'Access Denied';
    final message = granted
        ? 'Your identity verification was successful. Access has been granted.'
        : 'Your identity verification failed. Access to the dashboard has been denied.';

    return Scaffold(
      backgroundColor: canvas,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              child: Row(
                children: [
                  const Icon(Icons.shield_outlined, color: teal, size: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'SentinelGate AI',
                    style: TextStyle(
                      color: ink,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: () => Navigator.of(context).pushReplacement(
                      MaterialPageRoute(builder: (_) => const LoginPage()),
                    ),
                    icon: const Icon(Icons.arrow_back, size: 16),
                    label: const Text('Back'),
                  ),
                ],
              ),
            ),
            const Divider(height: 1, color: line),
            Expanded(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 42,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 390),
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: [
                        Card(
                          child: Padding(
                            // Leave space at the top for the mascot image,
                            // which overlaps the card like the reference.
                            padding: const EdgeInsets.fromLTRB(26, 132, 26, 28),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: statusBackground,
                                    shape: BoxShape.circle,
                                  ),
                                  child: SizedBox(
                                    width: 76,
                                    height: 76,
                                    child: Icon(
                                      granted
                                          ? Icons.check_circle_outline
                                          : Icons.block,
                                      color: statusColor,
                                      size: 44,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                Text(
                                  title,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 25,
                                    fontWeight: FontWeight.w800,
                                    color: statusColor,
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  message,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.5,
                                    color: muted,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                SizedBox(
                                  width: double.infinity,
                                  height: 48,
                                  child: FilledButton.icon(
                                    onPressed: () {
                                      if (granted) {
                                        Navigator.of(context).pushReplacement(
                                          MaterialPageRoute(
                                            builder: (_) => const AdminShell(),
                                          ),
                                        );
                                      } else {
                                        Navigator.of(context).pushReplacement(
                                          MaterialPageRoute(
                                            builder: (_) => const LoginPage(),
                                          ),
                                        );
                                      }
                                    },
                                    style: FilledButton.styleFrom(
                                      backgroundColor: granted ? teal : red,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(28),
                                      ),
                                    ),
                                    icon: Icon(
                                      granted
                                          ? Icons.dashboard_outlined
                                          : Icons.refresh,
                                      size: 18,
                                    ),
                                    label: Text(
                                      granted
                                          ? 'Continue to Dashboard'
                                          : 'Try Again',
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          top: -112,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: SizedBox(
                              width: 230,
                              height: 230,
                              child: granted
                                  ? Image.asset(
                                      'assets/sentinelgate_access_granted_party.gif',
                                      fit: BoxFit.contain,
                                      gaplessPlayback: true,
                                    )
                                  : Container(
                                      color: Colors.white,
                                      alignment: Alignment.center,
                                      child: Image.asset(
                                        'assets/SentinelGate_AI_Sad_Access_Denied_Mascot.gif',
                                        fit: BoxFit.contain,
                                        gaplessPlayback: true,
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DeniedMonitorPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final scale = (w / 320).clamp(0.65, 1.5);

    final redPaint = Paint()..color = const Color(0xFFF31825);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, w, h),
        const Radius.circular(14),
      ),
      redPaint,
    );

    // Soft red lighting behind the monitor.
    final glowPaint = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFFF5962).withOpacity(0.95),
          const Color(0xFFF31825).withOpacity(0),
        ],
      ).createShader(Rect.fromCircle(
        center: Offset(w * 0.5, h * 0.48),
        radius: w * 0.55,
      ));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), glowPaint);

    final monitorLeft = w * 0.20;
    final monitorTop = h * 0.10;
    final monitorWidth = w * 0.60;
    final monitorHeight = h * 0.61;
    final frame = RRect.fromRectAndRadius(
      Rect.fromLTWH(monitorLeft, monitorTop, monitorWidth, monitorHeight),
      Radius.circular(4 * scale),
    );

    final framePaint = Paint()..color = const Color(0xFF171717);
    canvas.drawRRect(frame, framePaint);

    final screenRect = Rect.fromLTWH(
      monitorLeft + monitorWidth * 0.055,
      monitorTop + monitorHeight * 0.075,
      monitorWidth * 0.89,
      monitorHeight * 0.79,
    );
    canvas.drawRect(
      screenRect,
      Paint()..color = const Color(0xFFFAFAFA),
    );

    // Dark system-message strip.
    canvas.drawRect(
      Rect.fromLTWH(screenRect.left, screenRect.top,
          screenRect.width, screenRect.height * 0.17),
      Paint()..color = const Color(0xFF202020),
    );
    _drawText(
      canvas,
      'SYSTEM MESSAGE',
      Offset(screenRect.left + 5 * scale, screenRect.top + 2 * scale),
      5.5 * scale,
      Colors.white,
      bold: true,
    );

    // White denial alert displayed inside the monitor.
    final alert = RRect.fromRectAndRadius(
      Rect.fromCenter(
        center: Offset(screenRect.center.dx, screenRect.center.dy + screenRect.height * 0.10),
        width: screenRect.width * 0.82,
        height: screenRect.height * 0.54,
      ),
      Radius.circular(2 * scale),
    );
    canvas.drawRRect(alert, Paint()..color = const Color(0xFFFFFFFF));

    final symbolCenter = Offset(
      alert.left + alert.height * 0.48,
      alert.center.dy,
    );
    final symbolRadius = alert.height * 0.25;
    final symbolPaint = Paint()
      ..color = const Color(0xFFD71920)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.8 * scale;
    canvas.drawCircle(symbolCenter, symbolRadius, symbolPaint);
    canvas.drawLine(
      Offset(symbolCenter.dx - symbolRadius * 0.68, symbolCenter.dy - symbolRadius * 0.68),
      Offset(symbolCenter.dx + symbolRadius * 0.68, symbolCenter.dy + symbolRadius * 0.68),
      Paint()
        ..color = const Color(0xFFD71920)
        ..strokeWidth = 3.2 * scale
        ..strokeCap = StrokeCap.round,
    );

    final textX = alert.left + alert.width * 0.48;
    _drawText(
      canvas,
      'ACCESS',
      Offset(textX, alert.top + alert.height * 0.27),
      10 * scale,
      const Color(0xFF171717),
      bold: true,
    );
    _drawText(
      canvas,
      'DENIED',
      Offset(textX, alert.top + alert.height * 0.57),
      10 * scale,
      const Color(0xFF171717),
      bold: true,
    );

    // Monitor chin, stand and base.
    final chinTop = monitorTop + monitorHeight;
    canvas.drawRect(
      Rect.fromLTWH(monitorLeft + monitorWidth * 0.35, chinTop,
          monitorWidth * 0.30, h * 0.10),
      Paint()..color = const Color(0xFF171717),
    );
    final standPath = Path()
      ..moveTo(w * 0.43, chinTop + h * 0.09)
      ..lineTo(w * 0.57, chinTop + h * 0.09)
      ..lineTo(w * 0.61, h * 0.91)
      ..lineTo(w * 0.39, h * 0.91)
      ..close();
    canvas.drawPath(standPath, Paint()..color = const Color(0xFF222222));

    final base = RRect.fromRectAndRadius(
      Rect.fromLTWH(w * 0.17, h * 0.89, w * 0.66, h * 0.055),
      Radius.circular(3 * scale),
    );
    canvas.drawRRect(base, Paint()..color = const Color(0xFFE8E8E8));
    canvas.drawRRect(
      base,
      Paint()
        ..color = const Color(0xFF262626)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2 * scale,
    );
  }

  void _drawText(
      Canvas canvas,
      String value,
      Offset offset,
      double fontSize,
      Color color, {
        bool bold = false,
      }) {
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          color: color,
          fontSize: fontSize,
          fontWeight: bold ? FontWeight.w900 : FontWeight.w600,
          letterSpacing: 0.2,
        ),
      ),
      textDirection: TextDirection.ltr,
      maxLines: 1,
    )..layout();
    painter.paint(canvas, offset);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PartyIllustration extends StatefulWidget {
  final bool granted;
  final Color accent;
  final Color pale;

  const _PartyIllustration({
    required this.granted,
    required this.accent,
    required this.pale,
  });

  @override
  State<_PartyIllustration> createState() => _PartyIllustrationState();
}

class _PartyIllustrationState extends State<_PartyIllustration>
    with SingleTickerProviderStateMixin {
  late final AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final granted = widget.granted;
    return AnimatedBuilder(
      animation: _floatController,
      builder: (context, child) {
        final bob = -4.0 * _floatController.value;

        // Denied state uses a monitor illustration inspired by the user's
        // reference: vivid red field, desktop monitor, and a clear blocked
        // access message. The whole illustration gently floats in the card.
        if (!granted) {
          return Transform.translate(
            offset: Offset(0, bob),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: SizedBox.expand(
                child: CustomPaint(
                  painter: _DeniedMonitorPainter(),
                ),
              ),
            ),
          );
        }

        return Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Positioned(
              left: 12,
              top: 16 + bob,
              child: Text(granted ? '🎈' : '⚠️',
                  style: const TextStyle(fontSize: 29)),
            ),
            Positioned(
              right: 15,
              top: 8 - bob,
              child: Text(granted ? '🎈' : '🛑',
                  style: const TextStyle(fontSize: 30)),
            ),
            Positioned(
              left: 43,
              top: 4 - bob,
              child: Text(granted ? '✨' : '〰️',
                  style: const TextStyle(fontSize: 22)),
            ),
            Positioned(
              right: 48,
              top: 35 + bob,
              child: Text(granted ? '🎊' : '❗',
                  style: const TextStyle(fontSize: 22)),
            ),
            Transform.translate(
              offset: Offset(0, bob),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    granted ? '🎂' : '🛡️',
                    style: const TextStyle(fontSize: 60),
                  ),
                  const SizedBox(height: 2),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: widget.accent,
                      borderRadius: BorderRadius.circular(9),
                      boxShadow: [
                        BoxShadow(
                          color: widget.accent.withOpacity(0.22),
                          blurRadius: 12,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: SizedBox(
                      width: 104,
                      height: 24,
                      child: Center(
                        child: Text(
                          granted ? 'WELCOME' : 'BLOCKED',
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 10,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 3,
              left: 26,
              child: Text(granted ? '🎁' : '🔒',
                  style: const TextStyle(fontSize: 34)),
            ),
            Positioned(
              bottom: 4,
              right: 25,
              child: Text(granted ? '🎁' : '🚫',
                  style: const TextStyle(fontSize: 34)),
            ),
          ],
        );
      },
    );
  }
}

const pages = [
  'Dashboard',
  'Users',
  'Behaviour Monitoring',
  'Activity Logs',
  'Risk Analysis',
  'Datasets',
  'Reports',
  'Settings',
];

const pageIcons = [
  Icons.dashboard_outlined,
  Icons.people_alt_outlined,
  Icons.query_stats,
  Icons.receipt_long_outlined,
  Icons.shield_outlined,
  Icons.dataset_outlined,
  Icons.description_outlined,
  Icons.settings_outlined,
];

class AdminShell extends StatefulWidget {
  const AdminShell({super.key});

  @override
  State<AdminShell> createState() => _AdminShellState();
}

class _AdminShellState extends State<AdminShell> {
  int selected = 0;
  final List<int> _pageHistory = [];

  void _selectPage(int index) {
    if (index == selected) return;
    setState(() {
      _pageHistory.add(selected);
      selected = index;
    });
  }

  void _goBack() {
    if (_pageHistory.isEmpty) return;
    setState(() => selected = _pageHistory.removeLast());
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final compact = constraints.maxWidth < 850;
      return Scaffold(
        drawer: compact
            ? Drawer(
          child: SafeArea(
            child: Sidebar(
              selected: selected,
              onSelect: (i) {
                _selectPage(i);
                Navigator.pop(context);
              },
            ),
          ),
        )
            : null,
        body: Row(
          children: [
            if (!compact)
              SizedBox(
                width: 238,
                child: Sidebar(
                  selected: selected,
                  onSelect: _selectPage,
                ),
              ),
            Expanded(
              child: Column(
                children: [
                  TopBar(
                    compact: compact,
                    onBack: _goBack,
                    canGoBack: _pageHistory.isNotEmpty,
                  ),
                  Expanded(
                    child: _buildPage(selected),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildPage(int index) {
    switch (index) {
      case 1:
        return const UsersPage();
      case 2:
        return const BehaviourPage();
      case 3:
        return const ActivityLogsPage();
      case 4:
        return const RiskAnalysisPage();
      case 5:
        return const DatasetsPage();
      case 6:
        return const ReportsPage();
      case 7:
        return const SettingsPage();
      default:
        return const DashboardPage();
    }
  }
}

class Sidebar extends StatelessWidget {
  final int selected;
  final ValueChanged<int> onSelect;
  const Sidebar({super.key, required this.selected, required this.onSelect});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(14, 18, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: teal,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.shield_outlined, color: Colors.white),
            ),
            const SizedBox(width: 9),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('SentinelGate AI',
                      style: TextStyle(fontWeight: FontWeight.w800, color: ink)),
                  Text('Zero-Trust Access Monitoring',
                      style: TextStyle(fontSize: 10, color: muted)),
                ],
              ),
            ),
          ]),
          const SizedBox(height: 28),
          ...List.generate(pages.length, (i) {
            final active = selected == i;
            return Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: InkWell(
                borderRadius: BorderRadius.circular(9),
                onTap: () => onSelect(i),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
                  decoration: BoxDecoration(
                    color: active ? teal : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                  ),
                  child: Row(children: [
                    Icon(pageIcons[i],
                        size: 19, color: active ? Colors.white : muted),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        pages[i],
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                          color: active ? Colors.white : ink,
                        ),
                      ),
                    ),
                  ]),
                ),
              ),
            );
          }),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: tealSoft,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.verified_user_outlined, color: teal, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Zero-Trust Security Gateway',
                          style: TextStyle(
                              fontSize: 11, fontWeight: FontWeight.w700, color: tealDark)),
                      SizedBox(height: 3),
                      Text('Monitor  •  Analyse  •  Respond',
                          style: TextStyle(fontSize: 9, color: muted)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TopBar extends StatelessWidget {
  final bool compact;
  final VoidCallback onBack;
  final bool canGoBack;
  const TopBar({
    super.key,
    required this.compact,
    required this.onBack,
    required this.canGoBack,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 62,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: line)),
      ),
      child: Row(children: [
        if (compact) ...[
          Builder(builder: (context) => IconButton(
            onPressed: () => Scaffold.of(context).openDrawer(),
            icon: const Icon(Icons.menu),
          )),
          const SizedBox(width: 4),
        ],
        if (!compact)
          Expanded(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 470),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search users, logs, datasets, reports...',
                  hintStyle: const TextStyle(fontSize: 12, color: muted),
                  prefixIcon: const Icon(Icons.search, size: 18, color: muted),
                  contentPadding: EdgeInsets.zero,
                  filled: true,
                  fillColor: canvas,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(color: line),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(9),
                    borderSide: const BorderSide(color: line),
                  ),
                ),
              ),
            ),
          ),
        if (!compact) const Spacer(),
        if (!compact) ...[
          const Icon(Icons.circle, size: 9, color: green),
          const SizedBox(width: 6),
          const Text('System Active',
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: green)),
          const SizedBox(width: 15),
          IconButton(
            onPressed: () {},
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_none, color: muted),
          ),
          const SizedBox(width: 7),
          const CircleAvatar(
            radius: 15,
            backgroundColor: tealSoft,
            child: Text('A', style: TextStyle(color: teal, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 7),
          const Text('Admin', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          const Icon(Icons.keyboard_arrow_down, size: 18, color: muted),
          const SizedBox(width: 8),
        ],
        OutlinedButton.icon(
          onPressed: canGoBack ? onBack : null,
          icon: const Icon(Icons.arrow_back, size: 15),
          label: const Text('Back'),
          style: OutlinedButton.styleFrom(
            foregroundColor: tealDark,
            visualDensity: VisualDensity.compact,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
        ),
      ]),
    );
  }
}

class PageBody extends StatelessWidget {
  final Widget child;
  const PageBody({super.key, required this.child});

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(22),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1500),
        child: child,
      ),
    ),
  );
}

class PageHeading extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;
  const PageHeading(this.title, this.subtitle, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 18),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title,
                style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800, color: ink)),
            const SizedBox(height: 4),
            Text(subtitle, style: const TextStyle(fontSize: 12, color: muted)),
          ]),
        ),
        if (trailing != null) trailing!,
      ],
    ),
  );
}

class Panel extends StatelessWidget {
  final String title;
  final Widget child;
  final Widget? trailing;
  const Panel(this.title, {super.key, required this.child, this.trailing});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(15),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: Text(title,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13, color: ink))),
          if (trailing != null) trailing!,
        ]),
        const SizedBox(height: 14),
        child,
      ]),
    ),
  );
}

class MetricCard extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  final Color background;
  final String? note;
  const MetricCard(this.label, this.value, this.icon, this.color, this.background,
      {super.key, this.note});

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(9)),
          child: Icon(icon, color: color, size: 20),
        ),
        const SizedBox(width: 11),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(label, style: const TextStyle(fontSize: 11, color: muted)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800, color: ink)),
          if (note != null) Text(note!, style: const TextStyle(fontSize: 9, color: muted)),
        ])),
      ]),
    ),
  );
}

class StatusPill extends StatelessWidget {
  final String label;
  final Color color;
  final Color background;
  final IconData icon;
  const StatusPill(this.label, this.color, this.background, this.icon, {super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
    decoration: BoxDecoration(color: background, borderRadius: BorderRadius.circular(20)),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 12, color: color),
      const SizedBox(width: 4),
      Text(label, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: color)),
    ]),
  );
}

class SimpleBars extends StatelessWidget {
  final List<double> values;
  const SimpleBars({super.key, required this.values});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 135,
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: values.map((v) => Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
            Expanded(
              child: Align(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  heightFactor: v,
                  widthFactor: .68,
                  child: Container(
                    decoration: BoxDecoration(
                      color: teal,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      )).toList(),
    ),
  );
}

class MiniLine extends StatelessWidget {
  final Color color;
  const MiniLine({super.key, this.color = teal});

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 42,
    child: CustomPaint(
      painter: LinePainter(color),
      child: const SizedBox.expand(),
    ),
  );
}

class LinePainter extends CustomPainter {
  final Color color;
  LinePainter(this.color);
  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(0, size.height * .72)
      ..lineTo(size.width * .15, size.height * .55)
      ..lineTo(size.width * .30, size.height * .62)
      ..lineTo(size.width * .46, size.height * .30)
      ..lineTo(size.width * .62, size.height * .42)
      ..lineTo(size.width * .78, size.height * .20)
      ..lineTo(size.width, size.height * .27);
    canvas.drawPath(path, p);
  }
  @override
  bool shouldRepaint(covariant LinePainter oldDelegate) => oldDelegate.color != color;
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) => PageBody(
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const PageHeading('Security Dashboard',
          'Real-time access, behaviour and risk overview'),
      const Wrap(spacing: 12, runSpacing: 12, children: [
        SizedBox(width: 230, child: MetricCard('Monitored Users', '245', Icons.people_alt_outlined, teal, tealSoft)),
        SizedBox(width: 230, child: MetricCard('High Risk', '18', Icons.lock_outline, red, redSoft)),
        SizedBox(width: 230, child: MetricCard('Medium Risk', '42', Icons.warning_amber_outlined, amber, amberSoft)),
        SizedBox(width: 230, child: MetricCard('Low Risk', '185', Icons.check_circle_outline, green, greenSoft)),
      ]),
      const SizedBox(height: 14),
      LayoutBuilder(builder: (context, c) {
        final wide = c.maxWidth > 900;
        return Wrap(spacing: 12, runSpacing: 12, children: [
          SizedBox(width: wide ? c.maxWidth * .48 : c.maxWidth,
              child: Panel('Risk Distribution', child: const Column(children: [
                SizedBox(height: 20),
                Center(child: Text('245 monitored users', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: ink))),
                SizedBox(height: 16),
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  LegendDot(color: red, label: 'High 18 (7.3%)'),
                  LegendDot(color: amber, label: 'Medium 42 (17.1%)'),
                  LegendDot(color: green, label: 'Low 185 (75.6%)'),
                ]),
                SizedBox(height: 12),
              ]))),
          SizedBox(width: wide ? c.maxWidth * .48 - 12 : c.maxWidth,
              child: Panel('Behaviour Monitoring (Last 24 Hours)', child: const Column(children: [
                SimpleBars(values: [.35,.48,.42,.62,.55,.75,.68,.88,.70,.82,.60,.76]),
                Text('12 AM       4 AM       8 AM       12 PM       4 PM       8 PM',
                    style: TextStyle(fontSize: 9, color: muted)),
              ]))),
          SizedBox(width: wide ? c.maxWidth * .48 : c.maxWidth,
              child: Panel('Seven-Day Risk Trend', child: const Column(children: [
                MiniLine(color: red), SizedBox(height: 8),
                Row(mainAxisAlignment: MainAxisAlignment.spaceAround, children: [
                  LegendDot(color: red, label: 'High'),
                  LegendDot(color: amber, label: 'Medium'),
                  LegendDot(color: green, label: 'Low'),
                ]),
              ]))),
          SizedBox(width: wide ? c.maxWidth * .48 - 12 : c.maxWidth,
              child: Panel('Top Risk Factors', child: const Column(children: [
                DataLine('Unusual login location', '36', Icons.location_on_outlined),
                DataLine('After-hours access', '28', Icons.schedule),
                DataLine('Abnormal data access', '24', Icons.folder_open_outlined),
                DataLine('Multiple failed logins', '18', Icons.password),
              ]))),
        ]);
      }),
      const SizedBox(height: 14),
      const Panel('Recent Security Alerts', child: Column(children: [
        DataLine('Multiple failed login attempts (EMP-1076)', '10:41 AM', Icons.warning_amber, valueColor: amber),
        DataLine('Unusual file access volume (EMP-1042)', '09:17 AM', Icons.warning_amber, valueColor: amber),
        DataLine('Access from new location (EMP-1009)', '08:52 AM', Icons.info_outline),
      ])),
    ]),
  );
}

class LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const LegendDot({super.key, required this.color, required this.label});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
    const SizedBox(width: 5),
    Text(label, style: const TextStyle(fontSize: 10, color: muted)),
  ]);
}

class DataLine extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color valueColor;
  const DataLine(this.label, this.value, this.icon,
      {super.key, this.valueColor = muted});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: Row(children: [
      Icon(icon, size: 16, color: teal),
      const SizedBox(width: 8),
      Expanded(child: Text(label, style: const TextStyle(fontSize: 11, color: ink))),
      Text(value, style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: valueColor)),
    ]),
  );
}

class UsersPage extends StatelessWidget {
  const UsersPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    PageHeading('Users Management', 'Manage employee accounts, access and risk status',
        trailing: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.add, size: 16), label: const Text('Add User'))),
    const FilterStrip(hints: ['Search by name, ID or department...', 'Department: All', 'Risk Level: All', 'Status: Active']),
    const SizedBox(height: 12),
    Panel('Monitored Users', child: DataTable(
      columnSpacing: 22,
      headingRowHeight: 42,
      dataRowMinHeight: 52,
      columns: [
        DataColumn(label: Text('Employee ID')),
        DataColumn(label: Text('Name')),
        DataColumn(label: Text('Job Title')),
        DataColumn(label: Text('Department')),
        DataColumn(label: Text('Risk Score')),
        DataColumn(label: Text('Risk Level')),
        DataColumn(label: Text('Login Attempts')),
        DataColumn(label: Text('Files Accessed')),
        DataColumn(label: Text('Risk Trend')),
        DataColumn(label: Text('Actions')),
      ],
      rows: [
        userRow('EMP-1001','Ali Raza','System Analyst','IT','12','Low',18,124),
        userRow('EMP-1042','Sana Khan','Finance Officer','Finance','86','High',47,1240),
        userRow('EMP-1009','Ahmed Malik','Network Engineer','IT','34','Medium',26,532),
        userRow('EMP-1098','Fatima Noor','Security Analyst','Security','78','High',41,1003),
        userRow('EMP-1115','Usman Tariq','Data Analyst','Analytics','22','Low',14,219),
      ],
    )),
    const SizedBox(height: 16),
    const PendingAccessRequests(),
  ]));

  static DataRow userRow(String id, String name, String job, String dept, String score, String risk, int logins, int files) {
    final isHigh = risk == 'High';
    final isMedium = risk == 'Medium';
    final color = isHigh ? red : (isMedium ? amber : green);
    return DataRow(cells: [
      DataCell(Text(id)), DataCell(Text(name)), DataCell(Text(job)), DataCell(Text(dept)),
      DataCell(Text(score, style: const TextStyle(fontWeight: FontWeight.bold))),
      DataCell(StatusPill(risk, color, isHigh ? redSoft : (isMedium ? amberSoft : greenSoft),
          isHigh ? Icons.warning_amber : (isMedium ? Icons.info_outline : Icons.check_circle_outline))),
      DataCell(Text('$logins')), DataCell(Text('$files')),
      const DataCell(SizedBox(width: 70, child: MiniLine())),
      DataCell(TextButton(onPressed: () {}, child: const Text('View Details'))),
    ]);
  }
}


class PendingAccessRequests extends StatefulWidget {
  const PendingAccessRequests({super.key});
  @override
  State<PendingAccessRequests> createState() => _PendingAccessRequestsState();
}

class _PendingAccessRequestsState extends State<PendingAccessRequests> {
  final Map<String, String> _decisions = {};
  final List<Map<String, String>> _requests = const [
    {'id':'REQ-2041','name':'Ayesha Malik','resource':'Finance / Payroll Records','reason':'Temporary access requested for monthly reconciliation'},
    {'id':'REQ-2042','name':'Hamza Shah','resource':'Security / Incident Archive','reason':'Read access requested for an assigned investigation'},
    {'id':'REQ-2043','name':'Mariam Noor','resource':'HR / Employee Directory','reason':'Access requested outside normal department scope'},
  ];

  @override
  Widget build(BuildContext context) => Panel('Pending Access Requests', child: Column(children: _requests.map((request) {
    final id = request['id']!;
    final decision = _decisions[id];
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: line))),
      child: LayoutBuilder(builder: (context, constraints) {
        final narrow = constraints.maxWidth < 560;
        final details = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('${request['name']}  •  $id', style: const TextStyle(fontWeight: FontWeight.w700, color: ink, fontSize: 12)),
          const SizedBox(height: 4), Text(request['resource']!, style: const TextStyle(fontSize: 11, color: tealDark)),
          const SizedBox(height: 3), Text(request['reason']!, style: const TextStyle(fontSize: 10, color: muted)),
        ]);
        final actions = decision == null ? Wrap(spacing: 6, children: [
          OutlinedButton.icon(onPressed: () => setState(() => _decisions[id] = 'Accepted'), icon: const Icon(Icons.check, size: 15), label: const Text('Accept'), style: OutlinedButton.styleFrom(foregroundColor: green)),
          OutlinedButton.icon(onPressed: () => setState(() => _decisions[id] = 'Rejected'), icon: const Icon(Icons.close, size: 15), label: const Text('Reject'), style: OutlinedButton.styleFrom(foregroundColor: red)),
        ]) : StatusPill(decision, decision == 'Accepted' ? green : red, decision == 'Accepted' ? greenSoft : redSoft, decision == 'Accepted' ? Icons.check_circle_outline : Icons.cancel_outlined);
        return narrow ? Column(crossAxisAlignment: CrossAxisAlignment.start, children: [details, const SizedBox(height: 10), actions]) : Row(children: [Expanded(child: details), actions]);
      }),
    );
  }).toList()));
}

class FilterStrip extends StatelessWidget {
  final List<String> hints;
  const FilterStrip({super.key, required this.hints});
  @override
  Widget build(BuildContext context) => Wrap(spacing: 8, runSpacing: 8, children: hints.map((h) =>
      SizedBox(width: h.startsWith('Search') ? 240 : 155, height: 38,
        child: TextField(decoration: InputDecoration(
          hintText: h, hintStyle: const TextStyle(fontSize: 10, color: muted),
          contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          filled: true, fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: line)),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: line)),
        )),
      )).toList());
}

class BehaviourPage extends StatelessWidget {
  const BehaviourPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const PageHeading('Behaviour Monitoring', 'Analyse user behaviour and detect anomalies'),
    const Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: 220, child: MetricCard('Anomalies Detected', '24', Icons.error_outline, red, redSoft)),
      SizedBox(width: 220, child: MetricCard('High-Risk Behaviours', '18', Icons.warning_amber, amber, amberSoft)),
      SizedBox(width: 220, child: MetricCard('Under Investigation', '12', Icons.manage_search, teal, tealSoft)),
    ]),
    const SizedBox(height: 14),
    LayoutBuilder(builder: (context, c) => Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 : c.maxWidth,
          child: const Panel('User Activity (Last 7 Days)', child: Column(children: [
            SimpleBars(values: [.5,.7,.6,.8,.72,.62,.9]),
            Text('Nov 28     Nov 29     Nov 30     Dec 1      Dec 2      Dec 3      Dec 4',
                style: TextStyle(fontSize: 9, color: muted)),
            SizedBox(height: 10),
            LegendDot(color: green, label: 'Normal'),
            LegendDot(color: amber, label: 'Suspicious'),
            LegendDot(color: red, label: 'Anomalous'),
          ]))),
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 - 12 : c.maxWidth,
          child: const Panel('Anomaly Types (Last 7 Days)', child: Column(children: [
            DataLine('Unusual login time', '9', Icons.schedule),
            DataLine('Unusual data access', '6', Icons.folder_open),
            DataLine('Privilege misuse', '4', Icons.admin_panel_settings),
            DataLine('Access from new device', '3', Icons.devices),
            DataLine('Large data transfer', '2', Icons.upload_file),
          ]))),
    ])),
    const SizedBox(height: 14),
    const Panel('User Behaviour Overview', child: Column(children: [
      DataLine('EMP-1098  •  Fatima Noor  •  Security', 'High Risk', Icons.person_outline, valueColor: red),
      DataLine('EMP-1042  •  Sana Khan  •  Finance', 'Under Review', Icons.person_outline, valueColor: amber),
      DataLine('EMP-1115  •  Usman Tariq  •  Analytics', 'Normal', Icons.person_outline, valueColor: green),
    ])),
  ]));
}

class ActivityLogsPage extends StatelessWidget {
  const ActivityLogsPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    PageHeading('Activity Logs', 'View and analyse system and user activity records',
        trailing: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.download, size: 16), label: const Text('Export Logs'))),
    const FilterStrip(hints: ['Date Range: Last 7 Days', 'Activity Type: All Types', 'Result: All Results', 'Search activity logs...']),
    const SizedBox(height: 12),
    Panel('Activity Records', child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: DataTable(
      columnSpacing: 20,
      columns: [
        DataColumn(label: Text('Timestamp')), DataColumn(label: Text('User')),
        DataColumn(label: Text('Activity Type')), DataColumn(label: Text('Description')),
        DataColumn(label: Text('Resource / Target')), DataColumn(label: Text('IP Address')),
        DataColumn(label: Text('Result')),
      ],
      rows: [
        activityRow('04 Dec 2026, 11:10 AM','EMP-1098','File Access','Accessed sensitive file','/Finance/Payroll.xlsx','10.20.5.16','Allowed'),
        activityRow('04 Dec 2026, 10:57 AM','EMP-1042','Login','Successful login','Web Portal','10.20.4.76','Allowed'),
        activityRow('04 Dec 2026, 10:41 AM','EMP-1176','Login','Multiple failed attempts (5)','Web Portal','10.20.4.76','Blocked'),
        activityRow('04 Dec 2026, 09:37 AM','EMP-1098','Data Transfer','Uploaded large file (2.4 GB)','/Shared/Reports','10.20.5.16','Allowed'),
        activityRow('04 Dec 2026, 09:17 AM','EMP-1042','File Access','Accessed confidential data','/HR/Employees.db','10.20.4.91','Alert'),
      ],
    ))),
    const SizedBox(height: 12),
    const Panel('Selected User Activity Summary', child: Column(children: [
      DataLine('Total activities (7 days)', '68', Icons.receipt_long),
      DataLine('Successful', '60', Icons.check_circle_outline, valueColor: green),
      DataLine('Blocked', '8', Icons.block, valueColor: red),
      DataLine('Insight: Higher than normal file access and data transfer activity detected.', 'Review', Icons.info_outline, valueColor: amber),
    ])),
  ]));

  static DataRow activityRow(String time, String user, String type, String desc, String resource, String ip, String result) {
    final isBlocked = result == 'Blocked';
    final isAlert = result == 'Alert';
    final color = isBlocked ? red : (isAlert ? amber : green);
    return DataRow(cells: [
      DataCell(Text(time)), DataCell(Text(user)), DataCell(Text(type)), DataCell(Text(desc)),
      DataCell(Text(resource)), DataCell(Text(ip)),
      DataCell(StatusPill(result, color, isBlocked ? redSoft : (isAlert ? amberSoft : greenSoft),
          isBlocked ? Icons.block : (isAlert ? Icons.warning_amber : Icons.check_circle))),
    ]);
  }
}

class RiskAnalysisPage extends StatelessWidget {
  const RiskAnalysisPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const PageHeading('Risk Analysis', 'Assess user risk, contributing factors and explainable findings'),
    const Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: 220, child: MetricCard('High Risk Users', '18', Icons.warning_amber, red, redSoft)),
      SizedBox(width: 220, child: MetricCard('Medium Risk Users', '42', Icons.info_outline, amber, amberSoft)),
      SizedBox(width: 220, child: MetricCard('Low Risk Users', '185', Icons.check_circle_outline, green, greenSoft)),
    ]),
    const SizedBox(height: 14),
    LayoutBuilder(builder: (context, c) => Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 : c.maxWidth,
          child: const Panel('Seven-Day Risk Trend', child: MiniLine(color: red))),
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 - 12 : c.maxWidth,
          child: const Panel('Leading Behavioural Factors', child: Column(children: [
            DataLine('Unusual login location', '36', Icons.location_on_outlined),
            DataLine('After-hours access', '28', Icons.schedule),
            DataLine('High data transfer volume', '24', Icons.upload),
            DataLine('Multiple failed logins', '18', Icons.password),
          ]))),
    ])),
    const SizedBox(height: 14),
    const Panel('High-Risk Users', child: Column(children: [
      DataLine('EMP-1098  •  Fatima Noor  •  Risk score 86', 'High', Icons.person, valueColor: red),
      DataLine('EMP-1042  •  Sana Khan  •  Risk score 78', 'High', Icons.person, valueColor: red),
      DataLine('EMP-1176  •  Bilal Ahmed  •  Risk score 73', 'High', Icons.person, valueColor: red),
    ])),
    const SizedBox(height: 12),
    const Panel('Selected Employee Assessment', child: Column(children: [
      DataLine('Risk score', '86 / 100', Icons.shield, valueColor: red),
      DataLine('Contributing factor: unusual location and large data access', 'High', Icons.warning_amber, valueColor: amber),
      DataLine('Behaviour summary: repeated access to sensitive resources', 'Review', Icons.insights),
      MiniLine(color: red),
    ])),
  ]));
}

class DatasetsPage extends StatelessWidget {
  const DatasetsPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    PageHeading('Dataset Management', 'Manage, prepare and track datasets for user behaviour and risk analysis',
        trailing: FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.upload_file, size: 16), label: const Text('Upload Dataset'))),
    Panel('Available Datasets', child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: DataTable(
      columns: [
        DataColumn(label: Text('Dataset Name')), DataColumn(label: Text('Source')),
        DataColumn(label: Text('Security Domain')), DataColumn(label: Text('Original Records')),
        DataColumn(label: Text('Sampled Records')), DataColumn(label: Text('Status')),
      ],
      rows: [
        datasetRow('CIC-IDS2017','Public','Network Behaviour','2,830,743','200,000','Processed'),
        datasetRow('CSE-CIC-IDS2018','Public','Network Behaviour','16,233,002','500,000','Processed'),
        datasetRow('UserBehaviour-v1','Internal','User Activity','1,200,000','100,000','Ready'),
        datasetRow('AccessLogs-v1','Internal','Access Logs','850,214','85,000','Processed'),
      ],
    ))),
    const SizedBox(height: 12),
    LayoutBuilder(builder: (context, c) => Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 : c.maxWidth,
          child: const Panel('Dataset Usage', child: Column(children: [
            DataLine('Behaviour Monitoring', 'In use', Icons.check_circle_outline, valueColor: green),
            DataLine('Risk Analysis', 'In use', Icons.check_circle_outline, valueColor: green),
            DataLine('Anomaly Detection', 'In use', Icons.check_circle_outline, valueColor: green),
          ]))),
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .48 - 12 : c.maxWidth,
          child: const Panel('Selected Dataset Statistics', child: Column(children: [
            DataLine('Records', '100,000', Icons.table_rows),
            DataLine('Features', '18', Icons.view_column),
            DataLine('Label classes', '3', Icons.sell_outlined),
            DataLine('Normal / Suspicious / Anomalous', '70 / 20 / 10%', Icons.pie_chart_outline),
          ]))),
    ])),
  ]));

  static DataRow datasetRow(String name, String source, String domain, String original, String sampled, String status) =>
      DataRow(cells: [
        DataCell(Text(name)), DataCell(Text(source)), DataCell(Text(domain)),
        DataCell(Text(original)), DataCell(Text(sampled)),
        DataCell(StatusPill(status, green, greenSoft, Icons.check_circle_outline)),
      ]);
}

class ReportsPage extends StatelessWidget {
  const ReportsPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const PageHeading('Reports', 'Generate, view and download security and risk reports'),
    LayoutBuilder(builder: (context, c) => Wrap(spacing: 12, runSpacing: 12, children: [
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .34 : c.maxWidth,
        child: Panel('Generate Report', child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('Report Type', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          DropdownButtonFormField<String>(
            initialValue: 'Executive Summary',
            items: ['Executive Summary','High-Risk Users','Behavioural Analysis','Activity Logs','Dataset Summary']
                .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (_) {},
            decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
          ),
          const SizedBox(height: 12),
          const Text('Date Range', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          DropdownButtonFormField<String>(
            initialValue: 'Last 7 Days',
            items: ['Last 24 Hours','Last 7 Days','Last 30 Days','Custom Range']
                .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (_) {},
            decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
          ),
          const SizedBox(height: 12),
          const Text('User Scope', style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
          const SizedBox(height: 5),
          DropdownButtonFormField<String>(
            initialValue: 'All Users',
            items: ['All Users','High Risk Users','Selected User']
                .map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
            onChanged: (_) {},
            decoration: const InputDecoration(border: OutlineInputBorder(), isDense: true),
          ),
          const SizedBox(height: 12),
          FilledButton.icon(onPressed: () {}, icon: const Icon(Icons.description_outlined), label: const Text('Generate Report')),
        ])),
      ),
      SizedBox(width: c.maxWidth > 900 ? c.maxWidth * .63 - 12 : c.maxWidth,
          child: const Panel('Seven-Day Behaviour & Risk Summary', child: Column(children: [
            Wrap(spacing: 10, runSpacing: 10, children: [
              MetricCard('Monitored Users','245',Icons.people,teal,tealSoft),
              MetricCard('High Risk','18',Icons.warning_amber,red,redSoft),
              MetricCard('Medium Risk','42',Icons.info_outline,amber,amberSoft),
              MetricCard('Low Risk','185',Icons.check_circle,green,greenSoft),
            ]),
            SizedBox(height: 14),
            MiniLine(color: teal),
          ]))),
    ])),
    const SizedBox(height: 12),
    const Panel('Recent Reports', child: Column(children: [
      DataLine('Executive_Summary_Dec04.pdf', '04 Dec 2026', Icons.picture_as_pdf),
      DataLine('High_Risk_Users_Dec03.csv', '03 Dec 2026', Icons.table_chart),
      DataLine('Behaviour_Analysis_Nov30.pdf', '30 Nov 2026', Icons.picture_as_pdf),
    ])),
    const SizedBox(height: 12),
    const Panel('Executive Summary – Key Findings', child: Column(children: [
      DataLine('10 users identified as high risk', 'Review', Icons.warning_amber, valueColor: amber),
      DataLine('Increase in after-hours access observed', 'Noted', Icons.schedule),
      DataLine('3 potential insider misuse cases under investigation', 'Open', Icons.search, valueColor: amber),
      DataLine('Overall risk level: Moderate', 'Summary', Icons.shield_outlined),
    ])),
  ]));
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) => PageBody(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const PageHeading('Settings', 'Configure system, security policies, alerts and integrations'),
    const Wrap(spacing: 8, runSpacing: 8, children: [
      SettingsTile('General','System configuration and platform preferences',Icons.settings_outlined),
      SettingsTile('Users & Roles','Manage users, roles and permissions',Icons.people_outline),
      SettingsTile('Alerts & Notifications','Configure alert channels and thresholds',Icons.notifications_none),
      SettingsTile('Risk & Policies','Configure risk scoring and access control rules',Icons.policy_outlined),
      SettingsTile('Data & Datasets','Manage dataset storage and processing',Icons.dataset_outlined),
      SettingsTile('Integrations','Connect external services and tools',Icons.extension_outlined),
      SettingsTile('Audit & Logs','Set log retention and audit policies',Icons.receipt_long_outlined),
      SettingsTile('System Maintenance','Backup, updates and maintenance',Icons.build_outlined),
    ]),
    const SizedBox(height: 14),
    const Panel('Security Configuration', child: Column(children: [
      SettingSwitch('Multi-Factor Authentication (MFA)','Require additional verification for administrator accounts',true),
      SettingSwitch('Password Policy','Enforce password complexity and expiry',true),
      SettingSwitch('Session Timeout','Automatically log out inactive sessions',true),
      SettingSwitch('IP Whitelisting','Restrict administrator access to approved IP addresses',false),
      SettingSwitch('Security Notifications','Send alerts for high-risk events',true),
    ])),
  ]));
}

class SettingsTile extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  const SettingsTile(this.title, this.description, this.icon, {super.key});
  @override
  Widget build(BuildContext context) => SizedBox(
    width: 270,
    child: Card(child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(9), decoration: BoxDecoration(color: tealSoft, borderRadius: BorderRadius.circular(8)),
            child: Icon(icon, color: teal, size: 19)),
        const SizedBox(width: 10),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink)),
          const SizedBox(height: 4),
          Text(description, style: const TextStyle(fontSize: 10, color: muted)),
          const SizedBox(height: 7),
          const Text('Configure  →', style: TextStyle(fontSize: 10, color: teal, fontWeight: FontWeight.w700)),
        ])),
      ]),
    )),
  );
}

class SettingSwitch extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool initial;
  const SettingSwitch(this.title, this.subtitle, this.initial, {super.key});
  @override
  State<SettingSwitch> createState() => _SettingSwitchState();
}

class _SettingSwitchState extends State<SettingSwitch> {
  late bool value = widget.initial;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 5),
    child: Row(children: [
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(widget.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: ink)),
        const SizedBox(height: 3),
        Text(widget.subtitle, style: const TextStyle(fontSize: 10, color: muted)),
      ])),
      Switch(value: value, activeThumbColor: teal, onChanged: (v) => setState(() => value = v)),
    ]),
  );
}
