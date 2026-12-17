import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'add_course_widget.dart' show AddCourseWidget;
import 'package:flutter/material.dart';

class AddCourseModel extends FlutterFlowModel<AddCourseWidget> {
  ///  Local state fields for this page.

  String? nameState;

  String? descriptionState;

  List<DateTime> dateTime = [];
  void addToDateTime(DateTime item) => dateTime.add(item);
  void removeFromDateTime(DateTime item) => dateTime.remove(item);
  void removeAtIndexFromDateTime(int index) => dateTime.removeAt(index);
  void insertAtIndexInDateTime(int index, DateTime item) =>
      dateTime.insert(index, item);
  void updateDateTimeAtIndex(int index, Function(DateTime) updateFn) =>
      dateTime[index] = updateFn(dateTime[index]);

  Color? colorState;

  List<String> weekDays = [];
  void addToWeekDays(String item) => weekDays.add(item);
  void removeFromWeekDays(String item) => weekDays.remove(item);
  void removeAtIndexFromWeekDays(int index) => weekDays.removeAt(index);
  void insertAtIndexInWeekDays(int index, String item) =>
      weekDays.insert(index, item);
  void updateWeekDaysAtIndex(int index, Function(String) updateFn) =>
      weekDays[index] = updateFn(weekDays[index]);

  List<int> hours = [];
  void addToHours(int item) => hours.add(item);
  void removeFromHours(int item) => hours.remove(item);
  void removeAtIndexFromHours(int index) => hours.removeAt(index);
  void insertAtIndexInHours(int index, int item) => hours.insert(index, item);
  void updateHoursAtIndex(int index, Function(int) updateFn) =>
      hours[index] = updateFn(hours[index]);

  String? courseSyllabusURL;

  String? courseSyllabusName;

  ///  State fields for stateful widgets in this page.

  // State field(s) for NameField widget.
  FocusNode? nameFieldFocusNode;
  TextEditingController? nameFieldTextController;
  String? Function(BuildContext, String?)? nameFieldTextControllerValidator;
  // State field(s) for DescriptionField widget.
  FocusNode? descriptionFieldFocusNode;
  TextEditingController? descriptionFieldTextController;
  String? Function(BuildContext, String?)?
      descriptionFieldTextControllerValidator;
  // State field(s) for days widget.
  FormFieldController<List<String>>? daysValueController;
  List<String>? get daysValues => daysValueController?.value;
  set daysValues(List<String>? val) => daysValueController?.value = val;
  DateTime? datePicked;
  Color? colorPicked;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  CourseRecord? newCourseDoc;
  bool isDataUploading_uploadDataCbh = false;
  FFUploadedFile uploadedLocalFile_uploadDataCbh =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataCbh = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFieldFocusNode?.dispose();
    nameFieldTextController?.dispose();

    descriptionFieldFocusNode?.dispose();
    descriptionFieldTextController?.dispose();
  }
}
