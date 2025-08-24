// lib/pages/supplier_deliveries/supplier_deliveries_widget.dart

import 'package:boneka/app_state.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';

class SupplierDeliveriesWidget extends StatefulWidget {
  const SupplierDeliveriesWidget({super.key});

  static String routeName = 'SupplierDeliveries';
  static String routePath = '/supplierDeliveries';

  @override
  State<SupplierDeliveriesWidget> createState() =>
      _SupplierDeliveriesWidgetState();
}

class _SupplierDeliveriesWidgetState extends State<SupplierDeliveriesWidget> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  final List<Map<String, dynamic>> _deliveries = [];

  @override
  void initState() {
    super.initState();
    _loadDeliveries();
    FFAppState().update(() {
      FFAppState().supplierPagePath = SupplierDeliveriesWidget.routePath;
    });
  }

  Future<void> _loadDeliveries() async {
    // Simulate API call
    await Future.delayed(const Duration(seconds: 1));
    setState(() {
      _deliveries.clear();
      // 🔴 Instead of adding mock data, keep empty to always show "No Deliveries Found"
    });
  }

  void _updateDeliveryStatus(String deliveryId, String newStatus) {
    setState(() {
      final index =
          _deliveries.indexWhere((d) => d['delivery_id'] == deliveryId);
      if (index != -1) {
        _deliveries[index]['status'] = newStatus;

        if (newStatus == 'Delivered') {
          _deliveries[index]['delivery_date'] =
              'Delivered on ${DateTime.now().toString().split(' ')[0]}';
        } else if (newStatus == 'Dispatched') {
          _deliveries[index]['delivery_date'] =
              'Dispatched - ETA: ${DateTime.now().add(const Duration(days: 2)).toString().split(' ')[0]}';
        }
      }
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Delivery $deliveryId status updated to $newStatus'),
        backgroundColor: Colors.green,
      ),
    );
  }

  Widget _buildDeliveryItem(Map<String, dynamic> delivery) {
    final theme = FlutterFlowTheme.of(context);
    final isReadyForDispatch = delivery['status'] == 'Ready for Dispatch';
    final isDispatched = delivery['status'] == 'Dispatched';
    final isInWarehouse = delivery['status'] == 'In Warehouse';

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
            /// Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Order #${delivery['order_id']}',
                  style: theme.titleMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(delivery['status']),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    delivery['status'],
                    style: theme.bodySmall.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            /// Item
            Text(
              delivery['item_name'],
              style: GoogleFonts.inter(
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),

            /// Customer
            Text(
              'Customer: ${delivery['customer_name']}',
              style: theme.bodyMedium,
            ),
            const SizedBox(height: 8),

            /// Contact
            Row(
              children: [
                Icon(Icons.phone_outlined,
                    size: 16, color: theme.secondaryText),
                const SizedBox(width: 8),
                Text(
                  delivery['contact'],
                  style: theme.bodySmall,
                ),
              ],
            ),
            const SizedBox(height: 8),

            /// Address
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.location_on_outlined,
                    size: 16, color: theme.secondaryText),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    delivery['address'],
                    style: theme.bodySmall,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            /// Footer row with date and action buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_today_outlined,
                        size: 16, color: theme.secondaryText),
                    const SizedBox(width: 8),
                    Text(
                      delivery['delivery_date'],
                      style: theme.bodySmall,
                    ),
                  ],
                ),
                Row(
                  children: [
                    if (isInWarehouse)
                      FFButtonWidget(
                        onPressed: () => _updateDeliveryStatus(
                            delivery['delivery_id'], 'Ready for Dispatch'),
                        text: 'Ready',
                        options: FFButtonOptions(
                          width: 100,
                          height: 36,
                          color: Colors.orange[300],
                          textStyle: theme.labelMedium.copyWith(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    if (isReadyForDispatch)
                      FFButtonWidget(
                        onPressed: () => _updateDeliveryStatus(
                            delivery['delivery_id'], 'Dispatched'),
                        text: 'Dispatch',
                        options: FFButtonOptions(
                          width: 100,
                          height: 36,
                          color: Colors.blue,
                          textStyle: theme.labelMedium.copyWith(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    if (isDispatched)
                      FFButtonWidget(
                        onPressed: () => _updateDeliveryStatus(
                            delivery['delivery_id'], 'Delivered'),
                        text: 'Delivered',
                        options: FFButtonOptions(
                          width: 100,
                          height: 36,
                          color: Colors.green,
                          textStyle: theme.labelMedium.copyWith(
                            color: Colors.white,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Ready for Dispatch':
        return Colors.orange;
      case 'Dispatched':
        return Colors.blue;
      case 'Delivered':
        return Colors.green;
      case 'In Warehouse':
        return Colors.grey;
      default:
        return Colors.purple;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Scaffold(
      key: scaffoldKey,
      backgroundColor: theme.primaryBackground,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                /// App bar
                AppBarWidget(),

                /// Deliveries list
                Expanded(
                  child: _deliveries.isEmpty
                      ? RefreshIndicator(
                          onRefresh: _loadDeliveries,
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
                                    Text(
                                      'No Deliveries Found',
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
                                        textStyle: theme.titleSmall
                                            .copyWith(color: Colors.white),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        )
                      : RefreshIndicator(
                          onRefresh: _loadDeliveries,
                          child: ListView.builder(
                            padding: const EdgeInsets.only(bottom: 100),
                            itemCount: _deliveries.length,
                            itemBuilder: (context, index) {
                              return _buildDeliveryItem(_deliveries[index]);
                            },
                          ),
                        ),
                ),

                /// Bottom Nav Bar
                BusinessNavBarWidget(page: 'deliveries'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
