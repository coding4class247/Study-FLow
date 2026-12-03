import '/flutter_flow/flutter_flow_util.dart';
import 'task_card_widget.dart' show TaskCardWidget;
import 'package:flutter/material.dart';

class TaskCardModel extends FlutterFlowModel<TaskCardWidget> {
  ///  Local state fields for this component.

  bool isEditing = false;

  ///  State fields for stateful widgets in this component.

  // State field(s) for TitleField widget.
  FocusNode? titleFieldFocusNode;
  TextEditingController? titleFieldTextController;
  String? Function(BuildContext, String?)? titleFieldTextControllerValidator;
  // State field(s) for DescriptionField widget.
  FocusNode? descriptionFieldFocusNode;
  TextEditingController? descriptionFieldTextController;
  String? Function(BuildContext, String?)?
      descriptionFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFieldFocusNode?.dispose();
    titleFieldTextController?.dispose();

    descriptionFieldFocusNode?.dispose();
    descriptionFieldTextController?.dispose();
  }
}
