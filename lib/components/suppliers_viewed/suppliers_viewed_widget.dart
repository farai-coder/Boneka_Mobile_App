import 'package:boneka/backend/api_requests/api_calls.dart';
import 'package:boneka/nav_bar_pages/customer_requests/customer_requests_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'suppliers_viewed_model.dart';
export 'suppliers_viewed_model.dart';

class SuppliersViewedWidget extends StatefulWidget {
  const SuppliersViewedWidget({super.key, this.refreshTrigger});
  final bool? refreshTrigger;

  @override
  State<SuppliersViewedWidget> createState() => _SuppliersViewedWidgetState();
}

class _SuppliersViewedWidgetState extends State<SuppliersViewedWidget> {
  late SuppliersViewedModel _model;
  List<dynamic> requests = [];
  bool isLoading = true;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void didUpdateWidget(SuppliersViewedWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.refreshTrigger != oldWidget.refreshTrigger) {
      _fetchRequests();
    }
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => SuppliersViewedModel());
    _fetchRequests();
  }

  Future<void> _fetchRequests() async {
    try {
      final userId = FFAppState().currentUser?.userId;
      final call = GetCustomerRequestsCall();
      final response = await call.call(userId: userId);

      if (mounted) {
        setState(() {
          requests = response.jsonBody.reversed.toList();
          isLoading = false;
          //print('Number of requests: ${requests.length}');
          // if (requests.isNotEmpty) {
          //   print('First request data: ${requests[0]}');
          // }
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
      }
      //print('Error fetching requests: $e');
    }
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  Widget _buildRequestCard(Map<String, dynamic> request) {
    final theme = FlutterFlowTheme.of(context);
    final title = request['title']?.toString() ?? 'No title';
    final description = request['description']?.toString() ?? 'No description';
    final category = request['category']?.toString() ?? 'No category';
    final offerPrice = (request['offer_price'] as num?)?.toDouble() ?? 0.0;
    final imagePath = request['image_path']?.toString() ?? '';
    final quantity = request['quantity']?.toString() ?? '0';
    final requestId = request['id']?.toString() ?? '';

    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.alternate.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () async {
          await context.pushNamed(
            CustomerRequestsWidget.routeName,
            queryParameters: {
              'requestId': serializeParam(requestId, ParamType.String),
            },
          );
          //print('request id in supplier viewed $requestId');
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with suppliers viewed
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Suppliers viewed',
                    style: theme.bodySmall.copyWith(
                      color: theme.secondaryText,
                      fontFamily: 'Inter',
                    ),
                  ),
                  Container(
                    width: 80,
                    height: 24,
                    decoration: BoxDecoration(
                      color: theme.accent1.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        'Suppliers', // Replace with actual count if available
                        style: theme.bodySmall.copyWith(
                          color: theme.primaryText,
                          fontFamily: 'Inter',
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              // Title
              Text(
                title,
                style: theme.titleMedium.copyWith(
                  fontFamily: 'InterTight',
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 8),

              // Description
              Text(
                description,
                style: theme.bodyMedium.copyWith(
                  color: theme.secondaryText,
                  fontFamily: 'Inter',
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),

              // Category, quantity and price row
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  // Category chip
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.accent1.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: theme.accent1,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      category,
                      style: theme.bodySmall.copyWith(
                        color: theme.primary,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  // Quantity
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.accent1.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                       border: Border.all(
                        color: theme.accent1,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      'Qty: $quantity',
                      style: theme.bodySmall.copyWith(
                        color: theme.primary,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                      
                    ),
                    
                  ),

                  // Price
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.accent1.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                       border: Border.all(
                        color: theme.accent1,
                        width: 1,
                      ),
                    ),
                    child: Text(
                      '\$${offerPrice.toStringAsFixed(2)}',
                      style: theme.bodySmall.copyWith(
                        color: theme.primary,
                        fontFamily: 'Inter',
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Action buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  FlutterFlowIconButton(
                    borderRadius: 12,
                    buttonSize: 36,
                    fillColor: theme.accent2.withOpacity(0.2),
                    icon: Icon(
                      Icons.edit_outlined,
                      color: theme.secondary,
                      size: 18,
                    ),
                    onPressed: () {
                      print('edit button pressed');
                    },
                  ),
                  const SizedBox(width: 8),
                  FlutterFlowIconButton(
                    borderRadius: 12,
                    buttonSize: 36,
                    fillColor: theme.error.withOpacity(0.1),
                    icon: Icon(
                      Icons.delete_outline,
                      color: theme.error,
                      size: 18,
                    ),
                    onPressed: () {
                      // Add delete logic
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    if (isLoading) {
      return Center(
        child: CircularProgressIndicator(
          color: theme.primary,
        ),
      );
    }

if (requests.isEmpty) {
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
              'No Requests Found',
              style: GoogleFonts.inter(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: theme.primaryText,
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40),
              child: Text(
                'You haven\'t created any requests yet!',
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

    return RefreshIndicator(
      color: theme.primary,
      onRefresh: _fetchRequests,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            for (var request in requests.cast<Map<String, dynamic>>())
              _buildRequestCard(request),
          ],
        ),
      ),
    );
  }
}
