import '../models/quiz_question.dart';

const List<QuizQuestion> kQuizQuestions = [
  QuizQuestion(
    topic: 'Earthquake',
    question:
        'If you are indoors when an earthquake begins, what is the safest immediate action?',
    options: [
      'Run outside immediately down the stairs',
      'Stand in the nearest doorway',
      'Drop, Cover under sturdy furniture, and Hold On',
      'Take the elevator to the ground floor',
    ],
    correctIndex: 2,
    explanation:
        'Most earthquake injuries come from falling glass and objects. Dropping under sturdy shelter protects your head and neck.',
  ),
  QuizQuestion(
    topic: 'Flood',
    question:
        'How deep does moving floodwater generally need to be to knock over an adult?',
    options: [
      'About 15 cm (6 inches)',
      'About 90 cm (3 feet)',
      'About 1.5 meters (5 feet)',
      'Only chest-deep water',
    ],
    correctIndex: 0,
    explanation:
        'Just 15 cm (6 inches) of fast-moving water can knock down an adult, and 30 cm (12 inches) can sweep away most cars.',
  ),
  QuizQuestion(
    topic: 'Ready Bag',
    question:
        'How much drinking water per person per day should an emergency kit contain?',
    options: ['0.5 liters', '1 liter', 'At least 3 liters', '10 liters'],
    correctIndex: 2,
    explanation:
        'Standard preparedness guidance recommends at least 3 liters (roughly 1 gallon) of water per person per day for at least 3 days.',
  ),
  QuizQuestion(
    topic: 'Tsunami',
    question:
        'You are at the beach and suddenly notice the ocean pulling far back from shore. What should you do?',
    options: [
      'Walk out to inspect exposed shells',
      'Evacuate immediately inland and to high ground',
      'Wait 30 minutes to see if a wave arrives',
      'Drive along the coastline to get a better view',
    ],
    correctIndex: 1,
    explanation:
        'A rapidly receding ocean is a natural warning sign of an approaching tsunami. Move uphill immediately without waiting for sirens.',
  ),
  QuizQuestion(
    topic: 'Cyclone',
    question:
        'During the calm "eye" of a cyclone, what is the safest thing to do?',
    options: [
      'Go outside to inspect roof damage',
      'Drive to the nearest store',
      'Stay sheltered indoors until official clearance',
      'Open all windows to ventilate the home',
    ],
    correctIndex: 2,
    explanation:
        'The eye is only a temporary lull. Violently destructive winds rapidly return from the opposite direction.',
  ),
  QuizQuestion(
    topic: 'Lightning',
    question:
        'How long should you stay indoors after hearing the last clap of thunder?',
    options: ['5 minutes', '10 minutes', '30 minutes', '1 minute'],
    correctIndex: 2,
    explanation:
        'Lightning can strike miles away from active rain. Following the 30-minute wait rule prevents late-storm strikes.',
  ),
  QuizQuestion(
    topic: 'First Aid',
    question:
        'What is the recommended compression rate for hands-only CPR on an adult?',
    options: [
      '40–60 compressions per minute',
      '60–80 compressions per minute',
      '100–120 compressions per minute',
      '150–180 compressions per minute',
    ],
    correctIndex: 2,
    explanation:
        'Push hard and fast at the center of the chest at 100–120 beats per minute (roughly the tempo of "Stayin\' Alive").',
  ),
  QuizQuestion(
    topic: 'Wildfire',
    question:
        'What type of mask offers the best everyday protection against fine wildfire smoke particles?',
    options: [
      'Thin cloth handkerchief',
      'Wet paper towel',
      'Fitted N95 / P100 respirator',
      'No mask is necessary indoors',
    ],
    correctIndex: 2,
    explanation:
        'N95 or P100 respirators filter out harmful PM2.5 smoke particles far more effectively than cloth or wet bandanas.',
  ),
];
