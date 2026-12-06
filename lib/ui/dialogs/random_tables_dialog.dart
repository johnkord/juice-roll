import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/random_event.dart';
import '../shared/dialog_components.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for Random Tables options.
/// Provides access to modifier, idea, event, person, and object tables.
class RandomTablesDialog extends StatefulWidget {
  final RandomEvent randomEvent;
  final void Function(RollResult) onRoll;

  const RandomTablesDialog({
    super.key,
    required this.randomEvent,
    required this.onRoll,
  });

  @override
  State<RandomTablesDialog> createState() => _RandomTablesDialogState();
}

class _RandomTablesDialogState extends State<RandomTablesDialog> {
  bool _showDetailedReference = false;

  /// Example words from [table] at the given 1-based [rows], with an
  /// ellipsis for the rest.
  String _examples(Translations t, RandomTable table, List<int> rows) {
    final l = t.randomEvent.dialog;
    final words = table.words(t);
    return l.examples(
        words: rows.map((row) => words[row - 1]).join(l.exampleSeparator));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.randomEvent.dialog;
    final tables = t.randomEvent.tables;
    final modifiers = t.randomEvent.modifiers;
    final ideas = t.randomEvent.ideas;
    final labelWidth = _RandomIndividualTable.measureLabelWidth(context, [
      tables.modifier,
      tables.idea,
      tables.event,
      tables.person,
      tables.object,
    ]);
    return SimpleOracleDialog(
      title: l.title,
      closeButtonText: t.common.close,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Intro explanation
          OracleDialogIntro(
            icon: Icons.auto_awesome,
            iconColor: JuiceTheme.gold,
            backgroundColor: JuiceTheme.sepia12,
            text: l.intro,
          ),
          const SizedBox(height: 14),

          // Simple Mode / Alter Scene - primary action
          SectionHeader(
            icon: Icons.tune,
            title: l.simpleMode,
            iconSize: 14,
          ),
          const SizedBox(height: 4),
          _RandomPrimaryOption(
            title: l.modifierPlusIdea,
            subtitle: l.modifierPlusIdeaHint,
            examples: [
              t.randomEvent.phrase(modifier: modifiers[8], idea: ideas[4]),
              t.randomEvent.phrase(modifier: modifiers[9], idea: ideas[6]),
              t.randomEvent.phrase(modifier: modifiers[4], idea: ideas[0]),
            ].join(l.exampleSeparator),
            onTap: () {
              widget.onRoll(widget.randomEvent.rollModifierPlusIdea());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 14),

          // Individual Tables section
          SectionHeader(
            icon: Icons.view_list,
            title: l.individualTables,
            iconSize: 14,
          ),
          const SizedBox(height: 6),
          _RandomIndividualTable(
            label: tables.modifier,
            labelWidth: labelWidth,
            examples:
                _examples(t, RandomTable.modifier, [1, 2, 3, 4, 5, 9, 10]),
            color: JuiceTheme.rust,
            onTap: () {
              widget.onRoll(widget.randomEvent.rollModifier());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          _RandomIndividualTable(
            label: tables.idea,
            labelWidth: labelWidth,
            examples: _examples(t, RandomTable.idea, [1, 2, 3, 4, 5, 6]),
            color: JuiceTheme.mystic,
            onTap: () {
              widget.onRoll(widget.randomEvent.rollIdea());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          _RandomIndividualTable(
            label: tables.event,
            labelWidth: labelWidth,
            examples: _examples(t, RandomTable.event, [1, 2, 3, 4, 5, 6]),
            color: JuiceTheme.danger,
            onTap: () {
              widget.onRoll(widget.randomEvent.rollEvent());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          _RandomIndividualTable(
            label: tables.person,
            labelWidth: labelWidth,
            examples: _examples(t, RandomTable.person, [1, 2, 3, 4, 5, 6]),
            color: JuiceTheme.info,
            onTap: () {
              widget.onRoll(widget.randomEvent.rollPerson());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 4),
          _RandomIndividualTable(
            label: tables.object,
            labelWidth: labelWidth,
            examples:
                _examples(t, RandomTable.object, [1, 2, 3, 4, 5, 6, 8, 10]),
            color: JuiceTheme.success,
            onTap: () {
              widget.onRoll(widget.randomEvent.rollObject());
              Navigator.pop(context);
            },
          ),
          const SizedBox(height: 14),

          // Modifier + Category section (combined options)
          SectionHeader(
            icon: Icons.merge_type,
            title: l.modifierPlusCategory,
            iconSize: 14,
          ),
          const SizedBox(height: 6),
          // 2x2 grid for modifier combinations
          Row(
            children: [
              Expanded(
                child: _RandomModifierCombo(
                  label: l.randomCategory,
                  hint: l.randomCategoryHint(
                    idea: tables.idea,
                    event: tables.event,
                    person: tables.person,
                    object: tables.object,
                  ),
                  color: JuiceTheme.parchmentDark,
                  onTap: () {
                    widget.onRoll(widget.randomEvent.generateIdea());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _RandomModifierCombo(
                  label: tables.event,
                  hint: l.eventHint,
                  color: JuiceTheme.danger,
                  onTap: () {
                    widget.onRoll(widget.randomEvent
                        .generateIdea(category: IdeaCategory.event));
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _RandomModifierCombo(
                  label: tables.person,
                  hint: l.personHint,
                  color: JuiceTheme.info,
                  onTap: () {
                    widget.onRoll(widget.randomEvent
                        .generateIdea(category: IdeaCategory.person));
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _RandomModifierCombo(
                  label: tables.object,
                  hint: l.objectHint,
                  color: JuiceTheme.success,
                  onTap: () {
                    widget.onRoll(widget.randomEvent
                        .generateIdea(category: IdeaCategory.object));
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Random Event Focus section
          SectionHeader(
            icon: Icons.shuffle,
            title: l.focusHeader,
            iconSize: 14,
          ),
          const SizedBox(height: 4),
          Text(
            l.focusHint,
            style: TextStyle(
                fontSize: 9,
                fontStyle: FontStyle.italic,
                color: JuiceTheme.parchmentDark),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _RandomFocusButton(
                  title: l.focusOnly,
                  subtitle: '1d10',
                  onTap: () {
                    widget.onRoll(widget.randomEvent.generateFocus());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _RandomFocusButton(
                  title: l.fullEvent,
                  subtitle: '3d10',
                  isPrimary: true,
                  onTap: () {
                    widget.onRoll(widget.randomEvent.generate());
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Expandable Focus Reference
          _buildEventFocusReference(),
          const SizedBox(height: 8),

          // Tip box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: JuiceTheme.gold10,
              borderRadius: BorderRadius.circular(4),
            ),
            child: Row(
              children: [
                Icon(Icons.lightbulb_outline, size: 11, color: JuiceTheme.gold),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.tip,
                    style: TextStyle(
                      fontSize: 9,
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.gold,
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

  Widget _buildEventFocusReference() {
    final t = context.t;
    final l = t.randomEvent.dialog;
    return Container(
      decoration: BoxDecoration(
        color: JuiceTheme.parchmentDark06,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: JuiceTheme.parchmentDark15),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header (always visible) - tap to expand
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: () => setState(
                  () => _showDetailedReference = !_showDetailedReference),
              borderRadius: BorderRadius.circular(6),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    Icon(
                      Icons.help_outline,
                      size: 12,
                      color: JuiceTheme.parchmentDark,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      l.focusReference,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                        color: JuiceTheme.parchmentDark,
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      _showDetailedReference
                          ? Icons.expand_less
                          : Icons.expand_more,
                      size: 16,
                      color: JuiceTheme.parchmentDark,
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Compact reference (shown when collapsed)
          if (!_showDetailedReference)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
              child: Text(
                l.focusReferenceCompact,
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: JuiceTheme.fontFamilyMono,
                  color: JuiceTheme.parchment,
                  height: 1.5,
                ),
              ),
            ),

          // Detailed reference (shown when expanded)
          if (_showDetailedReference)
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 8, thickness: 0.5),
                  ...EventFocus.values.map((focus) {
                    final index = focus.index;
                    final roll = index == 9 ? 0 : index + 1;
                    final description = focus.description(t);

                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 3),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Roll number
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              color: JuiceTheme.gold15,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Center(
                              child: Text(
                                '$roll',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  fontFamily: JuiceTheme.fontFamilyMono,
                                  color: JuiceTheme.gold,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          // Focus name and description
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  focus.label(t),
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                    color: JuiceTheme.parchment,
                                  ),
                                ),
                                if (description.isNotEmpty)
                                  Text(
                                    description,
                                    style: TextStyle(
                                      fontSize: 8,
                                      fontStyle: FontStyle.italic,
                                      color: JuiceTheme.parchmentDark,
                                      height: 1.3,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Primary featured option (Modifier + Idea).
class _RandomPrimaryOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String examples;
  final VoidCallback onTap;

  const _RandomPrimaryOption({
    required this.title,
    required this.subtitle,
    required this.examples,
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
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                JuiceTheme.gold15,
                JuiceTheme.juiceOrange10,
              ],
            ),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: JuiceTheme.gold40),
          ),
          child: Row(
            children: [
              Icon(Icons.casino, size: 24, color: JuiceTheme.gold),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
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
                    const SizedBox(height: 2),
                    Text(
                      examples,
                      style: TextStyle(
                        fontSize: 9,
                        fontStyle: FontStyle.italic,
                        color: JuiceTheme.gold,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right, size: 18, color: JuiceTheme.gold),
            ],
          ),
        ),
      ),
    );
  }
}

/// Individual table row option.
class _RandomIndividualTable extends StatelessWidget {
  final String label;
  final double labelWidth;
  final String examples;
  final Color color;
  final VoidCallback onTap;

  const _RandomIndividualTable({
    required this.label,
    required this.labelWidth,
    required this.examples,
    required this.color,
    required this.onTap,
  });

  static const _labelStyle = TextStyle(fontWeight: FontWeight.w600, fontSize: 11);

  /// One width for all rows so the examples line up. 60 fits every English
  /// label; longer translations widen all rows together.
  static double measureLabelWidth(BuildContext context, List<String> labels) {
    final style =
        Theme.of(context).textTheme.bodyMedium?.merge(_labelStyle) ?? _labelStyle;
    final scaler = MediaQuery.textScalerOf(context);
    var widest = 0.0;
    for (final label in labels) {
      final painter = TextPainter(
        text: TextSpan(text: label, style: style),
        textDirection: Directionality.of(context),
        textScaler: scaler,
        maxLines: 1,
      )..layout();
      if (painter.width > widest) widest = painter.width;
      painter.dispose();
    }
    const gap = 6.0;
    return widest + gap > 60 ? widest + gap : 60;
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withOpacity(0.25)),
          ),
          child: Row(
            children: [
              SizedBox(
                width: labelWidth,
                child: Text(
                  label,
                  style: _labelStyle.copyWith(color: color),
                ),
              ),
              Expanded(
                child: Text(
                  examples,
                  style: TextStyle(
                    fontSize: 9,
                    color: JuiceTheme.parchmentDark,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Icon(Icons.chevron_right,
                  size: 14, color: color.withOpacity(0.8)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Modifier combination button (2x2 grid).
class _RandomModifierCombo extends StatelessWidget {
  final String label;
  final String hint;
  final Color color;
  final VoidCallback onTap;

  const _RandomModifierCombo({
    required this.label,
    required this.hint,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.t.randomEvent.dialog;
    return Tooltip(
      message: l.modifierPlus(category: label),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(6),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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
                    Text(
                      l.plusCategory(category: label),
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 11,
                        color: color,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  hint,
                  style: TextStyle(
                    fontSize: 8,
                    color: JuiceTheme.parchmentDark,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Focus button for Random Event Focus section.
class _RandomFocusButton extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool isPrimary;
  final VoidCallback onTap;

  const _RandomFocusButton({
    required this.title,
    required this.subtitle,
    this.isPrimary = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        isPrimary ? JuiceTheme.categoryOracle : JuiceTheme.parchmentDark;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
          decoration: BoxDecoration(
            color: color.withOpacity(isPrimary ? 0.15 : 0.08),
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withOpacity(isPrimary ? 0.5 : 0.2)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text(
                  title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: isPrimary ? color : JuiceTheme.parchment,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                decoration: BoxDecoration(
                  color: color.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(3),
                ),
                child: Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 8,
                    fontFamily: JuiceTheme.fontFamilyMono,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
