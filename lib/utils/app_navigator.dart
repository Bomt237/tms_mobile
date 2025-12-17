import 'package:flutter/material.dart';

/// Clé de navigation globale pour permettre la navigation depuis des services
/// (ex: NotificationService) sans avoir un BuildContext.
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();


