import 'package:flutter/material.dart';

void goBackHome(BuildContext context) => Navigator.of(context)
    .pushNamedAndRemoveUntil('/home', (Route<dynamic> route) => false);
