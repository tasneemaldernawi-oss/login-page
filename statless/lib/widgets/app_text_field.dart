import 'package:flutter/material.dart';


class Apptextfield extends StatelessWidget {
  const Apptextfield({
    super.key,
    required this.label,
    required this.icon, 
    this.isPassword = false,
  });

  final String label;
  final IconData icon;
  final bool isPassword;

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
      
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20)
        ),
        labelText: label,
        prefixIcon: Icon(icon),
      ),
    );
  }
}