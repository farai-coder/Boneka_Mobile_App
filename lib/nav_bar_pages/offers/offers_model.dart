import '/components/app_bar/app_bar_widget.dart';
import '/components/business_nav_bar/business_nav_bar_widget.dart';
import '/components/offer/offer_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_offers_found/no_offers_found_widget.dart';
import 'dart:ui';
import 'offers_widget.dart' show OffersWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class OffersModel extends FlutterFlowModel<OffersWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppBar component.
  late AppBarModel appBarModel;
  // Model for Offer component.
  late OfferModel offerModel;
  // Model for NoOffersFound component.
  late NoOffersFoundModel noOffersFoundModel;
  // Model for BusinessNavBar component.
  late BusinessNavBarModel businessNavBarModel;

  @override
  void initState(BuildContext context) {
    appBarModel = createModel(context, () => AppBarModel());
    offerModel = createModel(context, () => OfferModel());
    noOffersFoundModel = createModel(context, () => NoOffersFoundModel());
    businessNavBarModel = createModel(context, () => BusinessNavBarModel());
  }

  @override
  void dispose() {
    appBarModel.dispose();
    offerModel.dispose();
    noOffersFoundModel.dispose();
    businessNavBarModel.dispose();
  }
}
