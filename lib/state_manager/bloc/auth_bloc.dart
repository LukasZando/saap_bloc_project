import 'package:bloc/bloc.dart';
import 'package:sap_bloc_compare/common/auth_event.dart';
import 'package:sap_bloc_compare/common/auth_state.dart';
import 'package:sap_bloc_compare/common/auth_repository.dart';
import 'package:sap_bloc_compare/state_manager/abstract_provider.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> implements AuthStateProvider {
  final AuthRepository repository;

  AuthBloc(this.repository) : super(const AuthState()) {
    on<EmailChanged>(_onEmailChanged);
    on<PasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onLoginSubmitted);
    on<LogoutRequested>(_onLogoutRequested);
  }

  void _onEmailChanged(EmailChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        isEmailValid: event.email.contains('@'),
        email: event.email,
      ),
    );
  }

  void _onPasswordChanged(PasswordChanged event, Emitter<AuthState> emit) {
    emit(
      state.copyWith(
        isPasswordValid: event.password.length >= 6,
        password: event.password,
      ),
    );
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,
    Emitter<AuthState> emit,
  ) async {
    if (!state.isEmailValid || !state.isPasswordValid) return;

    emit(state.copyWith(status: AuthStatus.loading));

    try {
      final user = await repository.login(state.email, state.password);

      emit(state.copyWith(status: AuthStatus.success, user: user));
    } catch (e) {
      emit(
        state.copyWith(
          status: AuthStatus.failure,
          error: e is AuthException ? e.code : 'unknown_error',
        ),
      );
    }
  }

  void _onLogoutRequested(LogoutRequested event, Emitter<AuthState> emit) {
    emit(const AuthState());
  }

  @override
  void logout() {
    add(LogoutRequested());
  }
}
