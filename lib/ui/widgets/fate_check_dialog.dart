import 'package:flutter/material.dart';
import '../../i18n/strings.g.dart';
import '../../presets/fate_check.dart';
import '../../models/roll_result.dart';
import '../theme/juice_theme.dart';

/// Dialog for performing a Fate Check.
class FateCheckDialog extends StatefulWidget {
  final FateCheck fateCheck;
  final void Function(RollResult) onRoll;

  const FateCheckDialog({
    super.key,
    required this.fateCheck,
    required this.onRoll,
  });

  @override
  State<FateCheckDialog> createState() => _FateCheckDialogState();
}

class _FateCheckDialogState extends State<FateCheckDialog> {
  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.fateCheck.dialog;
    return AlertDialog(
      title: Text(
        l.title,
        style: TextStyle(
          fontFamily: JuiceTheme.fontFamilySerif,
          color: JuiceTheme.parchment,
        ),
      ),
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      contentPadding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Introduction
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: JuiceTheme.mystic10,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                l.intro,
                style: const TextStyle(fontSize: 11, fontStyle: FontStyle.italic),
              ),
            ),
            const SizedBox(height: 12),

            // Likelihood selection
            Text(
              l.howLikely,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: JuiceTheme.parchment,
              ),
            ),
            const SizedBox(height: 8),

            // Likelihood options as styled tiles
            _LikelihoodTile(
              title: Likelihood.unlikely.label(t),
              subtitle: l.unlikelyHint,
              icon: Icons.remove_circle_outline,
              iconColor: JuiceTheme.danger,
              onTap: () => _performCheck(Likelihood.unlikely),
            ),
            const SizedBox(height: 6),
            _LikelihoodTile(
              title: Likelihood.evenOdds.label(t),
              subtitle: l.evenOddsHint,
              icon: Icons.balance,
              iconColor: JuiceTheme.gold,
              onTap: () => _performCheck(Likelihood.evenOdds),
            ),
            const SizedBox(height: 6),
            _LikelihoodTile(
              title: Likelihood.likely.label(t),
              subtitle: l.likelyHint,
              icon: Icons.add_circle_outline,
              iconColor: JuiceTheme.success,
              onTap: () => _performCheck(Likelihood.likely),
            ),

            const Divider(height: 20),

            // Quick reference
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: JuiceTheme.gold05,
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: JuiceTheme.gold20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.quickReference,
                    style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ReferenceRow(symbol: '++', result: l.reference.yesAnd),
                            _ReferenceRow(
                              symbol: '+0',
                              result: l.reference.yesBecause,
                              tooltip: l.tooltips.because,
                            ),
                            _ReferenceRow(symbol: '+-', result: l.reference.yesBut),
                            _ReferenceRow(
                              symbol: '0+',
                              result: l.reference.favorable,
                              tooltip: l.tooltips.favorable,
                            ),
                            _ReferenceRow(symbol: '<0', result: l.reference.randomEvent),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _ReferenceRow(
                              symbol: '>0',
                              result: l.reference.invalid,
                              tooltip: l.tooltips.invalid,
                            ),
                            _ReferenceRow(
                              symbol: '0-',
                              result: l.reference.unfavorable,
                              tooltip: l.tooltips.unfavorable,
                            ),
                            _ReferenceRow(symbol: '-+', result: l.reference.noBut),
                            _ReferenceRow(
                              symbol: '-0',
                              result: l.reference.noBecause,
                              tooltip: l.tooltips.because,
                            ),
                            _ReferenceRow(symbol: '--', result: l.reference.noAnd),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            // Dice info
            Row(
              children: [
                Icon(Icons.casino, size: 14, color: JuiceTheme.parchmentDark),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    l.diceInfo,
                    style: TextStyle(
                      fontSize: 11,
                      fontStyle: FontStyle.italic,
                      color: JuiceTheme.parchmentDark,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            t.common.cancel,
            style: TextStyle(color: JuiceTheme.parchmentDark),
          ),
        ),
      ],
    );
  }

  void _performCheck(Likelihood likelihood) {
    final result = widget.fateCheck.check(likelihood: likelihood);
    widget.onRoll(result);
    Navigator.pop(context);
  }
}

/// Styled likelihood option tile.
class _LikelihoodTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final VoidCallback onTap;

  const _LikelihoodTile({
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
            border: Border.all(
              color: JuiceTheme.gold20,
              width: 1,
            ),
            borderRadius: BorderRadius.circular(8),
            color: JuiceTheme.gold03,
          ),
          child: Row(
            children: [
              Icon(icon, size: 20, color: iconColor),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        color: JuiceTheme.parchment,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 11,
                        color: JuiceTheme.parchmentDark,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right,
                  size: 18, color: JuiceTheme.parchmentDark),
            ],
          ),
        ),
      ),
    );
  }
}

/// Quick reference row showing symbol → result.
class _ReferenceRow extends StatelessWidget {
  final String symbol;
  final String result;
  final String? tooltip;

  const _ReferenceRow(
      {required this.symbol, required this.result, this.tooltip});

  @override
  Widget build(BuildContext context) {
    final row = Padding(
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              symbol,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                fontFamily: 'monospace',
                color: _getSymbolColor(),
              ),
            ),
          ),
          Expanded(
            child: Text(
              result,
              style: TextStyle(
                fontSize: 10,
                color: tooltip != null ? JuiceTheme.gold : null,
                fontWeight: tooltip != null ? FontWeight.w500 : null,
              ),
            ),
          ),
          if (tooltip != null)
            Icon(Icons.help_outline, size: 10, color: JuiceTheme.gold60),
        ],
      ),
    );

    if (tooltip != null) {
      return Tooltip(
        message: tooltip!,
        preferBelow: true,
        textStyle: const TextStyle(fontSize: 11, color: Colors.white),
        decoration: BoxDecoration(
          color: JuiceTheme.surface,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: JuiceTheme.gold50),
        ),
        child: row,
      );
    }
    return row;
  }

  Color _getSymbolColor() {
    if (symbol.startsWith('+')) return JuiceTheme.success;
    if (symbol.startsWith('-')) return JuiceTheme.danger;
    // Use gold for contextual outcomes (0+, 0-)
    if (symbol == '0+' || symbol == '0-') return JuiceTheme.gold;
    if (symbol.startsWith('0') ||
        symbol.startsWith('<') ||
        symbol.startsWith('>')) {
      return JuiceTheme.info;
    }
    return JuiceTheme.parchmentDark;
  }
}
