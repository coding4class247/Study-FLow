// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import '/auth/firebase_auth/auth_util.dart';

/// Deletes every course and task that belongs to the signed-in student so
/// they can start a new semester from scratch. Their profile is kept.
Future resetSemesterData() async {
  final userRef = currentUserReference;
  if (userRef == null) {
    return;
  }

  // Courses live in the top-level Course collection with a "user" field.
  final courseDocs =
      await CourseRecord.collection.where('user', isEqualTo: userRef).get();

  // Tasks live in the Users/{uid}/Tasks subcollection.
  final taskDocs = await TasksRecord.collection(userRef).get();

  final refsToDelete = <DocumentReference>[
    ...courseDocs.docs.map((d) => d.reference),
    ...taskDocs.docs.map((d) => d.reference),
  ];

  // Firestore allows at most 500 writes per batch, so delete in chunks.
  const chunkSize = 400;
  for (var i = 0; i < refsToDelete.length; i += chunkSize) {
    final batch = FirebaseFirestore.instance.batch();
    for (final ref in refsToDelete.skip(i).take(chunkSize)) {
      batch.delete(ref);
    }
    await batch.commit();
  }
}
