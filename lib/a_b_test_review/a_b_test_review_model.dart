import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'a_b_test_review_widget.dart' show ABTestReviewWidget;
import 'package:flutter/material.dart';

class ABTestReviewModel extends FlutterFlowModel<ABTestReviewWidget> {
  ///  Local state fields for this page.

  String? selectedRating = '';

  ///  State fields for stateful widgets in this page.

  // State field(s) for reviewDescription widget.
  FocusNode? reviewDescriptionFocusNode;
  TextEditingController? reviewDescriptionTextController;
  String? Function(BuildContext, String?)?
      reviewDescriptionTextControllerValidator;
  // Stores action output result for [Backend Call - Create Document] action in Button widget.
  ABTestReviewRecord? document;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    reviewDescriptionFocusNode?.dispose();
    reviewDescriptionTextController?.dispose();
  }
}
