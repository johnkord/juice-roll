import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/expectation_check.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for Expectation Check options.
class ExpectationCheckDialog extends StatelessWidget {
  final ExpectationCheck expectationCheck;
  final void Function(RollResult) onRoll;

  const ExpectationCheckDialog({
    super.key,
    required this.expectationCheck,
    required this.onRoll,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.t.expectationCheck.dialog;
    return SimpleOracleDialog(
      title: l.title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Introduction
          OracleDialogIntro(
            icon: Icons.help_outline,
            iconColor: JuiceTheme.info,
            backgroundColor: JuiceTheme.info10,
            text: l.intro,
          ),
          const SizedBox(height: 10),

          // Use cases row
          Row(
            children: [
              Expanded(
                child: _ExpectUseCaseBox(
                  icon: Icons.psychology,
                  title: l.storyEvents,
                  example: l.storyEventsExample,
                  color: JuiceTheme.mystic,
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ExpectUseCaseBox(
                  icon: Icons.person,
                  title: l.npcBehavior,
                  example: l.npcBehaviorExample,
                  color: JuiceTheme.categoryCharacter,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Outcome reference grid
          _buildOutcomeGrid(context.t),

          const SizedBox(height: 12),

          // Roll button
          _ExpectDialogOption(
            title: l.roll,
            subtitle: l.rollHint,
            icon: Icons.casino,
            iconColor: JuiceTheme.gold,
            highlighted: true,
            onTap: () {
              onRoll(expectationCheck.check());
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 8),

          // Tip
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: JuiceTheme.parchmentDark08,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.tips_and_updates,
                    size: 12, color: JuiceTheme.juiceOrange),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.tip,
                    style: TextStyle(
                      fontSize: 9,
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.parchmentDark,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOutcomeGrid(Translations t) {
    final l = t.expectationCheck.dialog;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: JuiceTheme.gold05,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: JuiceTheme.gold20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.casino, size: 12, color: JuiceTheme.gold),
              const SizedBox(width: 4),
              Text(
                l.outcomes,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: JuiceTheme.gold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Expected outcomes (positive zone)
          Row(
            children: [
              _ExpectOutcomeChip(
                  dice: '++',
                  label: l.chips.expectedIntensified,
                  color: JuiceTheme.success,
                  isIntense: true),
              const SizedBox(width: 4),
              _ExpectOutcomeChip(
                  dice: '+○', label: l.chips.expected, color: JuiceTheme.success),
            ],
          ),
          const SizedBox(height: 4),
          // Middle outcomes
          Row(
            children: [
              _ExpectOutcomeChip(
                  dice: '+−', label: l.chips.nextMost, color: JuiceTheme.gold),
              const SizedBox(width: 4),
              _ExpectOutcomeChip(
                  dice: '−+', label: l.chips.nextMost, color: JuiceTheme.gold),
            ],
          ),
          const SizedBox(height: 4),
          // Modifier outcomes (contextual - what helps/hurts character)
          Row(
            children: [
              _ExpectOutcomeChip(
                dice: '○+',
                label: l.chips.favorable,
                color: JuiceTheme.gold,
                tooltip: l.tooltips.favorable,
              ),
              const SizedBox(width: 4),
              _ExpectOutcomeChip(
                dice: '○−',
                label: l.chips.unfavorable,
                color: JuiceTheme.gold,
                tooltip: l.tooltips.unfavorable,
              ),
            ],
          ),
          const SizedBox(height: 4),
          // Special & Opposite
          Row(
            children: [
              _ExpectOutcomeChip(
                dice: '○○',
                label: l.chips.modifiedIdea,
                color: JuiceTheme.juiceOrange,
                isSpecial: true,
                tooltip: l.tooltips.modifiedIdea,
              ),
              const SizedBox(width: 4),
              _ExpectOutcomeChip(
                  dice: '−○', label: l.chips.opposite, color: JuiceTheme.danger),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              _ExpectOutcomeChip(
                  dice: '−−',
                  label: l.chips.oppositeIntensified,
                  color: JuiceTheme.danger,
                  isIntense: true),
              const Spacer(),
            ],
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// HELPER WIDGETS (Private to this file)
// =============================================================================

/// Use case box for Expectation Check dialog.
class _ExpectUseCaseBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String example;
  final Color color;

  const _ExpectUseCaseBox({
    required this.icon,
    required this.title,
    required this.example,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 12, color: color),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            example,
            style: TextStyle(
              fontSize: 9,
              fontStyle: FontStyle.italic,
              color: color.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }
}

/// Outcome chip for Expectation Check grid.
class _ExpectOutcomeChip extends StatelessWidget {
  final String dice;
  final String label;
  final Color color;
  final bool isIntense;
  final bool isSpecial;
  final String? tooltip;

  const _ExpectOutcomeChip({
    required this.dice,
    required this.label,
    required this.color,
    this.isIntense = false,
    this.isSpecial = false,
    this.tooltip,
  });

  @override
  Widget build(BuildContext context) {
    final container = Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(isIntense || isSpecial ? 0.15 : 0.08),
        borderRadius: BorderRadius.circular(4),
        border: isIntense || isSpecial || tooltip != null
            ? Border.all(color: color.withOpacity(0.4), width: 1)
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 1),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Text(
              dice,
              style: TextStyle(
                fontSize: 9,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 9,
                fontWeight: isIntense || tooltip != null
                    ? FontWeight.bold
                    : FontWeight.normal,
                color: color,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (isIntense) Icon(Icons.whatshot, size: 10, color: color),
          if (isSpecial) Icon(Icons.auto_awesome, size: 10, color: color),
          if (tooltip != null)
            Icon(Icons.help_outline, size: 9, color: color.withOpacity(0.6)),
        ],
      ),
    );

    final content = tooltip != null
        ? Tooltip(
            message: tooltip!,
            preferBelow: true,
            textStyle: const TextStyle(fontSize: 11, color: Colors.white),
            decoration: BoxDecoration(
              color: JuiceTheme.surface,
              borderRadius: BorderRadius.circular(4),
              border: Border.all(color: color.withOpacity(0.5)),
            ),
            child: container,
          )
        : container;

    return Expanded(child: content);
  }
}

/// Dialog option for Expectation Check.
class _ExpectDialogOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final bool highlighted;
  final VoidCallback onTap;

  const _ExpectDialogOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    this.highlighted = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            border: Border.all(
              color:
                  highlighted ? iconColor.withOpacity(0.5) : JuiceTheme.gold30,
              width: highlighted ? 2 : 1,
            ),
            borderRadius: BorderRadius.circular(8),
            color: highlighted ? iconColor.withOpacity(0.1) : JuiceTheme.gold08,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: iconColor,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      color: JuiceTheme.parchmentDark,
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Icon(
                Icons.chevron_right,
                size: 20,
                color: iconColor.withOpacity(0.6),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
