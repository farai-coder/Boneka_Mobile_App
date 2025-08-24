import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_accepted_request/customer_accepted_request_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/customer_rejected_request/customer_rejected_request_widget.dart';
import '/components/suppliers_viewed/suppliers_viewed_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_requests_found/no_requests_found_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'my_requests_model.dart';
export 'my_requests_model.dart';

/// create my requests page include the app bar and the navbar,
/// suppose to show your first initial price, description of product then
/// supplier response showing if they acceptaded or rejected the offer or
/// counter the offer suppose to show the distance of the supplier eta, and
/// availability, the customer can either accept on reject the response from
/// suppliers,
class MyRequestsWidget extends StatefulWidget {
  const MyRequestsWidget({
    super.key,
    String? role,
  }) : this.role = role ?? 'customer';

  final String role;

  static String routeName = 'MyRequests';
  static String routePath = '/myRequests';

  @override
  State<MyRequestsWidget> createState() => _MyRequestsWidgetState();
}

class _MyRequestsWidgetState extends State<MyRequestsWidget> {
  late MyRequestsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MyRequestsModel());
    FFAppState().update(() {
      FFAppState().currentPagePath = MyRequestsWidget.routePath;
    });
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
          child: Stack(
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
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            child: wrapWithModel(
                              model: _model.suppliersViewedModel,
                              updateCallback: () => safeSetState(() {}),
                              child: SuppliersViewedWidget(),
                            ),
                          ),
                          wrapWithModel(
                            model: _model.customerRejectedRequestModel,
                            updateCallback: () => safeSetState(() {}),
                            child: CustomerRejectedRequestWidget(
                              supplierName: 'Techno',
                            ),
                          ),
                          wrapWithModel(
                            model: _model.customerAcceptedRequestModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: CustomerAcceptedRequestWidget(productName: '',status: '', initialPrice: 0, offeredPrice: 0, productDescription: '', supplierName: '', deliveryDate: '', category: '', quantity: '', id: '',),
                          ),
                          wrapWithModel(
                            model: _model.customerAcceptedRequestModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: CustomerAcceptedRequestWidget(productName: '', status: '',initialPrice: 0, offeredPrice: 0, productDescription: '', supplierName: '', deliveryDate: '', category: '', quantity: '', id: '',),
                          ),
                          // wrapWithModel(
                          //   model: _model.noRequestsFoundModel,
                          //   updateCallback: () => safeSetState(() {}),
                          //   child: NoRequestsFoundWidget(),
                          // ),
                        ]
                            .divide(SizedBox(height: 16.0))
                            .addToStart(SizedBox(height: 16.0))
                            .addToEnd(SizedBox(height: 100.0)),
                      ),
                    ),
                  ),
                  wrapWithModel(
                    model: _model.customerNavBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: CustomerNavBarWidget(
                      page: 'myrequest',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
