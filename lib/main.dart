import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'viewmodels/user_viewmodel.dart';
import 'repositories/user/user_repository_impl.dart';
import 'viewmodels/agent_viewmodel.dart';
import 'repositories/agent/agent_repository_impl.dart';
import 'viewmodels/property_viewmodel.dart';
import 'repositories/property/property_repository_impl.dart';
import 'viewmodels/property_image_viewmodel.dart';
import 'repositories/property_image/property_image_repository_impl.dart';
import 'viewmodels/favorite_viewmodel.dart';
import 'repositories/favorite/favorite_repository_impl.dart';
import 'viewmodels/appointment_viewmodel.dart';
import 'repositories/appointment/appointment_repository_impl.dart';
import 'app.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => UserViewModel(UserRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => AgentViewModel(AgentRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => PropertyViewModel(PropertyRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => PropertyimageViewModel(PropertyimageRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => FavoriteViewModel(FavoriteRepositoryImpl()),
        ),
        ChangeNotifierProvider(
          create: (_) => AppointmentViewModel(AppointmentRepositoryImpl()),
        ),
      ],
      child: const MyApp(),
    ),
  );
}
