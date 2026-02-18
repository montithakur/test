import 'package:flutter/material.dart';
import '../models/portfolio_item.dart';
import '../theme/app_theme.dart';

class PortfolioCard extends StatelessWidget {
  final PortfolioItem item;
  final VoidCallback? onTap;

  const PortfolioCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              Container(
                height: 220,
                width: double.infinity,
                color: _getCategoryColor(item.category),
                child: Center(
                  child: Icon(
                    _getCategoryIcon(item.category),
                    size: 48,
                    color: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppTheme.accentColor,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          item.category,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case 'branding':
        return const Color(0xFF6C5CE7);
      case 'web design':
        return const Color(0xFF00B894);
      case 'illustration':
        return const Color(0xFFFDAA5E);
      case 'packaging':
        return const Color(0xFFE17055);
      case 'ui/ux':
        return const Color(0xFF0984E3);
      case 'print':
        return const Color(0xFFD63031);
      default:
        return AppTheme.primaryColor;
    }
  }

  IconData _getCategoryIcon(String category) {
    switch (category.toLowerCase()) {
      case 'branding':
        return Icons.palette;
      case 'web design':
        return Icons.web;
      case 'illustration':
        return Icons.brush;
      case 'packaging':
        return Icons.inventory_2;
      case 'ui/ux':
        return Icons.phone_android;
      case 'print':
        return Icons.print;
      default:
        return Icons.design_services;
    }
  }
}
