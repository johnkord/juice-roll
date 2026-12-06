/// Miscellaneous display builders for the result display registry.
///
/// Contains displays for:
/// - PayThePriceResult: Consequence with optional major twist
/// - QuestResult: Quest sentence with component chips
/// - InterruptPlotPointResult: Category and event display
/// - SimpleNpcResult: Simple NPC with name and profile
/// - ItemCreationResult: Item with base and properties
/// - ObjectTreasureResult: Treasure category with properties
/// - FateRollResult: Fate dice display
/// - DialogResult: Dialog with direction, tone, subject
/// - AbstractIconResult: Icon grid display
/// - InformationResult: Information type and topic
/// - CompanionResponseResult: Companion response display
/// - DialogTopicResult: Dialog topic display
/// - NameResult: Generated name with syllable breakdown
library;

import 'package:flutter/material.dart';

import '../../../i18n/strings.g.dart';

import '../../../core/fate_dice_formatter.dart';
import '../../../models/roll_result.dart';
import '../../../presets/abstract_icons.dart';
import '../../../presets/dialog_generator.dart';
import '../../../presets/extended_npc_conversation.dart';
import '../../../presets/interrupt_plot_point.dart';
import '../../../presets/name_generator.dart';
import '../../../presets/object_treasure.dart';
import '../../../presets/pay_the_price.dart';
import '../../../presets/quest.dart';
import '../../../presets/settlement.dart';
import '../../shared/companion_favor_style.dart';
import '../../theme/juice_theme.dart';
import '../result_display_registry.dart';

/// Register all miscellaneous display builders with the registry.
void registerMiscDisplays() {
  ResultDisplayRegistry.registerLocalized<PayThePriceResult>(
      buildPayThePriceDisplay);
  ResultDisplayRegistry.registerLocalized<QuestResult>(buildQuestDisplay);
  ResultDisplayRegistry.registerLocalized<InterruptPlotPointResult>(
      buildInterruptDisplay);
  ResultDisplayRegistry.registerLocalized<SimpleNpcResult>(
      buildSimpleNpcDisplay);
  ResultDisplayRegistry.registerLocalized<ItemCreationResult>(
      buildItemCreationDisplay);
  ResultDisplayRegistry.registerLocalized<ObjectTreasureResult>(
      buildObjectTreasureDisplay);
  ResultDisplayRegistry.registerLocalized<FateRollResult>(buildFateRollDisplay);
  ResultDisplayRegistry.registerLocalized<DialogResult>(buildDialogDisplay);
  ResultDisplayRegistry.registerLocalized<AbstractIconResult>(
      buildAbstractIconDisplay);
  ResultDisplayRegistry.registerLocalized<InformationResult>(
      buildInformationDisplay);
  ResultDisplayRegistry.registerLocalized<CompanionResponseResult>(
      buildCompanionResponseDisplay);
  ResultDisplayRegistry.registerLocalized<DialogTopicResult>(
      buildDialogTopicDisplay);
  ResultDisplayRegistry.registerLocalized<NameResult>(buildNameResultDisplay);
}

// ═══════════════════════════════════════════════════════════════════════════
// PAY THE PRICE DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for PayThePriceResult - shows consequence with optional major twist.
Widget buildPayThePriceDisplay(
    PayThePriceResult result, ThemeData theme, Translations t) {
  final color = result.isMajorTwist ? JuiceTheme.danger : JuiceTheme.rust;
  final icon = result.isMajorTwist ? Icons.bolt : Icons.warning_amber;
  final label = result.isMajorTwist
      ? t.payThePrice.display.majorTwistBadge
      : t.payThePrice.display.consequenceBadge;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: color.withOpacity(0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 12, color: color),
                const SizedBox(width: 4),
                Text(label,
                    style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: color)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
                color: JuiceTheme.sepia10,
                borderRadius: BorderRadius.circular(4)),
            child: Text('1d10: ${result.roll}',
                style: TextStyle(
                    fontSize: 9,
                    fontFamily: JuiceTheme.fontFamilyMono,
                    color: JuiceTheme.parchmentDark)),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.25)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(
                result.isMajorTwist
                    ? Icons.error_outline
                    : Icons.report_problem_outlined,
                size: 18,
                color: color),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                result.outcome(t),
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    fontFamily: JuiceTheme.fontFamilySerif,
                    color: JuiceTheme.parchment,
                    height: 1.3),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// QUEST DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for QuestResult - shows quest sentence with component chips.
