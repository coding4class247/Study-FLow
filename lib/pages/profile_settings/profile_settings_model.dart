import '/flutter_flow/flutter_flow_util.dart';
import 'profile_settings_widget.dart' show ProfileSettingsWidget;
import 'package:flutter/material.dart';

class ProfileSettingsModel extends FlutterFlowModel<ProfileSettingsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for UsernameField widget.
  FocusNode? usernameFieldFocusNode;
  TextEditingController? usernameFieldTextController;
  String? Function(BuildContext, String?)? usernameFieldTextControllerValidator;
  // State field(s) for MajorField widget.
  FocusNode? majorFieldFocusNode;
  TextEditingController? majorFieldTextController;
  String? Function(BuildContext, String?)? majorFieldTextControllerValidator;
  // State field(s) for UniversityField widget.
  FocusNode? universityFieldFocusNode;
  TextEditingController? universityFieldTextController;
  String? Function(BuildContext, String?)?
      universityFieldTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    usernameFieldFocusNode?.dispose();
    usernameFieldTextController?.dispose();

    majorFieldFocusNode?.dispose();
    majorFieldTextController?.dispose();

    universityFieldFocusNode?.dispose();
    universityFieldTextController?.dispose();
  }
}
