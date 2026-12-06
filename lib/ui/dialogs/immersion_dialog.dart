import 'package:flutter/material.dart';
import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/immersion.dart';
import '../../presets/details.dart' show SkewType;
import '../theme/juice_theme.dart';
import '../shared/oracle_dialog.dart';

/// Dialog for Immersion options.
class ImmersionDialog extends StatelessWidget {
  final Immersion immersion;
  final void Function(RollResult) onRoll;

  const ImmersionDialog({
    super.key,
    required this.immersion,
    required this.onRoll,
  });

  // Section theme colors
  static const Color _fullImmersionColor = JuiceTheme.gold;
  static const Color _sensoryColor = JuiceTheme.info;
  static const Color _emotionalColor = JuiceTheme.mystic;

  @override
  Widget build(BuildContext context) {
    final l = context.t.immersion.dialog;
    return OracleDialog(
      title: l.title,
      subtitle: l.subtitle,
      icon: Icons.self_improvement,
      accentColor: JuiceTheme.juiceOrange,
      secondaryColor: JuiceTheme.mystic20,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Introduction
          OracleDialogIntro(
            text: l.intro,
            icon: Icons.psychology,
          ),
          const SizedBox(height: 14),

          // ═══════════════════════════════════════════════════════════════
          // FULL IMMERSION - COMPLETE EXPERIENCE
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.auto_awesome,
            title: l.fullTitle,
            color: _fullImmersionColor,
            isHighlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Complete badge
                Row(
                  children: [
                    OracleDialogBadge(
                      label: l.complete,
                      icon: Icons.star,
                      color: JuiceTheme.gold,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Output format quote
                OracleDialogQuote(
                  text: l.fullQuote,
                  borderColor: _fullImmersionColor.withOpacity(0.6),
                ),
                const SizedBox(height: 10),
                // Roll button
                OracleRollButton(
                  label: l.fullTitle,
                  subtitle: l.fullHint,
                  icon: Icons.auto_awesome,
                  color: _fullImmersionColor,
                  isPrimary: true,
                  onTap: () {
                    onRoll(immersion.generateFullImmersion());
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // ═══════════════════════════════════════════════════════════════
          // SENSORY DETAIL SECTION
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.visibility,
            title: l.sensoryTitle,
            color: _sensoryColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Reference info
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: JuiceTheme.inkDark30,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildDiceReference('d10',
                          l.diceReference(label: l.sense), l.senseValues,
                          _sensoryColor),
                      const SizedBox(height: 3),
                      _buildDiceReference('d10',
                          l.diceReference(label: l.detail), l.detailValues,
                          _sensoryColor),
                      const SizedBox(height: 3),
                      _buildDiceReference('d10',
                          l.diceReference(label: l.where), l.whereValues,
                          _sensoryColor),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                OracleRollButton(
                  label: l.sensoryTitle,
                  subtitle: l.sensoryHint,
                  icon: Icons.visibility,
                  color: _sensoryColor,
                  onTap: () {
                    onRoll(immersion.generateSensoryDetail());
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OracleSkewButton(
                        label: l.closer,
                        subtitle: l.nearYou,
                        icon: Icons.near_me,
                        color: JuiceTheme.success,
                        onTap: () {
                          onRoll(immersion.generateSensoryDetail(
                              skew: SkewType.advantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OracleSkewButton(
                        label: l.further,
                        subtitle: l.farAway,
                        icon: Icons.explore,
                        color: JuiceTheme.info,
                        onTap: () {
                          onRoll(immersion.generateSensoryDetail(
                              skew: SkewType.disadvantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                OracleRollButton(
                  label: l.distantSenses,
                  subtitle: l.distantSensesHint,
                  icon: Icons.remove_red_eye_outlined,
                  color: _sensoryColor.withOpacity(0.7),
                  onTap: () {
                    onRoll(immersion.generateSensoryDetail(senseDie: 6));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // EMOTIONAL ATMOSPHERE SECTION
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.mood,
            title: l.emotionalTitle,
            color: _emotionalColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Reference info
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: JuiceTheme.inkDark30,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          _buildSmallDieBadge('1dF', _emotionalColor),
                          const SizedBox(width: 6),
                          Text(
                            l.polarity,
                            style: TextStyle(
                                fontSize: 9, color: JuiceTheme.parchmentDark),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        l.opposites,
                        style: TextStyle(
                            fontSize: 9, color: JuiceTheme.parchmentDark),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l.basicSix,
                        style: TextStyle(
                            fontSize: 9,
                            fontStyle: FontStyle.italic,
                            color: JuiceTheme.parchment),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                OracleRollButton(
                  label: l.emotionalTitle,
                  subtitle: l.emotionalHint,
                  icon: Icons.mood,
                  color: _emotionalColor,
                  onTap: () {
                    onRoll(immersion.generateEmotionalAtmosphere());
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OracleSkewButton(
                        label: l.positive,
                        subtitle: l.hopeful,
                        icon: Icons.sentiment_satisfied_alt,
                        color: JuiceTheme.success,
                        onTap: () {
                          onRoll(immersion.generateEmotionalAtmosphere(
                              skew: SkewType.advantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OracleSkewButton(
                        label: l.negative,
                        subtitle: l.darker,
                        icon: Icons.sentiment_dissatisfied,
                        color: JuiceTheme.danger,
                        onTap: () {
                          onRoll(immersion.generateEmotionalAtmosphere(
                              skew: SkewType.disadvantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                OracleRollButton(
                  label: l.basicEmotions,
                  subtitle: l.basicEmotionsHint,
                  icon: Icons.emoji_emotions_outlined,
                  color: _emotionalColor.withOpacity(0.7),
                  onTap: () {
                    onRoll(
                        immersion.generateEmotionalAtmosphere(emotionDie: 6));
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Example
          OracleDialogExample(
            text: l.example,
          ),
        ],
      ),
    );
  }

  Widget _buildDiceReference(
      String die, String label, String values, Color color) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSmallDieBadge(die, color),
        const SizedBox(width: 6),
        Text(
          label,
          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w500),
        ),
        Expanded(
          child: Text(
            values,
            style: TextStyle(fontSize: 9, color: JuiceTheme.parchmentDark),
          ),
        ),
      ],
    );
  }

  Widget _buildSmallDieBadge(String die, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
      decoration: BoxDecoration(
        color: color.withOpacity(0.2),
        borderRadius: BorderRadius.circular(3),
      ),
      child: Text(
        die,
        style: TextStyle(
          fontSize: 9,
          fontFamily: JuiceTheme.fontFamilyMono,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}
