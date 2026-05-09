import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../main.dart';
import '../services/auth_api_service.dart';
import '../widgets/tech_background.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _otpController = TextEditingController();

  bool _usePhoneLogin = false;
  bool _isRegisterMode = true;
  bool _obscurePassword = true;
  bool _isEmailLoading = false;
  bool _isPhoneLoading = false;
  bool _isOtpVerifying = false;
  bool _isApiLoading = false;
  String? _verificationId;
  int? _resendToken;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _handleEmailAuth() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Enter a valid email address.');
      return;
    }

    if (password.length < 6) {
      _showMessage('Password must be at least 6 characters.');
      return;
    }

    setState(() {
      _isEmailLoading = true;
    });

    try {
      if (_isRegisterMode) {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
        _showMessage('Account created successfully.');
      } else {
        await FirebaseAuth.instance.signInWithEmailAndPassword(
          email: email,
          password: password,
        );
        _showMessage('Login successful.');
      }

      if (!mounted) return;
      _openHome();
    } on FirebaseAuthException catch (error) {
      _showMessage(_friendlyAuthMessage(error));
    } finally {
      if (mounted) {
        setState(() {
          _isEmailLoading = false;
        });
      }
    }
  }

  Future<void> _handleApiLogin() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || !email.contains('@')) {
      _showMessage('Enter a valid email address.');
      return;
    }

    if (password.isEmpty) {
      _showMessage('Enter your password.');
      return;
    }

    setState(() {
      _isApiLoading = true;
    });

    try {
      print('📡 Calling API with email: $email');
      final authService = AuthApiService();
      final apiResponse = await authService.login(
        email: email,
        password: password,
      );

      print('✅ API Success!');
      print('📊 Response Status: ${apiResponse.status}');
      print('🔐 Token: ${apiResponse.token}');
      print('⏱️ Expires In: ${apiResponse.expiresIn} seconds');
      print('👤 User: ${apiResponse.user.name} (${apiResponse.user.email})');

      _showMessage(
        'Login successful!\nUser: ${apiResponse.user.name}\nToken received ✓',
      );

      if (!mounted) return;
      _openHome();
    } catch (error) {
      print('❌ API Error: $error');
      _showMessage(error.toString().replaceFirst('Exception: ', ''));
    } finally {
      if (mounted) {
        setState(() {
          _isApiLoading = false;
        });
      }
    }
  }

  Future<void> _sendOtp() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final phoneNumber = _phoneController.text.trim();

    if (phoneNumber.isEmpty || !phoneNumber.startsWith('+')) {
      _showMessage(
        'Enter phone number with country code. Example: +919876543210',
      );
      return;
    }

    setState(() {
      _isPhoneLoading = true;
    });

    await FirebaseAuth.instance.verifyPhoneNumber(
      phoneNumber: phoneNumber,
      timeout: const Duration(seconds: 60),
      forceResendingToken: _resendToken,
      verificationCompleted: (PhoneAuthCredential credential) async {
        try {
          await FirebaseAuth.instance.signInWithCredential(credential);
          if (!mounted) return;
          _showMessage('Phone login successful.');
          _openHome();
        } on FirebaseAuthException catch (error) {
          _showMessage(_friendlyAuthMessage(error));
        } finally {
          if (mounted) {
            setState(() {
              _isPhoneLoading = false;
              _isOtpVerifying = false;
            });
          }
        }
      },
      verificationFailed: (FirebaseAuthException error) {
        if (!mounted) return;
        setState(() {
          _isPhoneLoading = false;
          _isOtpVerifying = false;
        });
        _showMessage(_friendlyAuthMessage(error));
      },
      codeSent: (String verificationId, int? resendToken) {
        if (!mounted) return;
        setState(() {
          _verificationId = verificationId;
          _resendToken = resendToken;
          _isPhoneLoading = false;
        });
        _showMessage('OTP sent successfully.');
      },
      codeAutoRetrievalTimeout: (String verificationId) {
        if (!mounted) return;
        setState(() {
          _verificationId = verificationId;
          _isPhoneLoading = false;
        });
      },
    );
  }

  Future<void> _verifyOtp() async {
    FocusManager.instance.primaryFocus?.unfocus();
    final code = _otpController.text.trim();

    if (_verificationId == null) {
      _showMessage('Send OTP first.');
      return;
    }

    if (code.length < 6) {
      _showMessage('Enter the 6 digit OTP.');
      return;
    }

    setState(() {
      _isOtpVerifying = true;
    });

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: _verificationId!,
        smsCode: code,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      if (!mounted) return;
      _showMessage('Phone login successful.');
      _openHome();
    } on FirebaseAuthException catch (error) {
      _showMessage(_friendlyAuthMessage(error));
    } finally {
      if (mounted) {
        setState(() {
          _isOtpVerifying = false;
        });
      }
    }
  }

  String _friendlyAuthMessage(FirebaseAuthException error) {
    switch (error.code) {
      case 'invalid-email':
        return 'Invalid email address.';
      case 'email-already-in-use':
        return 'This email is already registered.';
      case 'user-not-found':
        return 'No account found for this email.';
      case 'wrong-password':
      case 'invalid-credential':
        return 'Email or password is incorrect.';
      case 'weak-password':
        return 'Password is too weak.';
      case 'network-request-failed':
        return 'Internet connection failed. Please try again.';
      case 'invalid-verification-code':
        return 'OTP is invalid. Please try again.';
      case 'session-expired':
        return 'OTP expired. Please request a new one.';
      case 'too-many-requests':
        return 'Too many attempts. Please wait and try again.';
      default:
        return error.message ?? 'Authentication failed. Please try again.';
    }
  }

  void _openHome() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const HomeScreen()),
      (route) => false,
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = MyApp.of(context).isDarkMode;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: TechBackground(
        child: SafeArea(
          child: Stack(
            children: [
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, right: 10),
                  child: IconButton.filledTonal(
                    onPressed: MyApp.of(context).toggleThemeMode,
                    style: IconButton.styleFrom(
                      backgroundColor: const Color(
                        0xFF0B213C,
                      ).withValues(alpha: isDarkMode ? 0.68 : 0.14),
                      foregroundColor: isDarkMode
                          ? const Color(0xFF84E6FF)
                          : const Color(0xFF164363),
                    ),
                    icon: Icon(
                      isDarkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                    ),
                    tooltip: isDarkMode ? 'Light mode' :'Dark mode',
                  ),
                ),
              ),
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 460),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(22),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF0D2748), Color(0xFF173F69)],
                            ),
                            border: Border.all(color: const Color(0xFF40D4FF)),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x4D00C3FF),
                                blurRadius: 20,
                                offset: Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    width: 54,
                                    height: 54,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(16),
                                      color: const Color(0xFF06192F),
                                      border: Border.all(
                                        color: const Color(0xFF59E4FF),
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.lock_person_rounded,
                                      color: Color(0xFF77EDFF),
                                    ),
                                  ),
                                  const SizedBox(width: 14),
                                  const Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Login Required',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 22,
                                            fontWeight: FontWeight.w800,
                                            fontFamily: 'monospace',
                                          ),
                                        ),
                                        SizedBox(height: 4),
                                        Text(
                                          'Login with email/password or phone OTP to continue.',
                                          style: TextStyle(
                                            color: Color(0xFFD2ECFF),
                                            height: 1.3,
                                            fontFamily: 'monospace',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 18),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  ChoiceChip(
                                    label: const Text(
                                      'Email Login',
                                      style: TextStyle(fontFamily: 'monospace'),
                                    ),
                                    selected: !_usePhoneLogin,
                                    onSelected: (_) {
                                      setState(() {
                                        _usePhoneLogin = false;
                                      });
                                    },
                                    selectedColor: const Color(0xFF76EBFF),
                                    backgroundColor: const Color(0xFF10254A),
                                    labelStyle: TextStyle(
                                      color: !_usePhoneLogin
                                          ? const Color(0xFF022A42)
                                          : const Color(0xFFB9E7FF),
                                      fontWeight: FontWeight.w700,
                                    ),
                                    side: const BorderSide(
                                      color: Color(0xFF3B7CB0),
                                    ),
                                    showCheckmark: false,
                                  ),
                                  ChoiceChip(
                                    label: const Text(
                                      'Phone OTP',
                                      style: TextStyle(fontFamily: 'monospace'),
                                    ),
                                    selected: _usePhoneLogin,
                                    onSelected: (_) {
                                      setState(() {
                                        _usePhoneLogin = true;
                                      });
                                    },
                                    selectedColor: const Color(0xFF76EBFF),
                                    backgroundColor: const Color(0xFF10254A),
                                    labelStyle: TextStyle(
                                      color: _usePhoneLogin
                                          ? const Color(0xFF022A42)
                                          : const Color(0xFFB9E7FF),
                                      fontWeight: FontWeight.w700,
                                    ),
                                    side: const BorderSide(
                                      color: Color(0xFF3B7CB0),
                                    ),
                                    showCheckmark: false,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 220),
                          child: _usePhoneLogin
                              ? _buildPhoneCard(context)
                              : _buildEmailCard(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmailCard(BuildContext context) {
    return Container(
      key: const ValueKey('email_login_card'),
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF0B213C).withValues(alpha: 0.92),
        border: Border.all(color: const Color(0xFF2F6B9A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _isRegisterMode ? 'Sign Up' : 'Sign in with email',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _emailController,
            keyboardType: TextInputType.emailAddress,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'monospace',
            ),
            decoration: _inputDecoration(
              label: 'Email',
              icon: Icons.email_outlined,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passwordController,
            obscureText: _obscurePassword,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'monospace',
            ),
            decoration: _inputDecoration(
              label: 'Password',
              icon: Icons.lock_outline_rounded,
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _obscurePassword = !_obscurePassword;
                  });
                },
                icon: Icon(
                  _obscurePassword
                      ? Icons.visibility_off_rounded
                      : Icons.visibility_rounded,
                  color: const Color(0xFF84E6FF),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isEmailLoading ? null : _handleEmailAuth,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF76EBFF),
                foregroundColor: const Color(0xFF032F44),
                disabledBackgroundColor: const Color(0xFF385572),
                disabledForegroundColor: const Color(0xFFB0C8DD),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: _isEmailLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Icon(
                      _isRegisterMode
                          ? Icons.person_add_alt_1_rounded
                          : Icons.login_rounded,
                    ),
              label: Text(
                _isRegisterMode ? 'Sign Up' : 'Login',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isApiLoading || _isRegisterMode ? null : _handleApiLogin,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF40D4FF),
                foregroundColor: const Color(0xFF032F44),
                disabledBackgroundColor: const Color(0xFF385572),
                disabledForegroundColor: const Color(0xFFB0C8DD),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: _isApiLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.cloud_done_rounded),
              label: const Text(
                'API Login',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Align(
            child: TextButton(
              onPressed: _isEmailLoading
                  ? null
                  : () {
                      setState(() {
                        _isRegisterMode = !_isRegisterMode;
                      });
                    },
              child: Text(
                _isRegisterMode
                    ? 'Already have an account? Login'
                    : 'No account? Sign Up',
                style: const TextStyle(fontFamily: 'monospace'),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhoneCard(BuildContext context) {
    return Container(
      key: const ValueKey('phone_login_card'),
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: const Color(0xFF0B213C).withValues(alpha: 0.92),
        border: Border.all(color: const Color(0xFF2F6B9A)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Login with phone OTP',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 18,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Enter full phone number with country code.',
            style: TextStyle(
              color: Color(0xFFCBE8FF),
              height: 1.3,
              fontFamily: 'monospace',
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontFamily: 'monospace',
            ),
            decoration: _inputDecoration(
              label: 'Phone Number',
              hint: '+919876543210',
              icon: Icons.phone_android_rounded,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _isPhoneLoading ? null : _sendOtp,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF76EBFF),
                foregroundColor: const Color(0xFF032F44),
                disabledBackgroundColor: const Color(0xFF385572),
                disabledForegroundColor: const Color(0xFFB0C8DD),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              icon: _isPhoneLoading
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.sms_rounded),
              label: const Text(
                'Send OTP',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'monospace',
                ),
              ),
            ),
          ),
          if (_verificationId != null) ...[
            const SizedBox(height: 16),
            TextField(
              controller: _otpController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
                fontFamily: 'monospace',
              ),
              decoration: _inputDecoration(
                label: 'Enter OTP',
                icon: Icons.password_rounded,
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _isOtpVerifying ? null : _verifyOtp,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF76EBFF),
                  foregroundColor: const Color(0xFF032F44),
                  disabledBackgroundColor: const Color(0xFF385572),
                  disabledForegroundColor: const Color(0xFFB0C8DD),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: _isOtpVerifying
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.verified_user_rounded),
                label: const Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    fontFamily: 'monospace',
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required IconData icon,
    String? hint,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      labelStyle: const TextStyle(
        color: Color(0xFF92BEE3),
        fontFamily: 'monospace',
      ),
      hintStyle: const TextStyle(
        color: Color(0xFF5E88AA),
        fontFamily: 'monospace',
      ),
      prefixIcon: Icon(icon, color: const Color(0xFF84E6FF)),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: const Color(0xFF10254A).withValues(alpha: 0.8),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF76EBFF)),
      ),
    );
  }
}
