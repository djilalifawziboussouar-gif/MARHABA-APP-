import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/site_touristique.dart';
import '../providers/favori_provider.dart';

class FavoriteButton extends StatelessWidget {
  final SiteTouristique site;
  final Color? color;
  final double? size;

  const FavoriteButton({
    super.key,
    required this.site,
    this.color,
    this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<FavoriProvider>(
      builder: (context, favoriProvider, child) {
        final isFavorited = favoriProvider.isFavorited(site.id);
        return GestureDetector(
          onTap: () {
            favoriProvider.toggleFavorite(site);
          },
          child: Icon(
            isFavorited ? Icons.favorite : Icons.favorite_border,
            color: isFavorited ? Colors.red : (color ?? const Color(0xFF006D77)),
            size: size ?? 28,
          ),
        );
      },
    );
  }
}
