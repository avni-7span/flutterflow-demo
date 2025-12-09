import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import 'dart:ui';
import '/index.dart';
import 'profile_screen_widget.dart' show ProfileScreenWidget;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProfileScreenModel extends FlutterFlowModel<ProfileScreenWidget> {
  ///  Local state fields for this page.

  String? uploadedImageFilePageState;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_meowResponse = false;
  FFUploadedFile uploadedLocalFile_meowResponse =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_meowResponse = '';

  // Stores action output result for [Backend Call - Update Row(s)] action in Text widget.
  List<NotesRow>? finalApiResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
