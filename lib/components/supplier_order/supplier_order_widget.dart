import 'package:boneka/backend/api_requests/api_calls.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart'; // Import the intl package

import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';

import 'supplier_order_model.dart';
export 'supplier_order_model.dart';

class SupplierOrderWidget extends StatefulWidget {
  const SupplierOrderWidget({
    super.key,
    required this.orderId,
    required this.orderNumber,
    required this.description,
    required this.price,
    required this.date,
    required this.imagePath,
    required this.status, // The initial status passed from parent
    required this.customerName,
    required this.customerPhone,
    required this.customerImage,
  });

  final String? orderId;
  final String? orderNumber;
  final String? description;
  final String? price;
  final String? date; // This is the incoming date string
  final String? imagePath;
  final String? status; // Initial status
  final String? customerName;
  final String? customerPhone;
  final String? customerImage;

  @override
  State<SupplierOrderWidget> createState() => _SupplierOrderWidgetState();
}

class _SupplierOrderWidgetState extends State<SupplierOrderWidget> {
  late SupplierOrderModel _model;
  late String _currentStatus;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SupplierOrderModel());
    _currentStatus = widget.status ?? 'Unknown status';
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
              // --- Status Badge and Order Number Row (Moved to Top) ---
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
                            fontWeight: FontWeight.bold, // Make text bold
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .fontStyle,
                          ),
                    ),
                  ),
                ],
              ),
              // --- Spacer below the first row ---
              const SizedBox(height: 12),

              // --- Customer Info Row ---
              Row(
                children: [
                  // Customer Profile Picture
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: FlutterFlowTheme.of(context).accent1,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(50),
                      child: Image.network(
                        widget.customerImage ??
                            'https://via.placeholder.com/32',
                        width: 32,
                        height: 32,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Customer Name and Phone
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.customerName ?? 'Customer',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              fontFamily: 'Inter',
                              fontSize: 12,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      Text(
                        widget.customerPhone ?? 'No phone number provided',
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              fontFamily: 'Inter',
                              fontSize: 10,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.normal,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // --- Order Details Row ---
              Row(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment:
                    CrossAxisAlignment.start, // Align image and text at the top
                children: [
                  // Image - Made larger
                  Container(
                    width: 80, // Increased from 60 to 80
                    height: 80, // Increased from 60 to 80
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).accent1,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Align(
                      alignment: const AlignmentDirectional(0, 0),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: Image.network(
                          widget.imagePath ?? 'https://via.placeholder.com/80',
                          width: 80, // Increased from 60 to 80
                          height: 80, // Increased from 60 to 80
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16), // Space between image and text

                  // Order Description and Date
                  Expanded(
                    // Use Expanded to ensure text doesn't overflow
                    child: Column(
                      mainAxisSize: MainAxisSize.min, // Use min to wrap content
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
                            'Ordered on $formattedDate',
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

              // --- Price and Buttons Row ---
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
                      if (_currentStatus != 'delivered' &&
                          _currentStatus != 'cancelled')
                        FFButtonWidget(
                          onPressed: () async {
                            if (widget.orderId == null ||
                                widget.orderId!.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content:
                                        Text('Error: Order ID is missing')),
                              );
                              return;
                            }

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

                            final role = 'supplier';
                            final action = 'deliver';

                            print('Attempting to update order status...');
                            print('Order ID: ${widget.orderId}');
                            print('User ID: $userId');
                            print('Role: $role');
                            print('Action: $action');

                            try {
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
                                  _currentStatus = 'delivered';
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text(
                                          'Order marked as delivered successfully!')),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                      content: Text(
                                          'Failed to update status: ${response.bodyText ?? 'Unknown error'}')),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                    content: Text('An error occurred: $e')),
                              );
                              print('Error during API call: $e');
                            }
                          },
                          text: 'Mark Complete',
                          options: FFButtonOptions(
                            height: 32,
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                12, 6, 12, 6),
                            iconPadding: const EdgeInsetsDirectional.fromSTEB(
                                0, 0, 0, 0),
                            color: FlutterFlowTheme.of(context).accent1,
                            textStyle: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontStyle,
                                  ),
                                  color: FlutterFlowTheme.of(context).primary,
                                  fontSize: 12,
                                  letterSpacing: 0.0,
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
                          print('IconButton pressed ...');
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
