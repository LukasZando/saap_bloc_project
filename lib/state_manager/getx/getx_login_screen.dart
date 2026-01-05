import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/screens/login_form.dart';
import 'package:sap_bloc_compare/screens/overview_screen.dart';
import 'package:sap_bloc_compare/screens/start_screen.dart';
import 'package:sap_bloc_compare/state_manager/getx/auth_getx.dart';

class GetXLoginScreen extends StatelessWidget {
  const GetXLoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(title: const Text('GetX Login')),
      body: Obx(() {
        if (controller.state.status == AuthStatus.success) {
          Future.microtask(
            () => Get.off(
              () => OverviewScreen(
                email: controller.state.user?.email,
                onLogout: () {
                  controller.logout();
                  Get.off(() => const StartScreen());
                },
              ),
            ),
          );
        }

        return LoginForm(
          loading: controller.state.status == AuthStatus.loading,
          isEmailValid: true,
          isPasswordValid: true,
          error: controller.state.error,
          onEmailChanged: controller.setEmail,
          onPasswordChanged: controller.setPassword,
          onSubmit: controller.login,
        );
      }),
    );
  }
}
