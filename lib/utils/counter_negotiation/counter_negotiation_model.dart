import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'counter_negotiation_widget.dart' show CounterNegotiationWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CounterNegotiationModel
    extends FlutterFlowModel<CounterNegotiationWidget> {
  ///  Local state fields for this page.

  int? offer;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (offerPrice)] action in Button widget.
  ApiCallResponse? apiResult85y;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
