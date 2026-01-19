import 'package:go_router/go_router.dart';
import 'views/user/user_list_page.dart';
import 'views/user/user_form_page.dart';
import 'views/user/user_show_page.dart';
import 'views/agent/agent_list_page.dart';
import 'views/agent/agent_form_page.dart';
import 'views/agent/agent_show_page.dart';
import 'views/property/property_list_page.dart';
import 'views/property/property_form_page.dart';
import 'views/property/property_show_page.dart';
import 'views/property_image/property_image_list_page.dart';
import 'views/property_image/property_image_form_page.dart';
import 'views/property_image/property_image_show_page.dart';
import 'views/favorite/favorite_list_page.dart';
import 'views/favorite/favorite_form_page.dart';
import 'views/favorite/favorite_show_page.dart';
import 'views/appointment/appointment_list_page.dart';
import 'views/appointment/appointment_form_page.dart';
import 'views/appointment/appointment_show_page.dart';
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const UserListPage(),
    ),
    GoRoute(
      path: '/user',
      builder: (context, state) => const UserListPage(),
    ),
    GoRoute(
      path: '/user/create',
      builder: (context, state) => const UserFormPage(),
    ),
    GoRoute(
      path: '/user/show/:id',
      builder: (context, state) => UserShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/user/edit/:id',
      builder: (context, state) => UserFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/agent',
      builder: (context, state) => const AgentListPage(),
    ),
    GoRoute(
      path: '/agent/create',
      builder: (context, state) => const AgentFormPage(),
    ),
    GoRoute(
      path: '/agent/show/:id',
      builder: (context, state) => AgentShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/agent/edit/:id',
      builder: (context, state) => AgentFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/property',
      builder: (context, state) => const PropertyListPage(),
    ),
    GoRoute(
      path: '/property/create',
      builder: (context, state) => const PropertyFormPage(),
    ),
    GoRoute(
      path: '/property/show/:id',
      builder: (context, state) => PropertyShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/property/edit/:id',
      builder: (context, state) => PropertyFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/property_image',
      builder: (context, state) => const PropertyimageListPage(),
    ),
    GoRoute(
      path: '/property_image/create',
      builder: (context, state) => const PropertyimageFormPage(),
    ),
    GoRoute(
      path: '/property_image/show/:id',
      builder: (context, state) => PropertyimageShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/property_image/edit/:id',
      builder: (context, state) => PropertyimageFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/favorite',
      builder: (context, state) => const FavoriteListPage(),
    ),
    GoRoute(
      path: '/favorite/create',
      builder: (context, state) => const FavoriteFormPage(),
    ),
    GoRoute(
      path: '/favorite/show/:id',
      builder: (context, state) => FavoriteShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/favorite/edit/:id',
      builder: (context, state) => FavoriteFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
    GoRoute(
      path: '/appointment',
      builder: (context, state) => const AppointmentListPage(),
    ),
    GoRoute(
      path: '/appointment/create',
      builder: (context, state) => const AppointmentFormPage(),
    ),
    GoRoute(
      path: '/appointment/show/:id',
      builder: (context, state) => AppointmentShowPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? '0') ?? 0,
      ),
    ),
    GoRoute(
      path: '/appointment/edit/:id',
      builder: (context, state) => AppointmentFormPage(
        itemId: int.tryParse(state.pathParameters['id'] ?? ''),
      ),
    ),
  ],
);
