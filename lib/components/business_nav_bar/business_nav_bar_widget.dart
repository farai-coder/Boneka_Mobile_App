import 'package:boneka/nav_bar_pages/supplierDelivery.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'business_nav_bar_model.dart';
export 'business_nav_bar_model.dart';

class BusinessNavBarWidget extends StatefulWidget {
  const BusinessNavBarWidget({
    super.key,
    required this.page,
  });

  final String? page;

  @override
  State<BusinessNavBarWidget> createState() => _BusinessNavBarWidgetState();
}

class _BusinessNavBarWidgetState extends State<BusinessNavBarWidget> {
  late BusinessNavBarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BusinessNavBarModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  Widget _buildNavItem({
    required IconData icon,
    required String label,
    required String pageName,
    required String routeName,
    bool showDot = false,
  }) {
    final isActive = widget.page == pageName;
    final theme = FlutterFlowTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.max,
      children: [
        InkWell(
          splashColor: Colors.transparent,
          focusColor: Colors.transparent,
          hoverColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () async {
            context.pushNamed(routeName);
          },
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 4),
                child: Icon(
                  icon,
                  color: isActive ? theme.primary : theme.secondaryText,
                  size: 24.0,
                ),
              ),
              if (showDot)
                Positioned(
                  right: -1,
                  top: 0,
                  child: Container(
                    width: 14,
                    height: 14,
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
        ),
        Text(
          label,
          style: theme.bodySmall.override(
            font: GoogleFonts.inter(
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
              fontStyle: theme.bodySmall.fontStyle,
            ),
            color: isActive ? theme.primary : theme.secondaryText,
            letterSpacing: 0.0,
          ),
        ),
      ].divide(SizedBox(height: 4.0)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional(0.0, 1.0),
      child: Padding(
        padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 5.0),
        child: Material(
          color: Colors.transparent,
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(0.0),
              bottomRight: Radius.circular(0.0),
              topLeft: Radius.circular(12.0),
              topRight: Radius.circular(12.0),
            ),
          ),
          child: Container(
            height: 90.0,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(0.0),
                bottomRight: Radius.circular(0.0),
                topLeft: Radius.circular(12.0),
                topRight: Radius.circular(12.0),
              ),
            ),
            alignment: AlignmentDirectional(0.0, 1.0),
            child: Align(
              alignment: AlignmentDirectional(0.0, 1.0),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 5.0, 0.0, 5.0),
                child: Stack(
                  alignment: AlignmentDirectional(0.0, 1.0),
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 1.0),
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            16.0, 12.0, 16.0, 12.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            // Home Tab
                            _buildNavItem(
                              icon: Icons.home_rounded,
                              label: 'Home',
                              pageName: 'supplierhome',
                              routeName: BusinessHomeWidget.routeName,
                            ),

                            // Requests Tab
                            _buildNavItem(
                              icon: Icons.local_offer,
                              label: 'Offers',
                              pageName: 'offers',
                              routeName: OffersWidget.routeName,
                            ),

                            // Plus Button (Centered)
                            Column(
                              mainAxisSize: MainAxisSize.max,
                              children: [
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(AddItemWidget.routeName);
                                  },
                                  child: Container(
                                    width: 40.0,
                                    height: 40.0,
                                    decoration: BoxDecoration(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.add,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      size: 26.0,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            // Deliveries Tab
                            _buildNavItem(
                              icon: Icons.local_shipping,
                              label: 'Deliveries',
                              pageName: 'deliveries',
                              routeName: SupplierDeliveriesWidget.routeName,
                              showDot: true, // Added dot for Deliveries
                            ),

                            // My Orders Tab
                            _buildNavItem(
                              icon: Icons.shopping_bag_rounded,
                              label: 'My Orders',
                              pageName: 'myorders',
                              routeName: MyOrdersWidget.routeName,
                              showDot: true, // Added dot for My Orders
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
