import 'package:flutter/material.dart';

class Service {
  final String name;
  final String subtitle;
  final IconData icon;
  final bool isSelected;

  Service({
    required this.name,
    required this.subtitle,
    required this.icon,
    this.isSelected = false,
  });
}
