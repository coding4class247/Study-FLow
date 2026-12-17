import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CourseRecord extends FirestoreRecord {
  CourseRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "name" field.
  String? _name;
  String get name => _name ?? '';
  bool hasName() => _name != null;

  // "number" field.
  String? _number;
  String get number => _number ?? '';
  bool hasNumber() => _number != null;

  // "icon" field.
  String? _icon;
  String get icon => _icon ?? '';
  bool hasIcon() => _icon != null;

  // "meetingDates" field.
  List<DateTime>? _meetingDates;
  List<DateTime> get meetingDates => _meetingDates ?? const [];
  bool hasMeetingDates() => _meetingDates != null;

  // "user" field.
  DocumentReference? _user;
  DocumentReference? get user => _user;
  bool hasUser() => _user != null;

  // "courseID" field.
  String? _courseID;
  String get courseID => _courseID ?? '';
  bool hasCourseID() => _courseID != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "color" field.
  Color? _color;
  Color? get color => _color;
  bool hasColor() => _color != null;

  // "active" field.
  bool? _active;
  bool get active => _active ?? false;
  bool hasActive() => _active != null;

  // "semester" field.
  String? _semester;
  String get semester => _semester ?? '';
  bool hasSemester() => _semester != null;

  // "scheduledWeekDays" field.
  List<String>? _scheduledWeekDays;
  List<String> get scheduledWeekDays => _scheduledWeekDays ?? const [];
  bool hasScheduledWeekDays() => _scheduledWeekDays != null;

  // "scheduledHours" field.
  DateTime? _scheduledHours;
  DateTime? get scheduledHours => _scheduledHours;
  bool hasScheduledHours() => _scheduledHours != null;

  // "syllabusUrl" field.
  String? _syllabusUrl;
  String get syllabusUrl => _syllabusUrl ?? '';
  bool hasSyllabusUrl() => _syllabusUrl != null;

  void _initializeFields() {
    _name = snapshotData['name'] as String?;
    _number = snapshotData['number'] as String?;
    _icon = snapshotData['icon'] as String?;
    _meetingDates = getDataList(snapshotData['meetingDates']);
    _user = snapshotData['user'] as DocumentReference?;
    _courseID = snapshotData['courseID'] as String?;
    _description = snapshotData['description'] as String?;
    _color = getSchemaColor(snapshotData['color']);
    _active = snapshotData['active'] as bool?;
    _semester = snapshotData['semester'] as String?;
    _scheduledWeekDays = getDataList(snapshotData['scheduledWeekDays']);
    _scheduledHours = snapshotData['scheduledHours'] as DateTime?;
    _syllabusUrl = snapshotData['syllabusUrl'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Course');

  static Stream<CourseRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CourseRecord.fromSnapshot(s));

  static Future<CourseRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CourseRecord.fromSnapshot(s));

  static CourseRecord fromSnapshot(DocumentSnapshot snapshot) => CourseRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CourseRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CourseRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CourseRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CourseRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCourseRecordData({
  String? name,
  String? number,
  String? icon,
  DocumentReference? user,
  String? courseID,
  String? description,
  Color? color,
  bool? active,
  String? semester,
  DateTime? scheduledHours,
  String? syllabusUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'name': name,
      'number': number,
      'icon': icon,
      'user': user,
      'courseID': courseID,
      'description': description,
      'color': color,
      'active': active,
      'semester': semester,
      'scheduledHours': scheduledHours,
      'syllabusUrl': syllabusUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class CourseRecordDocumentEquality implements Equality<CourseRecord> {
  const CourseRecordDocumentEquality();

  @override
  bool equals(CourseRecord? e1, CourseRecord? e2) {
    const listEquality = ListEquality();
    return e1?.name == e2?.name &&
        e1?.number == e2?.number &&
        e1?.icon == e2?.icon &&
        listEquality.equals(e1?.meetingDates, e2?.meetingDates) &&
        e1?.user == e2?.user &&
        e1?.courseID == e2?.courseID &&
        e1?.description == e2?.description &&
        e1?.color == e2?.color &&
        e1?.active == e2?.active &&
        e1?.semester == e2?.semester &&
        listEquality.equals(e1?.scheduledWeekDays, e2?.scheduledWeekDays) &&
        e1?.scheduledHours == e2?.scheduledHours &&
        e1?.syllabusUrl == e2?.syllabusUrl;
  }

  @override
  int hash(CourseRecord? e) => const ListEquality().hash([
        e?.name,
        e?.number,
        e?.icon,
        const ListEquality().hash(e?.meetingDates),
        e?.user,
        e?.courseID,
        e?.description,
        e?.color,
        e?.active,
        e?.semester,
        const ListEquality().hash(e?.scheduledWeekDays),
        e?.scheduledHours,
        e?.syllabusUrl
      ]);

  @override
  bool isValidKey(Object? o) => o is CourseRecord;
}
