import 'package:flutter/material.dart';
import 'package:jenvedha_app/features/home/domain/entities/home_entities.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/action_card.dart';
import 'package:jenvedha_app/features/home/presentation/widgets/swipable_card_wrapper.dart';

class StackedActionCards extends StatelessWidget {
  final List<ActionEntity> actions;
  final Function(ActionEntity, bool) onSwipe; // bool isApproved

  const StackedActionCards({
    super.key,
    required this.actions,
    required this.onSwipe,
  });

  @override
  Widget build(BuildContext context) {
    if (actions.isEmpty) return const SizedBox.shrink();

    return Stack(
      alignment: Alignment.topCenter,
      clipBehavior: Clip.none,
      children: [
        // The card underneath (clearly visible "peek")
        if (actions.length > 1)
          Positioned(
            bottom: -10,
            left: 20,
            right: 20,
            child: _buildCardBack(
              opacity: 0.5,
              height: 100, // Just a partial height to peek
              borderRadius: 30,
            ),
          ),

        // A second subtle layer for depth
        if (actions.length > 2)
          Positioned(
            bottom: -18,
            left: 40,
            right: 40,
            child: _buildCardBack(opacity: 0.2, height: 100, borderRadius: 24),
          ),

        // The Top (Active) Swipable Card
        SwipableCardWrapper(
          key: ValueKey(actions.first.detailTitle + actions.first.personName),
          onSwipedRight: () => onSwipe(actions.first, true),
          onSwipedLeft: () => onSwipe(actions.first, false),
          child: ActionCard(action: actions.first),
        ),
      ],
    );
  }

  Widget _buildCardBack({
    required double opacity,
    required double height,
    required double borderRadius,
  }) {
    return Container(
      height: height,
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: opacity),
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
        border: Border.all(color: Colors.grey.withValues(alpha: 0.1), width: 1),
      ),
    );
  }
}
