import 'package:flutter/material.dart';


class Apptextfield extends StatelessWidget {
  const Apptextfield({
    super.key,
    required this.label,
    required this.icon, 
    this.isPassword = false,
    this.controller,
  });

  final String label;
  final IconData icon;
  final bool isPassword;
  final TextEditingController? controller; //even if controller is not provided, it will still work as null

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: isPassword,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      style: TextStyle(),
    );
  }
}