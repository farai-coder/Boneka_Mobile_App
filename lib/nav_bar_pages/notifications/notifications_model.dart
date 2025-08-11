import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/not_found/no_notifications_found/no_notifications_found_widget.dart';
import 'dart:ui';
import 'notifications_widget.dart' show NotificationsWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class NotificationsModel extends FlutterFlowModel<NotificationsWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NoNotificationsFound component.
  late NoNotificationsFoundModel noNotificationsFoundModel;

  @override
  void initState(BuildContext context) {
    noNotificationsFoundModel =
        createModel(context, () => NoNotificationsFoundModel());
  }

  @override
  void dispose() {
    noNotificationsFoundModel.dispose();
  }
}
