import '/components/customer_accepted_request/customer_accepted_request_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_requests_found/no_requests_found_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'customer_requests_widget.dart' show CustomerRequestsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CustomerRequestsModel extends FlutterFlowModel<CustomerRequestsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for customerAcceptedRequest component.
  late CustomerAcceptedRequestModel customerAcceptedRequestModel;
  // Model for NoRequestsFound component.
  late NoRequestsFoundModel noRequestsFoundModel;

  @override
  void initState(BuildContext context) {
    customerAcceptedRequestModel =
        createModel(context, () => CustomerAcceptedRequestModel());
    noRequestsFoundModel = createModel(context, () => NoRequestsFoundModel());
  }

  @override
  void dispose() {
    customerAcceptedRequestModel.dispose();
    noRequestsFoundModel.dispose();
  }
}
