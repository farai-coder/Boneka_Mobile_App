import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/backend/api_requests/api_calls.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/supplier_negotiate/supplier_negotiate_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_requests_found/no_requests_found_widget.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'requests_model.dart';
export 'requests_model.dart';

/// Requests	List of customer product requests relevant to what the supplier
/// sells.
///
/// Tap to view, respond, or negotiate reject or accept. the request has
/// inittial price and description, also add app bar with notification bell,
/// theme switcher, log out button, also a navbar with home, requests, my
/// orders and profile the active tab is request, also add a status bar on
/// each request will loading amptying showing that the request is expiring
class RequestsWidget extends StatefulWidget {
  const RequestsWidget({super.key});

  static String routeName = 'Requests';
  static String routePath = '/requests';

  @override
  State<RequestsWidget> createState() => _RequestsWidgetState();
}

class _RequestsWidgetState extends State<RequestsWidget> {
  late RequestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RequestsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.apiResultfg2 = await BonekaGroup.getRequestsCall.call();

      _model.response22 = await actions.isBodyNonEmptyList(
        (_model.apiResultfg2?.jsonBody ?? ''),
      );
      if (_model.response22!) {
        _model.isRequestsFound = true;
        safeSetState(() {});
      } else {
        _model.isRequestsFound = false;
        safeSetState(() {});
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ApiCallResponse>(
      future: BonekaGroup.getRequestsCall.call(),
      builder: (context, snapshot) {
        // Customize what your widget looks like when it's loading.
        if (!snapshot.hasData) {
          return Scaffold(
            backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
            body: Center(
              child: SizedBox(
                width: 50.0,
                height: 50.0,
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(
                    FlutterFlowTheme.of(context).primary,
                  ),
                ),
              ),
            ),
          );
        }
        final requestsGetRequestsResponse = snapshot.data!;

        return Scaffold(
          key: scaffoldKey,
          backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
          body: SafeArea(
            top: true,
            child: Stack(
              alignment: AlignmentDirectional(0.0, -1.0),
              children: [
                Column(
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
                            FutureBuilder<ApiCallResponse>(
                              future: _model.savingRequests(
                                requestFn: () =>
                                    BonekaGroup.getRequestsCall.call(),
                              ),
                              builder: (context, snapshot) {
                                // Customize what your widget looks like when it's loading.
                                if (!snapshot.hasData) {
                                  return Center(
                                    child: SizedBox(
                                      width: 50.0,
                                      height: 50.0,
                                      child: CircularProgressIndicator(
                                        valueColor:
                                            AlwaysStoppedAnimation<Color>(
                                          FlutterFlowTheme.of(context).primary,
                                        ),
                                      ),
                                    ),
                                  );
                                }
                                final listViewGetRequestsResponse =
                                    snapshot.data!;

                                return Builder(
                                  builder: (context) {
                                    final requests = listViewGetRequestsResponse
                                        .jsonBody
                                        .toList();

                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: requests.length,
                                      itemBuilder: (context, requestsIndex) {
                                        final requestsItem =
                                            requests[requestsIndex];
                                        return Visibility(
                                          visible: listViewGetRequestsResponse
                                              .succeeded,
                                          child: SupplierNegotiateWidget(
                                            key: Key(
                                                'Key1vx_${requestsIndex}_of_${requests.length}'),
                                            price: getJsonField(
                                              requestsItem,
                                              r'''$.offer_price''',
                                            ),
                                            title: getJsonField(
                                              requestsItem,
                                              r'''$.title''',
                                            ).toString(),
                                            description: getJsonField(
                                              requestsItem,
                                              r'''$.description''',
                                            ).toString(),
                                            imagePath: getJsonField(
                                              requestsItem,
                                              r'''$.image_path''',
                                            ).toString(),

                                            quantity: getJsonField(
                                              requestsItem,
                                              r'''$.quantity''',
                                            ),
                                            id: getJsonField(
                                                requestsItem,
                                                r'''$.id''',
                                              )
        
                                          ),
                                        );
                                      },
                                    );
                                  },
                                );
                              },
                            ),
                            if (_model.isRequestsFound == false)
                              wrapWithModel(
                                model: _model.noRequestsFoundModel,
                                updateCallback: () => safeSetState(() {}),
                                child: NoRequestsFoundWidget(),
                              ),
                          ]
                              .divide(SizedBox(height: 16.0))
                              .addToStart(SizedBox(height: 16.0))
                              .addToEnd(SizedBox(height: 100.0)),
                        ),
                      ),
                    ),
                    wrapWithModel(
                      model: _model.businessNavBarModel,
                      updateCallback: () => safeSetState(() {}),
                      child: BusinessNavBarWidget(
                        page: 'requests',
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
