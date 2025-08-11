import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'no_orders_found_model.dart';
export 'no_orders_found_model.dart';

class NoOrdersFoundWidget extends StatefulWidget {
  const NoOrdersFoundWidget({super.key});

  @override
  State<NoOrdersFoundWidget> createState() => _NoOrdersFoundWidgetState();
}

class _NoOrdersFoundWidgetState extends State<NoOrdersFoundWidget> {
  late NoOrdersFoundModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => NoOrdersFoundModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

@override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 24.0, vertical: 12.0), // Only vertical padding reduced
        child: Container(
          constraints:
              BoxConstraints(maxHeight: 180), // Added height constraint
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 8.0,
                color: Color(0x33000000),
                offset: Offset(0.0, 2.0),
              )
            ],
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 80.0, // Reduced from 120
                  height: 80.0, // Reduced from 120
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).accent4,
                    shape: BoxShape.circle, // More efficient than borderRadius
                  ),
                  child: Icon(
                    Icons.shopping_bag_outlined,
                    color: FlutterFlowTheme.of(context).secondaryText,
                    size: 40.0, // Reduced from 60
                  ),
                ),
                SizedBox(height: 12), // Reduced from 20
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'No Orders',
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            // Reduced from headlineSmall
                            font: GoogleFonts.interTight(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                    ),
                    SizedBox(height: 4), // Reduced from 8
                    Text(
                      'No orders placed yet',
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            // Reduced from bodyMedium
                            font: GoogleFonts.inter(),
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
