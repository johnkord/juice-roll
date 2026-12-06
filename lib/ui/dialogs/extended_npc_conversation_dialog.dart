import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/details.dart' show SkewType;
import '../../presets/extended_npc_conversation.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for Extended NPC Conversation tables.
/// An alternative to the Dialog Grid mini-game for NPC conversations.
class ExtendedNpcConversationDialog extends StatefulWidget {
  final ExtendedNpcConversation extendedNpcConversation;
  final void Function(RollResult) onRoll;

  const ExtendedNpcConversationDialog({
    super.key,
    required this.extendedNpcConversation,
    required this.onRoll,
  });

  @override
  State<ExtendedNpcConversationDialog> createState() =>
      _ExtendedNpcConversationDialogState();
}

class _ExtendedNpcConversationDialogState
    extends State<ExtendedNpcConversationDialog> {
  // Theme colors for NPC conversation - character/social interactions
  static const Color _npcColor = JuiceTheme.categoryCharacter;
  static const Color _infoColor = JuiceTheme.info; // Blue for information
  static const Color _companionColor =
      JuiceTheme.success; // Green for companion responses
  static const Color _topicColor =
      JuiceTheme.juiceOrange; // Orange for dialog topics
  static const Color _opposedColor = JuiceTheme.danger; // Red for opposed
  static const Color _favorColor = JuiceTheme.success; // Green for in favor

  // Companion Response skew settings
  SkewType _companionSkew = SkewType.none;

  // Build a themed section header with icon
  Widget _buildSectionHeader(String title, IconData icon, {Color? color}) {
    final c = color ?? _npcColor;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6, top: 4),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: c.withOpacity(0.15),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, size: 14, color: c),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              fontFamily: JuiceTheme.fontFamilySerif,
              color: c,
            ),
          ),
        ],
      ),
    );
  }

  // Build an info/tip box
  Widget _buildInfoBox(String content, {Color? color}) {
    final c = color ?? _npcColor;
    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(vertical: 4),
      decoration: BoxDecoration(
        color: c.withOpacity(0.08),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: c.withOpacity(0.2)),
      ),
      child: Text(
        content,
        style: TextStyle(
          fontSize: 10,
          fontStyle: FontStyle.italic,
          color: JuiceTheme.parchment85,
        ),
      ),
    );
  }

  // Build a themed skew chip
  Widget _buildSkewChip(
      String label, SkewType type, IconData icon, Color color) {
    final isSelected = _companionSkew == type;
    return GestureDetector(
      onTap: () => setState(() => _companionSkew = type),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.15) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? color : Colors.grey.withOpacity(0.4),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isSelected) Icon(Icons.check, size: 12, color: color),
            if (isSelected) const SizedBox(width: 4),
            Icon(icon,
                size: 14, color: isSelected ? color : Colors.grey.shade500),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                fontFamily: JuiceTheme.fontFamilyMono,
                color: isSelected ? color : Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Build a themed roll button
  Widget _buildRollButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [color.withOpacity(0.15), color.withOpacity(0.08)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Icon(icon, size: 18, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 10,
                      fontFamily: JuiceTheme.fontFamilyMono,
                      color: JuiceTheme.parchmentDark,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: color.withOpacity(0.8)),
          ],
        ),
      ),
    );
  }

  // Build a favor level row
  Widget _buildFavorLevelRow(String range, String label, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Container(
            width: 50,
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              range,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 9,
                fontFamily: JuiceTheme.fontFamilyMono,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: JuiceTheme.parchment90,
            ),
          ),
        ],
      ),
    );
  }

  String _rollCompanionResponseHint(Translations t) {
    final l = t.conversation.dialog;
    return switch (_companionSkew) {
      SkewType.advantage => l.rollCompanionResponseHintInFavor,
      SkewType.disadvantage => l.rollCompanionResponseHintOpposed,
      SkewType.none => l.rollCompanionResponseHint,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.conversation.dialog;
    return OracleDialog(
      icon: Icons.record_voice_over,
      title: l.title,
      accentColor: _npcColor,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header explanation
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  _npcColor.withOpacity(0.12),
                  _npcColor.withOpacity(0.06),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _npcColor.withOpacity(0.25)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.chat, size: 14, color: _npcColor),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        l.sections,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: _npcColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l.intro,
                  style: TextStyle(
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                    color: JuiceTheme.parchment80,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // INFORMATION SECTION (2d100)
          // ═══════════════════════════════════════════════════════════════
          _buildSectionHeader(l.information, Icons.info_outline,
              color: _infoColor),
          _buildInfoBox(
            l.informationHint,
            color: _infoColor,
          ),
          const SizedBox(height: 8),
          _buildRollButton(
            title: l.rollInformation,
            subtitle: l.rollInformationHint,
            icon: Icons.library_books,
            color: _infoColor,
            onTap: () {
              widget.onRoll(widget.extendedNpcConversation.rollInformation());
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 16),

          // ═══════════════════════════════════════════════════════════════
          // COMPANION RESPONSE SECTION (1d100)
          // ═══════════════════════════════════════════════════════════════
          _buildSectionHeader(l.companionResponse, Icons.groups,
              color: _companionColor),
          _buildInfoBox(
            l.companionResponseHint,
            color: _companionColor,
          ),
          const SizedBox(height: 8),
          // Skew selection
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JuiceTheme.inkDark50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.tune, size: 12, color: JuiceTheme.parchmentDark),
                    const SizedBox(width: 4),
                    Text(
                      l.attitudeBias,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.parchmentDark,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    _buildSkewChip(l.skewNone, SkewType.none,
                        Icons.horizontal_rule, JuiceTheme.parchmentDark),
                    _buildSkewChip(l.skewOpposed, SkewType.disadvantage,
                        Icons.thumb_down_outlined, _opposedColor),
                    _buildSkewChip(l.skewInFavor, SkewType.advantage,
                        Icons.thumb_up_outlined, _favorColor),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          _buildRollButton(
            title: l.rollCompanionResponse,
            subtitle: _rollCompanionResponseHint(t),
            icon: Icons.question_answer,
            color: _companionColor,
            onTap: () {
              widget.onRoll(widget.extendedNpcConversation
                  .rollCompanionResponse(skew: _companionSkew));
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 16),

          // ═══════════════════════════════════════════════════════════════
          // DIALOG TOPIC SECTION (1d100)
          // ═══════════════════════════════════════════════════════════════
          _buildSectionHeader(l.dialogTopic, Icons.topic, color: _topicColor),
          _buildInfoBox(
            l.dialogTopicHint,
            color: _topicColor,
          ),
          const SizedBox(height: 8),
          _buildRollButton(
            title: l.rollDialogTopic,
            subtitle: l.rollDialogTopicHint,
            icon: Icons.forum,
            color: _topicColor,
            onTap: () {
              widget.onRoll(widget.extendedNpcConversation.rollDialogTopic());
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 16),

          // ═══════════════════════════════════════════════════════════════
          // REFERENCE: RESPONSE FAVOR LEVELS
          // ═══════════════════════════════════════════════════════════════
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: JuiceTheme.inkDark50,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: _companionColor.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.sentiment_satisfied_alt,
                        size: 14, color: _companionColor),
                    const SizedBox(width: 6),
                    Text(
                      l.favorLevels,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        fontFamily: JuiceTheme.fontFamilySerif,
                        color: _companionColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                _buildFavorLevelRow(
                    '1-20', l.favor.stronglyOpposed, JuiceTheme.danger),
                _buildFavorLevelRow(
                    '21-40', l.favor.hesitant, JuiceTheme.juiceOrange),
                _buildFavorLevelRow('41-60', l.favor.neutralQuestioning,
                    JuiceTheme.parchmentDark),
                _buildFavorLevelRow(
                    '61-80', l.favor.cautiousSupport, JuiceTheme.info),
                _buildFavorLevelRow(
                    '81-100', l.favor.stronglyInFavor, JuiceTheme.success),
              ],
            ),
          ),

          const SizedBox(height: 12),

          // ═══════════════════════════════════════════════════════════════
          // TIP: DIALOG GRID
          // ═══════════════════════════════════════════════════════════════
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: JuiceTheme.mystic08,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: JuiceTheme.mystic25),
            ),
            child: Row(
              children: [
                Icon(Icons.lightbulb_outline,
                    size: 16, color: JuiceTheme.mystic),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.tip,
                    style: TextStyle(
                      fontSize: 10,
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.parchment85,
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
}
