import 'package:boneka/components/suppliers_viewed/suppliers_viewed_model.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_accepted_request/customer_accepted_request_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/customer_rejected_request/customer_rejected_request_widget.dart';
import '/components/suppliers_viewed/suppliers_viewed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_requests_found/no_requests_found_widget.dart';
import 'dart:ui';
import 'my_requests_widget.dart' show MyRequestsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class MyRequestsModel extends FlutterFlowModel<MyRequestsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for suppliersViewed component.
  late SuppliersViewedModel suppliersViewedModel;
  // Model for CustomerRejectedRequest component.
  late CustomerRejectedRequestModel customerRejectedRequestModel;
  // Model for customerAcceptedRequest component.
  late CustomerAcceptedRequestModel customerAcceptedRequestModel1;
  // Model for customerAcceptedRequest component.
  late CustomerAcceptedRequestModel customerAcceptedRequestModel2;
  // Model for NoRequestsFound component.
  late NoRequestsFoundModel noRequestsFoundModel;
  // Model for customerNavBar component.
  late CustomerNavBarModel customerNavBarModel;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    suppliersViewedModel = createModel(context, () => SuppliersViewedModel());
    customerRejectedRequestModel =
        createModel(context, () => CustomerRejectedRequestModel());
    customerAcceptedRequestModel1 =
        createModel(context, () => CustomerAcceptedRequestModel());
    customerAcceptedRequestModel2 =
        createModel(context, () => CustomerAcceptedRequestModel());
    noRequestsFoundModel = createModel(context, () => NoRequestsFoundModel());
    customerNavBarModel = createModel(context, () => CustomerNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    suppliersViewedModel.dispose();
    customerRejectedRequestModel.dispose();
    customerAcceptedRequestModel1.dispose();
    customerAcceptedRequestModel2.dispose();
    noRequestsFoundModel.dispose();
    customerNavBarModel.dispose();
  }
}
