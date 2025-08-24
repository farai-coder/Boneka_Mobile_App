import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/api_calls.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/offer/offer_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_offers_found/no_offers_found_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'offers_model.dart';
export 'offers_model.dart';

/// create a page for my orders mark orders as complete.
///
/// they can be deleted also add app bar with notification bell, theme
/// switcher, log out button, also a navbar with home, requests, my orders and
/// profile the active tab is my orders
class OffersWidget extends StatefulWidget {
  const OffersWidget({super.key});

  static String routeName = 'Offers';
  static String routePath = '/offers';

  @override
  State<OffersWidget> createState() => _OffersWidgetState();
}

class _OffersWidgetState extends State<OffersWidget> {
  late OffersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OffersModel());
    FFAppState().update(() {
      FFAppState().supplierPagePath = OffersWidget.routePath;
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }
  final currentUser = FFAppState().currentUser;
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
                    child: FutureBuilder<ApiCallResponse>(
                      future: GetSupplierOffersCall().call(
                        supplierId: currentUser?.userId ?? '',
                      ),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator());
                        }

                        if (snapshot.hasError || !snapshot.hasData) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: theme.primary.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.search_off_rounded,
                                    size: 48,
                                    color: theme.primary,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'No Offers Found',
                                  style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryText,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40),
                                  child: Text(
                                    'You don\'t have offers yet!',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: theme.secondaryText,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                              ],
                            ),
                          );
                        }
                        print(snapshot.data!.jsonBody);
                        final offers = (snapshot.data!.jsonBody as List?)
                                ?.cast<Map<String, dynamic>>() ??
                            [];

                        if (offers.isEmpty) {
                          return Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 120,
                                  height: 120,
                                  decoration: BoxDecoration(
                                    color: theme.primary.withOpacity(0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.search_off_rounded,
                                    size: 48,
                                    color: theme.primary,
                                  ),
                                ),
                                const SizedBox(height: 24),
                                Text(
                                  'No Offers Found',
                                  style: GoogleFonts.inter(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                    color: theme.primaryText,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 40),
                                  child: Text(
                                    'You don\'t have offers yet!',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: 14,
                                      fontWeight: FontWeight.normal,
                                      color: theme.secondaryText,
                                      height: 1.5,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                              ],
                            ),
                          );
                        }

                        return SingleChildScrollView(
                          child: Column(
                            children: [
                              ...offers.reversed.map((offer) => OfferWidget(
                                    productName:
                                        offer['request_title']?.toString() ??
                                            '',
                                    productDescription:
                                        offer['request_description']
                                                ?.toString() ??
                                            '',
                                    initialPrice:
                                        (offer['request_initial_price'] as num?)
                                                ?.toDouble() ??
                                            0.0,
                                    proposedPrice:
                                        (offer['proposed_price'] as num?)
                                                ?.toDouble() ??
                                            0.0,
                                    status: offer['status']?.toString() ??
                                        'pending',
                                    customerName:
                                        offer['customer_name']?.toString() ??
                                            '',
                                    customerProfilePic:
                                        offer['customer_profile_pic']
                                                ?.toString() ??
                                            '',
                                    deliveryDate:
                                        offer['delivery_date']?.toString() ??
                                            '',
                                    message: offer['message']?.toString() ?? '',
                                    supplier_name: '',
                                  )),
                              SizedBox(height: 100),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  wrapWithModel(
                    model: _model.businessNavBarModel,
                    updateCallback: () => safeSetState(() {}),
                    child: BusinessNavBarWidget(
                      page: 'offers',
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
