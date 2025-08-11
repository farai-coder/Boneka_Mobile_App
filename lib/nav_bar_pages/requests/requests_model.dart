import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/supplier_negotiate/supplier_negotiate_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_requests_found/no_requests_found_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/request_manager.dart';

import 'requests_widget.dart' show RequestsWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RequestsModel extends FlutterFlowModel<RequestsWidget> {
  ///  Local state fields for this page.

  bool? isRequestsFound = true;

  String? ghghg;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getRequests)] action in Requests widget.
  ApiCallResponse? apiResultfg2;
  // Stores action output result for [Custom Action - isBodyNonEmptyList] action in Requests widget.
  bool? response22;
  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for NoRequestsFound component.
  late NoRequestsFoundModel noRequestsFoundModel;
  // Model for BusinessNavBar component.
  late BusinessNavBarModel businessNavBarModel;

  /// Query cache managers for this widget.

  final _savingRequestsManager = FutureRequestManager<ApiCallResponse>();
  Future<ApiCallResponse> savingRequests({
    String? uniqueQueryKey,
    bool? overrideCache,
    required Future<ApiCallResponse> Function() requestFn,
  }) =>
      _savingRequestsManager.performRequest(
        uniqueQueryKey: uniqueQueryKey,
        overrideCache: overrideCache,
        requestFn: requestFn,
      );
  void clearSavingRequestsCache() => _savingRequestsManager.clear();
  void clearSavingRequestsCacheKey(String? uniqueKey) =>
      _savingRequestsManager.clearRequest(uniqueKey);

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    noRequestsFoundModel = createModel(context, () => NoRequestsFoundModel());
    businessNavBarModel = createModel(context, () => BusinessNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    noRequestsFoundModel.dispose();
    businessNavBarModel.dispose();

    /// Dispose query cache managers for this widget.

    clearSavingRequestsCache();
  }
}
