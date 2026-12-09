import 'package:flutter/material.dart';

import '../../controllers/navigation_controller.dart';
import '../../shared/theme/app_colors.dart';
import '../../shared/theme/app_theme.dart';
import '../../shared/widgets/custom_button.dart';
import '../../shared/widgets/custom_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _identifierController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ocpCodeController = TextEditingController();
  bool _showActivationPanel = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _identifierController.dispose();
    _passwordController.dispose();
    _ocpCodeController.dispose();
    super.dispose();
  }

  void _handleSignIn() {
    Navigator.pushReplacementNamed(context, NavigationController.mainShell);
  }

  void _handleVerifyCode() {
    Navigator.pushReplacementNamed(context, NavigationController.mainShell);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                color: AppColors.surface,
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        return SingleChildScrollView(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              minHeight: constraints.maxHeight > 32
                                  ? constraints.maxHeight - 32
                                  : 0,
                            ),
                            child: Center(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Column(
                                    children: [
                                      const Icon(
                                        Icons.balance_rounded,
                                        size: 64,
                                        color: AppColors.primary,
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        'PiskalFlow',
                                        style: textTheme.headlineLarge,
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        'Parañaque City',
                                        style: textTheme.bodyMedium,
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 24),
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: AppColors.outline,
                                      ),
                                    ),
                                    child: Column(
                                      children: [
                                        CustomTextField(
                                          label: 'Registered Email or Mobile Number',
                                          hintText: 'juan.delacruz@email.com or 0917-555-0148',
                                          controller: _identifierController,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                        ),
                                        const SizedBox(height: 16),
                                        CustomTextField(
                                          label: 'Password',
                                          hintText: 'Enter your password',
                                          controller: _passwordController,
                                          obscureText: _obscurePassword,
                                          suffixIcon: IconButton(
                                            icon: Icon(
                                              _obscurePassword
                                                  ? Icons
                                                        .visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              size: 18,
                                              color: AppColors.onSurfaceMuted,
                                            ),
                                            onPressed: () {
                                              setState(() {
                                                _obscurePassword =
                                                    !_obscurePassword;
                                              });
                                            },
                                          ),
                                        ),
                                        const SizedBox(height: 16),
                                        CustomButton(
                                          label: 'Sign In to Portal',
                                          onPressed: _handleSignIn,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  Container(
                                    padding: const EdgeInsets.all(20),
                                    decoration: BoxDecoration(
                                      color: AppColors.surface,
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: AppColors.outline,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'First-Time Complainant or Respondent?',
                                          style: textTheme.titleMedium,
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          'If you were issued an OCP Reference Code at the Parañaque City Hall of Justice, activate your portal access below.',
                                          style: textTheme.bodySmall,
                                        ),
                                        const SizedBox(height: 12),
                                        CustomButton(
                                          label: 'Activate Account',
                                          icon: Icons.key_rounded,
                                          isOutlined: true,
                                          onPressed: () {
                                            Navigator.pushNamed(
                                              context,
                                              NavigationController
                                                  .verifyAccount,
                                            );
                                          },
                                        ),
                                        if (_showActivationPanel) ...[
                                          const SizedBox(height: 12),
                                          const Divider(
                                            color: AppColors.outline,
                                            height: 1,
                                          ),
                                          const SizedBox(height: 12),
                                          CustomTextField(
                                            label: 'OCP Reference Code',
                                            hintText: 'e.g. OCP-PQ-88412',
                                            controller: _ocpCodeController,
                                            inputTextStyle: AppTheme.monoMedium,
                                          ),
                                          const SizedBox(height: 12),
                                          CustomButton(
                                            label: 'Verify Reference Code',
                                            onPressed: _handleVerifyCode,
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
            ColoredBox(
              color: AppColors.surface,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                child: Text(
                  'Verified Portal • Office of the City Prosecutor, Parañaque',
                  textAlign: TextAlign.center,
                  style: textTheme.bodySmall,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
