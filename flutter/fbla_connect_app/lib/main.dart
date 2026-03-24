import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'services/i_api_service.dart';
import 'services/mock_api_service.dart';
import 'providers/auth_provider.dart';
import 'providers/feed_provider.dart';
import 'providers/hub_provider.dart';
import 'providers/events_provider.dart';
import 'providers/messages_provider.dart';
import 'providers/profile_provider.dart';
import 'router/router.dart';
import 'theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final IApiService api = MockApiService(); // swap to RealApiService() when backend is ready
  runApp(FblaConnectApp(api: api));
}

class FblaConnectApp extends StatelessWidget {
  final IApiService api;

  const FblaConnectApp({super.key, required this.api});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider<AuthProvider>(
          create: (_) => AuthProvider(api: api),
        ),
        ChangeNotifierProxyProvider<AuthProvider, FeedProvider>(
          create: (_) => FeedProvider(api: api),
          update: (_, auth, prev) => prev ?? FeedProvider(api: api),
        ),
        ChangeNotifierProxyProvider<AuthProvider, HubProvider>(
          create: (_) => HubProvider(api: api),
          update: (_, auth, prev) => prev ?? HubProvider(api: api),
        ),
        ChangeNotifierProxyProvider<AuthProvider, EventsProvider>(
          create: (_) => EventsProvider(api: api),
          update: (_, auth, prev) => prev ?? EventsProvider(api: api),
        ),
        ChangeNotifierProxyProvider<AuthProvider, MessagesProvider>(
          create: (_) => MessagesProvider(api: api),
          update: (_, auth, prev) => prev ?? MessagesProvider(api: api),
        ),
        ChangeNotifierProxyProvider<AuthProvider, ProfileProvider>(
          create: (_) => ProfileProvider(api: api),
          update: (_, auth, prev) => prev ?? ProfileProvider(api: api),
        ),
      ],
      child: const _AppRoot(),
    );
  }
}

class _AppRoot extends StatefulWidget {
  const _AppRoot();

  @override
  State<_AppRoot> createState() => _AppRootState();
}

class _AppRootState extends State<_AppRoot> {
  late final _router = buildRouter(context.read<AuthProvider>());

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'FBLA Connect',
      theme: buildFBLATheme(),
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}
