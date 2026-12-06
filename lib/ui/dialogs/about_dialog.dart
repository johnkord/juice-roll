import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../i18n/strings.g.dart';
import '../shared/dialog_components.dart';
import '../theme/juice_theme.dart';
import '../widgets/language_picker.dart';

/// Dialog displaying information about Juice Oracle and the app.
class AboutJuiceDialog extends StatelessWidget {
  const AboutJuiceDialog({super.key});

  static const _creatorName = 'thunder9861';
  static const _developerName = 'John Kordich';

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    return AlertDialog(
      title: Row(
        children: [
          const Icon(
            Icons.local_drink,
            color: JuiceTheme.juiceOrange,
            size: 28,
          ),
          const SizedBox(width: 8),
          Text(
            t.about.title,
            style: TextStyle(
              fontFamily: JuiceTheme.fontFamilySerif,
              color: JuiceTheme.parchment,
            ),
          ),
        ],
      ),
      contentPadding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.7,
          maxWidth: 400,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // What is Juice?
              SectionHeader(
                icon: Icons.help_outline,
                title: t.about.whatIsJuice.title,
                color: JuiceTheme.gold,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: JuiceTheme.ink30,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: JuiceTheme.parchmentDark20,
                  ),
                ),
                child: Text(
                  t.about.whatIsJuice.body,
                  style: TextStyle(
                    fontSize: 13,
                    color: JuiceTheme.parchment90,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // Juice Oracle Creator
              SectionHeader(
                icon: Icons.person,
                title: t.about.creator.title,
                color: JuiceTheme.juiceOrange,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: JuiceTheme.juiceOrange08,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: JuiceTheme.juiceOrange25,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          size: 18,
                          color: JuiceTheme.juiceOrange,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _creatorName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: JuiceTheme.juiceOrange,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.about.creator.body(name: _creatorName),
                      style: TextStyle(
                        fontSize: 12,
                        color: JuiceTheme.parchment90,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.about.creator.license,
                      style: TextStyle(
                        fontSize: 11,
                        color: JuiceTheme.parchmentDark,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        onPressed: () => _launchUrl(
                            'https://thunder9861.itch.io/juice-oracle'),
                        icon: const Icon(Icons.open_in_new, size: 16),
                        label: Text(t.about.creator.getPdfs),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: JuiceTheme.juiceOrange,
                          side: BorderSide(
                            color: JuiceTheme.juiceOrange50,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // App Developer
              SectionHeader(
                icon: Icons.code,
                title: t.about.developer.title,
                color: JuiceTheme.info,
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: JuiceTheme.info08,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: JuiceTheme.info25,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.brush,
                          size: 18,
                          color: JuiceTheme.info,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _developerName,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                            color: JuiceTheme.info,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      t.about.developer.body(name: _developerName),
                      style: TextStyle(
                        fontSize: 12,
                        color: JuiceTheme.parchment90,
                        height: 1.3,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                _launchUrl('https://github.com/johnkord'),
                            icon: const Icon(Icons.person, size: 16),
                            label: Text(t.about.developer.github),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: JuiceTheme.info,
                              side: BorderSide(
                                color: JuiceTheme.info50,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () => _launchUrl(
                                'https://github.com/johnkord/juice-roll'),
                            icon: const Icon(Icons.code, size: 16),
                            label: Text(t.about.developer.source),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: JuiceTheme.info,
                              side: BorderSide(
                                color: JuiceTheme.info50,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              const LanguagePicker(),

              // Footer note
              Center(
                child: Text(
                  t.about.footer,
                  style: TextStyle(
                    fontFamily: JuiceTheme.fontFamilySerif,
                    fontStyle: FontStyle.italic,
                    fontSize: 13,
                    color: JuiceTheme.gold80,
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t.common.close),
        ),
      ],
    );
  }
}
