import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart' hide Provider;
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:provider/provider.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/screens/demo_tile.dart';
import 'package:sap_bloc_compare/state_manager/bloc/auth_bloc.dart';
import 'package:sap_bloc_compare/state_manager/bloc/bloc_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/cubit/auth_cubit.dart';
import 'package:sap_bloc_compare/state_manager/cubit/cubit_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/getx/auth_getx.dart';
import 'package:sap_bloc_compare/state_manager/getx/getx_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/mobx/auth_mobx.dart';
import 'package:sap_bloc_compare/state_manager/mobx/mobx_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/provider/auth_provider.dart';
import 'package:sap_bloc_compare/state_manager/provider/provider_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/redux/auth_redux.dart';
import 'package:sap_bloc_compare/state_manager/redux/redux_login_screen.dart';
import 'package:sap_bloc_compare/state_manager/riverpod/auth_riverpod.dart';
import 'package:sap_bloc_compare/state_manager/riverpod/riverpod_login_screen.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('State Management Demo')),
      body: ListView(
        children: [
          DemoTile(
            title: 'BLoC',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => AuthBloc(AuthRepository()),
                  child: const BlocLoginScreen(),
                ),
              ),
            ),
          ),
          DemoTile(
            title: 'Cubit',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => BlocProvider(
                  create: (_) => AuthCubit(AuthRepository()),
                  child: const CubitLoginScreen(),
                ),
              ),
            ),
          ),
          DemoTile(
            title: 'Provider',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ChangeNotifierProvider(
                  create: (_) => AuthProvider(AuthRepository()),
                  child: const ProviderLoginScreen(),
                ),
              ),
            ),
          ),
          DemoTile(
            title: 'Redux',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StoreProvider(
                  store: createReduxStore(AuthRepository()),
                  child: const ReduxLoginScreen(),
                ),
              ),
            ),
          ),
          DemoTile(
            title: 'GetX',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) {
                    Get.put(AuthController(AuthRepository()));
                    return const GetXLoginScreen();
                  },
                ),
              );
            },
          ),
          DemoTile(
            title: 'MobX',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => Provider<MobXStore>(
                  create: (_) => MobXStore(AuthRepository()),
                  child: const MobxLoginScreen(),
                ),
              ),
            ),
          ),
          DemoTile(
            title: 'Riverpod',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProviderScope(
                  overrides: [authProvider.overrideWith(() => AuthNotifier())],
                  child: const RiverpodLoginScreen(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
