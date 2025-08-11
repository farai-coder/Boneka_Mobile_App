import 'package:boneka/components/order/order_model.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/order/order_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_orders_found/no_orders_found_widget.dart';
import 'dart:ui';
import 'customer_orders_widget.dart' show CustomerOrdersWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CustomerOrdersModel extends FlutterFlowModel<CustomerOrdersWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for order component.
  late OrderModel orderModel;
  // Model for NoOrdersFound component.
  late NoOrdersFoundModel noOrdersFoundModel;
  // Model for customerNavBar component.
  late CustomerNavBarModel customerNavBarModel;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    orderModel = createModel(context, () => OrderModel());
    noOrdersFoundModel = createModel(context, () => NoOrdersFoundModel());
    customerNavBarModel = createModel(context, () => CustomerNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    orderModel.dispose();
    noOrdersFoundModel.dispose();
    customerNavBarModel.dispose();
  }
}
