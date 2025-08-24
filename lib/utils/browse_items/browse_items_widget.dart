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
import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';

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

  List<dynamic> _allProducts = [];
  List<dynamic> _filteredProducts = [];
  String _searchQuery = '';
  String? _selectedCategory;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BrowseItemsModel());
    FFAppState().update(() {
      FFAppState().customerPagePath = BrowseItemsWidget.routePath;
    });

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      final getProductsRespond = await BonekaGroup.getProductsCall.call();
      final isBodyNonEmpty = await actions.isBodyNonEmptyList(
        (getProductsRespond?.jsonBody ?? ''),
      );

      if (isBodyNonEmpty == true) {
        _allProducts = (getProductsRespond?.jsonBody as List?)
                ?.cast<Map<String, dynamic>>()
                .reversed
                .toList() ?? // Add .reversed.toList() here
            [];
        _filteredProducts = List.from(_allProducts);
        _model.isProductsFound = true;
      } else {
        _model.isProductsFound = false;
      }
      _isLoading = false;
      safeSetState(() {});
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
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: theme.primaryBackground,
        body: SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      const AppBarWidget(),

                      // Search bar
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(16, 8, 16, 8),
                        child: Container(
                          width: double.infinity,
                          height: 54,
                          decoration: BoxDecoration(
                            color: theme.secondaryBackground,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 2,
                                color: Color(0x1F000000),
                                offset: Offset(0, 1),
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(4),
                            child: Row(
                              children: [
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      8, 0, 0, 0),
                                  child: Icon(
                                    Icons.search_rounded,
                                    color: theme.secondaryText,
                                    size: 20,
                                  ),
                                ),
                                Expanded(
                                  child: Padding(
                                    padding:
                                        const EdgeInsetsDirectional.fromSTEB(
                                            4, 0, 4, 0),
                                    child: TextFormField(
                                      controller: _model.textController,
                                      focusNode: _model.textFieldFocusNode,
                                      onChanged: (value) {
                                        _searchQuery = value;
                                        _filterProducts();
                                      },
                                      textInputAction: TextInputAction.search,
                                      decoration: InputDecoration(
                                        hintText: 'Search products...',
                                        hintStyle: theme.bodyMedium.override(
                                          fontFamily:
                                              GoogleFonts.inter().fontFamily,
                                          fontWeight: FontWeight.normal,
                                          color: theme.secondaryText,
                                          letterSpacing: 0.2,
                                        ),
                                        border: InputBorder.none,
                                      ),
                                      style: theme.bodyMedium.override(
                                        fontFamily:
                                            GoogleFonts.inter().fontFamily,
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

                      // Category chips
                      Padding(
                        padding:
                            const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 8),
                        child: Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: theme.secondaryBackground,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: const [
                              BoxShadow(
                                blurRadius: 2,
                                color: Color(0x1F000000),
                                offset: Offset(0, 1),
                              )
                            ],
                          ),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                12, 8, 12, 8),
                            child: FlutterFlowChoiceChips(
                              options: const [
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
                                backgroundColor: theme.primary,
                                textStyle: theme.bodyMedium.override(
                                  fontFamily: GoogleFonts.inter().fontFamily,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                  letterSpacing: 0.2,
                                  color: Colors.white,
                                ),
                                iconColor: Colors.white,
                                iconSize: 16,
                                labelPadding:
                                    const EdgeInsetsDirectional.fromSTEB(
                                        12, 6, 12, 6),
                                elevation: 1,
                                borderColor: theme.primary,
                                borderWidth: 1,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              unselectedChipStyle: ChipStyle(
                                backgroundColor: theme.secondaryBackground,
                                textStyle: theme.bodyMedium.override(
                                  fontFamily: GoogleFonts.inter().fontFamily,
                                  color: theme.primaryText,
                                  letterSpacing: 0.2,
                                ),
                                iconColor: theme.primaryText,
                                iconSize: 16,
                                labelPadding:
                                    const EdgeInsetsDirectional.fromSTEB(
                                        12, 6, 12, 6),
                                elevation: 0,
                                borderColor: theme.alternate,
                                borderWidth: 1,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              chipSpacing: 8,
                              multiselect: false,
                              rowSpacing: 8,
                              alignment: WrapAlignment.start,
                              controller: _model.choiceChipsValueController ??=
                                  FormFieldController<List<String>>([]),
                              wrapped: true,
                            ),
                          ),
                        ),
                      ),

                      // Products
                      _isLoading
                          ? Container(
                              height: 210,
                              child: Center(
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    theme.primary,
                                  ),
                                  strokeWidth: 2,
                                ),
                              ),
                            )
                          : _filteredProducts.isEmpty
                              ? Container(
                                  height: 210,
                                  child: const Center(
                                    child: NoProductsFoundWidget(),
                                  ),
                                )
                              : Container(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      12, 0, 12, 0),
                                  child: GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        const SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      crossAxisSpacing: 0,
                                      mainAxisSpacing: 0,
                                      childAspectRatio: 0.44,
                                    ),
                                    itemCount: _filteredProducts.length,
                                    itemBuilder: (context, index) {
                                      final item = _filteredProducts[index];
                                      return Container(
                                        margin: const EdgeInsets.all(0),
                                        child: BrowseItemWidget(
                                          key: Key(
                                              'Keyrf7_${index}_of_${_filteredProducts.length}'),
                                          name:
                                              getJsonField(item, r'''$.name''')
                                                  .toString(),
                                          price: getJsonField(
                                              item, r'''$.price'''),
                                          description: getJsonField(
                                                  item, r'''$.description''')
                                              .toString(),
                                          imagePath: getJsonField(
                                                  item, r'''$.image_path''')
                                              .toString(),
                                          onImageTap: () {},
                                          onFavoriteTap: (isFavorite) {},
                                          supplierName: 'rtrtr',
                                          supplierLocation: 'trtr',
                                          supplierImage: '',
                                           quantity: 0,
                                            category: getJsonField(
                                                  item, r'''$.category''')
                                              .toString(),
                                    
                                        ),
                                      );
                                    },
                                  ),
                                ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 24.0),
                       
                      ),
                    ],
                  ),
                ),
              ),
              CustomerNavBarWidget(page: 'explore'),
            ],
          ),
        ),
      ),
    );
  }
}