Widget buildQuestDisplay(QuestResult result, ThemeData theme, Translations t) {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Quest sentence with styled formatting
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: JuiceTheme.rust08,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: JuiceTheme.rust25),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.auto_stories, size: 14, color: JuiceTheme.rust),
                const SizedBox(width: 6),
                Text(t.quest.display.hook,
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.rust,
                        letterSpacing: 0.5)),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              result.questSentence(t),
              style: TextStyle(
                  fontFamily: JuiceTheme.fontFamilySerif,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic,
                  color: JuiceTheme.parchment,
                  height: 1.3),
            ),
          ],
        ),
      ),
      const SizedBox(height: 10),
      // Roll breakdown in organized format
      Wrap(
        spacing: 6,
        runSpacing: 6,
        children: [
          _buildQuestComponentChip(
              roll: result.objectiveRoll,
              subRoll: null,
              label: result.objective(t),
              caption: t.quest.display.chipCaption(
                  caption: t.quest.display.objective),
              color: JuiceTheme.info),
          _buildQuestComponentChip(
              roll: result.descriptionRoll,
              subRoll: result.descriptionSubRoll,
              label: result.descriptionExpanded(t) ??
                  result.descriptionEntry(t),
              caption: result.descriptionExpanded(t) != null
                  ? t.quest.display
                      .chipCaption(caption: result.descriptionEntry(t))
                  : null,
              color: JuiceTheme.success),
          _buildQuestComponentChip(
              roll: result.focusRoll,
              subRoll: result.focusSubRoll,
              label: result.focusExpanded(t) ?? result.focus.label(t),
              caption: result.focusExpanded(t) != null
                  ? t.quest.display.chipCaption(caption: result.focus.label(t))
                  : null,
              color: JuiceTheme.gold),
          _buildQuestComponentChip(
              roll: result.prepositionRoll,
              subRoll: null,
              label: result.preposition(t),
              caption: null,
              color: JuiceTheme.mystic),
          _buildQuestComponentChip(
              roll: result.locationRoll,
              subRoll: result.locationSubRoll,
              label: result.locationExpanded(t) ?? result.location.label(t),
              caption: result.locationExpanded(t) != null
                  ? t.quest.display
                      .chipCaption(caption: result.location.label(t))
                  : null,
              color: JuiceTheme.rust),
        ],
      ),
    ],
  );
}

