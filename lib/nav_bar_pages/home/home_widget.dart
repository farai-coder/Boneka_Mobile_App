import 'package:boneka/components/suppliers_viewed/suppliers_viewed_model.dart';
import 'package:boneka/nav_bar_pages/customer_requests/customer_requests_widget.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/suppliers_viewed/suppliers_viewed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_activity_found/no_activity_found_widget.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'home_model.dart';
export 'home_model.dart';

/// create a home page with bottom tabs home, my requests, tracking, profile
/// on top suppose to have notification bell, theme switcher, log out button,
/// its suppose to have a a filter saying what are you looking for , a button
/// to post  a request or browse items as its contents
class HomeWidget extends StatefulWidget {
  const HomeWidget({super.key});

  static String routeName = 'Home';
  static String routePath = '/home';
  

  @override
  State<HomeWidget> createState() => _HomeWidgetState();
}

class _HomeWidgetState extends State<HomeWidget> {
  late HomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();
  
  bool refreshTrigger = false;
  
  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => HomeModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }
  

  @override
  Widget build(BuildContext context) {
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
              wrapWithModel(
                model: _model.appBarModel,
                updateCallback: () => safeSetState(() {}),
                child: AppBarWidget(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        children: [
                          // Post Request Button
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: FlutterFlowTheme.of(context)
                                        .primary
                                        .withOpacity(0.2),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  )
                                ],
                              ),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  final result = await context
                                      .pushNamed(PostRequestWidget.routeName);
                                  if (result == true) {
                                    setState(() {
                                      _model.suppliersViewedModel = createModel(
                                        context,
                                        () => SuppliersViewedModel(),
                                      );
                                      refreshTrigger = !refreshTrigger;
                                    });
                                  }
                                },
                                text: 'Post Request',
                                icon: Icon(
                                  Icons.add_rounded,
                                  size: 20,
                                ),
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 52,
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  iconPadding: EdgeInsets.only(right: 8),
                                  iconColor: Colors.white,
                                  color: FlutterFlowTheme.of(context).primary,
                                  textStyle: GoogleFonts.interTight(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                    letterSpacing: 0.5,
                                  ),
                                  elevation: 0,
                                  borderSide: BorderSide.none,
                                  borderRadius: BorderRadius.circular(12),
                                  hoverColor: FlutterFlowTheme.of(context)
                                      .primary
                                      .withOpacity(0.9),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: 16),

                          // Browse Items Button
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.05),
                                    blurRadius: 8,
                                    offset: Offset(0, 2),
                                  )
                                ],
                              ),
                              child: FFButtonWidget(
                                onPressed: () async {
                                  context
                                      .pushNamed(BrowseItemsWidget.routeName);
                                },
                                text: 'Browse Items',
                                icon: Icon(
                                  Icons.search_rounded,
                                  size: 20,
                                ),
                                options: FFButtonOptions(
                                  width: double.infinity,
                                  height: 52,
                                  padding: EdgeInsets.symmetric(horizontal: 20),
                                  iconPadding: EdgeInsets.only(right: 8),
                                  iconColor:
                                      FlutterFlowTheme.of(context).primary,
                                  color: Colors.white,
                                  textStyle: GoogleFonts.interTight(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.5,
                                  ),
                                  elevation: 0,
                                  borderSide: BorderSide(
                                    color: FlutterFlowTheme.of(context)
                                        .primary
                                        .withOpacity(0.3),
                                    width: 1.5,
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                  hoverColor: FlutterFlowTheme.of(context)
                                      .primaryBackground,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Align(
                        alignment: AlignmentDirectional(0, 0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(10, 5, 10, 5),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Recent Activity',
                                style: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .override(
                                      font: GoogleFonts.interTight(
                                        fontWeight: FontWeight.w600,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w600,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                              ),
                              Text(
                                'View All',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.w500,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(10, 5, 10, 5),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          // onTap: () async {
                          //   await context.pushNamed(
                          //     CustomerRequestsWidget.routeName,
                          //     queryParameters: {
                          //       'requestId': serializeParam(
                          //         'your-actual-request-id-here', // Replace with actual request ID
                          //         ParamType.String,
                          //       ),
                          //     },
                          //   );
                          // },
                          child: wrapWithModel(
                            model: _model.suppliersViewedModel,
                            updateCallback: () => safeSetState(() {}),
                            child: SuppliersViewedWidget(
                              refreshTrigger: refreshTrigger,),
                          ),
                        ),
                      ),
                      // wrapWithModel(
                      //   model: _model.noActivityFoundModel,
                      //   updateCallback: () => safeSetState(() {}),
                      //   child: NoActivityFoundWidget(),
                      // ),
                    ]
                        .divide(SizedBox(height: 16))
                        .addToStart(SizedBox(height: 16))
                        .addToEnd(SizedBox(height: 100)),
                  ),
                ),
              ),
              wrapWithModel(
                model: _model.customerNavBarModel,
                updateCallback: () => safeSetState(() {}),
                child: CustomerNavBarWidget(
                  page: 'home',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
