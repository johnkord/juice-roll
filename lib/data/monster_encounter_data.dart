/// Static table data for Monster Encounter generator.
/// Extracted from monster_encounter.dart to separate data from logic.
///
/// Display text lives in lib/i18n/<locale>/monster.i18n.json.
///
/// Reference: Monster tables from wilderness exploration
library;

import '../i18n/strings.g.dart';

/// Monster table rows (index 0-11)
/// Rows 0-9 are standard, 10 is *, 11 is **
/// Each entry: [Tracks, Easy, Medium, Hard, Boss]
/// + prefix = half CR, - prefix = double CR
///
/// Codes identify monsters in saved sessions and are never shown.
/// Names come from `t.monster.monsters` at the same row and column.
const List<List<String>> monsterTable = [
  // Row 1 (index 0)
  ['+ Wolf', '- Ice Mephit', '- Winter Wolf', 'Yeti', 'Werebear'],
  // Row 2 (index 1)
  ['+ Skeleton', '- Warhorse S', '- Wight', '- Nightmare', 'Wraith'],
  // Row 3 (index 2)
  ['+ Drow', '- G Spider', '- Quaggoth', '- Phase Spider', 'Drider'],
  // Row 4 (index 3)
  ['+ Goblin', '- Worg', '+ Hobgoblin', '+ Bugbear', 'Hob C'],
  // Row 5 (index 4)
  ['Orc', '- Orog', 'Orc EoG', '- Troll', 'Orc WC'],
  // Row 6* (index 5)
  ['Kobold', '+ G Weasel', '+ W Kobold', '+ Stirge', 'Y Dragon'],
  // Row 7 (index 6)
  ['Lizardfolk', 'G Lizard', 'L Shaman', '- G Crocodile', 'L King'],
  // Row 8 (index 7)
  ['+ Zombie', 'Ghoul', '- Mummy', 'Ogre Z', 'V Spawn'],
  // Row 9 (index 8)
  ['Yuan-ti PB', '- Cockatrice', '- Yuan-ti M', 'Basilisk', 'Medusa'],
  // Row 0 (index 9)
  ['Gnoll', '- G Hyena', 'Gnoll PL', '+ Jackalwere', 'Lamia'],
  // Row * (index 10)
  ['+ T Blight', '+ N Blight', '+ V Blight', '- S Mound', 'G Hag'],
  // Row ** (index 11)
  ['+ Bandit', 'Thug', 'Scout', '- Veteran', 'Bandit C'],
];

/// Skew symbol of a monster code: '+' (half CR), '-' (double CR) or ''.
String monsterSkew(int row, int column) {
  final code = monsterTable[row][column];
  if (code.startsWith('+ ')) return '+';
  if (code.startsWith('- ')) return '-';
  return '';
}

/// Display name of the monster at [row] (0-11) and [column] (0-4),
/// with its CR marker.
String monsterName(Translations t, int row, int column) {
  final name = t.monster.monsters[row][column];
  return switch (monsterSkew(row, column)) {
    '+' => t.monster.halfCr(name: name),
    '-' => t.monster.doubleCr(name: name),
    _ => name,
  };
}
