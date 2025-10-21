import 'package:flutter/material.dart';

class DashboardModel {
  final String? label;
  final String icon;
  Widget? child;

  DashboardModel({
     this.label,
    required this.icon,
    this.child
  });
}
