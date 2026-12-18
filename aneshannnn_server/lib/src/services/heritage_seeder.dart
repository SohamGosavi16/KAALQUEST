import 'package:serverpod/serverpod.dart';

import '../generated/protocol.dart';
import '../utils/geo_utils.dart';
import 'regional_heritage_data.dart';

/// Idempotent seeder for verified Indian heritage sites.
class HeritageSeeder {
  const HeritageSeeder._();

  static final List<HeritageSite> _initialSites = [
    HeritageSite(
      name: 'Qutb Minar and its Monuments, Delhi',
      slug: 'qutub-minar',
      unescoId: '233',
      unescoCategory: 'Cultural',
      yearInscribed: 1993,
      description:
          'A 72.5-meter UNESCO World Heritage minaret and victory tower in Mehrauli, begun in 1199 CE.',
      city: 'New Delhi',
      state: 'Delhi',
      country: 'India',
      latitude: 28.5245,
      longitude: 77.1855,
      geofenceRadiusMeters: 150.0,
      era: 'Delhi Sultanate',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Red Fort (Lal Qila)',
      slug: 'red-fort-delhi',
      description:
          '17th-century fortified palace complex built by Mughal Emperor Shah Jahan along the Yamuna River.',
      city: 'New Delhi',
      state: 'Delhi',
      country: 'India',
      latitude: 28.6562,
      longitude: 77.2410,
      geofenceRadiusMeters: 250.0,
      era: 'Mughal',
      category: 'fort',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Taj Mahal',
      slug: 'taj-mahal-agra',
      description:
          'Ivory-white marble mausoleum on the right bank of the Yamuna in Agra, commissioned in 1632.',
      city: 'Agra',
      state: 'Uttar Pradesh',
      country: 'India',
      latitude: 27.1751,
      longitude: 78.0421,
      geofenceRadiusMeters: 300.0,
      era: 'Mughal',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: "Humayun's Tomb",
      slug: 'humayuns-tomb',
      description:
          'First garden-tomb on the Indian subcontinent, commissioned in 1569-70 in Nizamuddin East.',
      city: 'New Delhi',
      state: 'Delhi',
      country: 'India',
      latitude: 28.5933,
      longitude: 77.2507,
      geofenceRadiusMeters: 200.0,
      era: 'Mughal',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Hawa Mahal',
      slug: 'hawa-mahal-jaipur',
      description:
          'Five-story red and pink sandstone palace facade with 953 jharokha windows, built in 1799.',
      city: 'Jaipur',
      state: 'Rajasthan',
      country: 'India',
      latitude: 26.9239,
      longitude: 75.8267,
      geofenceRadiusMeters: 120.0,
      era: 'Rajput',
      category: 'palace',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Brihadisvara Temple',
      slug: 'brihadisvara-temple-thanjavur',
      description:
          '11th-century Chola granite temple dedicated to Shiva, built by Raja Raja Chola I.',
      city: 'Thanjavur',
      state: 'Tamil Nadu',
      country: 'India',
      latitude: 10.7828,
      longitude: 79.1318,
      geofenceRadiusMeters: 200.0,
      era: 'Chola',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Ajanta Caves',
      slug: 'ajanta-caves',
      description:
          'UNESCO World Heritage complex of 30 rock-cut Buddhist cave monuments (2nd century BCE to c. 480 CE) along the Waghora River gorge, renowned for mural paintings.',
      city: 'Aurangabad',
      state: 'Maharashtra',
      country: 'India',
      latitude: 20.5531,
      longitude: 75.7002,
      geofenceRadiusMeters: 300.0,
      era: 'Satavahana & Vakataka',
      category: 'cave',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Ellora Caves',
      slug: 'ellora-caves',
      description:
          'UNESCO World Heritage complex of 34 rock-cut Buddhist, Hindu, and Jain caves in the Charanandri hills, featuring the monolithic Kailasa Temple (Cave 16).',
      city: 'Aurangabad',
      state: 'Maharashtra',
      country: 'India',
      latitude: 20.0264,
      longitude: 75.1792,
      geofenceRadiusMeters: 350.0,
      era: 'Rashtrakuta & Kalachuri',
      category: 'cave',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Elephanta Caves',
      slug: 'elephanta-caves',
      description:
          'UNESCO World Heritage rock-cut basalt caves on Gharapuri (Elephanta Island) in Mumbai Harbour, famed for the 6-meter Trimurti Sadashiva sculpture.',
      city: 'Mumbai',
      state: 'Maharashtra',
      country: 'India',
      latitude: 18.9667,
      longitude: 72.9358,
      geofenceRadiusMeters: 250.0,
      era: 'Kalachuri',
      category: 'cave',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Konark Sun Temple',
      slug: 'konark-sun-temple',
      description:
          '13th-century UNESCO World Heritage Kalinga temple commissioned by King Narasimhadeva I, sculpted as a monumental stone chariot of Surya with 24 carved wheels.',
      city: 'Konark',
      state: 'Odisha',
      country: 'India',
      latitude: 19.8875,
      longitude: 86.0947,
      geofenceRadiusMeters: 250.0,
      era: 'Eastern Ganga',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Sanchi Stupa',
      slug: 'sanchi-stupa',
      description:
          'UNESCO World Heritage Buddhist complex centered on the Great Stupa, originally commissioned by Mauryan Emperor Ashoka in the 3rd century BCE.',
      city: 'Sanchi',
      state: 'Madhya Pradesh',
      country: 'India',
      latitude: 23.4794,
      longitude: 77.7397,
      geofenceRadiusMeters: 250.0,
      era: 'Maurya & Sunga',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Khajuraho Temples',
      slug: 'khajuraho-temples',
      description:
          'UNESCO World Heritage group of Nagara-style Hindu and Jain temples built by the Chandela dynasty (950-1050 CE), famed for intricate sandstone sculptures.',
      city: 'Khajuraho',
      state: 'Madhya Pradesh',
      country: 'India',
      latitude: 24.8580,
      longitude: 79.9300,
      geofenceRadiusMeters: 350.0,
      era: 'Chandela',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Fatehpur Sikri',
      slug: 'fatehpur-sikri',
      description:
          'UNESCO World Heritage Mughal imperial capital founded by Emperor Akbar in 1571 CE, featuring the Buland Darwaza, Panch Mahal, and Jama Masjid.',
      city: 'Fatehpur Sikri',
      state: 'Uttar Pradesh',
      country: 'India',
      latitude: 27.0975,
      longitude: 77.6665,
      geofenceRadiusMeters: 350.0,
      era: 'Mughal',
      category: 'fort',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Amer Fort',
      slug: 'amer-fort-jaipur',
      description:
          'UNESCO World Heritage Rajput hilltop fort overlooking Maota Lake near Jaipur, renowned for its red sandstone ramparts and the mirror-inlaid Sheesh Mahal.',
      city: 'Jaipur',
      state: 'Rajasthan',
      country: 'India',
      latitude: 26.9859,
      longitude: 75.8507,
      geofenceRadiusMeters: 300.0,
      era: 'Rajput',
      category: 'fort',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Jantar Mantar Jaipur',
      slug: 'jantar-mantar-jaipur',
      description:
          'UNESCO World Heritage 18th-century astronomical observatory built by Maharaja Sawai Jai Singh II, housing 19 masonry instruments including the Samrat Yantra.',
      city: 'Jaipur',
      state: 'Rajasthan',
      country: 'India',
      latitude: 26.9247,
      longitude: 75.8250,
      geofenceRadiusMeters: 150.0,
      era: 'Rajput',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Mahabodhi Temple',
      slug: 'mahabodhi-temple-bodh-gaya',
      description:
          'UNESCO World Heritage Buddhist temple complex in Bodh Gaya marking the site where Siddhartha Gautama attained enlightenment under the Bodhi Tree.',
      city: 'Bodh Gaya',
      state: 'Bihar',
      country: 'India',
      latitude: 24.6953,
      longitude: 84.9939,
      geofenceRadiusMeters: 250.0,
      era: 'Maurya & Gupta',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Nalanda Mahavihara',
      slug: 'nalanda-mahavihara',
      description:
          'UNESCO World Heritage archaeological remains of an ancient monastic and scholastic university active from the 5th to 13th century CE in Bihar.',
      city: 'Nalanda',
      state: 'Bihar',
      country: 'India',
      latitude: 25.1367,
      longitude: 85.4439,
      geofenceRadiusMeters: 350.0,
      era: 'Gupta & Pala',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Charminar',
      slug: 'charminar-hyderabad',
      description:
          'Iconic 1591 CE monument and mosque built by Muhammad Quli Qutb Shah at the heart of Hyderabad, featuring four grand arches and four minarets.',
      city: 'Hyderabad',
      state: 'Telangana',
      country: 'India',
      latitude: 17.3616,
      longitude: 78.4747,
      geofenceRadiusMeters: 150.0,
      era: 'Qutb Shahi',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Golconda Fort',
      slug: 'golconda-fort-hyderabad',
      description:
          'Historic Kakatiya and Qutb Shahi citadel in Hyderabad, renowned for its acoustic engineering at Fateh Darwaza and historic diamond-trading legacy.',
      city: 'Hyderabad',
      state: 'Telangana',
      country: 'India',
      latitude: 17.3831,
      longitude: 78.4011,
      geofenceRadiusMeters: 350.0,
      era: 'Kakatiya & Qutb Shahi',
      category: 'fort',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Hampi',
      slug: 'hampi-karnataka',
      description:
          'UNESCO World Heritage capital of the 14th-16th century Vijayanagara Empire along the Tungabhadra River, famed for the Virupaksha and Vittala temples.',
      city: 'Hampi',
      state: 'Karnataka',
      country: 'India',
      latitude: 15.3350,
      longitude: 76.4620,
      geofenceRadiusMeters: 400.0,
      era: 'Vijayanagara',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Pattadakal Monuments',
      slug: 'pattadakal-monuments',
      description:
          'UNESCO World Heritage 7th-8th century Chalukya temple complex on the Malaprabha River blending northern Nagara and southern Dravidian architectural styles.',
      city: 'Pattadakal',
      state: 'Karnataka',
      country: 'India',
      latitude: 15.9484,
      longitude: 75.8159,
      geofenceRadiusMeters: 250.0,
      era: 'Chalukya',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Shore Temple, Mahabalipuram',
      slug: 'shore-temple-mahabalipuram',
      description:
          'UNESCO World Heritage 8th-century structural granite temple overlooking the Bay of Bengal, built under Pallava King Narasimhavarman II.',
      city: 'Mahabalipuram',
      state: 'Tamil Nadu',
      country: 'India',
      latitude: 12.6164,
      longitude: 80.1986,
      geofenceRadiusMeters: 200.0,
      era: 'Pallava',
      category: 'temple',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Basilica of Bom Jesus',
      slug: 'basilica-of-bom-jesus-goa',
      description:
          'UNESCO World Heritage Baroque church in Old Goa completed in 1605 CE, enshrining the mortal remains of St. Francis Xavier.',
      city: 'Old Goa',
      state: 'Goa',
      country: 'India',
      latitude: 15.5008,
      longitude: 73.9115,
      geofenceRadiusMeters: 150.0,
      era: 'Portuguese Colonial',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Rani ki Vav',
      slug: 'rani-ki-vav-patan',
      description:
          'UNESCO World Heritage 11th-century Solanki subterranean stepwell in Patan designed as an inverted temple honoring the sanctity of water.',
      city: 'Patan',
      state: 'Gujarat',
      country: 'India',
      latitude: 23.8589,
      longitude: 72.1017,
      geofenceRadiusMeters: 150.0,
      era: 'Chaulukya (Solanki)',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Dholavira',
      slug: 'dholavira-gujarat',
      description:
          'UNESCO World Heritage Harappan city (c. 3000-1500 BCE) on Khadirbet island in Kachchh, famed for its rock-cut water reservoirs and urban planning.',
      city: 'Khadirbet',
      state: 'Gujarat',
      country: 'India',
      latitude: 23.8886,
      longitude: 70.2136,
      geofenceRadiusMeters: 400.0,
      era: 'Indus Valley Civilization',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
    HeritageSite(
      name: 'Chhatrapati Shivaji Maharaj Terminus',
      slug: 'csmt-mumbai',
      description:
          'UNESCO World Heritage railway terminus in Mumbai designed by Frederick William Stevens (1887-1888), fusing Victorian Gothic Revival with Indian motifs.',
      city: 'Mumbai',
      state: 'Maharashtra',
      country: 'India',
      latitude: 18.9398,
      longitude: 72.8354,
      geofenceRadiusMeters: 200.0,
      era: 'Victorian Gothic Revival',
      category: 'monument',
      isActive: true,
      isVerified: true,
    ),
  ];

  static String _normalizeName(String value) => value
      .toLowerCase()
      .replaceAll(RegExp(r'[^a-z0-9]+'), ' ')
      .trim();

  /// Inserts any missing initial and regional heritage sites keyed by unique
  /// `slug`, normalized name, and close-proximity alias check.
  /// Safe to call repeatedly; returns the number of newly inserted sites.
  static Future<int> seedVerifiedSites(Session session) async {
    var insertedCount = 0;
    final now = DateTime.now().toUtc();

    final existingSites = await HeritageSite.db.find(session);
    final existingSlugs = existingSites.map((s) => s.slug).toSet();
    final existingNames =
        existingSites.map((s) => _normalizeName(s.name)).toSet();

    final allTemplates = <HeritageSite>[
      ..._initialSites,
      ...regionalNashikSites.map((s) => s.toHeritageSite()),
    ];

    for (final template in allTemplates) {
      final normName = _normalizeName(template.name);
      final nearDuplicate = existingSites.any((s) {
        final dist = haversineDistanceMeters(
          s.latitude,
          s.longitude,
          template.latitude,
          template.longitude,
        );
        return dist < 50.0 && _normalizeName(s.name) == normName;
      });
      if (existingSlugs.contains(template.slug) ||
          existingNames.contains(normName) ||
          nearDuplicate) {
        continue;
      }

      final inserted = await HeritageSite.db.insertRow(
        session,
        template.copyWith(
          createdAt: now,
          updatedAt: now,
        ),
      );
      existingSites.add(inserted);
      existingSlugs.add(inserted.slug);
      existingNames.add(normName);
      insertedCount++;
    }

    if (insertedCount > 0) {
      session.log(
        'Seeded $insertedCount initial verified heritage site(s).',
        level: LogLevel.info,
      );
    }
    return insertedCount;
  }
}
