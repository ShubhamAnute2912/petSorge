import 'package:flutter/material.dart';

class NotificationModel {
  final String type;
  final IconData icon;
  final Color color;
  final String message;
  final String time;
  
  NotificationModel({
    required this.type,
    required this.icon,
    required this.color,
    required this.message,
    required this.time,
  });
}
