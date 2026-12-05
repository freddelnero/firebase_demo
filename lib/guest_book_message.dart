import 'package:flutter/material.dart';
import 'package:flutter/src/material/colors.dart';

class GuestBookMessage {
  GuestBookMessage({
    required this.name,
    required this.message,
    required this.color,
  });

  final String name; // The name of the user who sent the message
  final String message; // The message sent by the user
  final Color color;
}
