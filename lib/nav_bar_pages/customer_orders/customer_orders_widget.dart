import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/api_calls.dart';

import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';
import '/components/order/order_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_orders_found/no_orders_found_widget.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'customer_orders_model.dart';
export 'customer_orders_model.dart';

/// create a page for my orders mark orders as complete.
///
/// they can be deleted also add app bar with notification bell, theme
/// switcher, log out button, also a navbar with home, requests, my orders and
/// profile the active tab is my orders
class CustomerOrdersWidget extends StatefulWidget {
  const CustomerOrdersWidget({super.key});

  static String routeName = 'CustomerOrders';
  static String routePath = '/customerOrders';

  @override
  State<CustomerOrdersWidget> createState() => _CustomerOrdersWidgetState();
}

class _CustomerOrdersWidgetState extends State<CustomerOrdersWidget> {
  late CustomerOrdersModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomerOrdersModel());
    FFAppState().update(() {
      FFAppState().customerPagePath = CustomerOrdersWidget.routePath;
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentUser = FFAppState().currentUser;
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  wrapWithModel(
                    model: _model.appBarModel,
                    updateCallback: () => setState(() {}),
                    child: AppBarWidget(),
                  ),
                  Expanded(
                    child: FutureBuilder<ApiCallResponse>(
                      future: GetCustomerOrdersCall().call(
                        userId: currentUser?.userId ?? '',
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
                                  'No Orders Found',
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
                                    'You don\'t orders yet!',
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

                        final orders = (snapshot.data!.jsonBody as List?)
                                ?.cast<Map<String, dynamic>>() ??
                            [];

                        if (orders.isEmpty) {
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
                                  'No Orders Found',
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
                                    'You don\'t orders yet!',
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
                              ...orders.reversed.map((order) => OrderWidget(
                                    // Add .reversed here
                                    orderId:
                                        order['order_id']?.toString() ?? '',
                                    orderNumber:
                                        order['order_number']?.toString() ?? '',
                                    description: order['request_description']
                                            ?.toString() ??
                                        '',
                                    price:
                                        order['agreed_price']?.toString() ?? '',
                                    date:
                                        order['date_ordered']?.toString() ?? '',
                                    imagePath:
                                        order['image_path']?.toString() ?? '',
                                    status: order['status']?.toString() ?? '',
                                    customerName:
                                        order['supplier_name']?.toString() ??
                                            '',
                                    supplierName:
                                        order['supplier_name']?.toString() ??
                                            '',
                                    supplierImage:
                                        order['supplier_profile_pic_path']
                                                ?.toString() ??
                                            '',
                                    supplierRating: order['supplier_rating'] !=
                                            null
                                        ? double.tryParse(
                                            order['supplier_rating'].toString())
                                        : null,
                                    supplierPhone:
                                        order['supplier_phone_number']
                                                ?.toString() ??
                                            '',
                                  )),
                              const SizedBox(height: 100),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
              wrapWithModel(
                model: _model.customerNavBarModel,
                updateCallback: () => setState(() {}),
                child: CustomerNavBarWidget(page: 'orders'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
