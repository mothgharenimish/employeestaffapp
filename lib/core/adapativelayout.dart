import 'package:flutter/material.dart';

class AdaptiveLayout extends StatelessWidget {
  final Widget mobilePortrait;
  final Widget mobileLandscape;

  final Widget tabletPortrait;
  final Widget tabletLandscape;

  final Widget websiteMobile;
  final Widget websiteDesktop;

  const AdaptiveLayout({
    super.key,
    required this.mobilePortrait,
    required this.mobileLandscape,
    required this.tabletPortrait,
    required this.tabletLandscape,
    required this.websiteMobile,
    required this.websiteDesktop,
  });

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    print("Now the width is $width");

    final isLandscape =
        MediaQuery.of(context).orientation == Orientation.landscape;

    if (width < 600) {
      return isLandscape ? mobileLandscape : mobilePortrait;
    }

    if (width >= 600 && width < 1024) {
      return isLandscape ? tabletLandscape : tabletPortrait;
    }

    if (width >= 1024 && width < 1440) {
      return websiteMobile;
    }

    return websiteDesktop;
  }
}