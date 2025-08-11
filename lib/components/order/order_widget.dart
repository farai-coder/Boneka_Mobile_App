import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Import the intl package for date formatting

import 'order_model.dart';
export 'order_model.dart';

// Assuming you have an API call for updating order status.
// Make sure to replace 'backend/api_requests/api_calls.dart' with your actual path
// and 'UpdateOrderStatusCall' with your actual API call class.
import 'package:boneka/backend/api_requests/api_calls.dart';

class OrderWidget extends StatefulWidget {
  const OrderWidget({
    super.key,
    required this.orderId,
    required this.orderNumber,
    required this.description,
    required this.price,
    required this.date,
    required this.imagePath,
    required this.status,
    required this.customerName,
  });

  final String? orderId;
  final String? orderNumber;
  final String? description;
  final String? price;
  final String? date;
  final String? imagePath;
  final String? status;
  final String? customerName;

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  late OrderModel _model;
  late String _currentStatus; // State variable to manage the order status

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrderModel());
    _currentStatus =
        widget.status ?? 'Unknown status'; // Initialize with passed status
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Attempt to parse the date string and format it
    String formattedDate = 'Unknown date';
    if (widget.date != null && widget.date!.isNotEmpty) {
      try {
        DateTime parsedDate = DateTime.parse(widget.date!);
        formattedDate = DateFormat('MMM d, yyyy h:mm a').format(parsedDate);
      } catch (e) {
        print('Error parsing date: ${widget.date} - $e');
      }
    }

    // Determine status badge color dynamically
    Color statusBackgroundColor;
    Color statusTextColor;
    switch (_currentStatus.toLowerCase()) {
      case 'placed':
        statusBackgroundColor =
            FlutterFlowTheme.of(context).tertiary; // Example: Blue for placed
        statusTextColor = FlutterFlowTheme.of(context).info;
        break;
      case 'delivered':
        statusBackgroundColor = FlutterFlowTheme.of(context)
            .success; // Example: Green for delivered
        statusTextColor = FlutterFlowTheme.of(context).primaryBackground;
        break;
      case 'cancelled':
        statusBackgroundColor =
            FlutterFlowTheme.of(context).error; // Example: Red for cancelled
        statusTextColor = FlutterFlowTheme.of(context).primaryBackground;
        break;
      // Add other statuses as needed (e.g., 'processing', 'shipped')
      default:
        statusBackgroundColor =
            FlutterFlowTheme.of(context).alternate; // Default grey
        statusTextColor = FlutterFlowTheme.of(context).secondaryText;
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: FlutterFlowTheme.of(context).secondaryBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: FlutterFlowTheme.of(context).alternate,
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- Status Badge and Order Number Row (Top Section) ---
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Order #${widget.orderNumber ?? 'N/A'}',
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FontWeight.w600,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .fontStyle,
                            ),
                            color: FlutterFlowTheme.of(context).secondaryText,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleMedium
                                .fontStyle,
                          ),
                    ),
                  ),
                  // --- Status Badge Container ---
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusBackgroundColor, // Dynamic background color
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _currentStatus
                          .toUpperCase(), // Display status in uppercase
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            font: GoogleFonts.inter(
                              fontWeight: FontWeight.bold,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodySmall
                                  .fontStyle,
                            ),
                            color: statusTextColor, // Dynamic text color
                            fontSize: 12,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12), // Spacer below the first row

              // --- Order Details (Image, Description, Date) ---
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).accent1,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Align(
                      alignment: const AlignmentDirectional(0, 0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          widget.imagePath ??
                              'https://via.placeholder.com/60', // Use imagePath from widget
                          width: 60,
                          height: 60,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16), // Space between image and text

                  // Order Description and Date
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.description ?? 'No description',
                          style: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                        ),
                        Padding(
                          padding:
                              const EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
                          child: Text(
                            'Ordered on $formattedDate', // Use the formatted date
                            style:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryText,
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12), // Spacer before price and buttons

              // --- Price and Action Buttons Row ---
              Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '\$${widget.price ?? '0.00'}',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primary,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w600,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      // Only show Cancel button if status is not 'delivered' or 'cancelled'
                      if (_currentStatus != 'delivered' &&
                          _currentStatus != 'cancelled')
                        FFButtonWidget(
                          onPressed: () async {
                            // --- Cancel Order Logic ---
                            if (widget.orderId == null ||
                                widget.orderId!.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Error: Order ID is missing')),
                              );
                              return;
                            }

                            // Assuming FFAppState().currentUser.userId holds the current user's ID
                            final userId =
                                FFAppState().currentUser?.userId ?? '';
                            if (userId.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text(
                                        'Error: User ID is missing. Please log in again.')),
                              );
                              return;
                            }

                            final role =
                                'customer'; // Role is customer for this widget
                            final action = 'cancel'; // Action is cancel

                            print('Attempting to update order status...');
                            print('Order ID: ${widget.orderId}');
                            print('User ID: $userId');
                            print('Role: $role');
                            print('Action: $action');

                            try {
                              // Call your API to update the order status
                              // Replace `UpdateOrderStatusCall()` with your actual API call class/method
                              final response =
                                  await UpdateOrderStatusCall().call(
                                orderId: widget.orderId!,
                                userId: userId,
                                role: role,
                                action: action,
                              );

                              print(
                                  'API Response Status: ${response.statusCode}');
                              print('API Response Body: ${response.bodyText}');
                              print('API Response JSON: ${response.jsonBody}');

                              if (response.succeeded) {
                                setState(() {
                                  _currentStatus =
                                      'cancelled'; // Update local status on success
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          'Order cancelled successfully!')),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Failed to cancel order: ${response.bodyText ?? 'Unknown error'}')),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('An error occurred: $e')),
                              );
                              print('Error during API call: $e');
                            }
                            // --- End Cancel Order Logic ---
                          },
                          text: 'Cancel',
                          options: FFButtonOptions(
                            height: 32,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                12, 6, 12, 6),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0, 0, 0, 0),
                            color: const Color(
                                0x51F9EA58), // A light yellowish background for cancel
                            textStyle:
                                FlutterFlowTheme.of(context).bodySmall.override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .warning, // Warning color for text
                                      fontSize: 12,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                            elevation: 0,
                            borderSide: const BorderSide(
                              color: Colors.transparent,
                            ),
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      FlutterFlowIconButton(
                        borderRadius: 16,
                        buttonSize: 32,
                        fillColor: FlutterFlowTheme.of(context).accent3,
                        icon: Icon(
                          Icons.delete_outline,
                          color: FlutterFlowTheme.of(context).error,
                          size: 16,
                        ),
                        onPressed: () {
                          print('Delete IconButton pressed ...');
                          // Implement delete logic here if needed
                        },
                      ),
                    ].divide(const SizedBox(width: 8)),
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
