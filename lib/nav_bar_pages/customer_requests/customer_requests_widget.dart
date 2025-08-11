import 'package:boneka/backend/api_requests/api_calls.dart';
import 'package:boneka/nav_bar_pages/home/home_widget.dart';
import '/components/customer_accepted_request/customer_accepted_request_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'customer_requests_model.dart';
export 'customer_requests_model.dart';

class CustomerRequestsWidget extends StatefulWidget {
  const CustomerRequestsWidget({
    super.key,
    required this.requestId,
  });

  final String requestId;

  static const String routeName = 'CustomerRequests';
  static const String routePath = '/customerRequests';

  @override
  State<CustomerRequestsWidget> createState() => _CustomerRequestsWidgetState();
}

class _CustomerRequestsWidgetState extends State<CustomerRequestsWidget> {
  late CustomerRequestsModel _model;
  List<dynamic> offers = [];
  bool isLoading = true;
  bool hasError = false;
  String errorMessage = '';

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CustomerRequestsModel());
    _loadInitialData();
  }

  Future<void> _loadInitialData() async {
    await _fetchOffers();
  }

  Future<void> _fetchOffers() async {
    if (!mounted) return;

    setState(() {
      isLoading = true;
      hasError = false;
      errorMessage = '';
    });

    try {
      final response = await GetOffersByRequestCall().call(
        requestId: widget.requestId,
      );


      if (!mounted) return;

      if (response.succeeded && response.jsonBody != null) {
        final List<dynamic>? offerList = response.jsonBody as List<dynamic>?;

        setState(() {
          offers = offerList ?? [];
          isLoading = false;
        });
      } else {
        setState(() {
          hasError = true;
          isLoading = false;
          errorMessage = 'Failed to load offers. Please try again.';
        });
      }
    } catch (e) {
      if (!mounted) return;

      setState(() {
        hasError = true;
        isLoading = false;
        errorMessage = 'An error occurred: ${e.toString()}';
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error fetching offers: $e'),
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        appBar: _buildAppBar(),
        body: _buildBody(),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
      leading: FlutterFlowIconButton(
        borderColor: Colors.transparent,
        borderRadius: 20,
        borderWidth: 1,
        buttonSize: 40,
        icon: Icon(
          Icons.arrow_back,
          color: FlutterFlowTheme.of(context).primaryText,
          size: 24,
        ),
        onPressed: () => context.pushNamed(HomeWidget.routeName),
      ),
      title: Text(
        'Request Offers',
        style: FlutterFlowTheme.of(context).headlineMedium.override(
              fontFamily: 'InterTight',
              fontWeight: FontWeight.w600,
            ),
      ),
      centerTitle: true,
      elevation: 0,
    );
  }

  Widget _buildBody() {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 0),
        child: _buildContent(),
      ),
    );
  }

  Widget _buildContent() {
    if (isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (hasError) {
      return _buildErrorView();
    }

    if (offers.isEmpty) {
      return _buildEmptyStateView();
    }

    return _buildOffersList();
  }

  Widget _buildErrorView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            errorMessage.isNotEmpty ? errorMessage : 'Failed to load offers',
            style: FlutterFlowTheme.of(context).bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FFButtonWidget(
            onPressed: _fetchOffers,
            text: 'Retry',
            options: FFButtonOptions(
              height: 40,
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
              iconPadding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
              color: FlutterFlowTheme.of(context).primary,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    fontFamily: 'Inter',
                    color: Colors.white,
                  ),
              elevation: 3,
              borderSide: const BorderSide(
                color: Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyStateView() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon(
          //   Icons.request_page_outlined,
          //   size: 64,
          //   color: FlutterFlowTheme.of(context).secondaryText,
          // ),
          const SizedBox(height: 16),
          Text(
            'No offers available',
            style: FlutterFlowTheme.of(context).bodyLarge,
          ),
          const SizedBox(height: 8),
          Text(
            'There are currently no offers for this request.',
            style: FlutterFlowTheme.of(context).bodySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          FFButtonWidget(
            onPressed: _fetchOffers,
            text: 'Refresh',
            options: FFButtonOptions(
              width: 120,
              height: 40,
              padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 0),
              iconPadding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
              color: FlutterFlowTheme.of(context).primary,
              textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                    fontFamily: 'Inter',
                    color: Colors.white,
                  ),
              elevation: 3,
              borderSide: const BorderSide(
                color: Colors.transparent,
                width: 1,
              ),
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOffersList() {
    return RefreshIndicator(
      onRefresh: _fetchOffers,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            const SizedBox(height: 8),
            ...offers.map((offer) => _buildOfferItem(offer)).toList(),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  Widget _buildOfferItem(Map<String, dynamic> offer) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: wrapWithModel(
        model: _model.customerAcceptedRequestModel,
        updateCallback: () => setState(() {}),
        child: CustomerAcceptedRequestWidget(
          id: offer['id']?.toString() ?? '',
          productName: offer['request_title']?.toString() ?? 'No title',
          status: offer['status']?.toString()?.toUpperCase() ?? 'OFFERED',
          initialPrice:
              (offer['request_initial_price'] as num?)?.toDouble() ?? 0.0,
          offeredPrice: (offer['proposed_price'] as num?)?.toDouble() ?? 0.0,
          productDescription:
              offer['request_description']?.toString() ?? 'No description',
          supplierName:
              offer['supplier_business_name']?.toString() ?? 'Supplier',
          deliveryDate: offer['delivery_date']?.toString() ?? 'Not specified',
          category: offer['request_category']?.toString() ?? '',
          quantity: offer['request_quantity']?.toString() ?? '1',
        ),
      ),
    );
  }
}
