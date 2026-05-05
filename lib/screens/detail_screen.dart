import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../theme/app_theme.dart';
import '../widgets/type_badge.dart';
import '../widgets/stat_bar.dart';

class DetailScreen extends StatelessWidget {
  final Pokemon pokemon;

  const DetailScreen({super.key, required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final primaryType = pokemon.types.first;
    final typeColor = TypeColors.getColor(primaryType);

    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: CustomScrollView(
        slivers: [
          // ─── APP BAR dengan warna tipe ───
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            backgroundColor: typeColor.withValues(alpha: 0.85),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      typeColor.withValues(alpha: 0.9),
                      typeColor.withValues(alpha: 0.4),
                      AppTheme.darkBg,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      Image.asset(
                        pokemon.assetImagePath,
                        width: 120,
                        height: 120,
                        fit: BoxFit.contain,
                        errorBuilder: (_, __, ___) {
                          return Text(
                            pokemon.emoji,
                            style: const TextStyle(fontSize: 90),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          // ─── KONTEN DETAIL ───
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 40),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Nama + nomor + tipe
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '#${pokemon.id.toString().padLeft(3, '0')}',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.white.withValues(alpha: 0.45),
                              ),
                            ),
                            Text(
                              pokemon.name,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Wrap(
                        spacing: 6,
                        children: pokemon.types
                            .map((t) => TypeBadge(type: t))
                            .toList(),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // Deskripsi
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
                    ),
                    child: Text(
                      pokemon.description,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.75),
                        fontSize: 13.5,
                        height: 1.6,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ─── INFO UMUM ───
                  _SectionTitle('Informasi Umum'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _InfoCard(label: 'Ability', value: pokemon.ability),
                      const SizedBox(width: 10),
                      _InfoCard(label: 'Role', value: pokemon.role),
                    ],
                  ),
                  const SizedBox(height: 10),
                  _InfoCard(
                    label: 'Evolusi',
                    value: pokemon.evolusi,
                    fullWidth: true,
                  ),

                  const SizedBox(height: 20),

                  // ─── STATISTIK ───
                  _SectionTitle('Base Stats'),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: AppTheme.cardBg,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
                    ),
                    child: Column(
                      children: pokemon.stats.entries
                          .map((e) => StatBar(label: e.key, value: e.value))
                          .toList(),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Total stats
                  Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'Total: ${pokemon.totalStats}',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white.withValues(alpha: 0.4),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // ─── KELEMAHAN ───
                  _SectionTitle('Kelemahan'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: pokemon.weakness.map((weakness) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF3D1A1A),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFCC0000).withValues(alpha: 0.4),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.arrow_downward,
                              color: Color(0xFFFF6B6B),
                              size: 12,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              weakness,
                              style: const TextStyle(
                                color: Color(0xFFFF6B6B),
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),

                  // ─── PARTNER COCOK ───
                  _SectionTitle('Partner Cocok'),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: pokemon.partners.map((partner) {
                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.cardBg,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12),
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.handshake_outlined,
                              color: Color(0xFF64B5F6),
                              size: 14,
                            ),
                            const SizedBox(width: 6),
                            Text(
                              partner,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── HELPER WIDGETS ───

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String label;
  final String value;
  final bool fullWidth;

  const _InfoCard({
    required this.label,
    required this.value,
    this.fullWidth = false,
  });

  @override
  Widget build(BuildContext context) {
    final content = Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.07)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.white.withValues(alpha: 0.45),
              letterSpacing: 0.3,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );

    return fullWidth ? content : Expanded(child: content);
  }
}
