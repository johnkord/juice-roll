import '../core/roll_engine.dart';
import '../data/settlement_data.dart' as data;
import 'details.dart';
import 'random_event.dart';
import 'npc_action.dart';
import 'name_generator.dart';

// Re-export result classes for backward compatibility
export '../data/settlement_data.dart'
    show
        SettlementEstablishment,
        SettlementArtisan,
        SettlementNews,
        SettlementDetailKind;
export '../models/results/settlement_result.dart';

import '../models/results/settlement_result.dart';

/// Settlement generator preset for the Juice Oracle.
/// Uses settlement.md for generating settlement details.
/// 
/// Per Juice rules:
/// - Villages: 1d6@disadvantage for establishment count, d6 for type
/// - Cities: 1d6@advantage for establishment count, d10 for type
/// 
/// **Establishment Naming:** Use Color + Object for naming (e.g., "The Crimson Hourglass")
/// - Each establishment gets a distinct color for map marking
/// - Each has an object as their emblem on the storefront sign
/// - The color/object pairing gives hints about the establishment's theme
/// 
/// **Settlement Properties:** Roll two properties to describe the settlement
/// (e.g., "Major Style" and "Minimal Weight")
/// 
/// **Data Separation:**
/// Table order lives in data/settlement_data.dart, display text in
/// lib/i18n/<locale>/settlement.i18n.json.
class Settlement {
  final RollEngine _rollEngine;
  late final Details _details;
  late final RandomEvent _randomEvent;
  late final NpcAction _npcAction;
  late final NameGenerator _nameGenerator;

  Settlement([RollEngine? rollEngine])
      : _rollEngine = rollEngine ?? RollEngine() {
    _details = Details(_rollEngine);
    _randomEvent = RandomEvent(_rollEngine);
    _npcAction = NpcAction(_rollEngine);
    _nameGenerator = NameGenerator(_rollEngine);
  }

  /// Generate an establishment name using Color + Object pattern.
  /// Per instructions: "Use Color + Object for naming Establishments"
  /// Example: "The Crimson Hourglass", "The Violet Claw"
  EstablishmentNameResult generateEstablishmentName() {
    final colorResult = _details.rollColor();
    final objectResult = _randomEvent.rollObject();
    
    // Extract just the color name (without the full description)
    // e.g., "Crimson Red" -> "Crimson", "Cobalt Blue" -> "Cobalt"
    // Parses English until Details is localized and stores a short color.
    final colorParts = colorResult.result.split(' ');
    final shortColor = colorParts.isNotEmpty ? colorParts[0] : colorResult.result;
    
    return EstablishmentNameResult(
      colorRoll: colorResult.roll,
      color: colorResult.result,
      shortColor: shortColor,
      colorEmoji: colorResult.emoji ?? '',
      objectRoll: objectResult.roll,
      object: objectResult.result,
    );
  }

  /// Generate settlement properties (roll two properties with intensity).
  /// Per instructions: "Roll two properties, such as 'Major Style' and 'Minimal Weight'"
  SettlementPropertiesResult generateProperties() {
    final prop1 = _details.rollProperty();
    final prop2 = _details.rollProperty();
    
    return SettlementPropertiesResult(
      property1: prop1,
      property2: prop2,
    );
  }

  /// Generate a simple NPC (name + personality + need + motive).
  /// Per instructions: "For each establishment, generate a simple NPC as the owner."
  SimpleNpcResult generateSimpleNpc({NeedSkew needSkew = NeedSkew.none}) {
    final nameResult = _nameGenerator.generate();
    final profileResult = _npcAction.generateSimpleProfile(needSkew: needSkew);
    
    return SimpleNpcResult(
      name: nameResult,
      profile: profileResult,
    );
  }

  /// Generate a settlement name.
  SettlementNameResult generateName() {
    final prefixRoll = _rollEngine.rollDie(data.settlementNameRowCount);
    final suffixRoll = _rollEngine.rollDie(data.settlementNameRowCount);

    return SettlementNameResult(
      prefixRoll: prefixRoll,
      suffixRoll: suffixRoll,
    );
  }

