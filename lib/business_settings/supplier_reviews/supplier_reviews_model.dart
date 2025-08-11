import '/components/review/review_widget.dart';
import '/flutter_flow/flutter_flow_drop_down.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'dart:ui';
import '/index.dart';
import 'supplier_reviews_widget.dart' show SupplierReviewsWidget;
import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class SupplierReviewsModel extends FlutterFlowModel<SupplierReviewsWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for DropDown widget.
  String? dropDownValue;
  FormFieldController<String>? dropDownValueController;
  // Model for Review component.
  late ReviewModel reviewModel1;
  // Model for Review component.
  late ReviewModel reviewModel2;
  // Model for Review component.
  late ReviewModel reviewModel3;

  @override
  void initState(BuildContext context) {
    reviewModel1 = createModel(context, () => ReviewModel());
    reviewModel2 = createModel(context, () => ReviewModel());
    reviewModel3 = createModel(context, () => ReviewModel());
  }

  @override
  void dispose() {
    reviewModel1.dispose();
    reviewModel2.dispose();
    reviewModel3.dispose();
  }
}
