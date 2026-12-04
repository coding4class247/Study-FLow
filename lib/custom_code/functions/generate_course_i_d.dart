import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String generateCourseID(String userId) {
  // 1. Sanitize user ID (remove spaces/special characters)
  final String sanitizedUser = userId.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '');

  // 2. Generate a highly unpredictable cryptographically secure string
  final math.Random secureRandom = math.Random.secure();
  const String allowedChars =
      'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';

  final String randomToken = List.generate(12, (index) {
    return allowedChars[secureRandom.nextInt(allowedChars.length)];
  }).join();

  // 3. Inject current milliseconds epoch timestamp
  final String timestamp = DateTime.now().millisecondsSinceEpoch.toString();

  // Combines: user_timestamp_randomToken
  return '${sanitizedUser}_${timestamp}_$randomToken';
}
