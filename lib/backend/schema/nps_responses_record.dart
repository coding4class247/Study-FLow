import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Net Promoter Score survey responses
class NpsResponsesRecord extends FirestoreRecord {
  NpsResponsesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "score" field.
  int? _score;
  int get score => _score ?? 0;
  bool hasScore() => _score != null;

  // "feedback" field.
  String? _feedback;
  String get feedback => _feedback ?? '';
  bool hasFeedback() => _feedback != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "user_uid" field.
  String? _userUid;
  String get userUid => _userUid ?? '';
  bool hasUserUid() => _userUid != null;

  // "login_count" field.
  int? _loginCount;
  int get loginCount => _loginCount ?? 0;
  bool hasLoginCount() => _loginCount != null;

  void _initializeFields() {
    _score = castToType<int>(snapshotData['score']);
    _feedback = snapshotData['feedback'] as String?;
    _category = snapshotData['category'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _userUid = snapshotData['user_uid'] as String?;
    _loginCount = castToType<int>(snapshotData['login_count']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('nps_responses');

  static Stream<NpsResponsesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => NpsResponsesRecord.fromSnapshot(s));

  static Future<NpsResponsesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => NpsResponsesRecord.fromSnapshot(s));

  static NpsResponsesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      NpsResponsesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static NpsResponsesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      NpsResponsesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'NpsResponsesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is NpsResponsesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createNpsResponsesRecordData({
  int? score,
  String? feedback,
  String? category,
  DateTime? createdTime,
  String? userUid,
  int? loginCount,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'score': score,
      'feedback': feedback,
      'category': category,
      'created_time': createdTime,
      'user_uid': userUid,
      'login_count': loginCount,
    }.withoutNulls,
  );

  return firestoreData;
}

class NpsResponsesRecordDocumentEquality
    implements Equality<NpsResponsesRecord> {
  const NpsResponsesRecordDocumentEquality();

  @override
  bool equals(NpsResponsesRecord? e1, NpsResponsesRecord? e2) {
    return e1?.score == e2?.score &&
        e1?.feedback == e2?.feedback &&
        e1?.category == e2?.category &&
        e1?.createdTime == e2?.createdTime &&
        e1?.userUid == e2?.userUid &&
        e1?.loginCount == e2?.loginCount;
  }

  @override
  int hash(NpsResponsesRecord? e) => const ListEquality().hash([
        e?.score,
        e?.feedback,
        e?.category,
        e?.createdTime,
        e?.userUid,
        e?.loginCount
      ]);

  @override
  bool isValidKey(Object? o) => o is NpsResponsesRecord;
}
