import 'package:employeestaffapp/core/adapativelayout.dart';
import 'package:employeestaffapp/view/Auth/login_form.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {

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
          child: Center(
            child: SizedBox(
              width: 500,
              child: authContent(),
            ),
          ),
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
                color: Colors.black.withOpacity(.08),
                blurRadius: 20,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(30),
                      bottomLeft: Radius.circular(30),
                    ),
                  ),
                  child: const Center(
                    child: Text(
                      "Employee Management System",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(40),
                  child: authFormSection(),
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

        Image.asset(
          "assets/images/iconser.png",
          height: 100,
          width: 100,
        ),

        const SizedBox(height: 20),

        const Text(
          "Welcome Staff App",
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 10),

        Text(
          "Login using credentials provided by Admin",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.grey.shade700,
            fontSize: 16,
          ),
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