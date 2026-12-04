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

String extractFileName(String? url) {
  if (url == null || url.isEmpty) {
    return 'Attached File';
  }
  try {
    // Parse the URL to get the path
    Uri uri = Uri.parse(url);
    // Decode the URL (changes %2F back to slashes)
    String decodedPath = Uri.decodeFull(uri.path);
    // Split by slashes and grab the very last part (the file name)
    String fileName = decodedPath.split('/').last;
    // Firebase adds a unique timestamp prefix before the filename separated by a hyphen or underscore.
    // If you want to clean that up further in the future, you can parse it here.
    return fileName;
  } catch (e) {
    return 'Attached File';
  }
}