/// Helper to build quest component chip.
Widget _buildQuestComponentChip(
    {required int roll,
    required int? subRoll,
    required String label,
    required String? caption,
    required Color color}) {
  final rollText = subRoll != null ? '$roll→$subRoll' : '$roll';

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.4))),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(3)),
          child: Text(rollText,
              style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  fontFamily: JuiceTheme.fontFamilyMono,
                  color: color)),
        ),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: JuiceTheme.parchment)),
            if (caption != null)
              Text(caption,
                  style: TextStyle(
                      fontSize: 9, color: color, fontStyle: FontStyle.italic)),
          ],
        ),
      ],
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// INTERRUPT DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for InterruptPlotPointResult - shows category and event.
Widget buildInterruptDisplay(
    InterruptPlotPointResult result, ThemeData theme, Translations t) {

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Category chip with roll
      Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 206, 101, 255).withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                  color: const Color.fromARGB(255, 206, 101, 255)
                      .withOpacity(0.4)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('d10: ${result.categoryRoll}',
                    style: theme.textTheme.bodySmall?.copyWith(
                        fontFamily: JuiceTheme.fontFamilyMono,
                        fontWeight: FontWeight.bold,
                        color: const Color.fromARGB(255, 206, 101, 255))),
                const SizedBox(width: 8),
                Text(result.categoryLabel(t),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 206, 101, 255))),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      // Event with roll
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 206, 101, 255).withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
              color:
                  const Color.fromARGB(255, 206, 101, 255).withOpacity(0.25)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                  color:
                      const Color.fromARGB(255, 206, 101, 255).withOpacity(0.2),
                  borderRadius: BorderRadius.circular(4)),
              child: Text('d10: ${result.eventRoll}',
                  style: theme.textTheme.bodySmall?.copyWith(
                      fontFamily: JuiceTheme.fontFamilyMono,
                      fontWeight: FontWeight.bold,
                      color: const Color.fromARGB(255, 206, 101, 255))),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(result.eventLabel(t),
                  style: TextStyle(
                      fontFamily: JuiceTheme.fontFamilySerif,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.parchment)),
            ),
          ],
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// SIMPLE NPC DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for SimpleNpcResult - shows NPC name and profile chips.
Widget buildSimpleNpcDisplay(
    SimpleNpcResult result, ThemeData theme, Translations t) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            color: JuiceTheme.categoryCharacter10,
            borderRadius: BorderRadius.circular(8)),
        child: Text(
            t.settlement.display.simpleNpcDice(
                nameDice: '${result.name.rolls.length}d20',
                profileDice: '3d10'),
            style: theme.textTheme.bodySmall?.copyWith(
                fontFamily: JuiceTheme.fontFamilyMono,
                color: JuiceTheme.categoryCharacter)),
      ),
      const SizedBox(height: 6),
      Text(result.name.nameText(t),
          style: theme.textTheme.titleMedium
              ?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          Chip(
            avatar: const Icon(Icons.psychology, size: 14),
            label: Text(result.profile.personalityName(t)),
            backgroundColor:
                const Color.fromARGB(255, 206, 101, 255).withOpacity(0.1),
            side: BorderSide(
                color:
                    const Color.fromARGB(255, 206, 101, 255).withOpacity(0.3)),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            labelStyle: const TextStyle(fontSize: 11),
          ),
          Chip(
            avatar: const Icon(Icons.favorite, size: 14),
            label: Text(result.profile.needName(t)),
            backgroundColor: Colors.red.withOpacity(0.1),
            side: BorderSide(color: Colors.red.withOpacity(0.3)),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            labelStyle: const TextStyle(fontSize: 11),
          ),
          Chip(
            avatar: const Icon(Icons.trending_up, size: 14),
            label: Text(result.profile.motiveName(t)),
            backgroundColor: Colors.blue.withOpacity(0.1),
            side: BorderSide(color: Colors.blue.withOpacity(0.3)),
            padding: EdgeInsets.zero,
            visualDensity: VisualDensity.compact,
            labelStyle: const TextStyle(fontSize: 11),
          ),
        ],
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// ITEM CREATION DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for ItemCreationResult - shows item with base and properties.
Widget buildItemCreationDisplay(
    ItemCreationResult result, ThemeData theme, Translations t) {
  final categoryColor = _getTreasureCategoryColor(result.baseItem.category);
  final categoryIcon = _getTreasureCategoryIcon(result.baseItem.category);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6)),
            child: Icon(categoryIcon, size: 16, color: categoryColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(result.baseItem.title(t),
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: categoryColor,
                        letterSpacing: 0.5)),
                Text(result.baseItem.fullDescription(t),
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: JuiceTheme.fontFamilySerif,
                        color: JuiceTheme.parchment)),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: JuiceTheme.mystic08,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: JuiceTheme.mystic20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Icon(Icons.auto_fix_high, size: 12, color: JuiceTheme.mystic),
              const SizedBox(width: 4),
              Text(t.treasure.display.properties,
                  style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: JuiceTheme.mystic)),
            ]),
            const SizedBox(height: 6),
            Text(
                t.treasure.display.property(
                    intensity: result.property1.intensityName(t),
                    property: result.property1.propertyName(t)),
                style: theme.textTheme.bodySmall),
            Text(
                t.treasure.display.property(
                    intensity: result.property2.intensityName(t),
                    property: result.property2.propertyName(t)),
                style: theme.textTheme.bodySmall),
          ],
        ),
      ),
      if (result.color != null) ...[
        const SizedBox(height: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
              color: JuiceTheme.juiceOrange10,
              borderRadius: BorderRadius.circular(6)),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.palette, size: 14, color: JuiceTheme.juiceOrange),
              const SizedBox(width: 6),
              Text(result.color!.text(t),
                  style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: JuiceTheme.juiceOrange)),
              if (result.color!.emoji != null) ...[
                const SizedBox(width: 4),
                Text(result.color!.emoji!, style: const TextStyle(fontSize: 14))
              ],
            ],
          ),
        ),
      ],
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// OBJECT TREASURE DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for ObjectTreasureResult - shows treasure category with properties.
Widget buildObjectTreasureDisplay(
    ObjectTreasureResult result, ThemeData theme, Translations t) {
  final categoryColor = _getTreasureCategoryColor(result.category);
  final categoryIcon = _getTreasureCategoryIcon(result.category);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
                color: categoryColor.withOpacity(0.15),
                borderRadius: BorderRadius.circular(6)),
            child: Icon(categoryIcon, size: 16, color: categoryColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(result.title(t),
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: categoryColor,
                        letterSpacing: 0.5)),
                Text(result.fullDescription(t),
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: JuiceTheme.fontFamilySerif,
                        color: JuiceTheme.parchment)),
              ],
            ),
          ),
        ],
      ),
      const SizedBox(height: 10),
      Wrap(
        spacing: 6,
        runSpacing: 4,
        children: [
          for (var i = 0; i < 3; i++)
            _buildTreasurePropertyChip(
              result.columnLabels(t)[i],
              result.values(t)[i],
              result.rows[i],
              categoryColor,
            ),
        ],
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            color: JuiceTheme.inkDark, borderRadius: BorderRadius.circular(4)),
        child: Text('4d6: [${result.rolls.join(", ")}]',
            style: TextStyle(
                fontSize: 10,
                fontFamily: JuiceTheme.fontFamilyMono,
                color: Colors.grey.shade500)),
      ),
    ],
  );
}

