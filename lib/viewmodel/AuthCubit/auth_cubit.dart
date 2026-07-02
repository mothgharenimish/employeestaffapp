import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repository/AuthRepository/auth_repository.dart';

class AuthCubit extends Cubit<bool> {

  AuthCubit() : super(false);

  final AuthRepository repository =
  AuthRepository();

  bool isLoading = false;

  String message = "";

  bool isFirstLogin = false;

  String fullName = "";

  String employeeId = "";

  String email = "";

  String role = "";

  Map<String, dynamic>? staffData;


  Future<Map<String,dynamic>> loginUser(
      String email,
      String password,
      ) async {

    isLoading = true;
    emit(true);

    final result =
    await repository.login(
      email,
      password,
    );

    isLoading = false;
    emit(false);

    return result;
  }


  Future<String> changePassword(
      String newPassword,
      ) async {

    isLoading = true;

    emit(isLoading);

    String result =
    await repository.changePassword(
      newPassword,
    );

    isLoading = false;

    emit(isLoading);

    return result;
  }

  /// LOGOUT

  Future<void> logout() async {

    await repository.logout();

    fullName = "";
    employeeId = "";
    email = "";
    role = "";
    isFirstLogin = false;
    staffData = null;

    emit(false);
  }
}