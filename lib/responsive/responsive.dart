import 'package:flutter/material.dart';

class Responsive {
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1200;

  static bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= 800 && MediaQuery.of(context).size.width < 1200;

  static bool isPhone(BuildContext context) => MediaQuery.of(context).size.width < 800;
  
}