/// Get color for treasure category.
Color _getTreasureCategoryColor(ObjectCategory category) {
  return switch (category) {
    ObjectCategory.trinket => JuiceTheme.sepia,
    ObjectCategory.treasure => JuiceTheme.gold,
    ObjectCategory.document => JuiceTheme.parchmentDark,
    ObjectCategory.accessory => JuiceTheme.mystic,
    ObjectCategory.weapon => JuiceTheme.danger,
    ObjectCategory.armor => JuiceTheme.info,
  };
}

/// Get icon for treasure category.
IconData _getTreasureCategoryIcon(ObjectCategory category) {
  return switch (category) {
    ObjectCategory.trinket => Icons.auto_awesome,
    ObjectCategory.treasure => Icons.paid,
    ObjectCategory.document => Icons.description,
    ObjectCategory.accessory => Icons.watch,
    ObjectCategory.weapon => Icons.gpp_maybe,
    ObjectCategory.armor => Icons.shield,
  };
}

/// Build property chip for treasure.
Widget _buildTreasurePropertyChip(
    String label, String value, int roll, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    margin: const EdgeInsets.only(bottom: 4),
    decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.3))),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: TextStyle(fontSize: 9, color: Colors.grey.shade500)),
        const SizedBox(width: 4),
        Text(value,
            style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                fontFamily: JuiceTheme.fontFamilySerif,
                color: color)),
        const SizedBox(width: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(3)),
          child: Text('$roll',
              style: TextStyle(
                  fontSize: 9,
                  fontFamily: JuiceTheme.fontFamilyMono,
                  color: color)),
        ),
      ],
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// FATE ROLL DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for FateRollResult - shows fate dice with symbols.
Widget buildFateRollDisplay(
    FateRollResult result, ThemeData theme, Translations t) {
  final l = t.fateCheck.fateRoll;
  final total = result.total;
  Color resultColor;
  String resultLabel;

  if (total > 0) {
    resultColor = JuiceTheme.success;
    resultLabel = l.positive(total: total);
  } else if (total < 0) {
    resultColor = JuiceTheme.danger;
    resultLabel = l.negative(total: total);
  } else {
    resultColor = JuiceTheme.gold;
    resultLabel = l.neutral;
  }

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Fate dice display using formatter
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
            color: resultColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: resultColor.withOpacity(0.3))),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Show each die face
            ...result.diceResults.map((value) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: JuiceTheme.parchment15,
                  borderRadius: BorderRadius.circular(6),
                  border:
                      Border.all(color: resultColor.withOpacity(0.5), width: 2),
                ),
                child: Center(
                    child: Text(FateDiceFormatter.dieToSymbol(value),
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: resultColor))),
              );
            }),
            const SizedBox(width: 12),
            // Total
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                  color: resultColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8)),
              child: Text('= $total',
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      fontFamily: JuiceTheme.fontFamilyMono,
                      color: resultColor)),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      // Result interpretation
      Center(
        child: Chip(
          label: Text(resultLabel,
              style:
                  TextStyle(color: resultColor, fontWeight: FontWeight.bold)),
          backgroundColor: resultColor.withOpacity(0.1),
          side: BorderSide(color: resultColor),
          padding: const EdgeInsets.symmetric(horizontal: 8),
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// DIALOG DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for DialogResult - shows the full Dialog Grid mini-game state.
///
/// Per Juice instructions, the Dialog Grid tracks:
/// - Fragment: The type of dialog (Fact, Query, Need, Want, Action, Denial, Support)
/// - Movement: Old position → New position on the 5x5 grid
/// - Tone: Neutral, Defensive, Aggressive, or Helpful (based on first d10)
/// - Subject: Who the NPC is referring to - Them, Me, You, Us (based on second d10)
/// - Tense: Past (rows 0-1) or Present (rows 2-4)
/// - Doubles: If both dice match, the conversation ends
Widget buildDialogDisplay(RollResult r, ThemeData theme, Translations t) {
  final result = r as DialogResult;
  final l = t.dialogGenerator.display;
  final hasDoubles = result.isDoubles;
  final accentColor = hasDoubles ? JuiceTheme.gold : JuiceTheme.info;
  final tenseColor =
      result.isPast ? JuiceTheme.juiceOrange : JuiceTheme.success;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Dice roll display with doubles indicator
      Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: accentColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8)),
            child: Text(
                '2d10: [${result.directionRoll}, ${result.subjectRoll}]',
                style: TextStyle(
                    fontFamily: JuiceTheme.fontFamilyMono, color: accentColor)),
          ),
          if (hasDoubles) ...[
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                  color: JuiceTheme.gold20,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: JuiceTheme.gold)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.star, size: 12, color: JuiceTheme.gold),
                const SizedBox(width: 4),
                Text(l.doubles,
                    style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.gold)),
              ]),
            ),
          ],
        ],
      ),
      const SizedBox(height: 12),

      // Main fragment display - the most important piece
      if (hasDoubles) ...[
        // Conversation ends display
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: JuiceTheme.gold10,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: JuiceTheme.gold40),
          ),
          child: Column(
            children: [
              Icon(Icons.stop_circle_outlined,
                  size: 28, color: JuiceTheme.gold),
              const SizedBox(height: 6),
              Text(
                l.conversationEnds,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: JuiceTheme.gold),
              ),
              const SizedBox(height: 4),
              Text(
                l.conversationEndsHint,
                style: TextStyle(
                    fontSize: 11,
                    color: JuiceTheme.parchmentDark,
                    fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ] else ...[
        // Fragment movement: Old → New
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: accentColor.withOpacity(0.08),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: accentColor.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              // Movement indicator: Old Fragment → New Fragment
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    result.oldFragment.label(t),
                    style: TextStyle(
                        fontSize: 14, color: JuiceTheme.parchmentDark80),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Icon(
                      Icons.arrow_forward_rounded,
                      size: 20,
                      color: accentColor,
                    ),
                  ),
                  Text(
                    result.newFragment.label(t),
                    style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.parchment),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // Fragment description
              Text(
                result.fragmentDescription(t),
                style: TextStyle(
                    fontSize: 12,
                    color: JuiceTheme.parchmentDark,
                    fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              // Past/Present tense indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: tenseColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  result.isPast ? l.aboutPast : l.aboutPresent,
                  style: TextStyle(
                      fontSize: 10,
                      color: tenseColor,
                      fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
        ),
      ],

      const SizedBox(height: 10),

      // Tone and Subject - the context for HOW the NPC says it
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          _buildDialogComponentChip(l.tone, result.tone.label(t),
              _getToneIcon(result.tone), accentColor),
          _buildDialogComponentChip(l.subject, result.subject.label(t),
              _getSubjectIcon(result.subject), accentColor),
        ],
      ),
    ],
  );
}

