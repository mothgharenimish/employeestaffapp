import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/view/Auth/ChangePasswordDialog.dart';
import 'package:employeestaffapp/view/Auth/login_form.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  final bool showChangePasswordDialog;

  const AuthScreen({
    super.key,
    this.showChangePasswordDialog = false,
  });

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  bool dialogShown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (widget.showChangePasswordDialog && !dialogShown) {
      dialogShown = true;

      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (_) => const ChangePasswordDialog(),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveLayout(
      mobilePortrait: mobileUI(),
      mobileLandscape: mobileLandscapeUI(),
      tabletPortrait: tabletPortraitUI(),
      tabletLandscape: tabletLandscapeUI(),
      websiteMobile: webMobileUI(),
      websiteDesktop: webDesktopUI(),
    );
  }

  Widget mobileUI() {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: authContent(),
        ),
      ),
    );
  }

  Widget mobileLandscapeUI() {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Center(child: SizedBox(width: 500, child: authContent())),
        ),
      ),
    );
  }

  Widget tabletPortraitUI() {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Center(
        child: SizedBox(
          width: 500,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(30),
            child: authContent(),
          ),
        ),
      ),
    );
  }

  Widget tabletLandscapeUI() {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Row(
        children: [
          Expanded(
            child: Container(
              color: Colors.indigo,
              child: const Center(
                child: Text(
                  "Employee Management System",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            child: Center(
              child: SizedBox(
                width: 400,
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(30),
                  child: authFormSection(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget webMobileUI() {
    return tabletLandscapeUI();
  }

  Widget webDesktopUI() {
    return Scaffold(
      backgroundColor: Colors.indigo.shade50,
      body: Center(
        child: Container(
          width: 1000,
          height: 650,
          margin: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.08),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(child: leftPanel(rounded: true)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 40,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        "Login using credentials provided by Admin",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 35),

                      authFormSection(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget leftPanel({bool rounded = false}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.indigo,
        borderRadius: rounded
            ? const BorderRadius.only(
                topLeft: Radius.circular(30),
                bottomLeft: Radius.circular(30),
              )
            : null,
      ),
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(40),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset("assets/images/iconser.png", height: 120, width: 120),

              const SizedBox(height: 30),

              const Text(
                "Staff App",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

              const Text(
                "Employee Management System",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 22,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const SizedBox(height: 24),

              const Text(
                "Manage attendance, leave requests,\nworking hours and employee activities\nfrom one place.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  height: 1.6,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget authContent() {
    return Column(
      children: [
        const SizedBox(height: 40),

        Image.asset("assets/images/iconser.png", height: 100, width: 100),

        const SizedBox(height: 20),

        const Text(
          "Welcome Staff App",
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        Text(
          "Login using credentials provided by Admin",
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.grey.shade700, fontSize: 16),
        ),

        const SizedBox(height: 40),

        authFormSection(),
      ],
    );
  }

  Widget authFormSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const LoginForm(),
    );
  }
}
