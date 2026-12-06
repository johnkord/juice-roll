import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/challenge.dart';
import '../shared/dialog_components.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for Challenge options.
class ChallengeDialog extends StatelessWidget {
  final Challenge challenge;
  final void Function(RollResult) onRoll;

  const ChallengeDialog({
    super.key,
    required this.challenge,
    required this.onRoll,
  });

  @override
  Widget build(BuildContext context) {
    final l = context.t.challenge.dialog;
    final physicalSkills = ChallengeType.physical.skills(context.t);
    final mentalSkills = ChallengeType.mental.skills(context.t);

    return SimpleOracleDialog(
      title: l.title,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Challenge Procedure explanation
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: JuiceTheme.categoryCombat12,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: JuiceTheme.categoryCombat30),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.fitness_center,
                        size: 14, color: JuiceTheme.categoryCombat),
                    const SizedBox(width: 6),
                    Text(
                      l.procedureTitle,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: JuiceTheme.parchment,
                        fontFamily: JuiceTheme.fontFamilySerif,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  l.procedure,
                  style: TextStyle(
                    fontSize: 10,
                    color: JuiceTheme.parchment85,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Full Challenge section - primary action
          SectionHeader(
            icon: Icons.fitness_center,
            title: l.fullChallenge,
            color: JuiceTheme.categoryCombat,
            iconSize: 14,
          ),
          const SizedBox(height: 4),
          Text(
            l.fullChallengeHint,
            style: TextStyle(
              fontSize: 10,
              fontStyle: FontStyle.italic,
              color: JuiceTheme.parchmentDark,
            ),
          ),
          const SizedBox(height: 6),
          // 3 difficulty options as chips
          Row(
            children: [
              Expanded(
                child: _ChallengeDifficultyChip(
                  label: l.randomDcs,
                  hint: l.randomDcsHint,
                  color: JuiceTheme.parchmentDark,
                  onTap: () {
                    onRoll(challenge.rollFullChallenge());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ChallengeDifficultyChip(
                  label: l.easyDcs,
                  hint: l.easyDcsHint,
                  color: JuiceTheme.success,
                  onTap: () {
                    onRoll(
                        challenge.rollFullChallenge(dcSkew: DcSkew.advantage));
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ChallengeDifficultyChip(
                  label: l.hardDcs,
                  hint: l.hardDcsHint,
                  color: JuiceTheme.danger,
                  onTap: () {
                    onRoll(challenge.rollFullChallenge(
                        dcSkew: DcSkew.disadvantage));
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // DC Methods section
          SectionHeader(
            icon: Icons.gavel,
            title: l.dcMethods,
            color: JuiceTheme.categoryCombat,
            iconSize: 14,
          ),
          const SizedBox(height: 4),
          Text(
            l.dcMethodsHint,
            style: TextStyle(
              fontSize: 10,
              fontStyle: FontStyle.italic,
              color: JuiceTheme.parchmentDark,
            ),
          ),
          const SizedBox(height: 6),
          // 2x3 grid for DC methods
          Row(
            children: [
              Expanded(
                child: _ChallengeDcOption(
                  title: l.quickDc,
                  subtitle: '2d6+6',
                  range: '8-18',
                  color: JuiceTheme.gold,
                  onTap: () {
                    onRoll(challenge.rollQuickDc());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ChallengeDcOption(
                  title: l.randomDc,
                  subtitle: '1d10',
                  range: '8-17',
                  color: JuiceTheme.parchmentDark,
                  onTap: () {
                    onRoll(challenge.rollDc());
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
                child: _ChallengeDcOption(
                  title: l.balancedDc,
                  subtitle: l.balancedDcHint,
                  range: l.middleDcs,
                  color: JuiceTheme.info,
                  onTap: () {
                    onRoll(challenge.rollBalancedDc());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ChallengeDcOption(
                  title: l.easyDc,
                  subtitle: '1d10@+',
                  range: l.lowerDc,
                  color: JuiceTheme.success,
                  onTap: () {
                    onRoll(challenge.rollDc(skew: DcSkew.advantage));
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _ChallengeDcOption(
                  title: l.hardDc,
                  subtitle: '1d10@−',
                  range: l.higherDc,
                  color: JuiceTheme.danger,
                  onTap: () {
                    onRoll(challenge.rollDc(skew: DcSkew.disadvantage));
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Individual Skills section
          SectionHeader(
            icon: Icons.sports_martial_arts,
            title: l.individualSkills,
            color: JuiceTheme.categoryCombat,
            iconSize: 14,
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _ChallengeSkillButton(
                  type: ChallengeType.physical,
                  color: JuiceTheme.rust,
                  skills: l.skillsHint(
                    first: physicalSkills[0],
                    second: physicalSkills[1],
                    third: physicalSkills[9],
                  ),
                  onTap: () {
                    onRoll(challenge.rollPhysicalChallenge());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _ChallengeSkillButton(
                  type: ChallengeType.mental,
                  color: JuiceTheme.mystic,
                  skills: l.skillsHint(
                    first: mentalSkills[1],
                    second: mentalSkills[7],
                    third: mentalSkills[9],
                  ),
                  onTap: () {
                    onRoll(challenge.rollMentalChallenge());
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Examples section (compact)
          SectionHeader(
            icon: Icons.lightbulb_outline,
            title: l.examples,
            color: JuiceTheme.categoryCombat,
            iconSize: 14,
          ),
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: JuiceTheme.sepia10,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ChallengeExample(
                  physicalRoll: 8,
                  mentalRoll: 2,
                  scenario: l.scenarios.elusiveCreature,
                ),
                const SizedBox(height: 4),
                _ChallengeExample(
                  physicalRoll: 7,
                  mentalRoll: 6,
                  scenario: l.scenarios.natives,
                ),
                const SizedBox(height: 4),
                _ChallengeExample(
                  physicalRoll: 9,
                  mentalRoll: 7,
                  scenario: l.scenarios.martialArts,
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}

// =============================================================================
// HELPER WIDGETS (Private to this file)
// =============================================================================

class _ChallengeDifficultyChip extends StatelessWidget {
  final String label;
  final String hint;
  final Color color;
  final VoidCallback onTap;

  const _ChallengeDifficultyChip({
    required this.label,
    required this.hint,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withOpacity(0.4)),
          ),
          child: Column(
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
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
    );
  }
}

class _ChallengeDcOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final String range;
  final Color color;
  final VoidCallback onTap;

  const _ChallengeDcOption({
    required this.title,
    required this.subtitle,
    required this.range,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(6),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 9,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: JuiceTheme.fontFamilyMono,
                  color: JuiceTheme.parchmentDark,
                ),
              ),
              Text(
                range,
                style: TextStyle(
                  fontSize: 7,
                  color: JuiceTheme.parchmentDark70,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChallengeSkillButton extends StatelessWidget {
  final ChallengeType type;
  final Color color;
  final String skills;
  final VoidCallback onTap;

  const _ChallengeSkillButton({
    required this.type,
    required this.color,
    required this.skills,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.12),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(
                    switch (type) {
                      ChallengeType.physical => Icons.directions_run,
                      ChallengeType.mental => Icons.psychology,
                    },
                    size: 14,
                    color: color,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    type.label(context.t),
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                skills,
                style: TextStyle(
                  fontSize: 8,
                  color: JuiceTheme.parchmentDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ChallengeExample extends StatelessWidget {
  final int physicalRoll;
  final int mentalRoll;
  final String scenario;

  const _ChallengeExample({
    required this.physicalRoll,
    required this.mentalRoll,
    required this.scenario,
  });

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
          decoration: BoxDecoration(
            color: JuiceTheme.categoryCombat20,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Text(
            '$physicalRoll,$mentalRoll',
            style: TextStyle(
              fontSize: 8,
              fontFamily: JuiceTheme.fontFamilyMono,
              fontWeight: FontWeight.bold,
              color: JuiceTheme.categoryCombat,
            ),
          ),
        ),
        const SizedBox(width: 6),
        Expanded(
          child: RichText(
            text: TextSpan(
              style: TextStyle(fontSize: 9, color: JuiceTheme.parchment),
              children: [
                t.challenge.dialog.example(
                  physical: TextSpan(
                    text: ChallengeType.physical.skill(t, physicalRoll),
                    style: TextStyle(
                        color: JuiceTheme.rust, fontWeight: FontWeight.w600),
                  ),
                  mental: TextSpan(
                    text: ChallengeType.mental.skill(t, mentalRoll),
                    style: TextStyle(
                        color: JuiceTheme.mystic, fontWeight: FontWeight.w600),
                  ),
                  scenario: TextSpan(
                    text: scenario,
                    style: const TextStyle(fontStyle: FontStyle.italic),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
