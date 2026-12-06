import 'package:flutter/material.dart';

import '../../data/extended_npc_conversation_data.dart';
import '../theme/juice_theme.dart';

extension CompanionFavorStyle on CompanionFavor {
  Color get color => switch (this) {
        CompanionFavor.opposed => JuiceTheme.danger,
        CompanionFavor.mixed => JuiceTheme.parchmentDark,
        CompanionFavor.inFavor => JuiceTheme.success,
      };
}
