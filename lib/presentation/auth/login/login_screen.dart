import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:venting_portal/di/di_container.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_bloc.dart';
import 'package:venting_portal/presentation/auth/login/bloc/login_event.dart';
import 'package:venting_portal/presentation/auth/login/widgets/login_brand_panel.dart';
import 'package:venting_portal/presentation/auth/login/widgets/login_form_card.dart';
import 'package:venting_portal/theme/app_colors.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  static const _wideLayoutBreakpoint = 900.0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => diContainer<LoginBloc>()..add(const LoginEvent.started()),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width >= LoginScreen._wideLayoutBreakpoint;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: isWide ? const _WideLoginLayout() : const _CompactLoginLayout(),
    );
  }
}

class _WideLoginLayout extends StatelessWidget {
  const _WideLoginLayout();

  @override
  Widget build(BuildContext context) {
    return const Row(
      children: [
        Expanded(flex: 5, child: LoginBrandPanel()),
        Expanded(flex: 4, child: LoginFormCard()),
      ],
    );
  }
}

class _CompactLoginLayout extends StatelessWidget {
  const _CompactLoginLayout();

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        LoginGradientHeader(),
        Expanded(child: LoginFormCard()),
      ],
    );
  }
}
