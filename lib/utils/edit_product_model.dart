import 'package:boneka/flutter_flow/form_field_controller.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

class EditProductModel extends FlutterFlowModel {
  final formKey = GlobalKey<FormState>();

  late TextEditingController textController1;
  String? Function(BuildContext, String?)? textController1Validator;

  late TextEditingController textController2;
  String? Function(BuildContext, String?)? textController2Validator;

  late TextEditingController textController3;
  String? Function(BuildContext, String?)? textController3Validator;

  late TextEditingController textController4;
  String? Function(BuildContext, String?)? textController4Validator;

  String? choiceChipsValue;
  FormFieldController<List<String>>? choiceChipsValueController;

  EditProductModel({
    String? initialName,
    String? initialDescription,
    double? initialPrice,
    int? initialQuantity,
    String? initialCategory,
  }) {
    textController1 = TextEditingController(text: initialName ?? '');
    textController2 = TextEditingController(text: initialDescription ?? '');
    textController3 =
        TextEditingController(text: initialPrice?.toString() ?? '');
    textController4 =
        TextEditingController(text: initialQuantity?.toString() ?? '');
    choiceChipsValue = initialCategory;

    // Initialize the controller in the model
    choiceChipsValueController = FormFieldController<List<String>>(
      [choiceChipsValue ?? ''],
    );
  }

  void dispose() {
    textController1.dispose();
    textController2.dispose();
    textController3.dispose();
    textController4.dispose();
  }

  @override
  void initState(BuildContext context) {
    // TODO: implement initState
  }
}
