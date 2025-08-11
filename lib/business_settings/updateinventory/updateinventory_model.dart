import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/inventory_item/inventory_item_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_items_added/no_items_added_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'updateinventory_widget.dart' show UpdateinventoryWidget;
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class UpdateinventoryModel extends FlutterFlowModel<UpdateinventoryWidget> {
  ///  Local state fields for this page.

  bool? isProductsFound = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProducts)] action in updateinventory widget.
  ApiCallResponse? getProductsRespond;
  // Stores action output result for [Custom Action - isBodyNonEmptyList] action in updateinventory widget.
  bool? response;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Model for NoItemsAdded component.
  late NoItemsAddedModel noItemsAddedModel;

  @override
  void initState(BuildContext context) {
    noItemsAddedModel = createModel(context, () => NoItemsAddedModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noItemsAddedModel.dispose();
  }
}
