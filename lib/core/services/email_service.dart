import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:page_adham/core/constants/app_constants.dart';

class ContactFormData {
  const ContactFormData({
    required this.name,
    required this.email,
    required this.message,
  });

  final String name;
  final String email;
  final String message;

  Map<String, dynamic> toJson() => {
        'from_name': name,
        'from_email': email,
        'message': message,
        'to_email': AppConstants.email,
      };
}

class EmailService {
  const EmailService();

  Future<bool> sendMessage(ContactFormData data) async {
    if (AppConstants.emailJsServiceId == 'YOUR_SERVICE_ID') {
      if (kDebugMode) {
        debugPrint('EmailJS not configured. Message: ${data.toJson()}');
        await Future<void>.delayed(const Duration(seconds: 1));
        return true;
      }
      return false;
    }

    final uri = Uri.parse('https://api.emailjs.com/api/v1.0/email/send');
    final response = await http.post(
      uri,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'service_id': AppConstants.emailJsServiceId,
        'template_id': AppConstants.emailJsTemplateId,
        'user_id': AppConstants.emailJsPublicKey,
        'template_params': data.toJson(),
      }),
    );

    return response.statusCode == 200;
  }
}
