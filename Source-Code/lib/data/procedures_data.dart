import 'package:material_ui/material_ui.dart';
import '../models/safety_procedure.dart';

const List<SafetyProcedure> kSafetyProcedures = [
  SafetyProcedure(
    id: 'drop_cover_hold',
    title: 'Drop, Cover & Hold On',
    tag: 'Earthquake Drill',
    durationHint: 'Immediate • 30 sec',
    summary:
        'The universal life-saving action during earthquake ground shaking.',
    icon: Icons.accessibility_new_rounded,
    color: Color(0xFFB45309),
    steps: [
      ProcedureStep(
        title: 'DROP',
        detail:
            'Get down on your hands and knees immediately so shaking cannot throw you down.',
      ),
      ProcedureStep(
        title: 'COVER',
        detail:
            'Crawl under a sturdy desk or table. Shield your head and neck with your arms.',
      ),
      ProcedureStep(
        title: 'HOLD ON',
        detail:
            'Grip your shelter tightly and move with it until all shaking completely stops.',
      ),
      ProcedureStep(
        title: 'PAUSE & CHECK',
        detail:
            'Wait a moment after shaking ends, inspect hazards, and evacuate if unsafe.',
      ),
    ],
    keyReminder: 'Stay away from glass windows, tall cabinets, and elevators.',
  ),
  SafetyProcedure(
    id: 'cpr_steps',
    title: 'Hands-Only CPR',
    tag: 'First Aid',
    durationHint: '100–120 BPM',
    summary:
        'Emergency chest compressions for an unresponsive adult not breathing normally.',
    icon: Icons.favorite_rounded,
    color: Color(0xFFC62828),
    steps: [
      ProcedureStep(
        title: 'Check Scene & Response',
        detail:
            'Ensure the area is safe. Tap the person firmly and shout: "Are you okay?"',
      ),
      ProcedureStep(
        title: 'Call Emergency Services',
        detail:
            'Call 112 (or local emergency number) and ask someone nearby to fetch an AED.',
      ),
      ProcedureStep(
        title: 'Push Hard & Fast',
        detail:
            'Place both hands in the center of the chest. Compress 5–6 cm deep at 100–120 pushes per minute.',
      ),
      ProcedureStep(
        title: 'Continue Until Help Arrives',
        detail:
            'Allow the chest to recoil fully between pushes. Switch rescuers if tired.',
      ),
    ],
    keyReminder: 'Never stop compressions for more than 10 seconds at a time.',
  ),
  SafetyProcedure(
    id: 'bleeding_control',
    title: 'Severe Bleeding Control',
    tag: 'First Aid',
    durationHint: 'Immediate',
    summary: 'Quick steps to slow dangerous blood loss while waiting for EMS.',
    icon: Icons.healing_rounded,
    color: Color(0xFFBE123C),
    steps: [
      ProcedureStep(
        title: 'Protect Yourself',
        detail: 'Put on disposable gloves if available and call for help.',
      ),
      ProcedureStep(
        title: 'Apply Firm Direct Pressure',
        detail:
            'Press a clean cloth or sterile gauze directly onto the wound with steady force.',
      ),
      ProcedureStep(
        title: 'Do Not Remove Soaked Cloth',
        detail:
            'If blood soaks through, place fresh layers on top and keep pressing firmly.',
      ),
      ProcedureStep(
        title: 'Prevent Shock',
        detail:
            'Keep the injured person warm, calm, and lying flat until paramedics arrive.',
      ),
    ],
    keyReminder: 'Steady continuous pressure is the most effective first step.',
  ),
  SafetyProcedure(
    id: 'stop_drop_roll',
    title: 'Stop, Drop & Roll',
    tag: 'Fire Safety',
    durationHint: 'Immediate',
    summary: 'If clothing catches fire, extinguish flames safely and fast.',
    icon: Icons.local_fire_department_rounded,
    color: Color(0xFFEA580C),
    steps: [
      ProcedureStep(
        title: 'STOP',
        detail: 'Do not run — running feeds oxygen and makes flames spread.',
      ),
      ProcedureStep(
        title: 'DROP',
        detail: 'Drop flat to the ground and cover your face with your hands.',
      ),
      ProcedureStep(
        title: 'ROLL',
        detail:
            'Roll back and forth continuously to smother the flames completely.',
      ),
      ProcedureStep(
        title: 'Cool the Burn',
        detail:
            'Run cool (not icy) clean water over burns for 10–20 minutes and seek care.',
      ),
    ],
    keyReminder: 'Do not apply butter, toothpaste, or oil to burns.',
  ),
  SafetyProcedure(
    id: 'evacuation_check',
    title: 'Rapid Evacuation Checklist',
    tag: 'Evacuation',
    durationHint: '2–5 minutes',
    summary: 'A calm departure sequence when ordered to leave your home.',
    icon: Icons.directions_run_rounded,
    color: Color(0xFF0F766E),
    steps: [
      ProcedureStep(
        title: 'Grab Your Ready Bag',
        detail: 'Take documents, meds, flashlight, water, phone, and charger.',
      ),
      ProcedureStep(
        title: 'Wear Safe Footwear',
        detail: 'Put on closed-toe sturdy shoes and weather-appropriate layers.',
      ),
      ProcedureStep(
        title: 'Secure Utilities If Safe',
        detail: 'Turn off gas stove, unplug heaters, and lock doors behind you.',
      ),
      ProcedureStep(
        title: 'Check In & Follow Route',
        detail:
            'Text your out-of-town contact your destination and avoid blocked roads.',
      ),
    ],
    keyReminder: 'People matter more than possessions — leave promptly.',
  ),
  SafetyProcedure(
    id: 'choking_relief',
    title: 'Choking Relief (Heimlich)',
    tag: 'First Aid',
    durationHint: 'Immediate',
    summary: 'Help a conscious adult or child with a blocked airway.',
    icon: Icons.air_rounded,
    color: Color(0xFF1D4ED8),
    steps: [
      ProcedureStep(
        title: 'Confirm Airway Blockage',
        detail:
            'Ask "Are you choking?" If they cannot speak or cough, act immediately.',
      ),
      ProcedureStep(
        title: 'Give 5 Back Blows',
        detail:
            'Lean them forward and deliver 5 firm blows between the shoulder blades.',
      ),
      ProcedureStep(
        title: 'Give 5 Abdominal Thrusts',
        detail:
            'Stand behind, place your fist above the navel, and pull inward and upward.',
      ),
      ProcedureStep(
        title: 'Alternate Until Clear',
        detail:
            'Repeat 5 blows and 5 thrusts; call 112 immediately if unresponsive.',
      ),
    ],
    keyReminder: 'For infants under 1 year, use gentle chest thrusts instead.',
  ),
];
