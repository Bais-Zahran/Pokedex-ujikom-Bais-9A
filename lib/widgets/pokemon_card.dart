import 'package:flutter/material.dart';
import '../models/pokemon.dart';
import '../theme/app_theme.dart';
import 'type_badge.dart';

class PokemonCard extends StatelessWidget {
  final Pokemon pokemon;
  final VoidCallback onTap;

  const PokemonCard({
    super.key,
    required this.pokemon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: _buildDecoration(),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          children: [
            _buildTypeBackground(),
            _buildContent(),
          ],
        ),
      ),
    );
  }

  BoxDecoration _buildDecoration() {
    return BoxDecoration(
      color: AppTheme.cardBg,
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withOpacity(0.08)),
    );
  }

  Widget _buildTypeBackground() {
    final primaryType = pokemon.types.first;
    final typeColor = TypeColors.getColor(primaryType);

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      height: 80,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              typeColor.withOpacity(0.5),
              typeColor.withOpacity(0.1),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildPokedexNumber(),
          const SizedBox(height: 4),
          _buildPokemonImage(),
          const SizedBox(height: 8),
          _buildPokemonName(),
          const SizedBox(height: 6),
          _buildTypeBadges(),
        ],
      ),
    );
  }

  Widget _buildPokedexNumber() {
    return Text(
      '#${pokemon.id.toString().padLeft(3, '0')}',
      style: TextStyle(
        fontSize: 11,
        color: Colors.white.withOpacity(0.5),
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _buildPokemonImage() {
    return Center(
      child: Image.asset(
        pokemon.assetImagePath,
        width: 80,
        height: 80,
        fit: BoxFit.contain,
        errorBuilder: (_, __, ___) => Text(
          pokemon.emoji,
          style: const TextStyle(fontSize: 52),
        ),
      ),
    );
  }

  Widget _buildPokemonName() {
    return Center(
      child: Text(
        pokemon.name,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildTypeBadges() {
    return Center(
      child: Wrap(
        spacing: 4,
        runSpacing: 4,
        alignment: WrapAlignment.center,
        children: pokemon.types
            .map((type) => TypeBadge(type: type, small: true))
            .toList(),
      ),
    );
  }
}
