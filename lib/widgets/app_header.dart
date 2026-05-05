import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../utils/responsive_utils.dart';

class AppHeader extends StatelessWidget {
  final bool showBackButton;
  final VoidCallback? onBackPressed;

  const AppHeader({
    super.key,
    this.showBackButton = true,
    this.onBackPressed,
  });

  @override
  Widget build(BuildContext context) {
    // Init responsive once per build — cheap, no side-effects
    AppResponsive.init(context);

    final user = context.watch<AuthProvider>().user;
    final String displayName = user?.displayName ?? "User";

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 56, 16, 16),
      decoration: const BoxDecoration(
        color: Color(0xFF7CB342),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // ── LEFT SLOT ──────────────────────────────────────
          if (showBackButton)
            IconButton(
              padding: EdgeInsets.zero,
              constraints: const BoxConstraints(),
              icon: const Icon(Icons.arrow_back, color: Colors.white, size: 32),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
          else
            // "Hi, Name" greeting — constrained so long names never overflow
            Flexible(
              child: SafeHeaderGreeting(
                displayName: displayName,
                crossAxisAlignment: CrossAxisAlignment.start,
              ),
            ),

          // ── RIGHT SLOT ─────────────────────────────────────
          if (showBackButton)
            // Back-button variant: show greeting on the right
            Flexible(
              child: SafeHeaderGreeting(
                displayName: displayName,
                crossAxisAlignment: CrossAxisAlignment.end,
              ),
            )
          else
            const Icon(Icons.list, color: Colors.white, size: 32),
        ],
      ),
    );
  }
}
