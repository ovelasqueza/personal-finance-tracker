import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';

import '../../presentation/bloc/auth/auth_bloc.dart';
import '../../presentation/bloc/auth/auth_state.dart';
import '../../presentation/screens/auth/login_screen.dart';
import '../../presentation/screens/auth/register_screen.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/transacciones/transacciones_screen.dart';
import '../../presentation/screens/transacciones/add_transaccion_screen.dart';
import '../../presentation/screens/categorias/categorias_screen.dart';
import '../../presentation/screens/categorias/add_categoria_screen.dart';
import '../../presentation/screens/reportes/reportes_screen.dart';


class AppRouter {
  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _shellNavigatorKey = GlobalKey<NavigatorState>();

  static GoRouter get router => _router;

  static final GoRouter _router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: '/login',
    redirect: _redirect,
    routes: [
      // Auth routes
      GoRoute(
        path: '/login',
        name: 'login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        name: 'register',
        builder: (context, state) => const RegisterScreen(),
      ),

      // Main app routes
      ShellRoute(
        navigatorKey: _shellNavigatorKey,
        builder: (context, state, child) => HomeScreen(child: child),
        routes: [
          GoRoute(
            path: '/home',
            name: 'home',
            builder: (context, state) => const HomeContent(),
          ),
          GoRoute(
            path: '/transacciones',
            name: 'transacciones',
            builder: (context, state) => const TransaccionesScreen(),
            routes: [
              GoRoute(
                path: '/add',
                name: 'add-transaccion',
                builder: (context, state) => const AddTransaccionScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/categorias',
            name: 'categorias',
            builder: (context, state) => const CategoriasScreen(),
            routes: [
              GoRoute(
                path: '/add',
                name: 'add-categoria',
                builder: (context, state) => const AddCategoriaScreen(),
              ),
            ],
          ),
          GoRoute(
            path: '/reportes',
            name: 'reportes',
            builder: (context, state) => const ReportesScreen(),
          ),

        ],
      ),
    ],
  );

  static String? _redirect(BuildContext context, GoRouterState state) {
    final authBloc = GetIt.instance<AuthBloc>();
    final authState = authBloc.state;

    final isAuthRoute =
        state.matchedLocation == '/login' ||
        state.matchedLocation == '/register';

    if (authState is AuthAuthenticated) {
      // User is authenticated, redirect to home if on auth route
      if (isAuthRoute) {
        return '/home';
      }
      return null; // Allow navigation to requested route
    } else if (authState is AuthUnauthenticated || authState is AuthError) {
      // User is not authenticated, redirect to login if not on auth route
      if (!isAuthRoute) {
        return '/login';
      }
      return null; // Allow navigation to auth routes
    }

    // For loading or initial states, stay on current route
    return null;
  }
}

// Home content with dashboard
class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Welcome header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.blue, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.account_balance_wallet, size: 48, color: Colors.white),
                SizedBox(height: 12),
                Text(
                  '¡Bienvenido!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Gestiona tus finanzas de manera inteligente',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Quick actions
          const Text(
            'Accesos Rápidos',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Action cards grid
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = constraints.maxWidth > 600 ? 2 : 1;
              return GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 3,
                children: [
                  _buildActionCard(
                    context,
                    icon: Icons.add_circle,
                    title: 'Nueva Transacción',
                    subtitle: 'Registra ingresos y gastos',
                    color: Colors.green,
                    onTap: () => context.go('/transacciones/add'),
                  ),
                  _buildActionCard(
                    context,
                    icon: Icons.category,
                    title: 'Gestionar Categorías',
                    subtitle: 'Organiza tus transacciones',
                    color: Colors.orange,
                    onTap: () => context.go('/categorias'),
                  ),
                  _buildActionCard(
                    context,
                    icon: Icons.list_alt,
                    title: 'Ver Transacciones',
                    subtitle: 'Historial completo',
                    color: Colors.blue,
                    onTap: () => context.go('/transacciones'),
                  ),
                  _buildActionCard(
                    context,
                    icon: Icons.analytics,
                    title: 'Reportes',
                    subtitle: 'Análisis y estadísticas',
                    color: Colors.purple,
                    onTap: () => context.go('/reportes'),
                  ),
                ],
              );
            },
          ),
          const SizedBox(height: 24),
          
          // Features section
          const Text(
            'Características',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          
          // Feature cards
          _buildFeatureCard(
            icon: Icons.security,
            title: 'Seguro y Confiable',
            description: 'Tus datos están protegidos con Firebase Authentication',
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            icon: Icons.sync,
            title: 'Sincronización en Tiempo Real',
            description: 'Accede a tus datos desde cualquier dispositivo',
          ),
          const SizedBox(height: 12),
          _buildFeatureCard(
            icon: Icons.insights,
            title: 'Análisis Inteligente',
            description: 'Obtén insights sobre tus hábitos financieros',
          ),
        ],
      ),
    );
  }
  
  Widget _buildActionCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: color, size: 24),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.grey[400], size: 16),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          children: [
            Icon(icon, color: Colors.blue, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
