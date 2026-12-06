// Oracle Results - Re-exports for oracle/fate mechanics result classes
//
// This file provides a unified import point for oracle-related result classes.
// The actual implementations remain in the preset files for backward compatibility.
//
// Categories covered:
// - Fate Check (yes/no with modifiers)
// - Expectation Check (testing assumptions)
// - Random Event generation
// - Next Scene determination
// - Discover Meaning (2-word prompts)
// - Interrupt/Plot Point generation

// Re-export oracle result types from their original locations
// This provides a single import point while maintaining backward compatibility
export '../../presets/fate_check.dart' 
    show FateCheckResult, FateCheckOutcome, FateCheckOutcomeDisplay, 
         SpecialTrigger, SpecialTriggerDisplay;

export '../../presets/expectation_check.dart' 
    show ExpectationCheckResult, ExpectationOutcome, ExpectationOutcomeDisplay;

export '../../presets/random_event.dart' 
    show RandomEventResult, RandomEventFocusResult, IdeaResult, 
         SingleTableResult, IdeaCategory, EventFocus, RandomTable, TableWord;

export '../../presets/next_scene.dart' 
    show NextSceneResult, NextSceneWithFollowUpResult, FocusResult,
         SceneType, SceneFocus;

export '../../presets/discover_meaning.dart' 
    show DiscoverMeaningResult;

export '../../presets/interrupt_plot_point.dart' 
    show InterruptPlotPointResult;
