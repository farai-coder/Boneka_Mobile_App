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
  Map<String, int> offerCounts = {}; // To store offer counts for each request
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
        });

        // Fetch offer counts for each request
        await _fetchOfferCounts();
      }
    } catch (e) {
      if (mounted) {
        setState(() => isLoading = false);
      }
    }
  }

  Future<void> _fetchOfferCounts() async {
    final counts = <String, int>{};

    for (var request in requests.cast<Map<String, dynamic>>()) {
      final requestId = request['id']?.toString() ?? '';
      if (requestId.isEmpty) continue;

      try {
        final response =
            await GetOffersByRequestCall().call(requestId: requestId);
        if (response.succeeded && response.jsonBody != null) {
          final offers = response.jsonBody as List<dynamic>;
          counts[requestId] = offers.length;
        } else {
          counts[requestId] = 0;
        }
      } catch (e) {
        counts[requestId] = 0;
      }
    }

    if (mounted) {
      setState(() {
        offerCounts = counts;
      });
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
    final offerCount = offerCounts[requestId] ?? 0;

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
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header with offer count
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Offers received',
                    style: theme.bodySmall.copyWith(
                      color: theme.secondaryText,
                      fontFamily: 'Inter',
                    ),
                  ),
                  if (offerCount > 0) _buildOfferCountBadge(offerCount, theme),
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

  Widget _buildOfferCountBadge(int count, FlutterFlowTheme theme) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: theme.primary, // Use primary color for the badge
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          count.toString(),
          style: theme.bodySmall.copyWith(
            color: Colors.white,
            fontFamily: 'Inter',
            fontWeight: FontWeight.w600,
            fontSize: 12,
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