/// Get an appropriate icon for the dialog tone.
IconData _getToneIcon(DialogTone tone) => switch (tone) {
      DialogTone.neutral => Icons.sentiment_neutral,
      DialogTone.defensive => Icons.shield,
      DialogTone.aggressive => Icons.local_fire_department,
      DialogTone.helpful => Icons.favorite,
    };

/// Get an appropriate icon for the dialog subject.
IconData _getSubjectIcon(DialogSubject subject) => switch (subject) {
      DialogSubject.you => Icons.person_outline, // Referring to the PC
      DialogSubject.me => Icons.record_voice_over, // NPC talking about themselves
      DialogSubject.them => Icons.groups, // Third parties
      DialogSubject.us => Icons.handshake, // Mutual/shared
    };

/// Helper to build dialog component chip.
Widget _buildDialogComponentChip(
    String label, String value, IconData icon, Color color) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
    decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3))),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color.withOpacity(0.7)),
        const SizedBox(width: 4),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label,
                style: TextStyle(
                    fontSize: 9,
                    color: color.withOpacity(0.7),
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.5)),
            Text(value,
                style: TextStyle(
                    fontSize: 12,
                    color: JuiceTheme.parchment,
                    fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    ),
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// ABSTRACT ICON DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for AbstractIconResult - shows icon grid lookup.
Widget buildAbstractIconDisplay(RollResult r, ThemeData theme, Translations t) {
  final result = r as AbstractIconResult;

  return Column(
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      // Grid coordinates
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
            color: JuiceTheme.juiceOrange10,
            borderRadius: BorderRadius.circular(8)),
        child: Text(
            t.icons.display.grid(row: result.rowLabel, column: result.colLabel),
            style: TextStyle(
                fontFamily: JuiceTheme.fontFamilyMono,
                fontSize: 14,
                color: JuiceTheme.juiceOrange)),
      ),
      const SizedBox(height: 12),
      // Icon image
      Container(
        width: 120,
        height: 120,
        decoration: BoxDecoration(
            color: JuiceTheme.parchment10,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: JuiceTheme.juiceOrange40)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(11),
          child: Image.asset(result.imagePath ?? '',
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Icon(Icons.image_not_supported,
                  size: 48, color: JuiceTheme.parchment50)),
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// INFORMATION DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for InformationResult - shows type and topic.
Widget buildInformationDisplay(RollResult r, ThemeData theme, Translations t) {
  final result = r as InformationResult;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            color: JuiceTheme.info10, borderRadius: BorderRadius.circular(8)),
        child: Text('2d100: [${result.typeRoll}, ${result.topicRoll}]',
            style: TextStyle(
                fontFamily: JuiceTheme.fontFamilyMono, color: JuiceTheme.info)),
      ),
      const SizedBox(height: 6),
      Row(
        children: [
          Chip(
              label: Text(result.informationType(t)),
              backgroundColor: JuiceTheme.info15,
              side: BorderSide(color: JuiceTheme.info),
              padding: EdgeInsets.zero,
              visualDensity: VisualDensity.compact),
          const SizedBox(width: 8),
          Expanded(
              child: Text(result.topic(t), style: theme.textTheme.bodyMedium)),
        ],
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// COMPANION RESPONSE DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for CompanionResponseResult - shows response.
Widget buildCompanionResponseDisplay(
    RollResult r, ThemeData theme, Translations t) {
  final result = r as CompanionResponseResult;
  final color = result.favor.color;
  return Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8)),
        child: Text('d100: ${result.roll}',
            style:
                TextStyle(fontFamily: JuiceTheme.fontFamilyMono, color: color)),
      ),
      const SizedBox(width: 12),
      Flexible(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color),
              ),
              child: Text(
                result.response(t),
                style: TextStyle(fontSize: 13, color: color),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              result.favor.label(t),
              style: theme.textTheme.bodySmall
                  ?.copyWith(fontStyle: FontStyle.italic, color: color),
            ),
          ],
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// DIALOG TOPIC DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for DialogTopicResult - shows topic.
Widget buildDialogTopicDisplay(RollResult r, ThemeData theme, Translations t) {
  final result = r as DialogTopicResult;
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
                color: JuiceTheme.juiceOrange15,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: JuiceTheme.juiceOrange40)),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.forum, size: 12, color: JuiceTheme.juiceOrange),
                const SizedBox(width: 4),
                Text(t.conversation.display.dialogTopic,
                    style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.5,
                        color: JuiceTheme.juiceOrange)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
            decoration: BoxDecoration(
                color: JuiceTheme.juiceOrange10,
                borderRadius: BorderRadius.circular(4)),
            child: Text('1d100: ${result.roll}',
                style: TextStyle(
                    fontSize: 10,
                    fontFamily: JuiceTheme.fontFamilyMono,
                    fontWeight: FontWeight.bold,
                    color: JuiceTheme.juiceOrange)),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: JuiceTheme.juiceOrange08,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: JuiceTheme.juiceOrange20)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(Icons.chat_bubble_outline,
                size: 16, color: JuiceTheme.juiceOrange70),
            const SizedBox(width: 8),
            Expanded(
                child: Text(result.topic(t),
                    style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        fontFamily: JuiceTheme.fontFamilySerif,
                        color: JuiceTheme.parchment,
                        height: 1.3))),
          ],
        ),
      ),
    ],
  );
}

