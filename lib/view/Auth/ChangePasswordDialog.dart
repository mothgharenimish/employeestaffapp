import 'package:employeestaffapp/view/auth/auth_screen.dart';
import 'package:employeestaffapp/view/sidebarxdrawer/sidebarxdrawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/adapativelayout.dart';
import '../../viewmodel/AuthCubit/auth_cubit.dart';

class ChangePasswordDialog extends StatefulWidget {
  const ChangePasswordDialog({
    super.key,
  });

  @override
  State<ChangePasswordDialog> createState() =>
      _ChangePasswordDialogState();
}

class _ChangePasswordDialogState
    extends State<ChangePasswordDialog> {

  final TextEditingController passwordController =
  TextEditingController();

  final TextEditingController confirmController =
  TextEditingController();

  bool loading = false;

  @override
  void dispose() {
    passwordController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.all(20),

      child: AdaptiveLayout(

        mobilePortrait:
        buildDialogContainer(double.infinity),

        mobileLandscape:
        buildDialogContainer(500),

        tabletPortrait:
        buildDialogContainer(550),

        tabletLandscape:
        buildDialogContainer(600),

        websiteMobile:
        buildDialogContainer(650),

        websiteDesktop:
        buildDialogContainer(700),
      ),
    );
  }

  Widget buildDialogContainer(double width) {

    return Container(

      width: width,

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(

        color: Colors.white,

        borderRadius:
        BorderRadius.circular(28),

        boxShadow: [

          BoxShadow(

            color:
            Colors.black.withOpacity(0.08),

            blurRadius: 20,

            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: SingleChildScrollView(

        child: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            Container(

              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(

                color: Colors.blue.shade50,

                shape: BoxShape.circle,
              ),

              child: Icon(

                Icons.lock_reset,

                size: 50,

                color: Colors.blue.shade700,
              ),
            ),

            const SizedBox(height: 20),

            const Text(

              "Change Password",

              style: TextStyle(

                fontSize: 24,

                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(

              "Please create a new password for your account",

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const SizedBox(height: 30),

            TextField(

              controller: passwordController,

              obscureText: true,

              decoration: InputDecoration(

                hintText: "New Password",

                prefixIcon:
                const Icon(Icons.lock_outline),

                filled: true,

                fillColor:
                const Color(0xffF8FAFC),

                border: OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(16),

                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(

              controller: confirmController,

              obscureText: true,

              decoration: InputDecoration(

                hintText: "Confirm Password",

                prefixIcon:
                const Icon(Icons.lock_reset),

                filled: true,

                fillColor:
                const Color(0xffF8FAFC),

                border: OutlineInputBorder(

                  borderRadius:
                  BorderRadius.circular(16),

                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            SizedBox(

              width: double.infinity,

              height: 55,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(

                  backgroundColor:
                  const Color(0xff2563EB),

                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),

                onPressed: loading
                    ? null
                    : () async {

                  if (passwordController
                      .text
                      .trim()
                      .isEmpty) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(
                        content: Text(
                          "Password is required",
                        ),
                      ),
                    );

                    return;
                  }

                  if (passwordController.text
                      !=
                      confirmController.text) {

                    ScaffoldMessenger.of(context)
                        .showSnackBar(

                      const SnackBar(
                        content: Text(
                          "Passwords do not match",
                        ),
                      ),
                    );

                    return;
                  }

                  setState(() {
                    loading = true;
                  });

                  String result =
                  await context
                      .read<AuthCubit>()
                      .changePassword(
                    passwordController.text,
                  );

                  setState(() {
                    loading = false;
                  });

                  if (result == "Success") {

                    if (!mounted) return;

                    Navigator.of(context).pop();

                    // Navigator.pushReplacement(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => const AuthScreen(),
                    //   ),
                    // );

                  } else {

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result)),
                    );
                  }
                },

                child: loading

                    ? const SizedBox(

                  height: 22,
                  width: 22,

                  child:
                  CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )

                    : const Text(

                  "Update Password",

                  style: TextStyle(

                    color: Colors.white,

                    fontSize: 16,

                    fontWeight:
                    FontWeight.w600,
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