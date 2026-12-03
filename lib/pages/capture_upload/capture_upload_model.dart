import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'capture_upload_widget.dart' show CaptureUploadWidget;
import 'package:flutter/material.dart';

class CaptureUploadModel extends FlutterFlowModel<CaptureUploadWidget> {
  ///  Local state fields for this page.

  String? setupFileURL;

  String? setupFileName;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_captureSetupCapture = false;
  FFUploadedFile uploadedLocalFile_captureSetupCapture =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_captureSetupCapture = '';

  bool isDataUploading_captureSetupFile = false;
  FFUploadedFile uploadedLocalFile_captureSetupFile =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_captureSetupFile = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
