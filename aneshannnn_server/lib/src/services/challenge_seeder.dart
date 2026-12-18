import 'dart:convert';

import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import 'regional_heritage_data.dart';

class _ChallengeSeedSpec {
  final String siteSlug;
  final String title;
  final String prompt;
  final ChallengeType type;
  final int difficulty;
  final int xpReward;
  final String hint;
  final String? expectedAnswer;
  final List<String>? options;
  final double? targetLatitude;
  final double? targetLongitude;
  final double? targetRadiusMeters;
  final int orderIndex;

  const _ChallengeSeedSpec({
    required this.siteSlug,
    required this.title,
    required this.prompt,
    required this.type,
    required this.difficulty,
    required this.xpReward,
    required this.hint,
    this.expectedAnswer,
    this.options,
    this.targetLatitude,
    this.targetLongitude,
    this.targetRadiusMeters,
    required this.orderIndex,
  });
}

/// Idempotent seeder for historically accurate challenges linked to seeded sites.
class ChallengeSeeder {
  const ChallengeSeeder._();

  static const List<_ChallengeSeedSpec> _specs = [
    // 1. Qutub Minar
    _ChallengeSeedSpec(
      siteSlug: 'qutub-minar',
      title: 'Founder of Qutub Minar',
      prompt: 'Who began the construction of the Qutub Minar in 1199 CE?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Founder of the Delhi Sultanate.',
      expectedAnswer: 'Qutb ud-Din Aibak',
      options: ['Qutb ud-Din Aibak', 'Akbar', 'Shah Jahan', 'Aurangzeb'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'qutub-minar',
      title: 'The Rust-Resistant Pillar',
      prompt:
          'Standing in the Quwwat-ul-Islam courtyard, which Gupta-era metal monument is famous for resisting corrosion for over 1,600 years?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: the metal it is forged from + Pillar.',
      expectedAnswer: 'Iron Pillar',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'qutub-minar',
      title: 'Mehrauli Tower Check-In',
      prompt:
          'Arrive within 150 meters of Qutub Minar to verify your on-site field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Qutub Minar complex in Mehrauli, New Delhi.',
      targetLatitude: 28.5245,
      targetLongitude: 77.1855,
      targetRadiusMeters: 150.0,
      orderIndex: 3,
    ),

    // 2. Red Fort (Lal Qila)
    _ChallengeSeedSpec(
      siteSlug: 'red-fort-delhi',
      title: 'Patron of Shahjahanabad',
      prompt:
          'Which Mughal emperor commissioned the Red Fort in Delhi as the palace fort of Shahjahanabad?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'He also commissioned the Taj Mahal.',
      expectedAnswer: 'Shah Jahan',
      options: ['Babur', 'Humayun', 'Shah Jahan', 'Bahadur Shah II'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'red-fort-delhi',
      title: 'Stone of the Ramparts',
      prompt:
          'The Red Fort takes its popular name from the massive enclosing walls built out of which stone?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: color + sedimentary rock.',
      expectedAnswer: 'Red sandstone',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'red-fort-delhi',
      title: 'Lahori Gate Approach',
      prompt:
          'Check in within 250 meters of the Red Fort in Old Delhi to complete this location mission.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Approach the main Lahori Gate entrance.',
      targetLatitude: 28.6562,
      targetLongitude: 77.2410,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 3. Taj Mahal
    _ChallengeSeedSpec(
      siteSlug: 'taj-mahal-agra',
      title: 'River Beside the Taj',
      prompt:
          'Along the southern bank of which river does the Taj Mahal stand in Agra?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'A major tributary of the Ganga flowing past Delhi and Agra.',
      expectedAnswer: 'Yamuna',
      options: ['Ganga', 'Yamuna', 'Gomti', 'Chambal'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'taj-mahal-agra',
      title: 'Stone Inlay Artistry',
      prompt:
          'What decorative technique uses finely cut semi-precious stones inlaid into white marble across the Taj Mahal?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Italian term meaning "hard stone" (two words).',
      expectedAnswer: 'Pietra dura',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'taj-mahal-agra',
      title: 'Agra Mausoleum Check-In',
      prompt: 'Check in within 300 meters of the Taj Mahal grounds in Agra.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Enter the Taj Mahal complex in Agra.',
      targetLatitude: 27.1751,
      targetLongitude: 78.0421,
      targetRadiusMeters: 300.0,
      orderIndex: 3,
    ),

    // 4. Humayun's Tomb
    _ChallengeSeedSpec(
      siteSlug: 'humayuns-tomb',
      title: 'Patron of the Garden Tomb',
      prompt: "Who commissioned Humayun's Tomb in Delhi in 1569-70 CE?",
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 60,
      hint: 'Humayun\'s senior consort (also known as Haji Begum).',
      expectedAnswer: 'Bega Begum',
      options: ['Bega Begum', 'Nur Jahan', 'Mumtaz Mahal', 'Jodha Bai'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'humayuns-tomb',
      title: 'Four-Part Paradise Garden',
      prompt:
          "Humayun's Tomb introduced which Persian-style four-quadrant garden layout to the Indian subcontinent?",
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Single word meaning "four gardens".',
      expectedAnswer: 'Charbagh',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'humayuns-tomb',
      title: 'Nizamuddin Garden Check-In',
      prompt:
          "Check in within 200 meters of Humayun's Tomb in Nizamuddin East.",
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the monument grounds near Mathura Road, New Delhi.',
      targetLatitude: 28.5933,
      targetLongitude: 77.2507,
      targetRadiusMeters: 200.0,
      orderIndex: 3,
    ),

    // 5. Hawa Mahal
    _ChallengeSeedSpec(
      siteSlug: 'hawa-mahal-jaipur',
      title: 'Builder of the Palace of Winds',
      prompt: 'Which Rajput ruler built Hawa Mahal in Jaipur in 1799 CE?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Grandson of Sawai Jai Singh II.',
      expectedAnswer: 'Maharaja Sawai Pratap Singh',
      options: [
        'Maharaja Sawai Pratap Singh',
        'Maharaja Man Singh I',
        'Rana Pratap',
        'Sawai Jai Singh II',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'hawa-mahal-jaipur',
      title: 'Crown-Inspired Facade',
      prompt:
          "Hawa Mahal's five-story exterior with 953 latticed windows was designed to resemble the crown of which Hindu deity?",
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'The deity associated with a peacock-feather crown.',
      expectedAnswer: 'Krishna',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'hawa-mahal-jaipur',
      title: 'Pink City Lattice Check-In',
      prompt:
          'Check in within 120 meters of Hawa Mahal in the walled city of Jaipur.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Stand near Badi Choupad / Sireh Deori Bazaar, Jaipur.',
      targetLatitude: 26.9239,
      targetLongitude: 75.8267,
      targetRadiusMeters: 120.0,
      orderIndex: 3,
    ),

    // 6. Brihadisvara Temple
    _ChallengeSeedSpec(
      siteSlug: 'brihadisvara-temple-thanjavur',
      title: 'Chola Patron King',
      prompt:
          'Which Chola emperor built the Brihadisvara Temple in Thanjavur in the early 11th century?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 60,
      hint: 'Father of Rajendra Chola I.',
      expectedAnswer: 'Raja Raja Chola I',
      options: [
        'Raja Raja Chola I',
        'Rajendra Chola I',
        'Kulothunga Chola I',
        'Karikala Chola',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'brihadisvara-temple-thanjavur',
      title: 'Tower Above the Sanctum',
      prompt:
          'In South Indian temple architecture, what is the towering pyramidal structure rising above the main sanctum called?',
      type: ChallengeType.riddle,
      difficulty: 3,
      xpReward: 90,
      hint: 'One word: starts with V.',
      expectedAnswer: 'Vimana',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'brihadisvara-temple-thanjavur',
      title: 'Thanjavur Sanctum Check-In',
      prompt: 'Check in within 200 meters of Brihadisvara Temple in Thanjavur.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Great Living Chola Temple complex in Thanjavur.',
      targetLatitude: 10.7828,
      targetLongitude: 79.1318,
      targetRadiusMeters: 200.0,
      orderIndex: 3,
    ),

    // 7. Ajanta Caves
    _ChallengeSeedSpec(
      siteSlug: 'ajanta-caves',
      title: 'Gorge of the Murals',
      prompt:
          'Which river carves the horseshoe-shaped gorge overlooking the Ajanta Caves?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'A tributary in the Deccan plateau of Maharashtra.',
      expectedAnswer: 'Waghora River',
      options: [
        'Waghora River',
        'Godavari River',
        'Narmada River',
        'Krishna River',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'ajanta-caves',
      title: 'State of Rock-Cut Murals',
      prompt:
          'In which Indian state are the 30 rock-cut Buddhist caves of Ajanta located?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'Same state as Mumbai and Aurangabad.',
      expectedAnswer: 'Maharashtra',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'ajanta-caves',
      title: 'Ajanta Caves Check-In',
      prompt:
          'Arrive within 300 meters of Ajanta Caves to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Ajanta Caves monument in Aurangabad district.',
      targetLatitude: 20.5531,
      targetLongitude: 75.7002,
      targetRadiusMeters: 300.0,
      orderIndex: 3,
    ),

    // 8. Ellora Caves
    _ChallengeSeedSpec(
      siteSlug: 'ellora-caves',
      title: 'Monolithic Marvel at Cave 16',
      prompt:
          'Which monolithic rock-cut temple at Ellora was carved top-down from a single basalt cliff under Krishna I?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Named after Shiva\'s Himalayan abode.',
      expectedAnswer: 'Kailasa Temple',
      options: [
        'Kailasa Temple',
        'Brihadisvara Temple',
        'Shore Temple',
        'Konark Sun Temple',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'ellora-caves',
      title: 'Three Traditions in Stone',
      prompt:
          'Ellora\'s 34 caves unite Buddhist, Jain, and which third major Indian religious tradition?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'The Kailasa Temple belongs to this tradition.',
      expectedAnswer: 'Hinduism',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'ellora-caves',
      title: 'Ellora Caves Check-In',
      prompt:
          'Arrive within 350 meters of Ellora Caves to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Charanandri hills near Aurangabad.',
      targetLatitude: 20.0264,
      targetLongitude: 75.1792,
      targetRadiusMeters: 350.0,
      orderIndex: 3,
    ),

    // 9. Elephanta Caves
    _ChallengeSeedSpec(
      siteSlug: 'elephanta-caves',
      title: 'Island of the Caves',
      prompt:
          'What is the traditional local name of Elephanta Island in Mumbai Harbour?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Means "City of Caves".',
      expectedAnswer: 'Gharapuri',
      options: ['Gharapuri', 'Salsette', 'Dharavi', 'Mandapeshwar'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'elephanta-caves',
      title: 'Three-Faced Basalt Sculpture',
      prompt:
          'Which colossal three-faced sculpture of Shiva is the centerpiece of Cave 1 at Elephanta?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'One word meaning "three forms".',
      expectedAnswer: 'Trimurti',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'elephanta-caves',
      title: 'Elephanta Island Check-In',
      prompt:
          'Arrive within 250 meters of Elephanta Caves to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Take the ferry from Gateway of India to Gharapuri.',
      targetLatitude: 18.9667,
      targetLongitude: 72.9358,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 10. Konark Sun Temple
    _ChallengeSeedSpec(
      siteSlug: 'konark-sun-temple',
      title: 'Patron of the Sun Chariot',
      prompt:
          'Which Eastern Ganga dynasty ruler commissioned the Konark Sun Temple in the 13th century?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Ruled Kalinga around 1250 CE.',
      expectedAnswer: 'Narasimhadeva I',
      options: [
        'Narasimhadeva I',
        'Raja Raja Chola I',
        'Ashoka',
        'Krishnadevaraya',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'konark-sun-temple',
      title: 'Wheels of Surya',
      prompt:
          'How many intricately carved stone wheels adorn the chariot base of the Konark Sun Temple?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Equal to the number of hours in a day.',
      expectedAnswer: '24',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'konark-sun-temple',
      title: 'Konark Temple Check-In',
      prompt:
          'Arrive within 250 meters of Konark Sun Temple to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Konark Sun Temple complex in Puri district, Odisha.',
      targetLatitude: 19.8875,
      targetLongitude: 86.0947,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 11. Sanchi Stupa
    _ChallengeSeedSpec(
      siteSlug: 'sanchi-stupa',
      title: 'Mauryan Patron of Sanchi',
      prompt:
          'Which Mauryan emperor originally commissioned the Great Stupa at Sanchi in the 3rd century BCE?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Famous for his rock edicts across India.',
      expectedAnswer: 'Ashoka',
      options: ['Ashoka', 'Chandragupta II', 'Harshavardhana', 'Kanishka'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'sanchi-stupa',
      title: 'Carved Ceremonial Gateways',
      prompt:
          'What are the four elaborately carved ceremonial gateways surrounding the Great Stupa at Sanchi called?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Plural of "Torana".',
      expectedAnswer: 'Toranas',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'sanchi-stupa',
      title: 'Sanchi Hilltop Check-In',
      prompt:
          'Arrive within 250 meters of Sanchi Stupa to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Buddhist Monuments at Sanchi, Madhya Pradesh.',
      targetLatitude: 23.4794,
      targetLongitude: 77.7397,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 12. Khajuraho Temples
    _ChallengeSeedSpec(
      siteSlug: 'khajuraho-temples',
      title: 'Builders of Khajuraho',
      prompt:
          'Which Rajput dynasty built the Khajuraho Group of Monuments between 950 and 1050 CE?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Ruled Bundelkhand in central India.',
      expectedAnswer: 'Chandela',
      options: ['Chandela', 'Chola', 'Pallava', 'Chalukya'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'khajuraho-temples',
      title: 'Tallest Western Group Shrine',
      prompt:
          'Which is the largest and tallest Hindu temple in the Western Group at Khajuraho?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: Kandariya + Mahadeva.',
      expectedAnswer: 'Kandariya Mahadeva',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'khajuraho-temples',
      title: 'Khajuraho Complex Check-In',
      prompt:
          'Arrive within 350 meters of Khajuraho Temples to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Western Group of Temples in Khajuraho.',
      targetLatitude: 24.8580,
      targetLongitude: 79.9300,
      targetRadiusMeters: 350.0,
      orderIndex: 3,
    ),

    // 13. Fatehpur Sikri
    _ChallengeSeedSpec(
      siteSlug: 'fatehpur-sikri',
      title: 'Founder of Fatehpur Sikri',
      prompt:
          'Which Mughal emperor founded Fatehpur Sikri as his imperial capital in 1571 CE?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Father of Jahangir and grandfather of Shah Jahan.',
      expectedAnswer: 'Akbar',
      options: ['Akbar', 'Babur', 'Jahangir', 'Aurangzeb'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'fatehpur-sikri',
      title: 'Gate of Magnificence',
      prompt:
          'What is the name of the monumental 54-meter-high victory gateway at Fatehpur Sikri?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: Buland + Darwaza.',
      expectedAnswer: 'Buland Darwaza',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'fatehpur-sikri',
      title: 'Fatehpur Sikri Check-In',
      prompt:
          'Arrive within 350 meters of Fatehpur Sikri to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Mughal complex near Agra, Uttar Pradesh.',
      targetLatitude: 27.0975,
      targetLongitude: 77.6665,
      targetRadiusMeters: 350.0,
      orderIndex: 3,
    ),

    // 14. Amer Fort
    _ChallengeSeedSpec(
      siteSlug: 'amer-fort-jaipur',
      title: 'Lake Beneath Amer Fort',
      prompt:
          'Which lake lies directly below the ramparts of Amer Fort near Jaipur?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Its reflections frame the Kesar Kyari garden.',
      expectedAnswer: 'Maota Lake',
      options: ['Maota Lake', 'Pichola Lake', 'Dal Lake', 'Chilika Lake'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'amer-fort-jaipur',
      title: 'Hall of Mirrors',
      prompt:
          'What is the famous mirror-inlaid palace hall inside Amer Fort called?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'Two words meaning "Glass Palace".',
      expectedAnswer: 'Sheesh Mahal',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'amer-fort-jaipur',
      title: 'Amer Fort Check-In',
      prompt:
          'Arrive within 300 meters of Amer Fort to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the hilltop Amer Fort in Jaipur, Rajasthan.',
      targetLatitude: 26.9859,
      targetLongitude: 75.8507,
      targetRadiusMeters: 300.0,
      orderIndex: 3,
    ),

    // 15. Jantar Mantar Jaipur
    _ChallengeSeedSpec(
      siteSlug: 'jantar-mantar-jaipur',
      title: 'Astronomer Maharaja',
      prompt:
          'Which Rajput ruler built the Jantar Mantar astronomical observatory in Jaipur in the early 18th century?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Also the founder of the city of Jaipur.',
      expectedAnswer: 'Sawai Jai Singh II',
      options: [
        'Sawai Jai Singh II',
        'Rana Pratap',
        'Man Singh I',
        'Prithviraj Chauhan',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'jantar-mantar-jaipur',
      title: 'World\'s Largest Stone Sundial',
      prompt:
          'Which 27-meter-high instrument at Jantar Mantar Jaipur is the world\'s largest stone sundial?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: Samrat + Yantra.',
      expectedAnswer: 'Samrat Yantra',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'jantar-mantar-jaipur',
      title: 'Jantar Mantar Check-In',
      prompt:
          'Arrive within 150 meters of Jantar Mantar Jaipur to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the observatory next to City Palace in Jaipur.',
      targetLatitude: 26.9247,
      targetLongitude: 75.8250,
      targetRadiusMeters: 150.0,
      orderIndex: 3,
    ),

    // 16. Mahabodhi Temple
    _ChallengeSeedSpec(
      siteSlug: 'mahabodhi-temple-bodh-gaya',
      title: 'Tree of Awakening',
      prompt:
          'Under which sacred tree at the Mahabodhi Temple complex did Siddhartha Gautama attain enlightenment?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'A sacred fig tree (Ficus religiosa).',
      expectedAnswer: 'Bodhi Tree',
      options: ['Bodhi Tree', 'Ashoka Tree', 'Banyan Tree', 'Neem Tree'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'mahabodhi-temple-bodh-gaya',
      title: 'Sacred Town in Bihar',
      prompt: 'In which town in Bihar is the Mahabodhi Temple complex located?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'Two words: Bodh + Gaya.',
      expectedAnswer: 'Bodh Gaya',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'mahabodhi-temple-bodh-gaya',
      title: 'Mahabodhi Complex Check-In',
      prompt:
          'Arrive within 250 meters of Mahabodhi Temple to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Mahabodhi Temple Complex in Bodh Gaya, Bihar.',
      targetLatitude: 24.6953,
      targetLongitude: 84.9939,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 17. Nalanda Mahavihara
    _ChallengeSeedSpec(
      siteSlug: 'nalanda-mahavihara',
      title: 'Chronicler of Nalanda',
      prompt:
          'Which Chinese Buddhist pilgrim studied at Nalanda Mahavihara in the 7th century CE and left detailed accounts?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Known for his 17-year Journey to the West.',
      expectedAnswer: 'Xuanzang',
      options: ['Xuanzang', 'Marco Polo', 'Ibn Battuta', 'Megasthenes'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'nalanda-mahavihara',
      title: 'Century of Rise',
      prompt:
          'In which century CE did Nalanda Mahavihara flourish as a premier residential university under the Guptas?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: "5th century".',
      expectedAnswer: '5th century',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'nalanda-mahavihara',
      title: 'Nalanda Ruins Check-In',
      prompt:
          'Arrive within 350 meters of Nalanda Mahavihara to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the excavated Nalanda Mahavihara site in Bihar.',
      targetLatitude: 25.1367,
      targetLongitude: 85.4439,
      targetRadiusMeters: 350.0,
      orderIndex: 3,
    ),

    // 18. Charminar
    _ChallengeSeedSpec(
      siteSlug: 'charminar-hyderabad',
      title: 'Builder of Charminar',
      prompt:
          'Which Qutb Shahi ruler built the Charminar in 1591 CE at the center of Hyderabad?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Fifth sultan of the Qutb Shahi dynasty.',
      expectedAnswer: 'Muhammad Quli Qutb Shah',
      options: [
        'Muhammad Quli Qutb Shah',
        'Akbar',
        'Tipu Sultan',
        'Krishnadevaraya',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'charminar-hyderabad',
      title: 'Count the Minarets',
      prompt:
          'How many minarets give the Charminar its name ("Four Minarets")?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'Enter the single digit.',
      expectedAnswer: '4',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'charminar-hyderabad',
      title: 'Charminar Check-In',
      prompt:
          'Arrive within 150 meters of Charminar in Hyderabad to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Old City center of Hyderabad, Telangana.',
      targetLatitude: 17.3616,
      targetLongitude: 78.4747,
      targetRadiusMeters: 150.0,
      orderIndex: 3,
    ),

    // 19. Golconda Fort
    _ChallengeSeedSpec(
      siteSlug: 'golconda-fort-hyderabad',
      title: 'Acoustic Citadel',
      prompt:
          'Golconda Fort\'s acoustic engineering lets a hand clap at Fateh Darwaza be heard clearly at which highest pavilion?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Means "Upper Fort" in Persian.',
      expectedAnswer: 'Bala Hisar',
      options: ['Bala Hisar', 'Diwan-i-Khas', 'Panch Mahal', 'Hawa Mahal'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'golconda-fort-hyderabad',
      title: 'Gemstone of Golconda',
      prompt:
          'Which precious gemstone trade made Golconda Fort world-famous during the Qutb Shahi era?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'The Koh-i-Noor is a famous example.',
      expectedAnswer: 'Diamond',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'golconda-fort-hyderabad',
      title: 'Golconda Fort Check-In',
      prompt:
          'Arrive within 350 meters of Golconda Fort to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit Golconda Fort in western Hyderabad.',
      targetLatitude: 17.3831,
      targetLongitude: 78.4011,
      targetRadiusMeters: 350.0,
      orderIndex: 3,
    ),

    // 20. Hampi
    _ChallengeSeedSpec(
      siteSlug: 'hampi-karnataka',
      title: 'Imperial Capital on the Tungabhadra',
      prompt:
          'Hampi served as the grand capital of which 14th-16th century South Indian empire?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Means "City of Victory".',
      expectedAnswer: 'Vijayanagara Empire',
      options: [
        'Vijayanagara Empire',
        'Chola Empire',
        'Maurya Empire',
        'Mughal Empire',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'hampi-karnataka',
      title: 'River of Hampi',
      prompt: 'Which river flows beside the boulder-strewn ruins of Hampi?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Formed by the confluence of Tunga and Bhadra.',
      expectedAnswer: 'Tungabhadra',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'hampi-karnataka',
      title: 'Hampi Ruins Check-In',
      prompt:
          'Arrive within 400 meters of Hampi to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Group of Monuments at Hampi, Karnataka.',
      targetLatitude: 15.3350,
      targetLongitude: 76.4620,
      targetRadiusMeters: 400.0,
      orderIndex: 3,
    ),

    // 21. Pattadakal Monuments
    _ChallengeSeedSpec(
      siteSlug: 'pattadakal-monuments',
      title: 'Dynasty of Pattadakal',
      prompt:
          'Which dynasty built the 7th-8th century Group of Monuments at Pattadakal?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Also built Badami and Aihole.',
      expectedAnswer: 'Chalukya',
      options: ['Chalukya', 'Pallava', 'Chandela', 'Mughal'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'pattadakal-monuments',
      title: 'Queen Lokamahadevi\'s Temple',
      prompt:
          'Which grand temple at Pattadakal was commissioned by Queen Lokamahadevi to commemorate victory over the Pallavas?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Shares its name with the famous temple at Hampi.',
      expectedAnswer: 'Virupaksha Temple',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'pattadakal-monuments',
      title: 'Pattadakal Check-In',
      prompt:
          'Arrive within 250 meters of Pattadakal Monuments to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit Pattadakal on the Malaprabha River in Karnataka.',
      targetLatitude: 15.9484,
      targetLongitude: 75.8159,
      targetRadiusMeters: 250.0,
      orderIndex: 3,
    ),

    // 22. Shore Temple, Mahabalipuram
    _ChallengeSeedSpec(
      siteSlug: 'shore-temple-mahabalipuram',
      title: 'Builder of the Shore Temple',
      prompt:
          'Which Pallava ruler built the structural granite Shore Temple at Mahabalipuram in the 8th century CE?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Also known as Rajasimha.',
      expectedAnswer: 'Narasimhavarman II',
      options: [
        'Narasimhavarman II',
        'Raja Raja Chola I',
        'Pulakeshin II',
        'Ashoka',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'shore-temple-mahabalipuram',
      title: 'Waters Beside the Shrine',
      prompt:
          'Which body of water washes directly against the eastern shore of the Shore Temple at Mahabalipuram?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'Eastern arm of the Indian Ocean.',
      expectedAnswer: 'Bay of Bengal',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'shore-temple-mahabalipuram',
      title: 'Mahabalipuram Shore Check-In',
      prompt:
          'Arrive within 200 meters of the Shore Temple to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the Shore Temple in Mahabalipuram, Tamil Nadu.',
      targetLatitude: 12.6164,
      targetLongitude: 80.1986,
      targetRadiusMeters: 200.0,
      orderIndex: 3,
    ),

    // 23. Basilica of Bom Jesus
    _ChallengeSeedSpec(
      siteSlug: 'basilica-of-bom-jesus-goa',
      title: 'Architecture of Bom Jesus',
      prompt:
          'Completed in 1605 CE, the Basilica of Bom Jesus in Old Goa is an iconic example of which European architectural style?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Ornate 16th-17th century European style.',
      expectedAnswer: 'Baroque',
      options: ['Baroque', 'Gothic', 'Nagara', 'Dravidian'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'basilica-of-bom-jesus-goa',
      title: 'Shrine of Old Goa',
      prompt:
          'Whose mortal remains are enshrined inside the Basilica of Bom Jesus in Old Goa?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Co-founder of the Society of Jesus (Jesuits).',
      expectedAnswer: 'St. Francis Xavier',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'basilica-of-bom-jesus-goa',
      title: 'Old Goa Basilica Check-In',
      prompt:
          'Arrive within 150 meters of Basilica of Bom Jesus to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit Old Goa in North Goa.',
      targetLatitude: 15.5008,
      targetLongitude: 73.9115,
      targetRadiusMeters: 150.0,
      orderIndex: 3,
    ),

    // 24. Rani ki Vav
    _ChallengeSeedSpec(
      siteSlug: 'rani-ki-vav-patan',
      title: 'Town of the Queen\'s Stepwell',
      prompt:
          'Designed as an inverted temple honoring water, in which Gujarat town is Rani ki Vav located?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Historic capital of the Chaulukya (Solanki) dynasty.',
      expectedAnswer: 'Patan',
      options: ['Patan', 'Dholavira', 'Ahmedabad', 'Vadodara'],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'rani-ki-vav-patan',
      title: 'Inverted Temple Form',
      prompt:
          'What type of subterranean water-storage architecture is Rani ki Vav?',
      type: ChallengeType.riddle,
      difficulty: 1,
      xpReward: 75,
      hint: 'A well reached by descending flights of steps.',
      expectedAnswer: 'Stepwell',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'rani-ki-vav-patan',
      title: 'Rani ki Vav Check-In',
      prompt:
          'Arrive within 150 meters of Rani ki Vav in Patan to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit Rani ki Vav in Patan, Gujarat.',
      targetLatitude: 23.8589,
      targetLongitude: 72.1017,
      targetRadiusMeters: 150.0,
      orderIndex: 3,
    ),

    // 25. Dholavira
    _ChallengeSeedSpec(
      siteSlug: 'dholavira-gujarat',
      title: 'Bronze Age Metropolis',
      prompt:
          'Dholavira is a major excavated archaeological city belonging to which Bronze Age civilization?',
      type: ChallengeType.quiz,
      difficulty: 1,
      xpReward: 50,
      hint: 'Also known as the Harappan Civilization.',
      expectedAnswer: 'Indus Valley Civilization',
      options: [
        'Indus Valley Civilization',
        'Maurya Empire',
        'Vijayanagara Empire',
        'Chola Empire',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'dholavira-gujarat',
      title: 'District in the Rann',
      prompt:
          'In which district of Gujarat is the Harappan city of Dholavira situated?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'India\'s largest district by area, in western Gujarat.',
      expectedAnswer: 'Kachchh',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'dholavira-gujarat',
      title: 'Dholavira Check-In',
      prompt:
          'Arrive within 400 meters of Dholavira to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit Khadirbet island in Kachchh, Gujarat.',
      targetLatitude: 23.8886,
      targetLongitude: 70.2136,
      targetRadiusMeters: 400.0,
      orderIndex: 3,
    ),

    // 26. Chhatrapati Shivaji Maharaj Terminus
    _ChallengeSeedSpec(
      siteSlug: 'csmt-mumbai',
      title: 'Architect of CSMT',
      prompt:
          'Who was the British architect who designed Chhatrapati Shivaji Maharaj Terminus in Mumbai?',
      type: ChallengeType.quiz,
      difficulty: 2,
      xpReward: 50,
      hint: 'Completed the terminus in 1887-1888.',
      expectedAnswer: 'Frederick William Stevens',
      options: [
        'Frederick William Stevens',
        'Edwin Lutyens',
        'Herbert Baker',
        'George Wittet',
      ],
      orderIndex: 1,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'csmt-mumbai',
      title: 'Architectural Fusion',
      prompt:
          'Chhatrapati Shivaji Maharaj Terminus is famous for fusing Indian motifs with which 19th-century European architectural style?',
      type: ChallengeType.riddle,
      difficulty: 2,
      xpReward: 75,
      hint: 'Two words: Victorian + Gothic.',
      expectedAnswer: 'Victorian Gothic',
      orderIndex: 2,
    ),
    _ChallengeSeedSpec(
      siteSlug: 'csmt-mumbai',
      title: 'CSMT Mumbai Check-In',
      prompt:
          'Arrive within 200 meters of Chhatrapati Shivaji Maharaj Terminus to verify your field discovery.',
      type: ChallengeType.gps,
      difficulty: 1,
      xpReward: 100,
      hint: 'Visit the historic railway terminus in Fort, Mumbai.',
      targetLatitude: 18.9398,
      targetLongitude: 72.8354,
      targetRadiusMeters: 200.0,
      orderIndex: 3,
    ),
  ];

  /// Inserts missing challenges linked to active seeded sites by `(heritageSiteId, title)`.
  /// Safe to run repeatedly; returns the number of newly inserted challenges.
  static Future<int> seedChallenges(Session session) async {
    final sites = await HeritageSite.db.find(
      session,
      where: (t) => t.isActive.equals(true),
    );
    final siteIdBySlug = <String, int>{
      for (final s in sites)
        if (s.id != null) s.slug: s.id!,
    };

    var insertedCount = 0;
    final now = DateTime.now().toUtc();

    final allSpecs = <_ChallengeSeedSpec>[
      ..._specs,
      for (final site in regionalNashikSites) ...[
        _ChallengeSeedSpec(
          siteSlug: site.slug,
          title: site.quiz.title,
          prompt: site.quiz.prompt,
          type: ChallengeType.quiz,
          difficulty: 1,
          xpReward: 50,
          hint: site.quiz.hint,
          expectedAnswer: site.quiz.expectedAnswer,
          options: site.quiz.options,
          orderIndex: 1,
        ),
        _ChallengeSeedSpec(
          siteSlug: site.slug,
          title: site.riddle.title,
          prompt: site.riddle.prompt,
          type: ChallengeType.riddle,
          difficulty: 2,
          xpReward: 75,
          hint: site.riddle.hint,
          expectedAnswer: site.riddle.expectedAnswer,
          orderIndex: 2,
        ),
        _ChallengeSeedSpec(
          siteSlug: site.slug,
          title: '${site.name} Check-In',
          prompt:
              'Arrive within ${site.geofenceRadiusMeters.round()} meters of ${site.name} (${site.district} district) to verify your field discovery.',
          type: ChallengeType.gps,
          difficulty: 1,
          xpReward: 100,
          hint:
              'Visit ${site.name} in ${site.taluka} taluka, ${site.district}.',
          targetLatitude: site.latitude,
          targetLongitude: site.longitude,
          targetRadiusMeters: site.geofenceRadiusMeters,
          orderIndex: 3,
        ),
      ],
    ];

    for (final spec in allSpecs) {
      final siteId = siteIdBySlug[spec.siteSlug];
      if (siteId == null) continue;

      final existing = await Challenge.db.findFirstRow(
        session,
        where: (t) =>
            t.heritageSiteId.equals(siteId) & t.title.equals(spec.title),
      );
      if (existing != null) continue;

      await Challenge.db.insertRow(
        session,
        Challenge(
          heritageSiteId: siteId,
          title: spec.title,
          prompt: spec.prompt,
          type: spec.type,
          difficulty: spec.difficulty,
          xpReward: spec.xpReward,
          hint: spec.hint,
          expectedAnswer: spec.expectedAnswer,
          optionsJson: spec.options == null ? null : jsonEncode(spec.options),
          targetLatitude: spec.targetLatitude,
          targetLongitude: spec.targetLongitude,
          targetRadiusMeters: spec.targetRadiusMeters,
          isActive: true,
          orderIndex: spec.orderIndex,
          createdAt: now,
          updatedAt: now,
        ),
      );
      insertedCount++;
    }

    if (insertedCount > 0) {
      session.log(
        'Seeded $insertedCount initial heritage challenges.',
        level: LogLevel.info,
      );
    }
    return insertedCount;
  }
}
