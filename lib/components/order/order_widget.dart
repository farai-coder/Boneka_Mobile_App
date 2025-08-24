import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'order_model.dart';
export 'order_model.dart';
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
    required this.supplierName,
    required this.supplierImage,
    required this.supplierRating,
    required this.supplierPhone,
  });

  final String? orderId;
  final String? orderNumber;
  final String? description;
  final String? price;
  final String? date;
  final String? imagePath;
  final String? status;
  final String? customerName;
  final String? supplierName;
  final String? supplierImage;
  final double? supplierRating;
  final String? supplierPhone;

  @override
  State<OrderWidget> createState() => _OrderWidgetState();
}

class _OrderWidgetState extends State<OrderWidget> {
  late OrderModel _model;
  late String _currentStatus;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OrderModel());
    _currentStatus = widget.status ?? 'Unknown status';
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String formattedDate = 'Unknown date';
    if (widget.date != null && widget.date!.isNotEmpty) {
      try {
        DateTime parsedDate = DateTime.parse(widget.date!);
        formattedDate = DateFormat('MMM d, yyyy h:mm a').format(parsedDate);
      } catch (e) {
        print('Error parsing date: ${widget.date} - $e');
      }
    }

    Color statusBackgroundColor;
    Color statusTextColor;
    switch (_currentStatus.toLowerCase()) {
      case 'placed':
        statusBackgroundColor = FlutterFlowTheme.of(context).tertiary;
        statusTextColor = FlutterFlowTheme.of(context).info;
        break;
      case 'delivered':
        statusBackgroundColor = FlutterFlowTheme.of(context).success;
        statusTextColor = FlutterFlowTheme.of(context).primaryBackground;
        break;
      case 'cancelled':
        statusBackgroundColor = FlutterFlowTheme.of(context).error;
        statusTextColor = FlutterFlowTheme.of(context).primaryBackground;
        break;
      default:
        statusBackgroundColor = FlutterFlowTheme.of(context).alternate;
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
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Order #${widget.orderNumber ?? 'N/A'}',
                    style: FlutterFlowTheme.of(context).titleMedium.override(
                          fontFamily: 'Inter',
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: statusBackgroundColor,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      _currentStatus.toUpperCase(),
                      style: TextStyle(
                        color: statusTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: FlutterFlowTheme.of(context).accent1,
                    ),
                    child: widget.supplierImage != null &&
                            widget.supplierImage!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(20),
                            child: Image.network(
                              widget.supplierImage!,
                              width: 40,
                              height: 40,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Image.asset(
                                  'assets/images/splash.png',
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                );
                              },
                            ),
                          )
                        : Image.asset(
                            'assets/images/splash.png',
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.supplierName ?? 'Supplier',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    fontWeight: FontWeight.w600,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.star,
                              color: FlutterFlowTheme.of(context).warning,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.supplierRating?.toStringAsFixed(1) ??
                                  '0.0',
                              style: FlutterFlowTheme.of(context).bodySmall,
                            ),
                            const SizedBox(width: 12),
                            Icon(
                              Icons.phone,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.supplierPhone ?? 'No phone',
                              style: FlutterFlowTheme.of(context).bodySmall,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      color: FlutterFlowTheme.of(context).accent1,
                    ),
                    child:
                        widget.imagePath != null && widget.imagePath!.isNotEmpty
                            ? ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  widget.imagePath!,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      'assets/images/splash.png',
                                      width: 80,
                                      height: 80,
                                      fit: BoxFit.cover,
                                    );
                                  },
                                ),
                              )
                            : Image.asset(
                                'assets/images/splash.png',
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                              ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.description ?? 'No description',
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ordered on $formattedDate',
                          style: FlutterFlowTheme.of(context).bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
          Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Price row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '\$${widget.price ?? '0.00'}',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              color: FlutterFlowTheme.of(context).primary,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      FlutterFlowIconButton(
                        borderRadius: 16,
                        borderWidth: 1,
                        buttonSize: 32,
                        icon: Icon(
                          Icons.delete_outline,
                          color: FlutterFlowTheme.of(context).error,
                          size: 20,
                        ),
                        onPressed: () {
                          print('Delete order pressed');
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Deleting order...'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),

                  // Spacer between price/delete row and button rows
                  const SizedBox(height: 12),

                  // Column with two rows of buttons
                  Column(
                    children: [
                      // First row: Pay Now (left) + Delivery (right)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (_currentStatus.toLowerCase() == 'placed')
                            FFButtonWidget(
                              onPressed: () async {
                                print('Payment button pressed');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Processing payment...'),
                                  ),
                                );
                              },
                              text: 'Pay Now',
                              icon: const Icon(Icons.payment, size: 16),
                              options: FFButtonOptions(
                                height: 32,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 12),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          if (_currentStatus.toLowerCase() == 'placed')
                            FFButtonWidget(
                              onPressed: () {
                                print('Book delivery pressed');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text('Booking delivery service...'),
                                  ),
                                );
                              },
                              text: 'Delivery',
                              icon: const Icon(Icons.local_shipping,
                                  size: 16, color: Colors.white),
                              options: FFButtonOptions(
                                height: 32,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 8),

                      // Second row: Track Location (left) + Cancel (right)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          if (_currentStatus.toLowerCase() == 'placed')
                            FFButtonWidget(
                              onPressed: () {
                                print('Track supplier location pressed');
                                context.push('/businessLocation');
                              },
                              text: 'Track',
                              icon: const Icon(Icons.location_on,
                                  size: 16, color: Colors.white),
                              options: FFButtonOptions(
                                height: 32,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                color: FlutterFlowTheme.of(context).primary,
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                    ),
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                          if (_currentStatus != 'delivered' &&
                              _currentStatus != 'cancelled')
                            FFButtonWidget(
                              onPressed: () async {
                                print('Cancel order pressed');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Cancelling order...'),
                                  ),
                                );
                              },
                              text: 'Cancel',
                              options: FFButtonOptions(
                                height: 36,
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 16),
                                color: Colors
                                    .transparent, // ✅ Transparent background
                                elevation:
                                    0, // ✅ Removes button shadow completely
                                textStyle: FlutterFlowTheme.of(context)
                                    .bodySmall
                                    .override(
                                      color: FlutterFlowTheme.of(context).error,
                                      fontWeight: FontWeight.bold,
                                    ),
                                borderSide: BorderSide(
                                  color: FlutterFlowTheme.of(context).error,
                                  width: 1.5,
                                ),
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ],
              )

            ],
          ),
        ),
      ),
    );
  }
}
