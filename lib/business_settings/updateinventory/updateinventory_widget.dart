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
import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'updateinventory_model.dart';
export 'updateinventory_model.dart';

/// create a page to update the inventory
class UpdateinventoryWidget extends StatefulWidget {
  const UpdateinventoryWidget({super.key});

  static String routeName = 'updateinventory';
  static String routePath = '/updateinventory';

  @override
  State<UpdateinventoryWidget> createState() => _UpdateinventoryWidgetState();
}

class _UpdateinventoryWidgetState extends State<UpdateinventoryWidget> {
  late UpdateinventoryModel _model;
  bool? hasInternetError;
  bool? isProductsFound;
  

  final scaffoldKey = GlobalKey<ScaffoldState>();
@override
  void initState() {
    super.initState();
    _model = createModel(context, () => UpdateinventoryModel());
    final userId = FFAppState().currentUser?.userId;

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      try {
        _model.getProductsRespond =
            await BonekaGroup.getProductsCallBySupplier.call(
          supplierId: userId ?? '',
        );

        if (_model.getProductsRespond?.statusCode == -1) {
          // Handle no internet connection
          isProductsFound = false;
          hasInternetError = true;
          safeSetState(() {});
          return;
        }

        // Check if response is empty
        final responseBody = _model.getProductsRespond?.jsonBody ?? [];
        if (responseBody.isEmpty) {
          _model.isProductsFound = false;
          hasInternetError = false;
          safeSetState(() {});
          return;
        }

        _model.response = await actions.isBodyNonEmptyList(
          responseBody,
        );

        _model.isProductsFound = _model.response!;
        hasInternetError = false;
        safeSetState(() {});
      } catch (e) {
        _model.isProductsFound = false;
        hasInternetError = true;
        safeSetState(() {});
      }
    });

    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userId = FFAppState().currentUser?.userId;
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 25.0,
            borderWidth: 1.0,
            buttonSize: 50.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () async {
              context.pushNamed(BusinessProfileWidget.routeName);
            },
          ),
          title: Text(
            'Update Inventory',
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  font: GoogleFonts.interTight(
                    fontWeight: FontWeight.w600,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleLarge.fontStyle,
                  ),
                  fontSize: 20.0,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                  fontStyle: FlutterFlowTheme.of(context).titleLarge.fontStyle,
                ),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: FlutterFlowIconButton(
                borderColor: Colors.transparent,
                borderRadius: 25.0,
                borderWidth: 1.0,
                buttonSize: 50.0,
                icon: Icon(
                  Icons.save_rounded,
                  color: FlutterFlowTheme.of(context).primary,
                  size: 24.0,
                ),
                onPressed: () {
                  print('IconButton pressed ...');
                },
              ),
            ),
          ],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 0.0),
                child: TextFormField(
                  controller: _model.textController,
                  focusNode: _model.textFieldFocusNode,
                  onChanged: (_) => EasyDebounce.debounce(
                    '_model.textController',
                    Duration(milliseconds: 2000),
                    () => safeSetState(() {}),
                  ),
                  autofocus: false,
                  textInputAction: TextInputAction.search,
                  obscureText: false,
                  decoration: InputDecoration(
                    hintText: 'Search inventory items...',
                    hintStyle: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).alternate,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).primary,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Color(0x00000000),
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    filled: true,
                    fillColor: FlutterFlowTheme.of(context).secondaryBackground,
                    contentPadding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: FlutterFlowTheme.of(context).secondaryText,
                      size: 20.0,
                    ),
                    suffixIcon: _model.textController!.text.isNotEmpty
                        ? InkWell(
                            onTap: () async {
                              _model.textController?.clear();
                              safeSetState(() {});
                            },
                            child: Icon(
                              Icons.clear,
                              size: 22,
                            ),
                          )
                        : null,
                  ),
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        font: GoogleFonts.inter(
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                        fontSize: 16.0,
                        letterSpacing: 0.0,
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                  validator:
                      _model.textControllerValidator.asValidator(context),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(16.0, 16.0, 16.0, 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    
                    Text(
                      'Inventory Items',
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyLarge
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .fontStyle,
                          ),
                    ),
                    FFButtonWidget(
                      onPressed: () async {
                        context.pushNamed(AddItemWidget.routeName);
                      },
                      text: 'Add Item',
                      icon: Icon(
                        Icons.add_rounded,
                        size: 18.0,
                      ),
                      options: FFButtonOptions(
                        height: 36.0,
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 8.0, 16.0, 8.0),
                        iconPadding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                        iconColor: FlutterFlowTheme.of(context).primary,
                        color: FlutterFlowTheme.of(context).accent1,
                        textStyle:
                            FlutterFlowTheme.of(context).bodyMedium.override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).primary,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                        elevation: 0.0,
                        borderSide: BorderSide(
                          color: Colors.transparent,
                        ),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        if (hasInternetError ?? false)
                          Padding(
                            padding: EdgeInsets.all(16.0),
                            child: Column(
                              children: [
                                Icon(
                                  Icons.wifi_off_rounded,
                                  size: 48,
                                  color: FlutterFlowTheme.of(context).error,
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Check your internet connection',
                                  style: FlutterFlowTheme.of(context).bodyLarge,
                                ),
                                SizedBox(height: 16),
                                FFButtonWidget(
                                  onPressed: () async {
                                    setState(() {
                                      hasInternetError = false;
                                    });
                                    try {
                                      _model.getProductsRespond =
                                          await BonekaGroup.getProductsCallBySupplier
                                              .call(supplierId: userId ?? '');

                                      if (_model
                                              .getProductsRespond?.statusCode ==
                                          -1) {
                                        setState(() {
                                          hasInternetError = true;
                                        });
                                        return;
                                      }

                                      _model.response =
                                          await actions.isBodyNonEmptyList(
                                        (_model.getProductsRespond?.jsonBody ??
                                            ''),
                                      );

                                      setState(() {
                                        _model.isProductsFound =
                                            _model.response!;
                                        hasInternetError = false;
                                      });
                                    } catch (e) {
                                      setState(() {
                                        hasInternetError = true;
                                      });
                                    }
                                  },
                                  text: 'Retry', 
                                  options: FFButtonOptions(
                                    height: 40.0,
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        16.0, 0.0, 16.0, 0.0),
                                    iconPadding:
                                        EdgeInsetsDirectional.fromSTEB(
                                            0.0, 0.0, 0.0, 0.0),
                                    color: FlutterFlowTheme.of(context).primary,
                                    textStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w600,
                                        fontStyle:
                                            FlutterFlowTheme.of(context)
                                                .bodyMedium
                                                .fontStyle,
                                      ),
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle:
                                          FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .fontStyle,
                                    ),
                                    elevation: 2.0,
                                    borderSide: BorderSide(
                                      color: Colors.transparent,
                                    ),
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                              ],
                            ),
                          )
                      else if (isProductsFound == false)
                          wrapWithModel(
                            model: _model.noItemsAddedModel,
                            updateCallback: () => safeSetState(() {}),
                            child: NoItemsAddedWidget(),
                          )
                        else
                          FutureBuilder<ApiCallResponse>(
                            future: BonekaGroup.getProductsCallBySupplier.call(supplierId: userId ?? ''),
                            builder: (context, snapshot) {
                              if (!snapshot.hasData) {
                                return Center(
                                  child: SizedBox(
                                    width: 50.0,
                                    height: 50.0,
                                    child: CircularProgressIndicator(
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        FlutterFlowTheme.of(context).primary,
                                      ),
                                    ),
                                  ),
                                );
                              }
                              final listViewGetProductsResponse =
                                  snapshot.data!;

                              return Builder(
                                builder: (context) {
                                  final products = listViewGetProductsResponse
                                      .jsonBody
                                      .toList();

                                  return ListView.builder(
                                    padding: EdgeInsets.zero,
                                    reverse: true,
                                    shrinkWrap: true,
                                    scrollDirection: Axis.vertical,
                                    itemCount: products.length,
                                    itemBuilder: (context, productsIndex) {
                                      final productsItem =
                                          products[productsIndex];
                                      return Visibility(
                                        visible: listViewGetProductsResponse
                                            .succeeded,
                                        child: InventoryItemWidget(
                                          key: Key(
                                              'Keyw1y_${productsIndex}_of_${products.length}'),
                                          name: getJsonField(
                                            productsItem,
                                            r'''$.name''',
                                          ).toString(),
                                          category: getJsonField(
                                            productsItem,
                                            r'''$.category''',
                                          ).toString(),
                                          price: getJsonField(
                                            productsItem,
                                            r'''$.price''',
                                          ),
                                          description: getJsonField(
                                            productsItem,
                                            r'''$.description''',
                                          ).toString(),
                                          imagePath: getJsonField(
                                            productsItem,
                                            r'''$.image_path''',
                                          ).toString(),
                                          
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            },
                          ),
                      ]
                          .divide(SizedBox(height: 12.0))
                          .addToStart(SizedBox(height: 8.0))
                          .addToEnd(SizedBox(height: 16.0)),
                    ),
                  ),
                ),
              ),
              
            ],
          ),
        ),
      ),
    );
  }
}
