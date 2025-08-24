import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';

// IMPORTANT: Make sure to add the correct imports for the pages you are navigating to.
// Example:
// import '/nav_bar_pages/home/home_widget.dart';
// import '/nav_bar_pages/customer_orders/customer_orders_widget.dart';
// import '/utils/post_request/post_request_widget.dart';
// import '/nav_bar_pages/my_deliveries/my_deliveries_widget.dart';
// import '/utils/browse_items/browse_items_widget.dart';

class CustomerNavBarModel extends FlutterFlowModel {
  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}

class CustomerNavBarWidget extends StatefulWidget {
  const CustomerNavBarWidget({
    super.key,
    required this.page,
  });

  final String? page;

  @override
  State<CustomerNavBarWidget> createState() => _CustomerNavBarWidgetState();
}

class _CustomerNavBarWidgetState extends State<CustomerNavBarWidget> {
  late CustomerNavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    // Correct usage of createModel for FlutterFlow
    _model = createModel(context, () => CustomerNavBarModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  // A reusable widget to build each navigation item
  Widget _buildNavItem({
    required BuildContext context,
    required Widget iconWidget, // Change to take a widget
    required String label,
    required String pageName,
    required String destinationRoute,
    bool showDot = false,
  }) {
    final theme = FlutterFlowTheme.of(context);
    final isActive = widget.page == pageName;

    return Expanded(
      child: InkWell(
        splashColor: Colors.transparent,
        focusColor: Colors.transparent,
        hoverColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () async {
          if (!isActive) {
            context.pushNamed(destinationRoute);
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Use the provided iconWidget with dot indicator
            Stack(
              alignment: Alignment.topRight,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      top: 4), // Added padding to accommodate larger dot
                  child: iconWidget,
                ),
                if (showDot)
                  Positioned(
                    right: -1, // Adjusted position
                    top: 0, // Adjusted position
                    child: Container(
                      width: 14, // Increased from 8 to 10
                      height: 14, // Increased from 8 to 10
                      decoration: BoxDecoration(
                        color: theme.primary,
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: theme.secondaryBackground,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 4, 0, 0),
              child: Text(
                label,
                style: theme.labelSmall.override(
                  fontFamily: 'Inter',
                  fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                  color: isActive ? theme.primary : theme.secondaryText,
                  fontSize: 10,
                  letterSpacing: 0.0,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0, 1),
      child: Material(
        color: Colors.transparent,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(0),
            bottomRight: Radius.circular(0),
            topLeft: Radius.circular(12),
            topRight: Radius.circular(12),
          ),
        ),
        child: Container(
          width: double.infinity,
          height: 80,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0),
              bottomRight: Radius.circular(0),
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(5, 5, 5, 5),
            child: Stack(
              alignment: AlignmentDirectional.center,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(24, 12, 24, 12),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left side - Home and Order
                      _buildNavItem(
                        context: context,
                        iconWidget: Icon(
                          Icons.home_outlined,
                          color: widget.page == 'home'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          size: 24,
                        ),
                        label: 'Home',
                        pageName: 'home',
                        destinationRoute: 'Home',
                      ),
                      _buildNavItem(
                        context: context,
                        iconWidget: Icon(
                          Icons.shopping_cart_outlined,
                          color: widget.page == 'orders'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          size: 24,
                        ),
                        label: 'Orders',
                        pageName: 'orders',
                        destinationRoute: 'CustomerOrders',
                        showDot: true,
                      ),
                      // Spacer to push items to the sides, excluding the center button
                      Spacer(),
                      // Right side - Deliveries and Explore
                      _buildNavItem(
                        context: context,
                        iconWidget: FaIcon(
                          FontAwesomeIcons.truckFast,
                          color: widget.page == 'deliveries'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          size: 24,
                        ),
                        label: 'Delivery',
                        pageName: 'deliveries',
                        destinationRoute: 'MyDeliveries',
                        showDot: true,
                      ),
                      _buildNavItem(
                        context: context,
                        // Custom icon with search
                        iconWidget: Icon(
                          Icons.search,
                          color: widget.page == 'explore'
                              ? FlutterFlowTheme.of(context).primary
                              : FlutterFlowTheme.of(context).secondaryText,
                          size: 24,
                        ),
                        label: 'Explore',
                        pageName: 'explore',
                        destinationRoute: 'BrowseItems',
                      ),
                    ],
                  ),
                ),
                // Center Floating Action Button (Request)
                InkWell(
                  onTap: () async {
                    context.pushNamed('PostRequest');
                  },
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).primary,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: FlutterFlowTheme.of(context)
                              .primary
                              .withOpacity(0.3),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Icon(
                      Icons.add,
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      size: 30,
                    ),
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
