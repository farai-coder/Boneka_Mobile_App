import 'package:boneka/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_choice_chips.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/form_field_controller.dart';
import 'edit_product_model.dart';
export 'edit_product_model.dart';
import '/components/app_bar/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class EditProductWidget extends StatefulWidget {
  const EditProductWidget({
    super.key,
    required this.name,
    required this.description,
    required this.price,
    required this.quantity,
    required this.category,
  });

  final String name;
  final String description;
  final double price;
  final int quantity;
  final String category;

  static String routeName = 'EditProduct';
  static String routePath = '/editProduct';

  @override
  State<EditProductWidget> createState() => _EditProductWidgetState();
}

class _EditProductWidgetState extends State<EditProductWidget> {
  late EditProductModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(
        context,
        () => EditProductModel(
              initialName: widget.name,
              initialDescription: widget.description,
              initialPrice: widget.price,
              initialQuantity: widget.quantity,
              initialCategory: widget.category,
            ));
    // print(
    //     'text: ${widget.name}, ${widget.description}, ${widget.price}, ${widget.quantity}, ${widget.category}');
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final userId = FFAppState().currentUser?.userId;

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: theme.primaryBackground,
        appBar: AppBar(
          backgroundColor: theme.primary,
          automaticallyImplyLeading: true,
          title: Text(
            'Request Product',
            style: theme.titleLarge.override(
              fontFamily: GoogleFonts.inter().fontFamily,
              color: Colors.white,
            ),
          ),
          centerTitle: true,
          elevation: 2,
        ),
        body: SafeArea(
          top: true,
          child: Form(
            key: _model.formKey,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name
                  Text(
                    'Product Name',
                    style: theme.titleSmall,
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 16),
                    child: TextFormField(
                      controller: _model.textController1,
                      validator: _model.textController1Validator != null
                          ? (val) =>
                              _model.textController1Validator!(context, val)
                          : (val) {
                              if (val == null || val.isEmpty) {
                                return 'Product name is required';
                              }
                              return null;
                            },
                      decoration: InputDecoration(
                        hintText: 'Enter product name...',
                        hintStyle: theme.bodyMedium,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.alternate,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.primary,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.error,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.error,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: theme.secondaryBackground,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                      style: theme.bodyMedium,
                    ),
                  ),

                  // Description
                  Text(
                    'Description',
                    style: theme.titleSmall,
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 16),
                    child: TextFormField(
                      controller: _model.textController2,
                      maxLines: 3,
                      validator: _model.textController2Validator != null
                          ? (val) =>
                              _model.textController2Validator!(context, val)
                          : (val) {
                              if (val == null || val.isEmpty) {
                                return 'Description is required';
                              }
                              return null;
                            },
                      decoration: InputDecoration(
                        hintText: 'Enter product description...',
                        hintStyle: theme.bodyMedium,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.alternate,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.primary,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        errorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.error,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedErrorBorder: OutlineInputBorder(
                          borderSide: BorderSide(
                            color: theme.error,
                            width: 1,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        filled: true,
                        fillColor: theme.secondaryBackground,
                        contentPadding: const EdgeInsets.all(16),
                      ),
                      style: theme.bodyMedium,
                    ),
                  ),

                  // Category
                  Text(
                    'Category',
                    style: theme.titleSmall,
                  ),
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 8, 0, 16),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: theme.secondaryBackground,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: theme.alternate,
                          width: 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: FlutterFlowChoiceChips(
                          options: const [
                            ChipData('Electronics'),
                            ChipData('Furniture'),
                            ChipData('Clothing'),
                            ChipData('Stationery'),
                            ChipData('Sports'),
                            ChipData('Grocery'),
                            ChipData('Others'),
                          ],
                          onChanged: (val) => setState(
                              () => _model.choiceChipsValue = val?.firstOrNull),
                          selectedChipStyle: ChipStyle(
                            backgroundColor: theme.primary,
                            textStyle: theme.bodyMedium.override(
                              fontFamily: GoogleFonts.inter().fontFamily,
                              color: Colors.white,
                            ),
                            iconColor: Colors.white,
                            iconSize: 18,
                            labelPadding: const EdgeInsetsDirectional.fromSTEB(
                                12, 4, 12, 4),
                            elevation: 0,
                            borderColor: theme.primary,
                            borderWidth: 1,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          unselectedChipStyle: ChipStyle(
                            backgroundColor: theme.secondaryBackground,
                            textStyle: theme.bodyMedium,
                            iconColor: theme.primaryText,
                            iconSize: 18,
                            labelPadding: const EdgeInsetsDirectional.fromSTEB(
                                12, 4, 12, 4),
                            elevation: 0,
                            borderColor: theme.alternate,
                            borderWidth: 1,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          chipSpacing: 12,
                          rowSpacing: 12,
                          multiselect: false,
                          alignment: WrapAlignment.start,
                          controller: _model.choiceChipsValueController!,
                          wrapped: true,
                        ),
                      ),
                    ),
                  ),

                  // Price & Quantity Row
                  Row(
                    children: [
                      // Price
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Price',
                              style: theme.titleSmall,
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  0, 8, 8, 16),
                              child: TextFormField(
                                controller: _model.textController3,
                                keyboardType: TextInputType.number,
                                validator: _model.textController3Validator !=
                                        null
                                    ? (val) => _model.textController3Validator!(
                                        context, val)
                                    : (val) {
                                        if (val == null || val.isEmpty) {
                                          return 'Price is required';
                                        }
                                        if (double.tryParse(val) == null) {
                                          return 'Enter a valid number';
                                        }
                                        return null;
                                      },
                                decoration: InputDecoration(
                                  hintText: '0.00',
                                  hintStyle: theme.bodyMedium,
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.alternate,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.primary,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.error,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.error,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  filled: true,
                                  fillColor: theme.secondaryBackground,
                                  contentPadding: const EdgeInsets.all(16),
                                  prefix: Padding(
                                    padding: const EdgeInsets.only(right: 4),
                                    child: Text(
                                      '\$',
                                      style: theme.bodyMedium,
                                    ),
                                  ),
                                ),
                                style: theme.bodyMedium,
                              ),
                            )
                          ],
                        ),
                      ),

                      // Quantity
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Quantity',
                              style: theme.titleSmall,
                            ),
                            Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  8, 8, 0, 16),
                              child: TextFormField(
                                controller: _model.textController4,
                                keyboardType: TextInputType.number,
                                validator: _model.textController4Validator !=
                                        null
                                    ? (val) => _model.textController4Validator!(
                                        context, val)
                                    : (val) {
                                        if (val == null || val.isEmpty) {
                                          return 'Quantity is required';
                                        }
                                        if (int.tryParse(val) == null) {
                                          return 'Enter a valid number';
                                        }
                                        return null;
                                      },
                                decoration: InputDecoration(
                                  hintText: '0',
                                  hintStyle: theme.bodyMedium,
                                  enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.alternate,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.primary,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.error,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderSide: BorderSide(
                                      color: theme.error,
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  filled: true,
                                  fillColor: theme.secondaryBackground,
                                  contentPadding: const EdgeInsets.all(16),
                                ),
                                style: theme.bodyMedium,
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Submit Button
                  Padding(
                    padding: const EdgeInsetsDirectional.fromSTEB(0, 24, 0, 24),
                    child: FFButtonWidget(
                      onPressed: () async {
                        if (_model.formKey.currentState!.validate()) {
                          final updatedProduct = {
                            'name': _model.textController1.text,
                            'description': _model.textController2.text,
                            'category': _model.choiceChipsValue,
                            'price': double.parse(_model.textController3.text),
                            'quantity': int.parse(_model.textController4.text),
                          };

                          final apiResponse = await BonekaGroup.postRequestCall(
                            customerId: userId,
                            title: _model.textController1.text,
                            description: _model.textController2.text,
                            category: _model.choiceChipsValue,
                            offerPrice:
                                double.parse(_model.textController3.text),
                            quantity: int.parse(_model.textController4.text),
                          );

                          if (apiResponse.succeeded) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Request send successfully!',
                                  style: theme.bodyMedium.override(
                                    fontFamily: GoogleFonts.inter().fontFamily,
                                    color: Colors.white,
                                  ),
                                ),
                                backgroundColor: theme.success,
                              ),
                            );

                            Navigator.pop(context, updatedProduct);
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Failed to update product. Please try again.',
                                  style: theme.bodyMedium.override(
                                    fontFamily: GoogleFonts.inter().fontFamily,
                                    color: Colors.white,
                                  ),
                                ),
                                backgroundColor: theme.error,
                              ),
                            );
                          }
                        }
                      },
                      text: 'Request',
                      options: FFButtonOptions(
                        width: double.infinity,
                        height: 50,
                        color: theme.primary,
                        textStyle: theme.titleSmall.override(
                          fontFamily: GoogleFonts.inter().fontFamily,
                          color: Colors.white,
                        ),
                        elevation: 2,
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