  /// Roll for an establishment.
  /// [isVillage] determines die size: d6 for villages, d10 for cities.
  SettlementDetailResult rollEstablishment({bool isVillage = false}) {
    final dieSize = isVillage ? 6 : 10;
    final roll = _rollEngine.rollDie(dieSize);
    final establishment = data.SettlementEstablishment.fromRoll(roll);

    int? artisanRoll;
    data.SettlementArtisan? artisan;
    if (establishment == data.SettlementEstablishment.artisan) {
      artisanRoll = _rollEngine.rollDie(10);
      artisan = data.SettlementArtisan.fromRoll(artisanRoll);
    }

    return SettlementDetailResult(
      kind: data.SettlementDetailKind.establishment,
      roll: roll,
      subRoll: artisanRoll,
      dieSize: dieSize,
      establishment: establishment,
      artisan: artisan,
    );
  }

  /// Roll for an artisan.
  SettlementDetailResult rollArtisan() {
    final roll = _rollEngine.rollDie(10);
    return SettlementDetailResult(
      kind: data.SettlementDetailKind.artisan,
      roll: roll,
      artisan: data.SettlementArtisan.fromRoll(roll),
    );
  }

  /// Roll for settlement news.
  SettlementDetailResult rollNews() {
    final roll = _rollEngine.rollDie(10);
    return SettlementDetailResult(
      kind: data.SettlementDetailKind.news,
      roll: roll,
      news: data.SettlementNews.fromRoll(roll),
    );
  }
  
  /// Generate establishment count for a settlement.
  /// Villages: 1d6@disadvantage (smaller, fewer)
  /// Cities: 1d6@advantage (larger, more)
  EstablishmentCountResult rollEstablishmentCount({required SettlementType type}) {
    final dice = [_rollEngine.rollDie(6), _rollEngine.rollDie(6)];
    final count = switch (type) {
      // Disadvantage: take lower
      SettlementType.village => dice[0] < dice[1] ? dice[0] : dice[1],
      // Advantage: take higher
      SettlementType.city => dice[0] > dice[1] ? dice[0] : dice[1],
    };

    return EstablishmentCountResult(
      count: count,
      dice: dice,
      settlementType: type,
    );
  }
  
  /// Generate multiple establishments for a settlement.
  /// [type] determines die size and count roll skew.
  MultiEstablishmentResult generateEstablishments({required SettlementType type}) {
    final countResult = rollEstablishmentCount(type: type);
    final isVillage = type == SettlementType.village;
    
    final establishments = <SettlementDetailResult>[];
    for (var i = 0; i < countResult.count; i++) {
      establishments.add(rollEstablishment(isVillage: isVillage));
    }
    
    return MultiEstablishmentResult(
      countResult: countResult,
      establishments: establishments,
    );
  }

  /// Generate a full settlement (name + establishment + news).
  FullSettlementResult generateFull() {
    final name = generateName();
    final establishment = rollEstablishment();
    final newsItem = rollNews();

    return FullSettlementResult(
      name: name,
      establishment: establishment,
      news: newsItem,
    );
  }
  
  /// Generate a complete village with name, multiple establishments, and news.
  CompleteSettlementResult generateVillage() {
    final name = generateName();
    final establishments = generateEstablishments(type: SettlementType.village);
    final newsItem = rollNews();
    
    return CompleteSettlementResult(
      settlementType: SettlementType.village,
      name: name,
      establishments: establishments,
      news: newsItem,
    );
  }
  
  /// Generate a complete city with name, multiple establishments, and news.
  CompleteSettlementResult generateCity() {
    final name = generateName();
    final establishments = generateEstablishments(type: SettlementType.city);
    final newsItem = rollNews();
    
    return CompleteSettlementResult(
      settlementType: SettlementType.city,
      name: name,
      establishments: establishments,
      news: newsItem,
    );
  }
}
