import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/api_calls.dart';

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
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'browse_items_model.dart';
export 'browse_items_model.dart';

class BrowseItemsWidget extends StatefulWidget {
  const BrowseItemsWidget({super.key});

  static String routeName = 'BrowseItems';
  static String routePath = '/browseItems';

  @override
  State<BrowseItemsWidget> createState() => _BrowseItemsWidgetState();
}

class _BrowseItemsWidgetState extends State<BrowseItemsWidget> {
  late BrowseItemsModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  // Filtering variables
  List<dynamic> _allProducts = [];
  List<dynamic> _filteredProducts = [];
  String _searchQuery = '';
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BrowseItemsModel());

    // On page load action
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.getProductsRespond = await BonekaGroup.getProductsCall.call();

      _model.response = await actions.isBodyNonEmptyList(
        (_model.getProductsRespond?.jsonBody ?? ''),
      );
      if (_model.response!) {
        _allProducts = (_model.getProductsRespond?.jsonBody as List?)
                ?.cast<Map<String, dynamic>>() ??
            [];
        _filteredProducts = List.from(_allProducts);
        _model.isProductsFound = true;
        safeSetState(() {});
      } else {
        _model.isProductsFound = false;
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

  void _filterProducts() {
    setState(() {
      _filteredProducts = _allProducts.where((product) {
        final nameMatch = product['name']
                ?.toString()
                .toLowerCase()
                .contains(_searchQuery.toLowerCase()) ??
            false;
        final categoryMatch = _selectedCategory == null ||
            (product['category']?.toString().toLowerCase() ==
                _selectedCategory?.toLowerCase());
        return nameMatch && categoryMatch;
      }).toList();
    });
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
          leading: InkWell(
            splashColor: Colors.transparent,
            focusColor: Colors.transparent,
            hoverColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () async {
              context.pushNamed(HomeWidget.routeName);
            },
            child: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 28.0,
            ),
          ),
          title: Text(
            'Browse Items',
            style: FlutterFlowTheme.of(context).headlineLarge.override(
                  font: GoogleFonts.interTight(
                    fontWeight: FontWeight.w600,
                    fontStyle: FontStyle.normal,
                  ),
                  fontSize: 22.0,
                  letterSpacing: 0.2,
                ),
          ),
          actions: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  FlutterFlowIconButton(
                    borderRadius: 20.0,
                    borderWidth: 1.0,
                    borderColor: FlutterFlowTheme.of(context).alternate,
                    buttonSize: 44.0,
                    icon: Icon(
                      Icons.search_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 22.0,
                    ),
                    onPressed: () {
                      print('Search pressed ...');
                    },
                  ),
                  SizedBox(width: 12.0),
                  FlutterFlowIconButton(
                    borderRadius: 20.0,
                    borderWidth: 1.0,
                    borderColor: FlutterFlowTheme.of(context).alternate,
                    buttonSize: 44.0,
                    icon: Icon(
                      Icons.filter_list_rounded,
                      color: FlutterFlowTheme.of(context).primaryText,
                      size: 22.0,
                    ),
                    onPressed: () {
                      print('Filter pressed ...');
                    },
                  ),
                ],
              ),
            ),
          ],
          centerTitle: false,
          elevation: 0.0,
          shadowColor: Colors.transparent,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Search Bar
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 12.0, 16.0, 12.0),
                    child: Container(
                      width: double.infinity,
                      height: 52.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x1F000000),
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(4.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  12.0, 0.0, 0.0, 0.0),
                              child: Icon(
                                Icons.search_rounded,
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                size: 24.0,
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    8.0, 0.0, 8.0, 0.0),
                                child: TextFormField(
                                  controller: _model.textController,
                                  focusNode: _model.textFieldFocusNode,
                                  onChanged: (value) {
                                    _searchQuery = value;
                                    _filterProducts();
                                  },
                                  autofocus: false,
                                  textInputAction: TextInputAction.search,
                                  obscureText: false,
                                  decoration: InputDecoration(
                                    hintText: 'Search products...',
                                    hintStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.normal,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.2,
                                        ),
                                    enabledBorder: InputBorder.none,
                                    focusedBorder: InputBorder.none,
                                    errorBorder: InputBorder.none,
                                    focusedErrorBorder: InputBorder.none,
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .override(
                                        font: GoogleFonts.inter(),
                                        letterSpacing: 0.2,
                                      ),
                                  validator: _model.textControllerValidator
                                      .asValidator(context),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Category Chips
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 16.0),
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).secondaryBackground,
                        borderRadius: BorderRadius.circular(16.0),
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 4.0,
                            color: Color(0x1F000000),
                            offset: Offset(0, 2),
                          )
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 12.0, 16.0, 12.0),
                        child: FlutterFlowChoiceChips(
                          options: [
                            ChipData('All'),
                            ChipData('Electronics'),
                            ChipData('Furniture'),
                            ChipData('Clothing'),
                            ChipData('stationery'),
                            ChipData('Sports'),
                            ChipData('Grocery'),
                 
                          ],
                          onChanged: (val) {
                            safeSetState(() {
                              _model.choiceChipsValue = val?.firstOrNull;
                              _selectedCategory =
                                  _model.choiceChipsValue == 'All'
                                      ? null
                                      : _model.choiceChipsValue;
                              _filterProducts();
                            });
                          },
                          selectedChipStyle: ChipStyle(
                            backgroundColor:
                                FlutterFlowTheme.of(context).primary,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  fontSize: 14.0,
                                  letterSpacing: 0.2,
                                  color: Colors.white,
                                ),
                            iconColor: Colors.white,
                            iconSize: 18.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            elevation: 2.0,
                            borderColor: FlutterFlowTheme.of(context).primary,
                            borderWidth: 1.0,
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          unselectedChipStyle: ChipStyle(
                            backgroundColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.2,
                                ),
                            iconColor: FlutterFlowTheme.of(context).primaryText,
                            iconSize: 18.0,
                            labelPadding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 8.0, 16.0, 8.0),
                            elevation: 0.0,
                            borderColor: FlutterFlowTheme.of(context).alternate,
                            borderWidth: 1.0,
                            borderRadius: BorderRadius.circular(24.0),
                          ),
                          chipSpacing: 12.0,
                          rowSpacing: 12.0,
                          multiselect: false,
                          alignment: WrapAlignment.start,
                          controller: _model.choiceChipsValueController ??=
                              FormFieldController<List<String>>([]),
                          wrapped: true,
                        ),
                      ),
                    ),
                  ),

                  // Products Grid
                  Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(16.0, 8.0, 16.0, 24.0),
                    child: FutureBuilder<ApiCallResponse>(
                      future: BonekaGroup.getProductsCall.call(),
                      builder: (context, snapshot) {
                        if (!snapshot.hasData) {
                          return Center(
                            child: Padding(
                              padding: EdgeInsets.all(24.0),
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  FlutterFlowTheme.of(context).primary,
                                ),
                                strokeWidth: 3.0,
                              ),
                            ),
                          );
                        }

                        return Builder(
                          builder: (context) {
                            if (_filteredProducts.isEmpty) {
                              return Center(
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Text(
                                    'No products found',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyLarge
                                        .override(
                                          font: GoogleFonts.inter(),
                                          letterSpacing: 0.2,
                                        ),
                                  ),
                                ),
                              );
                            }
                            return GridView.builder(
                              padding: EdgeInsets.zero,
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 16.0,
                                mainAxisSpacing: 20.0,
                                childAspectRatio: 0.65,
                              ),
                              primary: false,
                              shrinkWrap: true,
                              scrollDirection: Axis.vertical,
                              itemCount: _filteredProducts.length,
                              itemBuilder: (context, productsIndex) {
                                final productsItem =
                                    _filteredProducts[productsIndex];
                                return Padding(
                                  padding: EdgeInsets.all(4.0),
                                  child: BrowseItemWidget(
                                    key: Key(
                                        'Keyrf7_${productsIndex}_of_${_filteredProducts.length}'),
                                    name: getJsonField(
                                      productsItem,
                                      r'''$.name''',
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
                                    onImageTap: () {},
                                    onFavoriteTap: (isFavorite) {},
                                  ),
                                );
                              },
                            );
                          },
                        );
                      },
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
