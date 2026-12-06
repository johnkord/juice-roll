import 'package:flutter/material.dart';
import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/name_generator.dart';
import '../theme/juice_theme.dart';
import '../shared/oracle_dialog.dart';
import '../shared/dialog_components.dart';

/// Dialog for Name Generator options.
class NameGeneratorDialog extends StatelessWidget {
  final NameGenerator nameGenerator;
  final void Function(RollResult) onRoll;

  const NameGeneratorDialog({
    super.key,
    required this.nameGenerator,
    required this.onRoll,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.t.names.dialog;
    return SimpleOracleDialog(
      title: l.title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Simple Method section
          SectionHeader(
            icon: Icons.casino,
            title: l.simpleMethod,
            subtitle: l.simpleMethodHint,
            fontSize: 13,
          ),
          const SizedBox(height: 6),
          _NameDialogOption(
            title: l.allColumns,
            subtitle: l.allColumnsHint,
            icon: Icons.grid_3x3,
            iconColor: JuiceTheme.gold,
            onTap: () {
              onRoll(nameGenerator.generate());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          _NameDialogOption(
            title: l.column1Only,
            subtitle: l.column1OnlyHint,
            icon: Icons.view_column,
            iconColor: JuiceTheme.juiceOrange,
            onTap: () {
              onRoll(nameGenerator.generateColumn1Only());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 12),
          
          // Pattern Method section
          SectionHeader(
            icon: Icons.pattern,
            title: l.patternMethod,
            subtitle: l.patternMethodHint,
            fontSize: 13,
          ),
          const SizedBox(height: 6),
          _NameDialogOption(
            title: l.neutral,
            subtitle: l.neutralHint,
            icon: Icons.balance,
            iconColor: JuiceTheme.parchmentDark,
            onTap: () {
              onRoll(nameGenerator.generatePatternNeutral());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          // Masculine/Feminine row
          Row(
            children: [
              Expanded(
                child: _NameGenderOption(
                  title: l.masculine,
                  subtitle: l.masculineHint,
                  icon: Icons.arrow_downward,
                  color: JuiceTheme.info,
                  onTap: () {
                    onRoll(nameGenerator.generateMasculine());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _NameGenderOption(
                  title: l.feminine,
                  subtitle: l.feminineHint,
                  icon: Icons.arrow_upward,
                  color: JuiceTheme.categoryCharacter,
                  onTap: () {
                    onRoll(nameGenerator.generateFeminine());
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          // Info box
          OracleDialogExample(
            icon: Icons.lightbulb_outline,
            iconColor: JuiceTheme.gold,
            title: l.examples,
            text: l.examplesText,
          ),
        ],
      ),
    );
  }
}

// =============================================================================
// HELPER WIDGETS (Private to this file)
// =============================================================================

/// Dialog option for Name Generator.
class _NameDialogOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _NameDialogOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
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
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: JuiceTheme.gold30),
            borderRadius: BorderRadius.circular(8),
            color: JuiceTheme.gold05,
          ),
          child: Row(
            children: [
              Icon(icon, size: 18, color: iconColor),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                        color: JuiceTheme.parchment,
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
              ),
              Icon(
                Icons.chevron_right,
                size: 18,
                color: JuiceTheme.gold50,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Gender option for Name Generator (compact side-by-side).
class _NameGenderOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _NameGenderOption({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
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
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: color.withOpacity(0.4)),
            borderRadius: BorderRadius.circular(8),
            color: color.withOpacity(0.1),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 14, color: color),
                  const SizedBox(width: 4),
                  Text(
                    title,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 9,
                  color: color.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
