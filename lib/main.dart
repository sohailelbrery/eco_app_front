import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app/app.dart';
import 'app/locale_controller.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => LocaleController(),
      child: const EcoApp(),
    ),
  );
}

