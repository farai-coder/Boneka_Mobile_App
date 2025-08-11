import 'package:boneka/backend/api_requests/api_calls.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

import 'customer_accepted_request_model.dart';
export 'customer_accepted_request_model.dart';

class CustomerAcceptedRequestWidget extends StatefulWidget {
  const CustomerAcceptedRequestWidget({
    super.key,
    required this.productName,
    required this.status,
    required this.initialPrice,
    required this.offeredPrice,
    required this.productDescription,
    required this.supplierName,
    required this.deliveryDate,
    required this.category,
    required this.quantity,
    required this.id,
  });

  final String id;
  final String productName;
  final String status;
  final double initialPrice;
  final double offeredPrice;
  final String productDescription;
  final String supplierName;
  final String deliveryDate;
  final String category;
  final String quantity;

  @override
  State<CustomerAcceptedRequestWidget> createState() =>
      _CustomerAcceptedRequestWidgetState();
}

class _CustomerAcceptedRequestWidgetState
    extends State<CustomerAcceptedRequestWidget> {
  late CustomerAcceptedRequestModel _model;
  bool _isLoading = false; // Add loading state
  bool _isLoading1 = false; // Add loading state


  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomerAcceptedRequestModel());
    print('offer id is: ${widget.id}');
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

    Future<void> _acceptOffer() async {
    setState(() {
      _isLoading = true;
    });

    try {
      final response = await OfferActionCall().call(
        offerId: widget.id,
        action: 'accept',
        role: 'customer',
      );

      if (response.succeeded) {
        // Handle successful acceptance
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Offer accepted successfully!'),
            backgroundColor: Colors.green,
          ),
        );

        // You might want to update the UI or navigate somewhere
        // For example, refresh the parent widget's state
        if (mounted) {
          setState(() {
            // Update any local state if needed
          });
        }
      } else {
        // Handle API error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Failed to accept offer: ${response.body ?? 'Unknown error'}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Handle network or other errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

   Future<void> _rejectOffer() async {
    setState(() {
      _isLoading1 = true;
    });

    try {
      final response = await OfferActionCall().call(
        offerId: widget.id,
        action: 'reject',
        role: 'customer',
      );

      if (response.succeeded) {
        // Handle successful acceptance
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Offer rejected successfully!'),
            backgroundColor: Colors.red,
          ),
        );

        // You might want to update the UI or navigate somewhere
        // For example, refresh the parent widget's state
        if (mounted) {
          setState(() {
            // Update any local state if needed
          });
        }
      } else {
        // Handle API error
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                'Failed to accept offer: ${response.body ?? 'Unknown error'}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      // Handle network or other errors
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error: ${e.toString()}'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isLoading1 = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: FlutterFlowTheme.of(context).alternate,
          width: 1,
        ),
      ),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Expiry and Progress
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Expires in 1 min',
                  style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                        color: FlutterFlowTheme.of(context).primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
                LinearPercentIndicator(
                  percent: 0.9,
                  width: 120,
                  lineHeight: 35,
                  progressColor: FlutterFlowTheme.of(context).accent1,
                  backgroundColor: FlutterFlowTheme.of(context).alternate,
                  center: Text(
                    '90%',
                    style: FlutterFlowTheme.of(context).headlineSmall.copyWith(
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Product Info
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    widget.productName,
                    style: FlutterFlowTheme.of(context).titleMedium.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).accent1,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    widget.status,
                    style: FlutterFlowTheme.of(context).labelSmall.copyWith(
                          color: FlutterFlowTheme.of(context).primary,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),

            // Price and Description
            Text(
              'Your initial offer: \$${widget.initialPrice.toStringAsFixed(2)}',
              style: FlutterFlowTheme.of(context).bodyMedium.copyWith(
                    color: FlutterFlowTheme.of(context).primary,
                    fontWeight: FontWeight.w600,
                  ),
            ),
            SizedBox(height: 8),
            Text(
              widget.productDescription,
              maxLines: 2,
              style: FlutterFlowTheme.of(context).bodySmall,
            ),
            SizedBox(height: 8),

            // Category and Quantity
            Wrap(
              spacing: 8,
              children: [
                if (widget.category.isNotEmpty)
                  Chip(
                    label: Text(widget.category),
                    backgroundColor: FlutterFlowTheme.of(context).accent1,
                    labelStyle: FlutterFlowTheme.of(context).bodySmall.copyWith(
                          color: FlutterFlowTheme.of(context).primary,
                        ),
                  ),
                Text(
                  'Qty: ${widget.quantity}',
                  style: FlutterFlowTheme.of(context).bodySmall,
                ),
              ],
            ),
            Divider(height: 16, thickness: 1),

            // Supplier Info
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: NetworkImage(
                        'https://images.unsplash.com/photo-1470434767159-ac7bf1b43351?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=M3w0NTYyMDF8MHwxfHJhbmRvbXx8fHx8fHx8fDE3NTIwNzQyNzJ8&ixlib=rb-4.1.0&q=80&w=1080',
                      ),
                    ),
                    SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.supplierName,
                          style: FlutterFlowTheme.of(context).bodyMedium,
                        ),
                        Row(
                          children: [
                            Icon(Icons.star_rounded,
                                color: Colors.amber, size: 14),
                            SizedBox(width: 4),
                            Text('4.6',
                                style: FlutterFlowTheme.of(context).labelSmall),
                            SizedBox(width: 4),
                            Text(
                              '(67 reviews)',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .copyWith(
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 8),
                Text(
                  'Accepted at: \$${widget.offeredPrice.toStringAsFixed(2)}',
                  style: FlutterFlowTheme.of(context).bodySmall.copyWith(
                        color: FlutterFlowTheme.of(context).primary,
                        fontWeight: FontWeight.w600,
                      ),
                ),
                Text(
                  'Delivery by: ${widget.deliveryDate}',
                  style: FlutterFlowTheme.of(context).labelSmall,
                ),
              ],
            ),
            SizedBox(height: 16),

            // Action Buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: FFButtonWidget(
                    onPressed: _isLoading1 ? null : _rejectOffer,
                    text: 'Reject',
                    icon: Icon(Icons.close, size: 15),
                    options: FFButtonOptions(
                      height: 44,
                      color: FlutterFlowTheme.of(context).accent1,
                      textStyle:
                          FlutterFlowTheme.of(context).labelMedium.copyWith(
                                color: FlutterFlowTheme.of(context).primary,
                                fontWeight: FontWeight.bold,
                              ),
                      borderSide: BorderSide(
                        color: FlutterFlowTheme.of(context).primary,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: FFButtonWidget(
                    onPressed: _isLoading ? null : _acceptOffer,
                    text: 'Accept',
                    icon: Icon(Icons.done_all, size: 15),
                    options: FFButtonOptions(
                      height: 44,
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).labelMedium.copyWith(
                                color: FlutterFlowTheme.of(context).alternate,
                              ),
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
