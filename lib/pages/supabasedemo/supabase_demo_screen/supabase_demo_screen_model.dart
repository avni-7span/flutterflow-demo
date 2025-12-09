import '/backend/supabase/supabase.dart';
import '/components/add_noted_bottom_sheet_widget_widget.dart';
import '/components/edit_noted_bottom_sheet_widget_copy_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'supabase_demo_screen_widget.dart' show SupabaseDemoScreenWidget;
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SupabaseDemoScreenModel
    extends FlutterFlowModel<SupabaseDemoScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Delete Row(s)] action in SlidableActionWidget widget.
  List<NotesRow>? deletedRow;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
