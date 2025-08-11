import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/browse_item/browse_item_widget.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import '/not_found/no_products_found/no_products_found_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'browse_items_widget.dart' show BrowseItemsWidget;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BrowseItemsModel extends FlutterFlowModel<BrowseItemsWidget> {
  ///  Local state fields for this page.

  bool? isProductsFound = true;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (getProducts)] action in BrowseItems widget.
  ApiCallResponse? getProductsRespond;
  // Stores action output result for [Custom Action - isBodyNonEmptyList] action in BrowseItems widget.
  bool? response;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for ChoiceChips widget.
  FormFieldController<List<String>>? choiceChipsValueController;
  String? get choiceChipsValue =>
      choiceChipsValueController?.value?.firstOrNull;
  set choiceChipsValue(String? val) =>
      choiceChipsValueController?.value = val != null ? [val] : [];
  // Model for NoProductsFound component.
  late NoProductsFoundModel noProductsFoundModel;

  @override
  void initState(BuildContext context) {
    noProductsFoundModel = createModel(context, () => NoProductsFoundModel());
  }

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();

    noProductsFoundModel.dispose();
  }
}
