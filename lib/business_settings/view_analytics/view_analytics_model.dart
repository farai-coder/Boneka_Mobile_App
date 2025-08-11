import '/components/perfomance_overview/perfomance_overview_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'view_analytics_widget.dart' show ViewAnalyticsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ViewAnalyticsModel extends FlutterFlowModel<ViewAnalyticsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for PerfomanceOverview component.
  late PerfomanceOverviewModel perfomanceOverviewModel1;
  // Model for PerfomanceOverview component.
  late PerfomanceOverviewModel perfomanceOverviewModel2;
  // Model for PerfomanceOverview component.
  late PerfomanceOverviewModel perfomanceOverviewModel3;
  // Model for PerfomanceOverview component.
  late PerfomanceOverviewModel perfomanceOverviewModel4;

  @override
  void initState(BuildContext context) {
    perfomanceOverviewModel1 =
        createModel(context, () => PerfomanceOverviewModel());
    perfomanceOverviewModel2 =
        createModel(context, () => PerfomanceOverviewModel());
    perfomanceOverviewModel3 =
        createModel(context, () => PerfomanceOverviewModel());
    perfomanceOverviewModel4 =
        createModel(context, () => PerfomanceOverviewModel());
  }

  @override
  void dispose() {
    perfomanceOverviewModel1.dispose();
    perfomanceOverviewModel2.dispose();
    perfomanceOverviewModel3.dispose();
    perfomanceOverviewModel4.dispose();
  }
}
