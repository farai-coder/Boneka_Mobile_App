import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'app_bar_model.dart';
export 'app_bar_model.dart';

class AppBarWidget extends StatefulWidget {
  const AppBarWidget({super.key});

  @override
  State<AppBarWidget> createState() => _AppBarWidgetState();
}

class _AppBarWidgetState extends State<AppBarWidget> {
  late AppBarModel _model;
  final int notificationCount = 0; // Example large number

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AppBarModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final displayCount =
        notificationCount > 99 ? '99+' : notificationCount.toString();
    final badgeSize = notificationCount > 99 ? 28.0 : 25.0;
    final fontSize = notificationCount > 99 ? 10.0 : 12.0;
    final shouldShowBadge = notificationCount > 0;

    return Container(
      decoration: BoxDecoration(
        color: Colors.transparent,
      ),
      child: Align(
        alignment: AlignmentDirectional(0.0, -1.0),
        child: Container(
          height: 80.0,
          decoration: BoxDecoration(
            color: theme.secondaryBackground,
            boxShadow: [
              BoxShadow(
                blurRadius: 3.0,
                color: Color(0x33000000),
                offset: Offset(0.0, 1.0),
                spreadRadius: 0.0,
              )
            ],
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(12.0),
              bottomRight: Radius.circular(12.0),
              topLeft: Radius.circular(0.0),
              topRight: Radius.circular(0.0),
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(5.0, 5.0, 5.0, 5.0),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(5.0, 0.0, 0.0, 0.0),
                  child: Container(
                    width: 106.63,
                    height: 40.0,
                    decoration: BoxDecoration(
                      color: theme.accent1,
                      borderRadius: BorderRadius.circular(12.0),
                      shape: BoxShape.rectangle,
                    ),
                    child: Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text(
                          'BONEKA',
                          style: theme.titleLarge.override(
                            font: GoogleFonts.interTight(
                              fontWeight: FontWeight.bold,
                              fontStyle: theme.titleLarge.fontStyle,
                            ),
                            color: theme.primary,
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Container(
                      width: 40.0,
                      height: 40.0,
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: FlutterFlowIconButton(
                              borderRadius: 20.0,
                              buttonSize: 40.0,
                              fillColor: theme.accent1,
                              icon: Icon(
                                Icons.chat_bubble_outline_outlined,
                                color: theme.primary,
                                size: 20.0,
                              ),
                              onPressed: () async {
                                context
                                    .pushNamed(NotificationsWidget.routeName);
                              },
                            ),
                          ),
                          if (shouldShowBadge)
                            Positioned(
                              right: -6,
                              top: -6,
                              child: Container(
                                width: badgeSize,
                                height: badgeSize,
                                constraints: BoxConstraints(
                                  minWidth: badgeSize,
                                  minHeight: badgeSize,
                                ),
                                padding: EdgeInsets.symmetric(horizontal: 4.0),
                                decoration: BoxDecoration(
                                  color: theme.error,
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: theme.error.withOpacity(0.3),
                                      blurRadius: 4,
                                      spreadRadius: 1,
                                      offset: Offset(0, 2),
                                    )
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    displayCount,
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.inter(
                                      fontSize: fontSize,
                                      fontWeight: FontWeight.bold,
                                      color: theme.primaryBackground,
                                      height: 1.2,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12.0),
                    // Hamburger menu (3 dots) with conditional navigation
                    FlutterFlowIconButton(
                      borderRadius: 20.0,
                      buttonSize: 40.0,
                      fillColor: theme.accent1,
                      icon: Icon(
                        Icons.more_vert,
                        color: theme.primary,
                        size: 20.0,
                      ),
                     onPressed: () async {

                          if (FFAppState().isPersonalAccount == true) {
                            context.pushNamed(ProfileWidget.routeName);
                          } else {
                            context.pushNamed(BusinessProfileWidget.routeName);
                          }
                          print('current page: ${FFAppState().currentPagePath}');
                        }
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
