import 'package:flutter/material.dart';
import 'package:juice_roll/ui/theme/juice_theme.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/npc_action.dart';
import '../shared/shared.dart';

/// Dialog for NPC Action options.
/// Includes NPC creation, action tables, and combat tables.
class NpcActionDialog extends StatefulWidget {
  final NpcAction npcAction;
  final void Function(RollResult) onRoll;

  const NpcActionDialog({
    super.key,
    required this.npcAction,
    required this.onRoll,
  });

  @override
  State<NpcActionDialog> createState() => _NpcActionDialogState();
}

class _NpcActionDialogState extends State<NpcActionDialog> {
  // NPC Creation settings
  NeedSkew _needSkew = NeedSkew.none;

  // Action table settings
  NpcDisposition _disposition = NpcDisposition.active;
  NpcContext _context = NpcContext.active;

  // Combat table settings
  NpcFocus _focus = NpcFocus.active;
  NpcObjective _objective = NpcObjective.offensive;

  String _getActionDieLabel() =>
      _disposition == NpcDisposition.passive ? 'd6' : 'd10';
  String _getActionSkewLabel() => _context == NpcContext.active ? '@+' : '@-';
  String _getCombatDieLabel() => _focus == NpcFocus.passive ? 'd6' : 'd10';
  String _getCombatSkewLabel() =>
      _objective == NpcObjective.offensive ? '@+' : '@-';

  String _needLabel(Translations t) => _needSkew == NeedSkew.none
      ? t.npcAction.dialog.need
      : t.npcAction.dialog.needWithSkew(skew: _needSkew.label(t));

  String _needDiceLabel(Translations t) => _needSkew == NeedSkew.none
      ? 'd10'
      : t.npcAction.dialog.dieWithSkew(die: 'd10', skew: _needSkew.label(t));

  String _modeLabel(Translations t, Enum mode) {
    final m = t.npcAction.dialog.modes;
    return switch (mode) {
      NpcDisposition.passive || NpcContext.passive || NpcFocus.passive =>
        m.passive,
      NpcObjective.defensive => m.defensive,
      NpcObjective.offensive => m.offensive,
      _ => m.active,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.npcAction.dialog;
    return SimpleOracleDialog(
      title: l.title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header explanation
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.teal.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.headerFormula,
                  style: const TextStyle(
                      fontSize: 11,
                      fontFamily: 'monospace',
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 2),
                Text(
                  l.headerHits,
                  style: const TextStyle(fontSize: 11, fontFamily: 'monospace'),
                ),
              ],
            ),
          ),
          const Divider(),

