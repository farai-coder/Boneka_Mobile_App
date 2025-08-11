import 'package:boneka/components/suppliers_viewed/suppliers_viewed_model.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/suppliers_viewed/suppliers_viewed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_activity_found/no_activity_found_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for suppliersViewed component.
  late SuppliersViewedModel suppliersViewedModel;
  // Model for NoActivityFound component.
  late NoActivityFoundModel noActivityFoundModel;
  // Model for customerNavBar component.
  late CustomerNavBarModel customerNavBarModel;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    suppliersViewedModel = createModel(context, () => SuppliersViewedModel());
    noActivityFoundModel = createModel(context, () => NoActivityFoundModel());
    customerNavBarModel = createModel(context, () => CustomerNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    suppliersViewedModel.dispose();
    noActivityFoundModel.dispose();
    customerNavBarModel.dispose();
  }
}
