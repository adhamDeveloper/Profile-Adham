import 'package:flutter/material.dart';

final Map<String, GlobalKey> sectionKeys = {};

Future<void> navigateToSection(String sectionId) async {
  final key = sectionKeys[sectionId];
  final context = key?.currentContext;
  if (context == null) return;

  await Scrollable.ensureVisible(
    context,
    duration: const Duration(milliseconds: 800),
    curve: Curves.easeInOutCubic,
    alignment: 0.05,
  );
}
