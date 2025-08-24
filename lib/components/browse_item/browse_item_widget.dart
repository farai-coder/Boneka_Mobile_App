

import 'package:boneka/utils/edit_product.dart';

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
    required this.supplierName,
    required this.supplierLocation,
    required this.supplierImage,
    required this.quantity,
    required this.category,
  });

  final String? name;
  final double? price;
  final String? description;
  final String? imagePath;
  final VoidCallback? onImageTap;
  final ValueChanged<bool>? onFavoriteTap;
  final String supplierName;
  final String supplierLocation;
  final String supplierImage;
  final int quantity;
  final String category;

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
      height: 440.0, // Increased height to accommodate supplier info
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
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
          // Supplier information row
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(10.0, 8.0, 10.0, 0.0),
            child: Row(
              children: [
                // Supplier profile image
                Container(
                  width: 30.0,
                  height: 30.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50.0),
                    child: CachedNetworkImage(
                      imageUrl: widget.supplierImage,
                      width: 30.0,
                      height: 30.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 8.0),
                // Supplier name and location
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.supplierName,
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              fontFamily: GoogleFonts.inter().fontFamily,
                              fontWeight: FontWeight.w600,
                              fontSize: 12.0,
                              letterSpacing: 0.0,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        widget.supplierLocation,
                        style: FlutterFlowTheme.of(context).bodySmall.override(
                              fontFamily: GoogleFonts.inter().fontFamily,
                              color: FlutterFlowTheme.of(context).secondaryText,
                              fontSize: 10.0,
                              letterSpacing: 0.0,
                            ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsetsDirectional.fromSTEB(10.0, 16.0, 10.0, 16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Product Name with tap action
                  InkWell(
                    onTap: () {
                      print('Product ${widget.name} tapped');
                    },
                    child: Text(
                      valueOrDefault<String>(
                        widget.name,
                        'name',
                      ),
                      maxLines: 2,
                      style: FlutterFlowTheme.of(context).titleSmall.override(
                            fontFamily: GoogleFonts.interTight().fontFamily,
                            fontWeight: FontWeight.w600,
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
                          fontFamily: GoogleFonts.inter().fontFamily,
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
                            _showAddToCartDialog(context);
                          },
                          child: Text(
                            valueOrDefault<String>(
                              '\$${widget.price?.toStringAsFixed(2)}',
                              '\$0.00',
                            ),
                            style: FlutterFlowTheme.of(context)
                                .titleMedium
                                .override(
                                  fontFamily:
                                      GoogleFonts.interTight().fontFamily,
                                  fontWeight: FontWeight.bold,
                                  color: FlutterFlowTheme.of(context).primary,
                                  letterSpacing: 0.0,
                                ),
                          ),
                        ),
                      ),
                      // Rating with tap action
                      InkWell(
                        onTap: () {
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
                                    fontFamily: GoogleFonts.inter().fontFamily,
                                    fontWeight: FontWeight.w600,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => EditProductWidget(
                            name: widget.name?.toString() ?? '',
                            description: widget.description?.toString() ?? '',
                            price: widget.price ?? 0.0,
                            quantity: widget.quantity ?? 0,
                            category: widget.category?.toString() ?? '',
                          ),
                        ),
                      );
                    },
                    text: 'Request',
                    options: FFButtonOptions(
                      width: double.infinity,
                      height: 36,
                      padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                      iconPadding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 0),
                      color: FlutterFlowTheme.of(context).primary,
                      textStyle:
                          FlutterFlowTheme.of(context).titleSmall.override(
                                fontFamily: GoogleFonts.inter().fontFamily,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                fontSize: 14,
                              ),
                      borderSide: BorderSide(
                        color: Colors.transparent,
                        width: 1,
                      ),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  )
                ],
              ),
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
            // Add supplier info to quick view
            Row(
              children: [
                Container(
                  width: 40.0,
                  height: 40.0,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: FlutterFlowTheme.of(context).alternate,
                      width: 1.0,
                    ),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(50.0),
                    child: CachedNetworkImage(
                      imageUrl: widget.supplierImage,
                      width: 40.0,
                      height: 40.0,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                SizedBox(width: 12.0),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.supplierName,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      widget.supplierLocation,
                      style: TextStyle(
                        fontSize: 12.0,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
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
