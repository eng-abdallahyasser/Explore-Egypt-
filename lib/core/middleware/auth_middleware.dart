import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../services/storage_service.dart';
import '../routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final storageService = StorageService.to;
    
    // If user is not logged in and trying to access a protected route
    if (!storageService.isLoggedIn() && route != AppRoutes.LOGIN && route != AppRoutes.SIGNUP) {
      return const RouteSettings(name: AppRoutes.LOGIN);
    }
    
    // If user is logged in and trying to access login/signup
    if (storageService.isLoggedIn() && (route == AppRoutes.LOGIN || route == AppRoutes.SIGNUP)) {
      return const RouteSettings(name: AppRoutes.HOME);
    }
    
    return null;
  }
}
