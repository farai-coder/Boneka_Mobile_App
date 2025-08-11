import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/supplier_negotiate/supplier_negotiate_widget.dart';
import '/components/trending_demand/trending_demand_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/request_manager.dart';

import 'business_home_widget.dart' show BusinessHomeWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BusinessHomeModel extends FlutterFlowModel<BusinessHomeWidget> {
  ///  Local state fields for this page.

  bool? isRequestsFound = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getRequests)] action in BusinessHome widget.
  ApiCallResponse? getRequestsRepsonse;
  // Stores action output result for [Custom Action - isBodyNonEmptyList] action in BusinessHome widget.
  bool? response;
  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for trendingDemand component.
  late TrendingDemandModel trendingDemandModel1;
  // Model for trendingDemand component.
  late TrendingDemandModel trendingDemandModel2;
  // Model for trendingDemand component.
  late TrendingDemandModel trendingDemandModel3;
  // Model for trendingDemand component.
  late TrendingDemandModel trendingDemandModel4;
  // Model for BusinessNavBar component.
  late BusinessNavBarModel businessNavBarModel;

  /// Query cache managers for this widget.

  final _requestsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> requests({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _requestsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearRequestsCache() => _requestsManager.clear();
  void clearRequestsCacheKey(String? uniqueKey) =>
      _requestsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    trendingDemandModel1 = createModel(context, () => TrendingDemandModel());
    trendingDemandModel2 = createModel(context, () => TrendingDemandModel());
    trendingDemandModel3 = createModel(context, () => TrendingDemandModel());
    trendingDemandModel4 = createModel(context, () => TrendingDemandModel());
    businessNavBarModel = createModel(context, () => BusinessNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    trendingDemandModel1.dispose();
    trendingDemandModel2.dispose();
    trendingDemandModel3.dispose();
    trendingDemandModel4.dispose();
    businessNavBarModel.dispose();

    /// Dispose query cache managers for this widget.

    clearRequestsCache();
  }
}
