import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'business_location_widget.dart' show BusinessLocationWidget;
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BusinessLocationModel extends FlutterFlowModel<BusinessLocationWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppBar component.
  late AppBarModel appBarModel;

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  // State field(s) for destination search field
  FocusNode? destinationFocusNode;
  TextEditingController? destinationController;
  String? Function(BuildContext, String?)? destinationControllerValidator;

  // Model for customerNavBar component.
  late CustomerNavBarModel customerNavBarModel;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    customerNavBarModel = createModel(context, () => CustomerNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();

    // Dispose text field controllers and focus nodes
    textFieldFocusNode?.dispose();
    textController?.dispose();

    // Dispose destination search controllers and focus nodes
    destinationFocusNode?.dispose();
    destinationController?.dispose();

    customerNavBarModel.dispose();
  }
}
