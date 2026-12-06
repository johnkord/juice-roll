import 'package:flutter/material.dart';
import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/details.dart';
import '../theme/juice_theme.dart';
import '../shared/oracle_dialog.dart';

/// Dialog for Details options.
class DetailsDialog extends StatelessWidget {
  final Details details;
  final void Function(RollResult) onRoll;

  const DetailsDialog({
    super.key,
    required this.details,
    required this.onRoll,
  });

  // Section theme colors
  static const Color _colorSectionColor = Color(0xFF6B8EAE); // Blue-ish
  static const Color _propertySectionColor = JuiceTheme.gold;
  static const Color _detailSectionColor = JuiceTheme.mystic;
  static const Color _historySectionColor = JuiceTheme.rust;

  @override
  Widget build(BuildContext context) {
    final l = context.t.details.dialog;
    return OracleDialog(
      title: l.title,
      subtitle: l.subtitle,
      icon: Icons.auto_fix_high,
      accentColor: JuiceTheme.gold,
      secondaryColor: JuiceTheme.juiceOrange20,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Introduction
          OracleDialogIntro(
            text: l.intro,
            icon: Icons.lightbulb_outline,
          ),
          const SizedBox(height: 14),

          // ═══════════════════════════════════════════════════════════════
          // COLOR SECTION
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.palette,
            title: l.colorTitle,
            color: _colorSectionColor,
            description: l.colorDescription,
            child: Column(
              children: [
                // Color swatches preview
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  decoration: BoxDecoration(
                    color: JuiceTheme.inkDark50,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _colorSwatch(Colors.black87),
                      _colorSwatch(Colors.brown),
                      _colorSwatch(Colors.yellow.shade700),
                      _colorSwatch(Colors.green.shade700),
                      _colorSwatch(Colors.blue.shade700),
                      _colorSwatch(Colors.red.shade700),
                      _colorSwatch(Colors.purple.shade400),
                      _colorSwatch(Colors.grey.shade400),
                      _colorSwatch(Colors.amber),
                      _colorSwatch(Colors.white70),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                OracleRollButton(
                  label: l.rollColor,
                  subtitle: 'd10',
                  icon: Icons.colorize,
                  color: _colorSectionColor,
                  onTap: () {
                    onRoll(details.rollColor());
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // PROPERTY SECTION - ESSENTIAL
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.tune,
            title: l.propertyTitle,
            color: _propertySectionColor,
            isHighlighted: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Essential badge row
                Row(
                  children: [
                    OracleDialogBadge(
                      label: l.essential,
                      icon: Icons.star,
                      color: JuiceTheme.gold,
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                // Quote
                OracleDialogQuote(
                  text: l.propertyQuote,
                  borderColor: JuiceTheme.gold,
                ),
                const SizedBox(height: 10),
                // Property & Intensity reference
                Row(
                  children: [
                    Expanded(
                      child: Container(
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
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: JuiceTheme.rust30,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: const Text(
                                    'd10',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontFamily: JuiceTheme.fontFamilyMono,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  l.property,
                                  style: TextStyle(
                                      fontSize: 9, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              l.propertyExamples,
                              style: TextStyle(
                                  fontSize: 9, color: JuiceTheme.parchmentDark),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Container(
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
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 4, vertical: 1),
                                  decoration: BoxDecoration(
                                    color: JuiceTheme.info30,
                                    borderRadius: BorderRadius.circular(3),
                                  ),
                                  child: const Text(
                                    'd6',
                                    style: TextStyle(
                                      fontSize: 9,
                                      fontFamily: JuiceTheme.fontFamilyMono,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  l.intensity,
                                  style: TextStyle(
                                      fontSize: 9, fontWeight: FontWeight.w500),
                                ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            Text(
                              l.intensityScale,
                              style: TextStyle(
                                  fontSize: 9, color: JuiceTheme.parchmentDark),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                // Roll buttons
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: OracleRollButton(
                        label: l.twoProperties,
                        subtitle: l.recommended,
                        icon: Icons.content_copy,
                        color: _propertySectionColor,
                        isPrimary: true,
                        onTap: () {
                          onRoll(details.rollTwoProperties());
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: OracleRollButton(
                        label: l.oneProperty,
                        subtitle: l.single,
                        icon: Icons.looks_one,
                        color: _propertySectionColor,
                        onTap: () {
                          onRoll(details.rollProperty());
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // DETAIL SECTION
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.help_outline,
            title: l.detailTitle,
            color: _detailSectionColor,
            description: l.detailDescription,
            child: Column(
              children: [
                OracleRollButton(
                  label: l.rollDetail,
                  subtitle: l.rollDetailHint,
                  icon: Icons.casino,
                  color: _detailSectionColor,
                  onTap: () {
                    onRoll(details.rollDetailWithFollowUp());
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OracleSkewButton(
                        label: l.positive,
                        subtitle: l.favorable,
                        icon: Icons.thumb_up_outlined,
                        color: JuiceTheme.success,
                        onTap: () {
                          onRoll(details.rollDetailWithFollowUp(
                              skew: SkewType.advantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OracleSkewButton(
                        label: l.negative,
                        subtitle: l.unfavorable,
                        icon: Icons.thumb_down_outlined,
                        color: JuiceTheme.danger,
                        onTap: () {
                          onRoll(details.rollDetailWithFollowUp(
                              skew: SkewType.disadvantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // HISTORY SECTION
          // ═══════════════════════════════════════════════════════════════
          OracleDialogSection(
            icon: Icons.history,
            title: l.historyTitle,
            color: _historySectionColor,
            description: l.historyDescription,
            child: Column(
              children: [
                OracleRollButton(
                  label: l.rollHistory,
                  subtitle: l.rollHistoryHint,
                  icon: Icons.auto_stories,
                  color: _historySectionColor,
                  onTap: () {
                    onRoll(details.rollHistory());
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: OracleSkewButton(
                        label: l.recent,
                        subtitle: l.present,
                        icon: Icons.update,
                        color: JuiceTheme.info,
                        onTap: () {
                          onRoll(details.rollHistory(skew: SkewType.advantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: OracleSkewButton(
                        label: l.distant,
                        subtitle: l.past,
                        icon: Icons.hourglass_empty,
                        color: JuiceTheme.sepia,
                        onTap: () {
                          onRoll(
                              details.rollHistory(skew: SkewType.disadvantage));
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _colorSwatch(Color color) {
    return Container(
      width: 18,
      height: 18,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(3),
        border: Border.all(
          color: JuiceTheme.parchmentDark30,
          width: 0.5,
        ),
      ),
    );
  }
}
