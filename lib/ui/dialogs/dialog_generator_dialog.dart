import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/dialog_generator.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for the NPC Dialog Grid mini-game.
/// A 5x5 grid where you maintain position and navigate via 2d10 rolls.
class DialogGeneratorDialog extends StatefulWidget {
  final DialogGenerator dialogGenerator;
  final void Function(RollResult) onRoll;

  const DialogGeneratorDialog({
    super.key,
    required this.dialogGenerator,
    required this.onRoll,
  });

  @override
  State<DialogGeneratorDialog> createState() => _DialogGeneratorDialogState();
}

class _DialogGeneratorDialogState extends State<DialogGeneratorDialog> {
  @override
  void initState() {
    super.initState();
    // If no conversation active, we're at Fact (center)
    if (!widget.dialogGenerator.isConversationActive) {
      widget.dialogGenerator.startConversation();
    }
  }

  void _rollDialog() {
    final result = widget.dialogGenerator.generate();
    widget.onRoll(result);
    // Close dialog to show result in roll history
    Navigator.pop(context);
  }

  void _startNewConversation() {
    widget.dialogGenerator.startConversation();
    setState(() {});
  }

  void _setPosition(int row, int col) {
    widget.dialogGenerator.setPosition(row, col);
    setState(() {});
  }

  Widget _buildGridCell(int row, int col) {
    final fragment = DialogGenerator.grid[row][col];
    final isCurrentPos = row == widget.dialogGenerator.currentRow &&
        col == widget.dialogGenerator.currentCol;
    final isPastRow = row <= 1;

    return GestureDetector(
      onTap: () => _setPosition(row, col),
      child: Container(
        width: 54,
        height: 36,
        margin: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          color: isCurrentPos
              ? JuiceTheme.mystic30
              : isPastRow
                  ? JuiceTheme.sepia15
                  : JuiceTheme.parchment10,
          border: Border.all(
            color: isCurrentPos
                ? JuiceTheme.mystic
                : isPastRow
                    ? JuiceTheme.sepia40
                    : Colors.grey.withOpacity(0.3),
            width: isCurrentPos ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Center(
          child: Text(
            fragment.label(context.t),
            style: TextStyle(
              fontSize: 9,
              fontFamily: JuiceTheme.fontFamilySerif,
              fontWeight: isCurrentPos ? FontWeight.bold : FontWeight.normal,
              fontStyle: isPastRow ? FontStyle.italic : FontStyle.normal,
              color: isCurrentPos
                  ? JuiceTheme.mystic
                  : isPastRow
                      ? JuiceTheme.parchment80
                      : Colors.white.withOpacity(0.8),
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }

  Widget _buildGrid() {
    return Column(
      children: [
        // Row labels for Past/Present with sepia styling
        Padding(
          padding: const EdgeInsets.only(bottom: 6),
          child: Text.rich(
            context.t.dialogGenerator.dialog.gridLegend(
              past: (text) => TextSpan(
                  text: text,
                  style: TextStyle(
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.parchment80)),
              present: (text) => TextSpan(
                  text: text,
                  style: DefaultTextStyle.of(context)
                      .style
                      .copyWith(fontSize: 10)),
            ),
            style: TextStyle(fontSize: 10, color: Colors.grey.shade400),
            textAlign: TextAlign.center,
          ),
        ),
        // The 5x5 grid
        for (int row = 0; row < 5; row++)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (int col = 0; col < 5; col++) _buildGridCell(row, col),
            ],
          ),
      ],
    );
  }

  Widget _buildToneLegendChip(
      String tone, String direction, String range, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.12),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color.withOpacity(0.4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            direction,
            style: TextStyle(fontSize: 11, color: color),
          ),
          const SizedBox(width: 3),
          Text(
            tone,
            style: TextStyle(
              fontSize: 9,
              color: color,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 3),
          Text(
            range,
            style: TextStyle(
              fontSize: 8,
              fontFamily: JuiceTheme.fontFamilyMono,
              color: color.withOpacity(0.9),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isActive = widget.dialogGenerator.isConversationActive;
    final currentFragment = widget.dialogGenerator.currentFragment;
    final isPast = widget.dialogGenerator.isCurrentPast;
    final dialogColor = JuiceTheme.mystic;
    final t = context.t;
    final l = t.dialogGenerator.dialog;

    return OracleDialog(
      icon: Icons.forum,
      title: l.title,
      accentColor: dialogColor,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Instructions header
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: dialogColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: dialogColor.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.tips_and_updates, size: 14, color: dialogColor),
                    const SizedBox(width: 4),
                    Text(
                      l.intro,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: dialogColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l.rules,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade300,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // The grid
          _buildGrid(),
          const SizedBox(height: 10),

          // Current state panel
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: isActive ? JuiceTheme.success10 : JuiceTheme.juiceOrange10,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                color: isActive ? JuiceTheme.success : JuiceTheme.juiceOrange,
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isActive ? Icons.record_voice_over : Icons.voice_over_off,
                      size: 16,
                      color: isActive
                          ? JuiceTheme.success
                          : JuiceTheme.juiceOrange,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      isActive ? l.conversationActive : l.conversationEnded,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: isActive
                            ? JuiceTheme.success
                            : JuiceTheme.juiceOrange,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      l.current,
                      style:
                          TextStyle(fontSize: 12, color: Colors.grey.shade400),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: dialogColor.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        currentFragment.label(t),
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          fontFamily: JuiceTheme.fontFamilySerif,
                          fontStyle:
                              isPast ? FontStyle.italic : FontStyle.normal,
                          color: dialogColor,
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isPast
                            ? JuiceTheme.sepia20
                            : Colors.grey.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        DialogResult.tenseLabel(t, isPast),
                        style: TextStyle(
                          fontSize: 10,
                          fontStyle:
                              isPast ? FontStyle.italic : FontStyle.normal,
                          color:
                              isPast ? JuiceTheme.sepia : Colors.grey.shade400,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  currentFragment.description(t),
                  style: TextStyle(
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),

          // Action buttons - moved above the legend
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _rollDialog,
                  icon: const Icon(Icons.casino, size: 18),
                  label: Text(isActive ? l.roll : l.rollNew),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: dialogColor,
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _startNewConversation,
                icon: const Icon(Icons.refresh),
                tooltip: l.reset,
                style: IconButton.styleFrom(
                  backgroundColor: JuiceTheme.success20,
                  foregroundColor: JuiceTheme.success,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Direction/Tone legend - compact 2x2 grid
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.grey.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.firstDie,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: [
                    _buildToneLegendChip(DialogTone.neutral.label(t),
                        DialogDirection.up.arrow, '1-2', JuiceTheme.info),
                    _buildToneLegendChip(DialogTone.defensive.label(t),
                        DialogDirection.left.arrow, '3-5', JuiceTheme.rust),
                    _buildToneLegendChip(DialogTone.aggressive.label(t),
                        DialogDirection.right.arrow, '6-8', JuiceTheme.danger),
                    _buildToneLegendChip(DialogTone.helpful.label(t),
                        DialogDirection.down.arrow, '9-0', JuiceTheme.success),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  l.secondDie,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                    color: Colors.grey.shade400,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  l.subjectLegend(
                    them: DialogSubject.them.label(t),
                    me: DialogSubject.me.label(t),
                    you: DialogSubject.you.label(t),
                    us: DialogSubject.us.label(t),
                  ),
                  style: TextStyle(
                    fontSize: 10,
                    fontFamily: JuiceTheme.fontFamilyMono,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
