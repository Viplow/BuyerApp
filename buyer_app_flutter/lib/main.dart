import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'screens/login_screen.dart';
import 'screens/product_listing_screen.dart';
import 'screens/product_detail_screen.dart';
import 'widgets/perf_overlay.dart';

void main() {
  runApp(const BuyerApp());
}

class BuyerApp extends StatelessWidget {
  const BuyerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => AuthProvider(),
      child: MaterialApp(
        title: 'B2B Buyer',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1a365d), brightness: Brightness.light),
          useMaterial3: true,
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF1a365d),
            foregroundColor: Colors.white,
            elevation: 0,
          ),
        ),
        home: Consumer<AuthProvider>(
          builder: (context, auth, _) {
            if (auth.isAuthenticated) {
              return const ProductListingScreen();
            }
            return const LoginScreen();
          },
        ),
        onGenerateRoute: (settings) {
          if (settings.name == ProductDetailScreen.routeName) {
            final args = settings.arguments! as ProductDetailScreenArgs;
            return MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: args.product),
            );
          }
          return null;
        },
        builder: (context, child) {
          final padding = MediaQuery.of(context).padding;
          return Stack(
            children: [
              if (child != null) child!,
              if (kDebugMode)
                Positioned(
                  top: padding.top + 8,
                  right: 8,
                  child: const PerfOverlay(),
                ),
            ],
          );
        },
      ),
    );
  }
}
