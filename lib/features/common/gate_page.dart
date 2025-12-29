import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:go_router/go_router.dart';

import '../../core/auth/app_user.dart';
import '../../core/auth/user_repo.dart' hide AppUser;

class GatePage extends StatelessWidget {
  const GatePage({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snap) {
        final user = snap.data;

        if (snap.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        if (user == null) {
          // TODO: /login route'un varsa ona yönlendir
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) context.go('/login');
          });
          return const SizedBox.shrink();
        }

        return FutureBuilder<AppUser?>(
          future: UserRepo().getUser(user.uid),
          builder: (context, s) {
            if (s.connectionState != ConnectionState.done) {
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            }

            final appUser = s.data;
            if (appUser == null) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (context.mounted) context.go('/login');
              });
              return const SizedBox.shrink();
            }

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!context.mounted) return;

              switch (appUser.role) {
                case UserRole.admin:
                  context.go('/admin/dashboard');
                  break;
                case UserRole.coach:
                  // şimdilik admin dashboard'u görsün (tasarım bitince performance'a da bağlarız)
                  context.go('/admin/dashboard');
                  break;
                case UserRole.athlete:
                  context.go('/admin/performance');
                  break;
              }
            });

            return const SizedBox.shrink();
          },
        );
      },
    );
  }
}