// ═══════════════════════════════════════════════════════════════════════════
// NAME RESULT DISPLAY
// ═══════════════════════════════════════════════════════════════════════════

/// Build display for NameResult - shows generated name with syllable breakdown.
Widget buildNameResultDisplay(RollResult r, ThemeData theme, Translations t) {
  final result = r as NameResult;
  final characterColor = JuiceTheme.categoryCharacter;
  final l = t.names.display;
  final syllables = result.syllableTexts(t);

  // Determine column labels based on method
  List<int> columns;
  int rollOffset = 0;

  if (result.method == NameMethod.pattern && result.pattern != null) {
    columns = NameGenerator.patternColumns(result.pattern!);
    rollOffset = 1;
  } else if (result.method == NameMethod.column1) {
    columns = [1, 1, 1];
  } else {
    columns = [1, 2, 3];
  }
  final columnLabels = [for (final c in columns) l.column(column: c)];

  final suffix = result.suffixText(t);

  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Generated name with style indicator
      Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: characterColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: characterColor.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Icon(Icons.person, size: 20, color: characterColor),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                result.nameText(t),
                style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontFamily: JuiceTheme.fontFamilySerif,
                    fontSize: 22,
                    color: characterColor),
              ),
            ),
            if (result.style != NameStyle.neutral)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: characterColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: characterColor.withOpacity(0.4)),
                ),
                child: Text(
                    result.style == NameStyle.masculine
                        ? l.masculine
                        : l.feminine,
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: characterColor)),
              ),
          ],
        ),
      ),
      const SizedBox(height: 8),

      // Pattern method indicator
      if (result.method == NameMethod.pattern && result.pattern != null) ...[
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
          decoration: BoxDecoration(
            color: JuiceTheme.juiceOrange10,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: JuiceTheme.juiceOrange30),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.casino, size: 12, color: JuiceTheme.juiceOrange),
              const SizedBox(width: 6),
              Text('d20: ${result.rolls.isNotEmpty ? result.rolls[0] : "?"}',
                  style: TextStyle(
                      fontFamily: JuiceTheme.fontFamilyMono,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: JuiceTheme.juiceOrange)),
              const SizedBox(width: 8),
              Text('→',
                  style:
                      TextStyle(color: JuiceTheme.parchment50, fontSize: 10)),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                    color: JuiceTheme.juiceOrange15,
                    borderRadius: BorderRadius.circular(4)),
                child: Text(l.pattern(pattern: result.pattern!),
                    style: TextStyle(
                        fontFamily: JuiceTheme.fontFamilyMono,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.juiceOrange)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
      ],

      // Syllable breakdown
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: characterColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: characterColor.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            for (int i = 0; i < syllables.length; i++) ...[
              if (i > 0)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: Text('+',
                      style: TextStyle(
                          color: characterColor.withOpacity(0.4),
                          fontSize: 16,
                          fontWeight: FontWeight.bold)),
                ),
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                  decoration: BoxDecoration(
                      color: characterColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (i < columnLabels.length)
                        Text(columnLabels[i],
                            style: TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.bold,
                                color: characterColor.withOpacity(0.6),
                                letterSpacing: 0.5)),
                      const SizedBox(height: 2),
                      Text(syllables[i],
                          style: TextStyle(
                              fontFamily: JuiceTheme.fontFamilySerif,
                              fontWeight: FontWeight.bold,
                              color: characterColor,
                              fontSize: 15)),
                      const SizedBox(height: 2),
                      if (i + rollOffset < result.rolls.length)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 1),
                          decoration: BoxDecoration(
                              color: characterColor.withOpacity(0.15),
                              borderRadius: BorderRadius.circular(3)),
                          child: Text('d20: ${result.rolls[i + rollOffset]}',
                              style: TextStyle(
                                  fontFamily: JuiceTheme.fontFamilyMono,
                                  fontSize: 8,
                                  color: characterColor.withOpacity(0.8))),
                        ),
                    ],
                  ),
                ),
              ),
            ],
            // Suffix if pattern has one
            if (suffix != null) ...[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Text('+',
                    style: TextStyle(
                        color: characterColor.withOpacity(0.4),
                        fontSize: 16,
                        fontWeight: FontWeight.bold)),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                    color: characterColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6)),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(l.suffix,
                        style: TextStyle(
                            fontSize: 8,
                            fontWeight: FontWeight.bold,
                            color: characterColor.withOpacity(0.6),
                            letterSpacing: 0.5)),
                    const SizedBox(height: 2),
                    Text(suffix,
                        style: TextStyle(
                            fontFamily: JuiceTheme.fontFamilySerif,
                            fontWeight: FontWeight.bold,
                            color: characterColor,
                            fontSize: 15)),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),

      // Method indicator for non-pattern methods
      if (result.method != NameMethod.pattern) ...[
        const SizedBox(height: 4),
        Text(
          result.method == NameMethod.simple
              ? l.methodSimple
              : l.methodColumn1,
          style: theme.textTheme.bodySmall?.copyWith(
              fontStyle: FontStyle.italic,
              color: JuiceTheme.parchment50,
              fontSize: 10),
        ),
      ],
    ],
  );
}
