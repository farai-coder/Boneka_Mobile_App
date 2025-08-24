import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:boneka/backend/api_requests/api_calls.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/customer_nav_bar/customer_nav_bar_widget.dart';

class MyDeliveriesWidget extends StatefulWidget {
  const MyDeliveriesWidget({super.key});

  static String routeName = 'MyDeliveries';
  static String routePath = '/myDeliveries';

  @override
  State<MyDeliveriesWidget> createState() => _MyDeliveriesWidgetState();
}

class _MyDeliveriesWidgetState extends State<MyDeliveriesWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    FFAppState().update(() {
      FFAppState().customerPagePath = MyDeliveriesWidget.routePath;
    });
  }

  @override
  void dispose() {
    super.dispose();
  }

  Widget _buildDeliveryItem({
    required String? deliveryId,
    required String? orderId,
    required String? itemName,
    required String? description,
    required String? status,
    required String? estimatedDeliveryDate,
  }) {
    final theme = FlutterFlowTheme.of(context);
    final isInTransit = status?.toLowerCase().contains('transit') ?? false;
    final isOutForDelivery =
        status?.toLowerCase().contains('out for delivery') ?? false;

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text('Order #$orderId',
                      style: theme.bodySmall.copyWith(
                        color: theme.secondaryText,
                      )),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(status, theme),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(status ?? '',
                      style: theme.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      )),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(itemName ?? '',
                style: GoogleFonts.inter(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: theme.primaryText,
                )),
            const SizedBox(height: 8),
            Text(description ?? '',
                style: theme.bodySmall.copyWith(height: 1.4)),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.calendar_today_outlined,
                    size: 16, color: theme.secondaryText),
                const SizedBox(width: 8),
                Text('Estimated: $estimatedDeliveryDate',
                    style: theme.bodySmall),
              ],
            ),
            const SizedBox(height: 16),
            if (isInTransit || isOutForDelivery)
              FFButtonWidget(
                onPressed: () {
                  context.push('/businessLocation');
                },
                text: 'Track Delivery',
                icon: const Icon(Icons.location_on_outlined, size: 16),
                options: FFButtonOptions(
                  width: double.infinity,
                  height: 40,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  color: theme.primary,
                  textStyle: theme.titleSmall.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                  elevation: 0,
                  borderSide: const BorderSide(color: Colors.transparent),
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            if (!isInTransit && !isOutForDelivery)
              Align(
                alignment: Alignment.centerRight,
                child: FFButtonWidget(
                  onPressed: () {
                    // Mark as delivered button - no action
                  },
                  text: 'Mark as Delivered',
                  options: FFButtonOptions(
                    width: 150,
                    height: 40,
                    color: theme.primary,
                    textStyle: theme.titleSmall.copyWith(color: Colors.white),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String? status, FlutterFlowTheme theme) {
    switch (status?.toLowerCase()) {
      case 'in transit':
        return Colors.orange;
      case 'out for delivery':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      default:
        return theme.secondaryText;
    }
  }

  Future<ApiCallResponse> getCustomerDeliveries(
      {required String userId}) async {
    await Future.delayed(const Duration(seconds: 2));
    final mockData = [
      {
        "delivery_id": "1",
        "order_id": "101",
        "item_name": "Custom Doll",
        "description": "Doll with brown hair and blue eyes, 12 inches tall.",
        "status": "In Transit",
        "estimated_delivery_date": "Aug 20, 2025",
      },
      {
        "delivery_id": "2",
        "order_id": "102",
        "item_name": "Teddy Bear",
        "description": "Large teddy bear, black color, premium quality.",
        "status": "Out for Delivery",
        "estimated_delivery_date": "Today, by 5 PM",
      },
      {
        "delivery_id": "3",
        "order_id": "103",
        "item_name": "Wooden Puzzle Set",
        "description": "Educational puzzle for kids, 50 pieces.",
        "status": "Delivered",
        "estimated_delivery_date": "Aug 15, 2025",
      },
    ];
    return ApiCallResponse(jsonBody: mockData, statusCode: 200);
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
                children: [
                  AppBarWidget(),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                    child: Row(
                      children: [
                        Text('My Deliveries',
                            style: GoogleFonts.inter(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: theme.primaryText,
                            )),
                      ],
                    ),
                  ),
                  Expanded(
                    child: FutureBuilder<ApiCallResponse>(
                      future:
                          getCustomerDeliveries(userId: currentUser!.userId),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                        if (snapshot.hasError || !snapshot.hasData) {
                          return _buildEmptyState();
                        }

                        // Force showing empty state always
                        return _buildEmptyState();
                      },
                    ),
                  ),
                ],
              ),
              CustomerNavBarWidget(page: 'deliveries'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    final theme = FlutterFlowTheme.of(context);
    return RefreshIndicator(
      onRefresh: () async {
        setState(() {});
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.8,
          child: Center(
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
                  child: Icon(Icons.local_shipping_outlined,
                      size: 48, color: theme.primary),
                ),
                const SizedBox(height: 24),
                Text('No Deliveries Found',
                    style: GoogleFonts.inter(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: theme.primaryText,
                    )),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40),
                  child: Text(
                    'You don\'t have any deliveries yet! Check back later.',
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
                FFButtonWidget(
                  onPressed: () => setState(() {}),
                  text: 'Refresh',
                  icon: const Icon(Icons.refresh, size: 16),
                  options: FFButtonOptions(
                    width: 120,
                    height: 40,
                    color: theme.primary,
                    textStyle: theme.titleSmall.copyWith(color: Colors.white),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CurrentUser {
  final String userId;
  CurrentUser({required this.userId});
}

class ApiCallResponse {
  final dynamic jsonBody;
  final int statusCode;
  ApiCallResponse({this.jsonBody, this.statusCode = 200});
}
