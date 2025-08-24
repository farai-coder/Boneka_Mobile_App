import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/supplier_negotiate/supplier_negotiate_widget.dart';
import '/components/trending_demand/trending_demand_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'business_home_model.dart';
export 'business_home_model.dart';

class BusinessHomeWidget extends StatefulWidget {
  const BusinessHomeWidget({super.key});

  static String routeName = 'BusinessHome';
  static String routePath = '/businessHome';

  @override
  State<BusinessHomeWidget> createState() => _BusinessHomeWidgetState();
}

class _BusinessHomeWidgetState extends State<BusinessHomeWidget> {
  late BusinessHomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BusinessHomeModel());

    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.getRequestsRepsonse = await BonekaGroup.getRequestsCall.call();
      _model.response = await actions.isBodyNonEmptyList(
        (_model.getRequestsRepsonse?.jsonBody ?? ''),
      );
      if (_model.response!) {
        _model.isRequestsFound = false;
        safeSetState(() {});
      } else {
        _model.isRequestsFound = true;
        safeSetState(() {});
      }
    });
    FFAppState().update(() {
      FFAppState().supplierPagePath = BusinessHomeWidget.routePath;
    });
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
        body: SafeArea(
          top: true,
          child: Column(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              // App Bar
              wrapWithModel(
                model: _model.appBarModel,
                updateCallback: () => safeSetState(() {}),
                child: AppBarWidget(),
              ),

              // Main Content
              Expanded(
                child: SingleChildScrollView(
                  physics: BouncingScrollPhysics(),
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // Header Section
                      Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              FlutterFlowTheme.of(context).primaryBackground,
                              FlutterFlowTheme.of(context).secondaryBackground,
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 8,
                              offset: Offset(0, 4),
                            )
                          ],
                        ),
                        padding: EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Welcome Back,',
                              style: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .override(
                                    fontFamily: 'Inter',
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    fontSize: 16,
                                  ),
                            ),
                            Text(
                              FFAppState().currentUser?.businessName ??
                                  'Business',
                              style: FlutterFlowTheme.of(context)
                                  .headlineMedium
                                  .override(
                                    fontFamily: 'InterTight',
                                    fontWeight: FontWeight.w600,
                                    fontSize: 24,
                                  ),
                            ),
                            SizedBox(height: 16),
                            Container(
                              padding: EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).primary,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.notifications_active,
                                    color: Colors.white,
                                    size: 24,
                                  ),
                                  SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      'New Requests from Nearby Customers',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Inter',
                                            color: Colors.white,
                                            fontWeight: FontWeight.w600,
                                          ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 24),

                      // Requests List
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: FutureBuilder<ApiCallResponse>(
                          future: _model.requests(
                            requestFn: () => BonekaGroup.getRequestsCall.call(
                              userId: userId,
                            ),
                          ),
                          builder: (context, snapshot) {
                            // Loading state
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return Container(
                                padding: EdgeInsets.all(32),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      height: 80,
                                      width: 80,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 3,
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 24),
                                    Text(
                                      'Looking for nearby customer requests',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Inter',
                                            fontSize: 16,
                                          ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'We\'re scanning your area for potential customers',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            fontFamily: 'Inter',
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            // Error state
                            if (snapshot.hasError) {
                              return Container(
                                padding: EdgeInsets.all(32),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.error_outline,
                                      color: FlutterFlowTheme.of(context).error,
                                      size: 48,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'Couldn\'t load requests',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Inter',
                                            fontSize: 16,
                                          ),
                                    ),
                                    SizedBox(height: 8),
                                    FFButtonWidget(
                                      onPressed: () {
                                        setState(() {});
                                      },
                                      text: 'Try Again',
                                      options: FFButtonOptions(
                                        width: 120,
                                        height: 40,
                                        padding: EdgeInsets.zero,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        textStyle: FlutterFlowTheme.of(context)
                                            .titleSmall
                                            .override(
                                              fontFamily: 'Inter',
                                              color: Colors.white,
                                            ),
                                        borderSide: BorderSide(
                                          color: Colors.transparent,
                                          width: 1,
                                        ),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            final response = snapshot.data!;

                            // Empty state
                            if (!response.succeeded ||
                                response.jsonBody == null ||
                                (response.jsonBody is List &&
                                    response.jsonBody.isEmpty)) {
                              return Container(
                                padding: EdgeInsets.all(32),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.search_off,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      size: 48,
                                    ),
                                    SizedBox(height: 16),
                                    Text(
                                      'No requests found nearby',
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            fontFamily: 'Inter',
                                            fontSize: 16,
                                          ),
                                    ),
                                    SizedBox(height: 8),
                                    Text(
                                      'Check back later or expand your service area',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .override(
                                            fontFamily: 'Inter',
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryText,
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            }

                            // Success state with data
                            final requests = response.jsonBody.toList();
                            return Column(
                              children: [
                                ...List.generate(requests.length,
                                    (requestsIndex) {
                                  final requestsItem = requests[requestsIndex];
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 16),
                                    child: SupplierNegotiateWidget(
                                      key: Key(
                                          'Keyb9w_${requestsIndex}_of_${requests.length}'),
                                       price: getJsonField(requestsItem,
                                              r'''$.offer_price''')
                                          .toDouble(),
                                      title: getJsonField(
                                              requestsItem, r'''$.title''')
                                          .toString(),
                                      description: valueOrDefault<String>(
                                        getJsonField(requestsItem,
                                                r'''$.description''')
                                            ?.toString(),
                                        'Description',
                                      ),
                                      imagePath: getJsonField(
                                              requestsItem, r'''$.imagePath''')
                                          .toString(),
                                      quantity: getJsonField(
                                          requestsItem, r'''$.quantity''').toInt(),
                                      id: getJsonField(
                                              requestsItem, r'''$.id''')
                                          .toString(),
                                    ),
                                  );
                                }),
                              ],
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom Navigation Bar
              wrapWithModel(
                model: _model.businessNavBarModel,
                updateCallback: () => safeSetState(() {}),
                child: BusinessNavBarWidget(
                  page: 'supplierhome',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