          // NPC Creation Section
          SectionHeader(title: l.creation, icon: Icons.person_add),
          const SizedBox(height: 4),
          // Need skew setting
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.blue.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.needSkewHint,
                  style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 4),
                Wrap(
                  spacing: 6,
                  children: [
                    ChoiceChip(
                      label: Text(NeedSkew.none.label(t)),
                      selected: _needSkew == NeedSkew.none,
                      onSelected: (s) =>
                          setState(() => _needSkew = NeedSkew.none),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _needSkew == NeedSkew.none
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    ChoiceChip(
                      label: Text(NeedSkew.primitive.label(t)),
                      selected: _needSkew == NeedSkew.primitive,
                      onSelected: (s) =>
                          setState(() => _needSkew = NeedSkew.primitive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _needSkew == NeedSkew.primitive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    ChoiceChip(
                      label: Text(NeedSkew.complex.label(t)),
                      selected: _needSkew == NeedSkew.complex,
                      onSelected: (s) =>
                          setState(() => _needSkew = NeedSkew.complex),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _needSkew == NeedSkew.complex
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          // Complex NPC Section - moved up since it's the most complete option
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.purple.withOpacity(0.4)),
            ),
            child: Text(
              l.complexInfo,
              style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
            ),
          ),
          const SizedBox(height: 4),
          DialogOption(
            title: l.complexPerson,
            subtitle: l.complexPersonHint,
            onTap: () {
              widget.onRoll(widget.npcAction.generateComplexNpc(
                needSkew: NeedSkew.complex,
                includeName: true,
                dualPersonality: true,
              ));
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.complexMonster,
            subtitle: l.complexMonsterHint,
            onTap: () {
              widget.onRoll(widget.npcAction.generateComplexNpc(
                needSkew: NeedSkew.primitive,
                includeName: true,
                dualPersonality: true,
              ));
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.profileOnly,
            subtitle: l.profileOnlyHint(need: _needLabel(t)),
            onTap: () {
              widget.onRoll(
                  widget.npcAction.generateProfile(needSkew: _needSkew));
              Navigator.pop(context);
            },
          ),
          const Divider(),

          // Individual Rolls Section
          SectionHeader(title: l.individualRolls, icon: Icons.casino),
          const SizedBox(height: 4),
          DialogOption(
            title: l.personality,
            subtitle: l.personalityHint,
            onTap: () {
              widget.onRoll(widget.npcAction.rollPersonality());
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.dualPersonality,
            subtitle: l.dualPersonalityHint,
            onTap: () {
              widget.onRoll(widget.npcAction.rollDualPersonality());
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: t.npcAction.columns.need,
            subtitle: _needDiceLabel(t),
            onTap: () {
              widget.onRoll(widget.npcAction.rollNeed(skew: _needSkew));
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.motive,
            subtitle: l.motiveHint,
            onTap: () {
              widget.onRoll(widget.npcAction.rollMotiveWithFollowUp());
              Navigator.pop(context);
            },
          ),
          const Divider(),

          // Action Table Section
          SectionHeader(title: l.actionTable, icon: Icons.directions_run),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.orange.withOpacity(0.08),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.orange.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.actionInfo,
                  style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(l.dispositionLabel,
                        style: const TextStyle(fontSize: 12)),
                    ChoiceChip(
                      label: Text(l.passiveD6),
                      selected: _disposition == NpcDisposition.passive,
                      onSelected: (s) =>
                          setState(() => _disposition = NpcDisposition.passive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _disposition == NpcDisposition.passive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    const SizedBox(width: 4),
                    ChoiceChip(
                      label: Text(l.activeD10),
                      selected: _disposition == NpcDisposition.active,
                      onSelected: (s) =>
                          setState(() => _disposition = NpcDisposition.active),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _disposition == NpcDisposition.active
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(l.contextLabel, style: const TextStyle(fontSize: 12)),
                    ChoiceChip(
                      label: Text(l.passiveDisadvantage),
                      selected: _context == NpcContext.passive,
                      onSelected: (s) =>
                          setState(() => _context = NpcContext.passive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _context == NpcContext.passive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    const SizedBox(width: 4),
                    ChoiceChip(
                      label: Text(l.activeAdvantage),
                      selected: _context == NpcContext.active,
                      onSelected: (s) =>
                          setState(() => _context = NpcContext.active),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _context == NpcContext.active
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          DialogOption(
            title: l.rollAction,
            subtitle: l.rollHint(
              dice: '${_getActionDieLabel()}${_getActionSkewLabel()}',
              first: _modeLabel(t, _disposition),
              second: _modeLabel(t, _context),
            ),
            onTap: () {
              widget.onRoll(widget.npcAction.rollAction(
                disposition: _disposition,
                context: _context,
              ));
              Navigator.pop(context);
            },
          ),
          const Divider(),

          // Combat Table Section
          SectionHeader(title: l.combatTable, icon: Icons.sports_kabaddi),
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Colors.red.withOpacity(0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.combatInfo,
                  style: TextStyle(fontSize: 10, fontStyle: FontStyle.italic),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(l.focusLabel, style: const TextStyle(fontSize: 12)),
                    ChoiceChip(
                      label: Text(l.passiveD6),
                      selected: _focus == NpcFocus.passive,
                      onSelected: (s) =>
                          setState(() => _focus = NpcFocus.passive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _focus == NpcFocus.passive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    const SizedBox(width: 4),
                    ChoiceChip(
                      label: Text(l.activeD10),
                      selected: _focus == NpcFocus.active,
                      onSelected: (s) =>
                          setState(() => _focus = NpcFocus.active),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _focus == NpcFocus.active
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(l.objectiveLabel,
                        style: const TextStyle(fontSize: 12)),
                    ChoiceChip(
                      label: Text(l.defensive),
                      selected: _objective == NpcObjective.defensive,
                      onSelected: (s) =>
                          setState(() => _objective = NpcObjective.defensive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _objective == NpcObjective.defensive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                    const SizedBox(width: 4),
                    ChoiceChip(
                      label: Text(l.offensive),
                      selected: _objective == NpcObjective.offensive,
                      onSelected: (s) =>
                          setState(() => _objective = NpcObjective.offensive),
                      visualDensity: VisualDensity.compact,
                      labelStyle: TextStyle(
                        color: _objective == NpcObjective.offensive
                            ? JuiceTheme.background // dark text when selected
                            : null, // falls back to theme default when unselected
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          DialogOption(
            title: l.rollCombat,
            subtitle: l.rollHint(
              dice: '${_getCombatDieLabel()}${_getCombatSkewLabel()}',
              first: _modeLabel(t, _focus),
              second: _modeLabel(t, _objective),
            ),
            onTap: () {
              widget.onRoll(widget.npcAction.rollCombatAction(
                focus: _focus,
                objective: _objective,
              ));
              Navigator.pop(context);
            },
          ),
          const Divider(),

          // Social Check reminder
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.purple.withOpacity(0.15),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.socialCheckTitle,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 10)),
                Text(
                  l.socialCheckEffects,
                  style: const TextStyle(fontSize: 9),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
