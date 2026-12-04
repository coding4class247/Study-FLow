import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Collection ABTestReview
class ABTestReviewRecord extends FirestoreRecord {
  ABTestReviewRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "rating" field.
  String? _rating;
  String get rating => _rating ?? '';
  bool hasRating() => _rating != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "reviewer_uid" field.
  String? _reviewerUid;
  String get reviewerUid => _reviewerUid ?? '';
  bool hasReviewerUid() => _reviewerUid != null;

  // "submitted_at" field.
  DateTime? _submittedAt;
  DateTime? get submittedAt => _submittedAt;
  bool hasSubmittedAt() => _submittedAt != null;

  void _initializeFields() {
    _rating = snapshotData['rating'] as String?;
    _description = snapshotData['description'] as String?;
    _reviewerUid = snapshotData['reviewer_uid'] as String?;
    _submittedAt = snapshotData['submitted_at'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ABTestReview');

  static Stream<ABTestReviewRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ABTestReviewRecord.fromSnapshot(s));

  static Future<ABTestReviewRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ABTestReviewRecord.fromSnapshot(s));

  static ABTestReviewRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ABTestReviewRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ABTestReviewRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ABTestReviewRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ABTestReviewRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ABTestReviewRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createABTestReviewRecordData({
  String? rating,
  String? description,
  String? reviewerUid,
  DateTime? submittedAt,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'rating': rating,
      'description': description,
      'reviewer_uid': reviewerUid,
      'submitted_at': submittedAt,
    }.withoutNulls,
  );

  return firestoreData;
}

class ABTestReviewRecordDocumentEquality
    implements Equality<ABTestReviewRecord> {
  const ABTestReviewRecordDocumentEquality();

  @override
  bool equals(ABTestReviewRecord? e1, ABTestReviewRecord? e2) {
    return e1?.rating == e2?.rating &&
        e1?.description == e2?.description &&
        e1?.reviewerUid == e2?.reviewerUid &&
        e1?.submittedAt == e2?.submittedAt;
  }

  @override
  int hash(ABTestReviewRecord? e) => const ListEquality()
      .hash([e?.rating, e?.description, e?.reviewerUid, e?.submittedAt]);

  @override
  bool isValidKey(Object? o) => o is ABTestReviewRecord;
}
