import 'package:flutter/material.dart';

import '../../i18n/strings.g.dart';
import '../../models/roll_result.dart';
import '../../presets/settlement.dart';
import '../shared/dialog_components.dart';
import '../shared/oracle_dialog.dart';
import '../theme/juice_theme.dart';

/// Dialog for Settlement options.
class SettlementDialog extends StatelessWidget {
  final Settlement settlement;
  final void Function(RollResult) onRoll;

  const SettlementDialog({
    super.key,
    required this.settlement,
    required this.onRoll,
  });

  @override
  Widget build(BuildContext context) {
    final settlementColor = JuiceTheme.categoryWorld;
    final l = context.t.settlement.dialog;

    return OracleDialog(
      icon: Icons.location_city,
      accentColor: settlementColor,
      title: l.title,
      closeButtonText: context.t.common.close,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header explanation
          OracleDialogIntro(
            icon: Icons.tips_and_updates,
            iconColor: settlementColor,
            backgroundColor: settlementColor.withOpacity(0.1),
            borderColor: settlementColor.withOpacity(0.3),
            text: l.intro,
          ),
          const SizedBox(height: 12),

          // Generate Settlement section - prominent
          OracleDialogSection(
            icon: Icons.add_location_alt,
            title: l.generateSection,
            color: settlementColor,
          ),
          const SizedBox(height: 8),

          // Village and City as prominent cards
          Row(
            children: [
              Expanded(
                child: _SettlementTypeCard(
                  icon: Icons.house,
                  title: l.village,
                  subtitle: l.villageSubtitle,
                  mechanics: l.villageMechanics,
                  rollLabel: l.roll,
                  color: JuiceTheme.sepia,
                  onTap: () {
                    onRoll(settlement.generateVillage());
                    Navigator.pop(context);
                  },
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _SettlementTypeCard(
                  icon: Icons.location_city,
                  title: l.city,
                  subtitle: l.citySubtitle,
                  mechanics: l.cityMechanics,
                  rollLabel: l.roll,
                  color: JuiceTheme.gold,
                  onTap: () {
                    onRoll(settlement.generateCity());
                    Navigator.pop(context);
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),
          Divider(color: settlementColor.withOpacity(0.3)),
          const SizedBox(height: 8),

          // Individual Rolls section
          OracleDialogSection(
            icon: Icons.casino,
            title: l.individualSection,
            color: settlementColor,
          ),
          const SizedBox(height: 8),

          DialogOption(
            title: l.name,
            subtitle: l.nameHint,
            onTap: () {
              onRoll(settlement.generateName());
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.villageEstablishment,
            subtitle: l.villageEstablishmentHint,
            onTap: () {
              onRoll(settlement.rollEstablishment(isVillage: true));
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.cityEstablishment,
            subtitle: l.cityEstablishmentHint,
            onTap: () {
              onRoll(settlement.rollEstablishment(isVillage: false));
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.artisan,
            subtitle: l.artisanHint,
            onTap: () {
              onRoll(settlement.rollArtisan());
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 12),
          Divider(color: settlementColor.withOpacity(0.3)),
          const SizedBox(height: 8),

          // Naming & Description section
          OracleDialogSection(
            icon: Icons.edit_note,
            title: l.namingSection,
            color: JuiceTheme.mystic,
          ),
          const SizedBox(height: 6),

          // Tip box for naming
          Container(
            padding: const EdgeInsets.all(6),
            margin: const EdgeInsets.only(bottom: 6),
            decoration: BoxDecoration(
              color: JuiceTheme.mystic08,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: JuiceTheme.mystic20),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.palette, size: 12, color: JuiceTheme.mystic70),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.namingTip,
                    style: TextStyle(
                      fontSize: 9,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
          ),

          DialogOption(
            title: l.establishmentName,
            subtitle: l.establishmentNameHint,
            onTap: () {
              onRoll(settlement.generateEstablishmentName());
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.properties,
            subtitle: l.propertiesHint,
            onTap: () {
              onRoll(settlement.generateProperties());
              Navigator.pop(context);
            },
          ),
          DialogOption(
            title: l.simpleNpc,
            subtitle: l.simpleNpcHint,
            onTap: () {
              onRoll(settlement.generateSimpleNpc());
              Navigator.pop(context);
            },
          ),

          const SizedBox(height: 12),
          Divider(color: settlementColor.withOpacity(0.3)),
          const SizedBox(height: 8),

          // News section
          OracleDialogSection(
            icon: Icons.campaign,
            title: l.newsSection,
            color: JuiceTheme.juiceOrange,
          ),
          const SizedBox(height: 6),

          // News tip box
          Container(
            padding: const EdgeInsets.all(6),
            margin: const EdgeInsets.only(bottom: 6),
            decoration: BoxDecoration(
              color: JuiceTheme.juiceOrange08,
              borderRadius: BorderRadius.circular(6),
              border: Border.all(color: JuiceTheme.juiceOrange20),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.info_outline,
                    size: 12, color: JuiceTheme.juiceOrange70),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    l.newsTip,
                    style: TextStyle(
                      fontSize: 9,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ),
              ],
            ),
          ),

          DialogOption(
            title: l.news,
            subtitle: l.newsHint,
            onTap: () {
              onRoll(settlement.rollNews());
              Navigator.pop(context);
            },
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

// Settlement type card (Village/City)
class _SettlementTypeCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String mechanics;
  final String rollLabel;
  final Color color;
  final VoidCallback onTap;

  const _SettlementTypeCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.mechanics,
    required this.rollLabel,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: color),
                  const SizedBox(width: 6),
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      fontFamily: JuiceTheme.fontFamilySerif,
                      color: color,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: TextStyle(
                  fontSize: 10,
                  fontStyle: FontStyle.italic,
                  color: color.withOpacity(0.8),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                mechanics,
                style: TextStyle(
                  fontSize: 9,
                  fontFamily: JuiceTheme.fontFamilyMono,
                  color: Colors.grey.shade400,
                ),
              ),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.25),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.casino, size: 11, color: color),
                        const SizedBox(width: 3),
                        Text(
                          rollLabel,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: color,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
