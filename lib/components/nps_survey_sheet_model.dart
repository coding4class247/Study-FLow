import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'nps_survey_sheet_widget.dart' show NpsSurveySheetWidget;
import 'package:flutter/material.dart';

class NpsSurveySheetModel extends FlutterFlowModel<NpsSurveySheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for npsScoreChips widget.
  FormFieldController<List<String>>? npsScoreChipsValueController;
  String? get npsScoreChipsValue =>
      npsScoreChipsValueController?.value?.firstOrNull;
  set npsScoreChipsValue(String? val) =>
      npsScoreChipsValueController?.value = val != null ? [val] : [];
  // State field(s) for npsFeedbackField widget.
  FocusNode? npsFeedbackFieldFocusNode;
  TextEditingController? npsFeedbackFieldTextController;
  String? Function(BuildContext, String?)?
      npsFeedbackFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    npsFeedbackFieldFocusNode?.dispose();
    npsFeedbackFieldTextController?.dispose();
  }
}
