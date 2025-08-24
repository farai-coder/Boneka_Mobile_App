import 'dart:async';

import 'package:boneka/nav_bar_pages/customer_delivery.dart';
import 'package:boneka/nav_bar_pages/customer_requests/customer_requests_widget.dart';
import 'package:boneka/nav_bar_pages/supplierDelivery.dart';
import 'package:boneka/utils/edit_product.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
import 'package:provider/provider.dart';

import '/main.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'serialization_util.dart';

import '/index.dart';

export 'package:go_router/go_router.dart';
export 'serialization_util.dart';

const kTransitionInfoKey = '__transition_info__';

GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

class AppStateNotifier extends ChangeNotifier {
  AppStateNotifier._();

  static AppStateNotifier? _instance;
  static AppStateNotifier get instance => _instance ??= AppStateNotifier._();

  bool showSplashImage = true;

  void stopShowingSplashImage() {
    showSplashImage = false;
    notifyListeners();
  }
}

GoRouter createRouter(AppStateNotifier appStateNotifier) => GoRouter(
      initialLocation: '/',
      debugLogDiagnostics: true,
      refreshListenable: appStateNotifier,
      navigatorKey: appNavigatorKey,
      errorBuilder: (context, state) => LoginWidget(),
      routes: [
        FFRoute(
          name: '_initialize',
          path: '/',
          builder: (context, _) => LoginWidget(),
        ),
        FFRoute(
          name: SignupWidget.routeName,
          path: SignupWidget.routePath,
          builder: (context, params) => SignupWidget(),
        ),
        FFRoute(
          name: VerficationWidget.routeName,
          path: VerficationWidget.routePath,
          builder: (context, params) => VerficationWidget(),
        ),
        FFRoute(
          name: LoginWidget.routeName,
          path: LoginWidget.routePath,
          builder: (context, params) => LoginWidget(),
        ),
        FFRoute(
          name: HomeWidget.routeName,
          path: HomeWidget.routePath,
          builder: (context, params) => HomeWidget(),
        ),
        FFRoute(
          name: MyRequestsWidget.routeName,
          path: MyRequestsWidget.routePath,
          builder: (context, params) => MyRequestsWidget(
            role: params.getParam(
              'role',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: BusinessLocationWidget.routeName,
          path: BusinessLocationWidget.routePath,
          builder: (context, params) => BusinessLocationWidget(),
        ),
        FFRoute(
          name: RequestsWidget.routeName,
          path: RequestsWidget.routePath,
          builder: (context, params) => RequestsWidget(),
        ),
        FFRoute(
          name: MyOrdersWidget.routeName,
          path: MyOrdersWidget.routePath,
          builder: (context, params) => MyOrdersWidget(),
        ),
        FFRoute(
          name: BusinessHomeWidget.routeName,
          path: BusinessHomeWidget.routePath,
          builder: (context, params) => BusinessHomeWidget(),
        ),
        FFRoute(
          name: SettingsWidget.routeName,
          path: SettingsWidget.routePath,
          builder: (context, params) => SettingsWidget(),
        ),
        FFRoute(
          name: BrowseItemsWidget.routeName,
          path: BrowseItemsWidget.routePath,
          builder: (context, params) => BrowseItemsWidget(),
        ),
        //  FFRoute(
        //   name: BrowseItemToRequestWidget.routeName,
        //   path: BrowseItemToRequestWidget.routePath,
        //   builder: (context, params) => BrowseItemToRequestWidget(),
        // ),
        FFRoute(
          name: OffersWidget.routeName,
          path: OffersWidget.routePath,
          builder: (context, params) => OffersWidget(),
        ),
        FFRoute(
          name: CustomerOrdersWidget.routeName,
          path: CustomerOrdersWidget.routePath,
          builder: (context, params) => CustomerOrdersWidget(),
        ),
        FFRoute(
          name: MyDeliveriesWidget.routeName,
          path: MyDeliveriesWidget.routePath,
          builder: (context, params) => MyDeliveriesWidget(),
        ),
        FFRoute(
          name: CustomerRequestsWidget.routeName,
          path: CustomerRequestsWidget.routePath,
          builder: (context, params) => CustomerRequestsWidget(
            requestId: params.getParam(
              'requestId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: UpdateBusinessLocationWidget.routeName,
          path: UpdateBusinessLocationWidget.routePath,
          builder: (context, params) => UpdateBusinessLocationWidget(),
        ),
        FFRoute(
          name: UpdateinventoryWidget.routeName,
          path: UpdateinventoryWidget.routePath,
          builder: (context, params) => UpdateinventoryWidget(),
        ),
        FFRoute(
          name: ViewAnalyticsWidget.routeName,
          path: ViewAnalyticsWidget.routePath,
          builder: (context, params) => ViewAnalyticsWidget(),
        ),
        FFRoute(
          name: RateUsWidget.routeName,
          path: RateUsWidget.routePath,
          builder: (context, params) => RateUsWidget(),
        ),
        FFRoute(
          name: ForgotpasswordWidget.routeName,
          path: ForgotpasswordWidget.routePath,
          builder: (context, params) => ForgotpasswordWidget(),
        ),
        FFRoute(
          name: PostRequestWidget.routeName,
          path: PostRequestWidget.routePath,
          builder: (context, params) => PostRequestWidget(),
        ),
        FFRoute(
          name: SupplierReviewsWidget.routeName,
          path: SupplierReviewsWidget.routePath,
          builder: (context, params) => SupplierReviewsWidget(),
        ),
        FFRoute(
          name: ProfileWidget.routeName,
          path: ProfileWidget.routePath,
          builder: (context, params) => ProfileWidget(),
        ),
        FFRoute(
          name: WelcomeWidget.routeName,
          path: WelcomeWidget.routePath,
          builder: (context, params) => WelcomeWidget(),
        ),
        FFRoute(
          name: SellWidget.routeName,
          path: SellWidget.routePath,
          builder: (context, params) => SellWidget(),
        ),
        FFRoute(
          name: BusinessProfileWidget.routeName,
          path: BusinessProfileWidget.routePath,
          builder: (context, params) => BusinessProfileWidget(),
        ),
        FFRoute(
          name: NotificationsWidget.routeName,
          path: NotificationsWidget.routePath,
          builder: (context, params) => NotificationsWidget(),
        ),
        FFRoute(
          name: NegotiateonboardWidget.routeName,
          path: NegotiateonboardWidget.routePath,
          builder: (context, params) => NegotiateonboardWidget(),
        ),
        FFRoute(
          name: RequestonboardWidget.routeName,
          path: RequestonboardWidget.routePath,
          builder: (context, params) => RequestonboardWidget(),
        ),
        FFRoute(
          name: SelleronboardWidget.routeName,
          path: SelleronboardWidget.routePath,
          builder: (context, params) => SelleronboardWidget(),
        ),
        FFRoute(
          name: SwitchAccountsWidget.routeName,
          path: SwitchAccountsWidget.routePath,
          builder: (context, params) => SwitchAccountsWidget(),
        ),
        FFRoute(
          name: NotificationSettingsWidget.routeName,
          path: NotificationSettingsWidget.routePath,
          builder: (context, params) => NotificationSettingsWidget(),
        ),
        FFRoute(
          name: FeedbackSettingsWidget.routeName,
          path: FeedbackSettingsWidget.routePath,
          builder: (context, params) => FeedbackSettingsWidget(),
        ),
        FFRoute(
          name: BusinessSettingsWidget.routeName,
          path: BusinessSettingsWidget.routePath,
          builder: (context, params) => BusinessSettingsWidget(),
        ),
        FFRoute(
          name: LangaugeSettingsWidget.routeName,
          path: LangaugeSettingsWidget.routePath,
          builder: (context, params) => LangaugeSettingsWidget(),
        ),
        FFRoute(
          name: SecuritySettingsWidget.routeName,
          path: SecuritySettingsWidget.routePath,
          builder: (context, params) => SecuritySettingsWidget(),
        ),
        FFRoute(
          name: HelpAndSupportWidget.routeName,
          path: HelpAndSupportWidget.routePath,
          builder: (context, params) => HelpAndSupportWidget(),
        ),
        FFRoute(
          name: PlatformSettingsWidget.routeName,
          path: PlatformSettingsWidget.routePath,
          builder: (context, params) => PlatformSettingsWidget(),
        ),
        FFRoute(
          name: PersonalInformationWidget.routeName,
          path: PersonalInformationWidget.routePath,
          builder: (context, params) => PersonalInformationWidget(),
        ),
        FFRoute(
          name: SupplierDeliveriesWidget.routeName,
          path: SupplierDeliveriesWidget.routePath,
          builder: (context, params) => SupplierDeliveriesWidget(),
        ),
         FFRoute(
          name: EditProductWidget.routeName,
          path: EditProductWidget.routePath,
          builder: (context, params) => EditProductWidget(name: '', 
          description: '', 
          price: 0.0,
           quantity: 0, 
           category: ''),
        ),
        
        FFRoute(
          name: CounterNegotiationWidget.routeName,
          path: CounterNegotiationWidget.routePath,
          builder: (context, params) => CounterNegotiationWidget(
            imagePath: params.getParam(
              'imagePath',
              ParamType.String,
            ),
            productName: params.getParam(
              'productName',
              ParamType.String,
            ),
            productDescription: params.getParam(
              'productDescription',
              ParamType.String,
            ),
            initialPrice: params.getParam(
              'initialPrice',
              ParamType.double,
            ),
            requestId: params.getParam(
              'requestId',
              ParamType.String,
            ),
          ),
        ),
        FFRoute(
          name: AddItemWidget.routeName,
          path: AddItemWidget.routePath,
          builder: (context, params) => AddItemWidget(),
        ),
        FFRoute(
          name: UpdateItemWidget.routeName,
          path: UpdateItemWidget.routePath,
          builder: (context, params) => UpdateItemWidget(),
        )
      ].map((r) => r.toRoute(appStateNotifier)).toList(),
    );

extension NavParamExtensions on Map<String, String?> {
  Map<String, String> get withoutNulls => Map.fromEntries(
        entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
}

extension NavigationExtensions on BuildContext {
  void safePop() {
    // If there is only one route on the stack, navigate to the initial
    // page instead of popping.
    if (canPop()) {
      pop();
    } else {
      go('/');
    }
  }
}

extension _GoRouterStateExtensions on GoRouterState {
  Map<String, dynamic> get extraMap =>
      extra != null ? extra as Map<String, dynamic> : {};
  Map<String, dynamic> get allParams => <String, dynamic>{}
    ..addAll(pathParameters)
    ..addAll(uri.queryParameters)
    ..addAll(extraMap);
  TransitionInfo get transitionInfo => extraMap.containsKey(kTransitionInfoKey)
      ? extraMap[kTransitionInfoKey] as TransitionInfo
      : TransitionInfo.appDefault();
}

class FFParameters {
  FFParameters(this.state, [this.asyncParams = const {}]);

  final GoRouterState state;
  final Map<String, Future<dynamic> Function(String)> asyncParams;

  Map<String, dynamic> futureParamValues = {};

  // Parameters are empty if the params map is empty or if the only parameter
  // present is the special extra parameter reserved for the transition info.
  bool get isEmpty =>
      state.allParams.isEmpty ||
      (state.allParams.length == 1 &&
          state.extraMap.containsKey(kTransitionInfoKey));
  bool isAsyncParam(MapEntry<String, dynamic> param) =>
      asyncParams.containsKey(param.key) && param.value is String;
  bool get hasFutures => state.allParams.entries.any(isAsyncParam);
  Future<bool> completeFutures() => Future.wait(
        state.allParams.entries.where(isAsyncParam).map(
          (param) async {
            final doc = await asyncParams[param.key]!(param.value)
                .onError((_, __) => null);
            if (doc != null) {
              futureParamValues[param.key] = doc;
              return true;
            }
            return false;
          },
        ),
      ).onError((_, __) => [false]).then((v) => v.every((e) => e));

  dynamic getParam<T>(
    String paramName,
    ParamType type, {
    bool isList = false,
  }) {
    if (futureParamValues.containsKey(paramName)) {
      return futureParamValues[paramName];
    }
    if (!state.allParams.containsKey(paramName)) {
      return null;
    }
    final param = state.allParams[paramName];
    // Got parameter from `extras`, so just directly return it.
    if (param is! String) {
      return param;
    }
    // Return serialized value.
    return deserializeParam<T>(
      param,
      type,
      isList,
    );
  }
}

class FFRoute {
  const FFRoute({
    required this.name,
    required this.path,
    required this.builder,
    this.requireAuth = false,
    this.asyncParams = const {},
    this.routes = const [],
  });

  final String name;
  final String path;
  final bool requireAuth;
  final Map<String, Future<dynamic> Function(String)> asyncParams;
  final Widget Function(BuildContext, FFParameters) builder;
  final List<GoRoute> routes;

  GoRoute toRoute(AppStateNotifier appStateNotifier) => GoRoute(
        name: name,
        path: path,
        pageBuilder: (context, state) {
          fixStatusBarOniOS16AndBelow(context);
          final ffParams = FFParameters(state, asyncParams);
          final page = ffParams.hasFutures
              ? FutureBuilder(
                  future: ffParams.completeFutures(),
                  builder: (context, _) => builder(context, ffParams),
                )
              : builder(context, ffParams);
          final child = page;

          final transitionInfo = state.transitionInfo;
          return transitionInfo.hasTransition
              ? CustomTransitionPage(
                  key: state.pageKey,
                  child: child,
                  transitionDuration: transitionInfo.duration,
                  transitionsBuilder:
                      (context, animation, secondaryAnimation, child) =>
                          PageTransition(
                    type: transitionInfo.transitionType,
                    duration: transitionInfo.duration,
                    reverseDuration: transitionInfo.duration,
                    alignment: transitionInfo.alignment,
                    child: child,
                  ).buildTransitions(
                    context,
                    animation,
                    secondaryAnimation,
                    child,
                  ),
                )
              : MaterialPage(key: state.pageKey, child: child);
        },
        routes: routes,
      );
}

class TransitionInfo {
  const TransitionInfo({
    required this.hasTransition,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });

  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  static TransitionInfo appDefault() => TransitionInfo(hasTransition: false);
}

class RootPageContext {
  const RootPageContext(this.isRootPage, [this.errorRoute]);
  final bool isRootPage;
  final String? errorRoute;

  static bool isInactiveRootPage(BuildContext context) {
    final rootPageContext = context.read<RootPageContext?>();
    final isRootPage = rootPageContext?.isRootPage ?? false;
    final location = GoRouterState.of(context).uri.toString();
    return isRootPage &&
        location != '/' &&
        location != rootPageContext?.errorRoute;
  }

  static Widget wrap(Widget child, {String? errorRoute}) => Provider.value(
        value: RootPageContext(true, errorRoute),
        child: child,
      );
}

extension GoRouterLocationExtension on GoRouter {
  String getCurrentLocation() {
    final RouteMatch lastMatch = routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }
}
