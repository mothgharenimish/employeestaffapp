import 'package:employeestaffapp/view/Auth/ChangePasswordDialog.dart';
import 'package:employeestaffapp/view/Home/Home.dart';
import 'package:employeestaffapp/view/sidebarxdrawer/sidebarxdrawer.dart';
import 'package:employeestaffapp/viewmodel/AuthCubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  bool obscurePassword = true;

  @override
  void dispose() {

    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  Future<void> loginUser() async {

    if(formKey.currentState!.validate()) {

      final result =
      await context.read<AuthCubit>().loginUser(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      if(result["success"] == true) {

        if(result["isFirstLogin"] == true) {

          showDialog(
            context: context,
            barrierDismissible: false,
            builder: (_) =>
            const ChangePasswordDialog(),
          );

        } else {

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => Sidebarxdrawer()),
          );

          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text("Login is successfully"),
            ),
          );
        }

      } else {

        ScaffoldMessenger.of(context).showSnackBar(

          SnackBar(
            content: Text(
              result["message"],
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Form(
      key: formKey,

      child: Column(
        children: [

          const SizedBox(height: 30),

          TextFormField(
            controller: emailController,

            keyboardType: TextInputType.emailAddress,

            validator: (value) {

              if(value == null || value.trim().isEmpty) {
                return "Please enter email";
              }

              final emailRegex = RegExp(
                r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
              );

              if(!emailRegex.hasMatch(value.trim())) {
                return "Please enter valid email";
              }

              return null;
            },

            decoration: InputDecoration(

              hintText: "Email",

              prefixIcon: const Icon(Icons.email_outlined),

              filled: true,

              fillColor: Colors.grey.shade100,

              errorStyle: const TextStyle(
                fontSize: 13,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 20),

          TextFormField(
            controller: passwordController,

            obscureText: obscurePassword,

            validator: (value) {

              if(value == null || value.isEmpty) {
                return "Please enter password";
              }

              if(value.length < 6) {
                return "Password must be minimum 6 characters";
              }

              return null;
            },

            decoration: InputDecoration(

              hintText: "Password",

              prefixIcon: const Icon(Icons.lock_outline),

              suffixIcon: IconButton(

                onPressed: () {

                  setState(() {
                    obscurePassword = !obscurePassword;
                  });
                },

                icon: Icon(
                  obscurePassword
                      ? Icons.visibility_off
                      : Icons.visibility,
                ),
              ),

              filled: true,

              fillColor: Colors.grey.shade100,

              errorStyle: const TextStyle(
                fontSize: 13,
              ),

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),

          const SizedBox(height: 30),

          SizedBox(
            width: double.infinity,
            height: 55,

            child: BlocBuilder<AuthCubit, bool>(

              builder: (context, isLoading) {

                return ElevatedButton(

                  onPressed: isLoading
                      ? null
                      : loginUser,

                  style: ElevatedButton.styleFrom(

                    backgroundColor: Colors.deepOrange,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),

                  child: isLoading
                      ? const CircularProgressIndicator(
                    color: Colors.white,
                  )
                      : const Text(
                    "Login",
                    style: TextStyle(
                      fontSize: 17,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}