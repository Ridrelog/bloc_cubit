import 'package:bloc/bloc.dart';
import 'package:bloc_cubit/login/models/login_model.dart';
import 'package:bloc_cubit/login/repository/login_repository.dart';
import 'package:equatable/equatable.dart';


part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginRepository loginRepository;

  LoginBloc({required this.loginRepository}) : super(LoginInitial()) {
    on<LoginSubmitted>(_onLoginSubmitted);
  }

  Future<void> _onLoginSubmitted(
    LoginSubmitted event,

    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoading());

    try {
      print("LoginBloc: LoginSubmitted event received with identifier: ${event.identifier}");
      final LoginModel login = await loginRepository.login(
        identifier: event.identifier,
        password: event.password,
      );

      emit(LoginSuccess(login: login));
    } catch (e) {
      emit(LoginFailure(message: e.toString()));
    }
  }
}