import '/backend/api_requests/api_calls.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import 'joke_api_screen_widget.dart' show JokeApiScreenWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class JokeApiScreenModel extends FlutterFlowModel<JokeApiScreenWidget> {
  ///  Local state fields for this page.

  bool isJokeLoading = false;

  JokeModelStruct? jokeModel;
  void updateJokeModelStruct(Function(JokeModelStruct) updateFn) {
    updateFn(jokeModel ??= JokeModelStruct());
  }

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}

  /// Action blocks.
  Future fetchJoke(BuildContext context) async {
    ApiCallResponse? apiResult;

    isJokeLoading = true;
    apiResult = await JokeAPIGroup.fetchJokeCall.call();

    if ((apiResult?.succeeded ?? true)) {
      isJokeLoading = false;
      jokeModel = JokeModelStruct(
        setup: getJsonField(
          (apiResult?.jsonBody ?? ''),
          r'''$.setup''',
        ).toString(),
        delivery: getJsonField(
          (apiResult?.jsonBody ?? ''),
          r'''$.delivery''',
        ).toString(),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Could not fetch the joke',
            style: TextStyle(
              color: FlutterFlowTheme.of(context).primaryText,
            ),
          ),
          duration: Duration(milliseconds: 4000),
          backgroundColor: FlutterFlowTheme.of(context).error,
        ),
      );
    }
  }
}
