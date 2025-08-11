import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'browse_item_model.dart';
export 'browse_item_model.dart';

class BrowseItemWidget extends StatefulWidget {
  const BrowseItemWidget({
    super.key,
    required this.name,
    required this.price,
    required this.description,
    required this.imagePath,
    this.onImageTap,
    this.onFavoriteTap,
  });

  final String? name;
  final double? price;
  final String? description;
  final String? imagePath;
  final VoidCallback? onImageTap;
  final ValueChanged<bool>? onFavoriteTap;

  @override
  State<BrowseItemWidget> createState() => _BrowseItemWidgetState();
}

class _BrowseItemWidgetState extends State<BrowseItemWidget> {
  late BrowseItemModel _model;
  bool _isFavorite = false;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BrowseItemModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.0,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
        boxShadow: [
          BoxShadow(
            blurRadius: 8.0,
            color: Color(0x1A000000),
            offset: Offset(0.0, 2.0),
          )
        ],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Stack(
            children: [
              // Product Image with tap action
              InkWell(
                onTap: () {
                  if (widget.onImageTap != null) {
                    widget.onImageTap!();
                  }
                  // Additional action: Show a quick view dialog
                  _showQuickView(context);
                },
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12.0),
                  child: CachedNetworkImage(
                    fadeInDuration: Duration(milliseconds: 0),
                    fadeOutDuration: Duration(milliseconds: 0),
                    imageUrl: '${widget.imagePath}',
                    width: double.infinity,
                    height: 140.0,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              // Favorite Button
              Align(
                alignment: AlignmentDirectional(0.9, -0.8),
                child: InkWell(
                  onTap: () {
                    setState(() {
                      _isFavorite = !_isFavorite;
                    });
                    if (widget.onFavoriteTap != null) {
                      widget.onFavoriteTap!(_isFavorite);
                    }
                    // Show a snackbar feedback
                    // ScaffoldMessenger.of(context).showSnackBar(
                    //   SnackBar(
                    //     content: Text(
                    //       _isFavorite
                    //           ? 'Added to favorites'
                    //           : 'Removed from favorites',
                    //       style: TextStyle(color: Colors.white),
                    //     ),
                    //     backgroundColor: _isFavorite
                    //         ? Colors.red
                    //         : FlutterFlowTheme.of(context).secondaryText,
                    //     duration: Duration(seconds: 1),
                    //   ),
                    // );
                  },
                  child: Container(
                    width: 32.0,
                    height: 32.0,
                    decoration: BoxDecoration(
                      color: FlutterFlowTheme.of(context).secondaryBackground,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          blurRadius: 4.0,
                          color: Color(0x33000000),
                          offset: Offset(0, 2),
                        )
                      ],
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Icon(
                        _isFavorite ? Icons.favorite : Icons.favorite_border,
                        color: _isFavorite
                            ? Colors.red
                            : FlutterFlowTheme.of(context).secondaryText,
                        size: 18.0,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(10.0, 16.0, 10.0, 16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Name with tap action
                InkWell(
                  onTap: () {
                    // Action when product name is tapped
                    print('Product ${widget.name} tapped');
                  },
                  child: Text(
                    valueOrDefault<String>(
                      widget.name,
                      'name',
                    ),
                    maxLines: 2,
                    style: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FontWeight.w600,
                          ),
                          color: FlutterFlowTheme.of(context).secondaryText,
                          letterSpacing: 0.0,
                        ),
                  ),
                ),
                SizedBox(height: 4),
                // Product Description
                Text(
                  valueOrDefault<String>(
                    widget.description,
                    'description',
                  ),
                  maxLines: 2,
                  style: FlutterFlowTheme.of(context).bodySmall.override(
                        font: GoogleFonts.inter(),
                        color: FlutterFlowTheme.of(context).secondaryText,
                        letterSpacing: 0.0,
                      ),
                ),
                SizedBox(height: 8),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Price with "Add to Cart" button
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          // Action when price is tapped (add to cart)
                          _showAddToCartDialog(context);
                        },
                        child: Text(
                          valueOrDefault<String>(
                            '\$${widget.price?.toStringAsFixed(2)}',
                            '\$0.00',
                          ),
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                  ),
                        ),
                      ),
                    ),
                    // Rating with tap action
                    InkWell(
                      onTap: () {
                        // Action when rating is tapped
                        _showRatingDetails(context);
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: FlutterFlowTheme.of(context).accent1,
                          borderRadius: BorderRadius.circular(6.0),
                        ),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              6.0, 2.0, 6.0, 2.0),
                          child: Text(
                            '4.4★',
                            style: FlutterFlowTheme.of(context)
                                .bodySmall
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                  ),
                                  color: FlutterFlowTheme.of(context).primary,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8),
                // Add to Cart button
                FFButtonWidget(
                  onPressed: () {
                    _showAddToCartDialog(context);
                  },
                  text: 'Request',
                  options: FFButtonOptions(
                    width: double.infinity,
                    height: 36,
                    padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                    iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                    color: FlutterFlowTheme.of(context).primary,
                    textStyle: FlutterFlowTheme.of(context).titleSmall.override(
                          font: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                          ),
                          color: Colors.white,
                          fontSize: 14,
                        ),
                    borderSide: BorderSide(
                      color: Colors.transparent,
                      width: 1,
                    ),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showQuickView(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.name ?? 'Product'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CachedNetworkImage(
              imageUrl: '${widget.imagePath}',
              height: 200,
              fit: BoxFit.contain,
            ),
            SizedBox(height: 16),
            Text(widget.description ?? 'No description available'),
            SizedBox(height: 16),
            Text(
              'Price: \$${widget.price?.toStringAsFixed(2) ?? '0.00'}',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: FlutterFlowTheme.of(context).primary,
                fontSize: 18,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showAddToCartDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Add to Cart'),
        content: Text('${widget.name} has been added to your cart!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('OK'),
          ),
        ],
      ),
    );
  }

  void _showRatingDetails(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Product Ratings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('${widget.name} has an average rating of 4.4 stars'),
            SizedBox(height: 16),
            Row(
              children: [
                Icon(Icons.star, color: Colors.amber, size: 24),
                Icon(Icons.star, color: Colors.amber, size: 24),
                Icon(Icons.star, color: Colors.amber, size: 24),
                Icon(Icons.star, color: Colors.amber, size: 24),
                Icon(Icons.star_half, color: Colors.amber, size: 24),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Close'),
          ),
        ],
      ),
    );
  }
}
