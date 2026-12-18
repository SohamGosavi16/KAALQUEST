import '../generated/protocol.dart';

class RegionalFactSeed {
  final String title;
  final String content;
  final String eraLabel;
  final String sourceTitle;
  final String sourceUrl;

  const RegionalFactSeed({
    required this.title,
    required this.content,
    required this.eraLabel,
    required this.sourceTitle,
    required this.sourceUrl,
  });
}

class RegionalQuizSeed {
  final String title;
  final String prompt;
  final List<String> options;
  final String expectedAnswer;
  final String hint;

  const RegionalQuizSeed({
    required this.title,
    required this.prompt,
    required this.options,
    required this.expectedAnswer,
    required this.hint,
  });
}

class RegionalRiddleSeed {
  final String title;
  final String prompt;
  final String expectedAnswer;
  final String hint;

  const RegionalRiddleSeed({
    required this.title,
    required this.prompt,
    required this.expectedAnswer,
    required this.hint,
  });
}

class RegionalSiteSeed {
  final String name;
  final String slug;
  final String city;
  final String taluka;
  final String district;
  final double latitude;
  final double longitude;
  final double geofenceRadiusMeters;
  final String era;
  final String category;
  final String protectionCategory;
  final String sourceReference;
  final String architecturalStyle;
  final String historicalSignificance;
  final String description;
  final RegionalQuizSeed quiz;
  final RegionalRiddleSeed riddle;

  const RegionalSiteSeed({
    required this.name,
    required this.slug,
    required this.city,
    required this.taluka,
    required this.district,
    required this.latitude,
    required this.longitude,
    this.geofenceRadiusMeters = 200.0,
    required this.era,
    required this.category,
    required this.protectionCategory,
    required this.sourceReference,
    required this.architecturalStyle,
    required this.historicalSignificance,
    required this.description,
    required this.quiz,
    required this.riddle,
  });

  HeritageSite toHeritageSite() => HeritageSite(
    name: name,
    slug: slug,
    description: description,
    city: city,
    district: district,
    taluka: taluka,
    state: 'Maharashtra',
    country: 'India',
    latitude: latitude,
    longitude: longitude,
    geofenceRadiusMeters: geofenceRadiusMeters,
    era: era,
    category: category,
    protectionCategory: protectionCategory,
    isUnesco: false,
    sourceReference: sourceReference,
    architecturalStyle: architecturalStyle,
    historicalSignificance: historicalSignificance,
    isActive: true,
    isVerified: true,
  );

  List<RegionalFactSeed> buildFacts() => [
    RegionalFactSeed(
      title: 'Historical Overview & Period',
      content:
          '$description Era: $era ($taluka taluka, $district district, Maharashtra).',
      eraLabel: era,
      sourceTitle: sourceReference,
      sourceUrl: 'https://asi.nic.in/',
    ),
    RegionalFactSeed(
      title: 'Architectural Details',
      content:
          '$name exemplifies $architecturalStyle architecture in $district district.',
      eraLabel: era,
      sourceTitle: sourceReference,
      sourceUrl: 'https://maharashtratourism.gov.in/',
    ),
    RegionalFactSeed(
      title: 'Cultural & Protection Status',
      content: 'Classification: $protectionCategory. $historicalSignificance',
      eraLabel: era,
      sourceTitle: sourceReference,
      sourceUrl: 'https://asi.nic.in/',
    ),
  ];
}

const _asi = 'Archaeological Survey of India (ASI), Aurangabad Circle';
const _stateArch =
    'Directorate of Archaeology and Museums, Government of Maharashtra';
const _mtourism = 'Maharashtra Tourism / District Gazetteer';
const _local = 'V.S. Rajwade Sanshodhan Mandal & District Historical Records';

const List<RegionalSiteSeed> regionalNashikSites = [
  // ==================== NASHIK DISTRICT (1-25) ====================
  RegionalSiteSeed(
    name: 'Pandavleni Caves (Trirashmi)',
    slug: 'pandavleni-caves-nashik',
    city: 'Nashik',
    taluka: 'Nashik',
    district: 'Nashik',
    latitude: 19.9411,
    longitude: 73.7486,
    geofenceRadiusMeters: 250.0,
    era: 'Satavahana (1st century BCE - 3rd century CE)',
    category: 'cave',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hinayana Rock-Cut Buddhist Viharas & Chaityagriha',
    historicalSignificance:
        '24 rock-cut caves with Satavahana and Western Kshatrapa Brahmi inscriptions.',
    description:
        'Group of 24 rock-cut Buddhist caves carved into Trirashmi hill south of Nashik between the 1st century BCE and 3rd century CE.',
    quiz: RegionalQuizSeed(
      title: 'Hill of the Trirashmi Caves',
      prompt:
          'Which dynasty\'s inscriptions prominently record royal donations at the Pandavleni (Trirashmi) Caves?',
      options: ['Satavahana', 'Chola', 'Mughal', 'Pallava'],
      expectedAnswer: 'Satavahana',
      hint: 'They ruled the Deccan from Pratishthana (Paithan).',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Caves of Trirashmi',
      prompt:
          'How many rock-cut caves make up the Pandavleni (Trirashmi) complex near Nashik?',
      expectedAnswer: '24',
      hint: 'Enter the number between 20 and 30.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Trimbakeshwar Temple Complex',
    slug: 'trimbakeshwar-temple-nashik',
    city: 'Trimbak',
    taluka: 'Trimbakeshwar',
    district: 'Nashik',
    latitude: 19.9322,
    longitude: 73.5308,
    geofenceRadiusMeters: 200.0,
    era: '18th century CE (Peshwa Reconstruction)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Maratha-Nagara Black Basalt Temple',
    historicalSignificance:
        'One of the twelve sacred Jyotirlingas of Shiva near the origin of the Godavari River.',
    description:
        'Historic black-stone Jyotirlinga temple rebuilt by Peshwa Balaji Baji Rao in the mid-18th century near Brahmagiri hill.',
    quiz: RegionalQuizSeed(
      title: 'River Born at Brahmagiri',
      prompt:
          'Which major peninsular river originates at Brahmagiri hill near Trimbakeshwar?',
      options: ['Godavari', 'Krishna', 'Narmada', 'Tapi'],
      expectedAnswer: 'Godavari',
      hint: 'Often called Dakshin Ganga.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Twelve Sacred Shrines',
      prompt:
          'Trimbakeshwar is revered as one of the twelve sacred Shiva shrines known by what Sanskrit term?',
      expectedAnswer: 'Jyotirlinga',
      hint: 'Means "pillar of light".',
    ),
  ),
  RegionalSiteSeed(
    name: 'Anjaneri Old Temple',
    slug: 'anjaneri-old-temple-nashik',
    city: 'Anjaneri',
    taluka: 'Trimbakeshwar',
    district: 'Nashik',
    latitude: 19.9200,
    longitude: 73.5700,
    geofenceRadiusMeters: 250.0,
    era: '11th-12th century CE (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti & Yadava Stone Temples',
    historicalSignificance:
        'Cluster of medieval Hindu and Jain shrines associated with Yadava-era inscriptions.',
    description:
        'Ancient stone temple remains at Anjaneri village and plateau between Nashik and Trimbakeshwar.',
    quiz: RegionalQuizSeed(
      title: 'Plateau of Anjaneri',
      prompt:
          'Anjaneri is traditionally revered in regional lore as the birthplace of which deity?',
      options: ['Hanuman', 'Ganesha', 'Kartikeya', 'Indra'],
      expectedAnswer: 'Hanuman',
      hint: 'Son of Anjana.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Anjaneri',
      prompt: 'In which taluka of Nashik district is Anjaneri located?',
      expectedAnswer: 'Trimbakeshwar',
      hint: 'Shares its name with the Jyotirlinga town nearby.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Ankai Caves',
    slug: 'ankai-caves-yeola',
    city: 'Ankai',
    taluka: 'Yeola',
    district: 'Nashik',
    latitude: 20.1917,
    longitude: 74.4550,
    geofenceRadiusMeters: 200.0,
    era: '11th-12th century CE',
    category: 'cave',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Rock-Cut Jain & Brahmanical Caves',
    historicalSignificance:
        'Ornate rock-cut Jain caves featuring carved Tirthankara reliefs and lotus ceilings.',
    description:
        'Group of rock-cut Jain and Hindu caves carved into the southern cliff face below Ankai-Tankai forts in Yeola taluka.',
    quiz: RegionalQuizSeed(
      title: 'Tradition of Ankai Caves',
      prompt:
          'The intricately carved caves at Ankai in Yeola taluka are primarily associated with which tradition?',
      options: ['Jain', 'Greek', 'Zoroastrian', 'Sikh'],
      expectedAnswer: 'Jain',
      hint: 'Features carved Tirthankara reliefs.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Ankai',
      prompt: 'In which taluka of Nashik district are the Ankai Caves located?',
      expectedAnswer: 'Yeola',
      hint: 'Also famous for Paithani silk weaving.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Ambegaon Hindu Temple',
    slug: 'ambegaon-hindu-temple-dindori',
    city: 'Ambegaon',
    taluka: 'Dindori',
    district: 'Nashik',
    latitude: 20.0880,
    longitude: 73.7840,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (Yadava Period)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Regional Stone Temple Architecture',
    historicalSignificance:
        'Protected medieval stone temple preserving regional sculptural traditions of Nashik.',
    description:
        'ASI centrally protected medieval Hindu stone temple located at Ambegaon in Nashik district.',
    quiz: RegionalQuizSeed(
      title: 'Protection of Ambegaon Temple',
      prompt:
          'Which agency centrally protects the ancient Hindu temple at Ambegaon in Nashik district?',
      options: [
        'Archaeological Survey of India',
        'UNESCO',
        'Indian Navy',
        'Reserve Bank of India',
      ],
      expectedAnswer: 'Archaeological Survey of India',
      hint: 'Abbreviated as ASI.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Ambegaon Temple',
      prompt:
          'In which district of Maharashtra is the ASI-protected Ambegaon Hindu Temple situated?',
      expectedAnswer: 'Nashik',
      hint: 'North Maharashtra wine and pilgrimage hub.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Deothan Hindu Temple',
    slug: 'deothan-hindu-temple-nashik',
    city: 'Deothan',
    taluka: 'Dindori',
    district: 'Nashik',
    latitude: 19.9810,
    longitude: 74.6702,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (12th-13th century CE)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Basalt Masonry',
    historicalSignificance:
        'Centrally protected medieval Shiva shrine in the Nashik region.',
    description:
        'Ancient stone Hindu temple at Deothan protected by the Archaeological Survey of India.',
    quiz: RegionalQuizSeed(
      title: 'Stone Craft at Deothan',
      prompt:
          'What local volcanic stone is predominantly used in medieval Deccan temples like Deothan?',
      options: ['Basalt', 'Marble', 'Granite', 'Laterite'],
      expectedAnswer: 'Basalt',
      hint: 'Dark volcanic rock of the Deccan Traps.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Village of Deothan',
      prompt:
          'What is the name of the village hosting this ASI-protected temple in Nashik district?',
      expectedAnswer: 'Deothan',
      hint: 'Starts with "Deo".',
    ),
  ),
  RegionalSiteSeed(
    name: 'Matichi Gadhi, Nashik',
    slug: 'matichi-gadhi-nashik',
    city: 'Nashik',
    taluka: 'Nashik',
    district: 'Nashik',
    latitude: 20.0007,
    longitude: 73.7967,
    geofenceRadiusMeters: 150.0,
    era: 'Early Historic to Medieval Mound',
    category: 'archaeological_site',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Stratified Archaeological Mound & Earthen Citadel',
    historicalSignificance:
        'Ancient habitation mound on the banks of the Godavari revealing early historic Nashik strata.',
    description:
        'Protected archaeological mound ("Old Matichi Gadhi") in Nashik preserving multi-period settlement layers.',
    quiz: RegionalQuizSeed(
      title: 'Meaning of Matichi Gadhi',
      prompt:
          'What does the Marathi name "Matichi Gadhi" literally translate to?',
      options: [
        'Earthen Fort Mound',
        'Marble Palace',
        'Iron Tower',
        'River Bridge',
      ],
      expectedAnswer: 'Earthen Fort Mound',
      hint: '"Mati" means earth/soil and "Gadhi" means small fort.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Site Type of Matichi Gadhi',
      prompt:
          'Is Matichi Gadhi primarily a rock-cut cave, an archaeological mound, or a coastal lighthouse?',
      expectedAnswer: 'Archaeological mound',
      hint: 'Preserves stratified ancient settlement layers.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Aeshwar Temple, Sinnar',
    slug: 'aeshwar-temple-sinnar',
    city: 'Sinnar',
    taluka: 'Sinnar',
    district: 'Nashik',
    latitude: 19.8483,
    longitude: 73.9961,
    geofenceRadiusMeters: 150.0,
    era: '11th century CE (Early Yadava)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Bhumija-Nagara Stone Temple',
    historicalSignificance:
        'Early Yadava-period Shiva shrine featuring ornate carved pillars and mandapa.',
    description:
        '11th-century stone temple of Aeshwar (Ishwar) in Sinnar, pre-dating the nearby Gondeshwar complex.',
    quiz: RegionalQuizSeed(
      title: 'Town of Aeshwar Temple',
      prompt:
          'In which historic town of Nashik district is the Aeshwar Temple located?',
      options: ['Sinnar', 'Malegaon', 'Igatpuri', 'Kalwan'],
      expectedAnswer: 'Sinnar',
      hint: 'Also home to the Gondeshwar Temple.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Deity of Aeshwar',
      prompt:
          'To which Hindu deity is the Aeshwar (Ishwar) Temple in Sinnar dedicated?',
      expectedAnswer: 'Shiva',
      hint: 'Ishwar is an epithet of this deity.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Gondeshwar Temple, Sinnar',
    slug: 'gondeshwar-temple-sinnar',
    city: 'Sinnar',
    taluka: 'Sinnar',
    district: 'Nashik',
    latitude: 19.8514,
    longitude: 74.0019,
    geofenceRadiusMeters: 200.0,
    era: '11th-12th century CE (Seuna Yadava)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Panchayatana Bhumija Architecture',
    historicalSignificance:
        'Finest surviving Panchayatana-style stone temple in Maharashtra.',
    description:
        'Grand 11th-12th century Panchayatana Shiva temple built during the Seuna Yadava era in Sinnar.',
    quiz: RegionalQuizSeed(
      title: 'Layout of Gondeshwar',
      prompt:
          'Gondeshwar Temple in Sinnar is a classic example of which five-shrine temple layout?',
      options: ['Panchayatana', 'Chaitya', 'Stupa', 'Basilica'],
      expectedAnswer: 'Panchayatana',
      hint: 'A central main shrine surrounded by four subsidiary shrines.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Builders of Sinnar',
      prompt:
          'Which Deccan dynasty patronized the Gondeshwar Temple at Sinnar?',
      expectedAnswer: 'Yadava',
      hint: 'Seuna dynasty of Devagiri.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Tringalwadi Jain Cave',
    slug: 'tringalwadi-jain-cave-igatpuri',
    city: 'Tringalwadi',
    taluka: 'Igatpuri',
    district: 'Nashik',
    latitude: 19.7350,
    longitude: 73.5406,
    geofenceRadiusMeters: 250.0,
    era: '10th-12th century CE',
    category: 'cave',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Rock-Cut Jain Cave at Fort Foothills',
    historicalSignificance:
        'Ancient Jain rock-cut cave with carved Tirthankara sculptures below Tringalwadi Fort.',
    description:
        'ASI-protected rock-cut Jain cave carved into the base of Tringalwadi hill fort near Igatpuri.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Tringalwadi',
      prompt:
          'Near which Western Ghats pass town in Nashik district is Tringalwadi Jain Cave located?',
      options: ['Igatpuri', 'Yeola', 'Satana', 'Surgana'],
      expectedAnswer: 'Igatpuri',
      hint: 'Famous railway hill station near Thal Ghat.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Faith of Tringalwadi Cave',
      prompt:
          'Which Indian religion\'s Tirthankaras are sculpted inside the Tringalwadi cave?',
      expectedAnswer: 'Jainism',
      hint: 'Founded by Mahavira and 23 preceding Tirthankaras.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Hemadpanti Mahadev Temple, Zodga',
    slug: 'hemadpanti-mahadev-temple-zodga',
    city: 'Zodga',
    taluka: 'Malegaon',
    district: 'Nashik',
    latitude: 20.6608,
    longitude: 74.6764,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Dry-Masonry Hemadpanti Stone Architecture',
    historicalSignificance:
        'Interlocking basalt temple constructed without mortar.',
    description:
        'ASI-protected Hemadpanti Shiva temple at Zodga (Zodge) in Malegaon taluka of Nashik district.',
    quiz: RegionalQuizSeed(
      title: 'Mortarless Masonry',
      prompt:
          'What characterizes the Hemadpanti architectural style seen at Zodga\'s Mahadev Temple?',
      options: [
        'Interlocking stone blocks without mortar',
        'Fired red brick arches',
        'Wooden pagodas',
        'White marble domes',
      ],
      expectedAnswer: 'Interlocking stone blocks without mortar',
      hint: 'Named after Yadava minister Hemadri Pandit.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Zodga',
      prompt: 'In which taluka of Nashik district is Zodga village located?',
      expectedAnswer: 'Malegaon',
      hint: 'Major textile city in northern Nashik district.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Ankai Fort',
    slug: 'ankai-fort-yeola',
    city: 'Ankai',
    taluka: 'Yeola',
    district: 'Nashik',
    latitude: 20.1872,
    longitude: 74.4476,
    geofenceRadiusMeters: 300.0,
    era: 'Yadava, Nizam Shahi & Maratha',
    category: 'fort',
    protectionCategory: 'State Protected',
    sourceReference: _stateArch,
    architecturalStyle: 'Twin Hill Fortifications & Rock-Cut Steps',
    historicalSignificance:
        'Strategic hill fort guarding the Manmad-Yeola trade pass.',
    description:
        'Hill fort rising beside Tankai Fort near Manmad, featuring seven fortified gateways, water cisterns, and cave shrines.',
    quiz: RegionalQuizSeed(
      title: 'Twin Fort of Ankai',
      prompt:
          'Which adjacent hill fort forms a famous twin-fort complex with Ankai Fort?',
      options: ['Tankai Fort', 'Raigad Fort', 'Sinhagad Fort', 'Panhala Fort'],
      expectedAnswer: 'Tankai Fort',
      hint: 'Rhymes with Ankai.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Nearby Railway Junction',
      prompt:
          'Ankai Fort lies just south of which major railway junction in Nashik district?',
      expectedAnswer: 'Manmad',
      hint: 'Starts with "Man".',
    ),
  ),
  RegionalSiteSeed(
    name: 'Tankai Fort',
    slug: 'tankai-fort-yeola',
    city: 'Ankai',
    taluka: 'Yeola',
    district: 'Nashik',
    latitude: 20.1913,
    longitude: 74.4546,
    geofenceRadiusMeters: 300.0,
    era: 'Yadava & Maratha Periods',
    category: 'fort',
    protectionCategory: 'State Protected',
    sourceReference: _stateArch,
    architecturalStyle: 'Basalt Plateau Hill Fort',
    historicalSignificance:
        'Eastern twin of Ankai Fort overlooking the Deccan plains.',
    description:
        'State-protected plateau hill fort paired with Ankai Fort in Yeola taluka, featuring stone bastions and cisterns.',
    quiz: RegionalQuizSeed(
      title: 'Twin Complex of Tankai',
      prompt: 'Tankai Fort is connected by a col to which neighbouring fort?',
      options: ['Ankai Fort', 'Galna Fort', 'Salher Fort', 'Laling Fort'],
      expectedAnswer: 'Ankai Fort',
      hint: 'The pair is popularly called Ankai-Tankai.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Tankai Fort',
      prompt: 'In which Maharashtra district is Tankai Fort situated?',
      expectedAnswer: 'Nashik',
      hint: 'Yeola taluka belongs to this district.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Salher Fort',
    slug: 'salher-fort-baglan',
    city: 'Salher',
    taluka: 'Baglan (Satana)',
    district: 'Nashik',
    latitude: 20.7222,
    longitude: 73.9455,
    geofenceRadiusMeters: 400.0,
    era: 'Maratha Empire (17th century CE)',
    category: 'fort',
    protectionCategory: 'State Protected',
    sourceReference: _stateArch,
    architecturalStyle: 'High-Altitude Sahyadri Hill Fort',
    historicalSignificance:
        'Highest fort in Maharashtra (1,567 m) and site of the decisive 1672 Battle of Salher.',
    description:
        'Highest hill fort in Maharashtra at 1,567 meters in Baglan, site of Chhatrapati Shivaji Maharaj\'s landmark 1672 open-field victory.',
    quiz: RegionalQuizSeed(
      title: 'Battle of Salher',
      prompt:
          'In which year did the Maratha army win the famous Battle of Salher against Mughal forces?',
      options: ['1672', '1526', '1761', '1857'],
      expectedAnswer: '1672',
      hint: 'Two years before Shivaji Maharaj\'s coronation in 1674.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Crown of Maharashtra Forts',
      prompt:
          'Salher holds the record as the _______ fort in Maharashtra by elevation (1,567 m).',
      expectedAnswer: 'Highest',
      hint: 'Superlative of high.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Mulher Fort',
    slug: 'mulher-fort-baglan',
    city: 'Mulher',
    taluka: 'Baglan (Satana)',
    district: 'Nashik',
    latitude: 20.7814,
    longitude: 74.0639,
    geofenceRadiusMeters: 350.0,
    era: 'Bagul Rathore & Maratha Periods',
    category: 'fort',
    protectionCategory: 'State Protected',
    sourceReference: _stateArch,
    architecturalStyle: 'Multi-Citadel Sahyadri Hill Fort',
    historicalSignificance:
        'Historic capital fort of the Baglan (Bagul) rulers, paired with Mora and Hargad.',
    description:
        'State-protected fort in the Dolbari range of Baglan featuring Ganesh Darwaza, Someshwar temple, and massive cisterns.',
    quiz: RegionalQuizSeed(
      title: 'Region of Mulher',
      prompt:
          'Mulher Fort served as a major stronghold in which historic subdivision of Nashik district?',
      options: ['Baglan', 'Konkan', 'Vidarbha', 'Marathwada'],
      expectedAnswer: 'Baglan',
      hint: 'Also known as Satana taluka.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Range of Mulher',
      prompt:
          'Along with Salher, Mulher stands in which mountain range of northern Maharashtra?',
      expectedAnswer: 'Sahyadri',
      hint: 'The Marathi name for the Western Ghats.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Galna Fort',
    slug: 'galna-fort-malegaon',
    city: 'Galna',
    taluka: 'Malegaon',
    district: 'Nashik',
    latitude: 20.7733,
    longitude: 74.5333,
    geofenceRadiusMeters: 350.0,
    era: '15th-18th century CE (Faruqi, Mughal, Maratha)',
    category: 'fort',
    protectionCategory: 'State Protected',
    sourceReference: _stateArch,
    architecturalStyle:
        'Plateau Citadel with Persian & Devanagari Inscriptions',
    historicalSignificance:
        'Strategic Khandesh-Baglan frontier fort guarding the northern trade routes.',
    description:
        'State-protected hill fort in Malegaon taluka with historic gateways, bastions, and rock-cut water tanks.',
    quiz: RegionalQuizSeed(
      title: 'Frontier of Galna',
      prompt: 'Galna Fort is located in which taluka of Nashik district?',
      options: ['Malegaon', 'Igatpuri', 'Sinnar', 'Niphad'],
      expectedAnswer: 'Malegaon',
      hint: 'Northern Nashik taluka.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Category of Galna',
      prompt: 'What type of monument is Galna in northern Nashik district?',
      expectedAnswer: 'Fort',
      hint: 'A strategic hill stronghold.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Ramshej Fort',
    slug: 'ramshej-fort-dindori',
    city: 'Ramshej',
    taluka: 'Dindori',
    district: 'Nashik',
    latitude: 20.1122,
    longitude: 73.7674,
    geofenceRadiusMeters: 300.0,
    era: 'Maratha Empire (1682-1688 CE)',
    category: 'fort',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Basalt Mesa Hill Fort',
    historicalSignificance:
        'Famous for its heroic six-year Maratha defence against Aurangzeb\'s Mughal army.',
    description:
        'Hill fort 14 km north of Nashik renowned for withstanding a six-year Mughal siege (1682-1688) under Chhatrapati Sambhaji Maharaj.',
    quiz: RegionalQuizSeed(
      title: 'Six-Year Siege',
      prompt:
          'Under which Maratha ruler did the garrison of Ramshej Fort famously hold off the Mughal siege for six years?',
      options: ['Sambhaji Maharaj', 'Baji Rao I', 'Madhavrao I', 'Rajaram II'],
      expectedAnswer: 'Sambhaji Maharaj',
      hint: 'Eldest son of Chhatrapati Shivaji Maharaj.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Meaning of Ramshej',
      prompt:
          'Local tradition links the name Ramshej to the resting bed ("shej") of which epic hero?',
      expectedAnswer: 'Rama',
      hint: 'Hero of the Ramayana.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Anjaneri Fort',
    slug: 'anjaneri-fort-trimbakeshwar',
    city: 'Anjaneri',
    taluka: 'Trimbakeshwar',
    district: 'Nashik',
    latitude: 19.9238,
    longitude: 73.5753,
    geofenceRadiusMeters: 350.0,
    era: 'Yadava & Maratha Periods',
    category: 'fort',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'High Basalt Plateau Fort',
    historicalSignificance:
        'Sacred Sahyadri plateau fort at 1,300 m with rock-cut caves, lakes, and Sita\'s cave.',
    description:
        'High plateau fort in the Trimbakeshwar range featuring Anjani Mata temple, Seeta cave, and sweeping Western Ghats views.',
    quiz: RegionalQuizSeed(
      title: 'Twin Range of Anjaneri',
      prompt:
          'Anjaneri Fort sits in the mountain range between Nashik and which Jyotirlinga town?',
      options: ['Trimbakeshwar', 'Shirdi', 'Tuljapur', 'Kolhapur'],
      expectedAnswer: 'Trimbakeshwar',
      hint: 'Located 20 km west of Nashik.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Mother of Hanuman',
      prompt: 'After whose mother, Anjana, is Anjaneri Fort named?',
      expectedAnswer: 'Hanuman',
      hint: 'The Vanara deity of the Ramayana.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Harihar Fort',
    slug: 'harihar-fort-trimbakeshwar',
    city: 'Nirgudpada',
    taluka: 'Trimbakeshwar',
    district: 'Nashik',
    latitude: 19.9050,
    longitude: 73.4720,
    geofenceRadiusMeters: 300.0,
    era: 'Seuna Yadava & Maratha Periods',
    category: 'fort',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Triangular Basalt Prism with Rock-Cut Staircase',
    historicalSignificance:
        'Iconic 80-degree rock-cut staircase built to guard the Gonda Ghat trade route.',
    description:
        'Dramatic triangular hill fort (Harshagad) in Trimbakeshwar taluka famous for its near-vertical rock-cut stone steps.',
    quiz: RegionalQuizSeed(
      title: 'Other Name of Harihar',
      prompt: 'By what alternative historical name is Harihar Fort also known?',
      options: ['Harshagad', 'Pratapgad', 'Raigad', 'Torna'],
      expectedAnswer: 'Harshagad',
      hint: 'Starts with "Harsh".',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Signature Feature of Harihar',
      prompt:
          'What steep rock-cut architectural feature makes the ascent of Harihar Fort famous across India?',
      expectedAnswer: 'Steps',
      hint: 'Carved at an ~80-degree incline into the rock face.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Kavnai Fort',
    slug: 'kavnai-fort-igatpuri',
    city: 'Kavnai',
    taluka: 'Igatpuri',
    district: 'Nashik',
    latitude: 19.7731,
    longitude: 73.6194,
    geofenceRadiusMeters: 250.0,
    era: 'Mughal, Maratha & Peshwa Periods',
    category: 'fort',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Sahyadri Hill Fort with Rock-Cut Steps',
    historicalSignificance:
        'Fortress guarding the Thal Ghat trade corridor near Igatpuri.',
    description:
        'Historic hill fort near Kavnai village in Igatpuri taluka, featuring a surviving gateway, pond, and Kamakshi Devi shrine.',
    quiz: RegionalQuizSeed(
      title: 'Pass Near Kavnai',
      prompt:
          'Kavnai Fort overlooks the historic trade route through which Sahyadri mountain pass?',
      options: ['Thal Ghat', 'Khyber Pass', 'Rohtang Pass', 'Nathu La'],
      expectedAnswer: 'Thal Ghat',
      hint: 'Connects Mumbai and Nashik.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Kavnai',
      prompt: 'In which taluka of Nashik district is Kavnai Fort located?',
      expectedAnswer: 'Igatpuri',
      hint: 'Same taluka as Tringalwadi.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Saptashrungi Gad',
    slug: 'saptashrungi-gad-kalwan',
    city: 'Vani',
    taluka: 'Kalwan',
    district: 'Nashik',
    latitude: 20.3903,
    longitude: 73.9086,
    geofenceRadiusMeters: 300.0,
    era: 'Ancient & Maratha Patronage',
    category: 'temple',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Cliffside Hilltop Shrine Complex',
    historicalSignificance:
        'Revered as one of the 3.5 Shakti Peethas of Maharashtra amidst seven mountain peaks.',
    description:
        'Hilltop temple complex of Goddess Saptashrungi perched amidst seven peaks near Vani in Kalwan taluka.',
    quiz: RegionalQuizSeed(
      title: 'Seven Peaks of Vani',
      prompt: 'What does the Sanskrit name "Saptashrungi" literally mean?',
      options: ['Seven Peaks', 'Three Rivers', 'Five Gates', 'Golden Dome'],
      expectedAnswer: 'Seven Peaks',
      hint: '"Sapta" means seven and "shrunga" means horn/peak.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Nearest Town to Saptashrungi',
      prompt:
          'Which town in Kalwan taluka serves as the traditional base for Saptashrungi Gad?',
      expectedAnswer: 'Vani',
      hint: 'Four letters, starts with V.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Mangi Tungi Jain Complex',
    slug: 'mangi-tungi-baglan',
    city: 'Tahrabad',
    taluka: 'Baglan (Satana)',
    district: 'Nashik',
    latitude: 20.8422,
    longitude: 74.0844,
    geofenceRadiusMeters: 350.0,
    era: 'Ancient to Modern Jain Pilgrimage',
    category: 'temple',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Twin-Peak Rock-Cut Jain Caves & Monolithic Statue',
    historicalSignificance:
        'Major Siddha Kshetra of Jainism featuring rock-cut caves and the 108-ft Statue of Ahimsa.',
    description:
        'Twin-pinnacled sacred Jain pilgrimage peaks in Baglan taluka with ancient rock-cut caves and the monolithic Statue of Ahimsa.',
    quiz: RegionalQuizSeed(
      title: 'Monolith at Mangi Tungi',
      prompt:
          'The 108-foot monolithic Statue of Ahimsa at Mangi Tungi depicts which first Jain Tirthankara?',
      options: ['Rishabhanatha', 'Parshvanatha', 'Mahavira', 'Neminatha'],
      expectedAnswer: 'Rishabhanatha',
      hint: 'Also known as Adinatha.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Twin Peaks of Baglan',
      prompt: 'How many main twin peaks give Mangi Tungi its compound name?',
      expectedAnswer: '2',
      hint: 'Mangi and Tungi.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Kalaram Temple, Panchavati',
    slug: 'kalaram-temple-nashik',
    city: 'Nashik',
    taluka: 'Nashik',
    district: 'Nashik',
    latitude: 20.0069,
    longitude: 73.7950,
    geofenceRadiusMeters: 150.0,
    era: '1792 CE (Maratha Period)',
    category: 'temple',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Black Basalt Maratha-Nagara Temple',
    historicalSignificance:
        'Built in 1792 CE by Sardar Rangrao Odhekar; site of Dr. B.R. Ambedkar\'s 1930 temple-entry satyagraha.',
    description:
        '18th-century black-stone Rama temple in Panchavati, Nashik, famed for its architecture and 1930 social reform history.',
    quiz: RegionalQuizSeed(
      title: '1930 Satyagraha at Kalaram',
      prompt:
          'Who led the historic 1930 temple-entry satyagraha at Kalaram Temple in Nashik?',
      options: [
        'Dr. B.R. Ambedkar',
        'Lokmanya Tilak',
        'Gopal Krishna Gokhale',
        'Sardar Patel',
      ],
      expectedAnswer: 'Dr. B.R. Ambedkar',
      hint: 'Chief architect of the Indian Constitution.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Color of the Idol',
      prompt:
          'Why is the temple named "Kalaram"? Because the idol of Lord Rama is carved from _______ stone.',
      expectedAnswer: 'Black',
      hint: '"Kala" means this color in Marathi/Hindi.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Ramkund, Panchavati',
    slug: 'ramkund-nashik',
    city: 'Nashik',
    taluka: 'Nashik',
    district: 'Nashik',
    latitude: 20.0061,
    longitude: 73.7916,
    geofenceRadiusMeters: 150.0,
    era: '1696 CE (Stone Ghat Construction)',
    category: 'historic_structure',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Historic Basalt River Ghat & Sacred Tank',
    historicalSignificance:
        'Sacred bathing ghat on the Godavari built by Chitrarao Khatarkar in 1696 CE; focal point of Nashik Simhastha Kumbh.',
    description:
        'Historic stone bathing tank on the banks of the Godavari in Panchavati, central to the Nashik Simhastha Kumbh Mela.',
    quiz: RegionalQuizSeed(
      title: 'Festival at Ramkund',
      prompt:
          'Which major 12-yearly Hindu pilgrimage gathering centers on Ramkund in Nashik?',
      options: ['Simhastha Kumbh Mela', 'Pongal', 'Onam', 'Hornbill Festival'],
      expectedAnswer: 'Simhastha Kumbh Mela',
      hint: 'Held when Jupiter enters Leo (Simha).',
    ),
    riddle: RegionalRiddleSeed(
      title: 'River of Ramkund',
      prompt: 'Along which sacred river is Ramkund situated in Nashik?',
      expectedAnswer: 'Godavari',
      hint: 'Rises at nearby Trimbakeshwar.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Sita Gufa, Panchavati',
    slug: 'sita-gufa-nashik',
    city: 'Nashik',
    taluka: 'Nashik',
    district: 'Nashik',
    latitude: 20.0072,
    longitude: 73.7945,
    geofenceRadiusMeters: 150.0,
    era: 'Traditional Heritage Site',
    category: 'cave',
    protectionCategory: 'Government Tourism Listed',
    sourceReference: _mtourism,
    architecturalStyle: 'Subterranean Rock-Cut Cave Shrine',
    historicalSignificance:
        'Ancient cave shrine beside the Panchavati banyan cluster, integral to Nashik\'s Ramayana heritage.',
    description:
        'Subterranean cave shrine in Panchavati, Nashik, located steps away from Kalaram Temple.',
    quiz: RegionalQuizSeed(
      title: 'Quarter of Nashik',
      prompt: 'In which historic quarter of Nashik city is Sita Gufa located?',
      options: ['Panchavati', 'Deolali', 'Satpur', 'Ambad'],
      expectedAnswer: 'Panchavati',
      hint: 'Named after five ancient banyan trees.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Neighbouring Temple',
      prompt:
          'Sita Gufa stands immediately beside which famous black-stone temple in Panchavati?',
      expectedAnswer: 'Kalaram Temple',
      hint: 'Built in 1792 CE.',
    ),
  ),

  // ==================== DHULE DISTRICT (26-32) ====================
  RegionalSiteSeed(
    name: 'Laling Fort',
    slug: 'laling-fort-dhule',
    city: 'Laling',
    taluka: 'Dhule',
    district: 'Dhule',
    latitude: 20.8119,
    longitude: 74.7394,
    geofenceRadiusMeters: 300.0,
    era: '14th-16th century CE (Faruqi & Mughal)',
    category: 'fort',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Khandesh Hill Citadel & Basalt Bastions',
    historicalSignificance:
        'One of the oldest forts in Khandesh, associated with Malik Raja Faruqi and Mughal campaigns.',
    description:
        'ASI-protected hill fort 10 km south of Dhule city built during the Faruqi Sultanate of Khandesh.',
    quiz: RegionalQuizSeed(
      title: 'Dynasty of Laling',
      prompt:
          'Laling Fort was a major stronghold of which Khandesh dynasty before Mughal annexation?',
      options: ['Faruqi', 'Chola', 'Pala', 'Vijayanagara'],
      expectedAnswer: 'Faruqi',
      hint: 'Founded by Malik Raja in the late 14th century.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Laling',
      prompt: 'In which district of Maharashtra is Laling Fort situated?',
      expectedAnswer: 'Dhule',
      hint: 'Khandesh district on the Agra-Mumbai highway.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Songir Fort',
    slug: 'songir-fort-dhule',
    city: 'Songir',
    taluka: 'Dhule',
    district: 'Dhule',
    latitude: 21.0833,
    longitude: 74.7833,
    geofenceRadiusMeters: 250.0,
    era: 'Medieval Khandesh Period',
    category: 'fort',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hilltop Stone Fort with Stepwell',
    historicalSignificance:
        'Guards the northern Khandesh trade route between Dhule and Shirpur.',
    description:
        'ASI centrally protected hill fort at Songir in Dhule taluka featuring fortified walls and a historic water tank.',
    quiz: RegionalQuizSeed(
      title: 'Region of Songir',
      prompt:
          'Songir Fort lies along the historic trade corridor of which region of Maharashtra?',
      options: ['Khandesh', 'Konkan', 'Kolhapur', 'Ratnagiri'],
      expectedAnswer: 'Khandesh',
      hint: 'Encompasses Dhule and Jalgaon.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Town of Songir Fort',
      prompt:
          'What is the name of the historic town in Dhule taluka where Songir Fort stands?',
      expectedAnswer: 'Songir',
      hint: 'Shares its name with the fort.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Bhamer Fort',
    slug: 'bhamer-fort-sakri',
    city: 'Bhamer',
    taluka: 'Sakri',
    district: 'Dhule',
    latitude: 21.0667,
    longitude: 74.3333,
    geofenceRadiusMeters: 350.0,
    era: 'Yadava & Faruqi Periods',
    category: 'fort',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hill Fort with Rock-Cut Caves & Granaries',
    historicalSignificance:
        'Features numerous rock-cut caves and underground chambers ("Gavli Raja" caves).',
    description:
        'ASI-protected hill fort in Sakri taluka, Dhule, noted for its rock-cut caves, cisterns, and fortified ridges.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Bhamer',
      prompt: 'In which taluka of Dhule district is Bhamer Fort located?',
      options: ['Sakri', 'Shirpur', 'Shindkheda', 'Yeola'],
      expectedAnswer: 'Sakri',
      hint: 'Westernmost taluka of Dhule district.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Underground Chambers',
      prompt:
          'Bhamer Fort is famous for its numerous rock-cut _______ carved into the cliffside.',
      expectedAnswer: 'Caves',
      hint: 'Plural of cave.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Thalner Fort',
    slug: 'thalner-fort-shirpur',
    city: 'Thalner',
    taluka: 'Shirpur',
    district: 'Dhule',
    latitude: 21.2550,
    longitude: 74.9550,
    geofenceRadiusMeters: 300.0,
    era: '14th-19th century CE (Faruqi, Mughal, Holkar)',
    category: 'fort',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Riverine Land Fort on the Tapi',
    historicalSignificance:
        'First capital of the Faruqi dynasty of Khandesh and site of the 1818 Anglo-Maratha engagement.',
    description:
        'ASI-protected riverine fort on the Tapi River in Shirpur taluka, earliest capital of the Faruqi Sultans.',
    quiz: RegionalQuizSeed(
      title: 'River of Thalner',
      prompt: 'Along which major west-flowing river is Thalner Fort situated?',
      options: ['Tapi', 'Godavari', 'Kaveri', 'Mahanadi'],
      expectedAnswer: 'Tapi',
      hint: 'Flows westward through Khandesh into Gujarat.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Thalner',
      prompt: 'In which taluka of Dhule district is Thalner Fort located?',
      expectedAnswer: 'Shirpur',
      hint: 'Northern taluka bordering Madhya Pradesh.',
    ),
  ),
  RegionalSiteSeed(
    name: 'V.S. Rajwade Sanshodhan Mandal & Museum',
    slug: 'vs-rajwade-museum-dhule',
    city: 'Dhule',
    taluka: 'Dhule',
    district: 'Dhule',
    latitude: 20.9022,
    longitude: 74.7747,
    geofenceRadiusMeters: 150.0,
    era: '1927 CE (Modern Historical Archive)',
    category: 'museum',
    protectionCategory: 'Documented Local Heritage',
    sourceReference: _local,
    architecturalStyle: 'Historic Research Archive & Museum',
    historicalSignificance:
        'Founded in memory of historian Vishwanath Kashinath Rajwade; preserves rare Maratha manuscripts, copper plates, and coins.',
    description:
        'Renowned historical research institute and museum in Dhule housing thousands of Maratha-era documents, sculptures, and artifacts.',
    quiz: RegionalQuizSeed(
      title: 'Scholar Behind the Museum',
      prompt:
          'The V.S. Rajwade Museum in Dhule honors which pioneering Marathi historian?',
      options: [
        'Vishwanath Kashinath Rajwade',
        'Jadunath Sarkar',
        'R.C. Majumdar',
        'D.D. Kosambi',
      ],
      expectedAnswer: 'Vishwanath Kashinath Rajwade',
      hint: 'Known as Itihasacharya Rajwade.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Collection of Rajwade Mandal',
      prompt:
          'What type of cultural institution is V.S. Rajwade Sanshodhan Mandal in Dhule?',
      expectedAnswer: 'Museum',
      hint: 'Also a historical manuscript archive.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Balsane Temple Complex',
    slug: 'balsane-temple-complex-sakri',
    city: 'Balsane',
    taluka: 'Sakri',
    district: 'Dhule',
    latitude: 21.1694,
    longitude: 74.4922,
    geofenceRadiusMeters: 250.0,
    era: '11th-12th century CE (Chalukya-Yadava)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Cluster of Hemadpanti & Chalukyan Stone Temples',
    historicalSignificance:
        'Group of nine medieval stone temples and a matha with a Yadava-period Sanskrit inscription.',
    description:
        'ASI centrally protected cluster of nine medieval stone temples along the Burai River at Balsane in Sakri taluka.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Balsane',
      prompt:
          'In which taluka of Dhule district is the Balsane Temple Complex situated?',
      options: ['Sakri', 'Shirpur', 'Dhule', 'Sinnar'],
      expectedAnswer: 'Sakri',
      hint: 'Same taluka as Bhamer Fort.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Number of Shrines at Balsane',
      prompt:
          'Approximately how many medieval temples form the main cluster at Balsane?',
      expectedAnswer: '9',
      hint: 'Single digit between 8 and 10.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Methi Temple Complex',
    slug: 'methi-temple-complex-shindkheda',
    city: 'Methi',
    taluka: 'Shindkheda',
    district: 'Dhule',
    latitude: 21.2450,
    longitude: 74.6397,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Yadava-Era Stone Mandapa & Sanctum',
    historicalSignificance:
        'Protected group of medieval Lakshmi-Narayana and Shiva stone temples in Shindkheda taluka.',
    description:
        'ASI-protected medieval stone temple group at Methi village in Shindkheda taluka, Dhule district.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Methi',
      prompt:
          'In which taluka of Dhule district is the Methi Temple Complex located?',
      options: ['Shindkheda', 'Sakri', 'Shirpur', 'Malegaon'],
      expectedAnswer: 'Shindkheda',
      hint: 'Central-northern taluka of Dhule.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Methi',
      prompt:
          'Which Maharashtra district is home to the ASI-protected Methi Temple Complex?',
      expectedAnswer: 'Dhule',
      hint: 'Bordering Nashik to the north.',
    ),
  ),

  // ==================== AHILYANAGAR DISTRICT (33-42) ====================
  RegionalSiteSeed(
    name: 'Ahmednagar Fort',
    slug: 'ahmednagar-fort-ahilyanagar',
    city: 'Ahilyanagar',
    taluka: 'Nagar',
    district: 'Ahilyanagar',
    latitude: 19.0906,
    longitude: 74.7533,
    geofenceRadiusMeters: 350.0,
    era: '1490-1562 CE (Nizam Shahi)',
    category: 'fort',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Oval Bastioned Land Fort with Moat',
    historicalSignificance:
        'Built by Malik Ahmad Nizam Shah I; later where Jawaharlal Nehru wrote "The Discovery of India" (1942-1945).',
    description:
        'Historic oval-shaped Nizam Shahi land fort in Ahilyanagar, famed for Chand Bibi\'s defence and 1942 Quit India imprisonment.',
    quiz: RegionalQuizSeed(
      title: 'Book Written in Ahmednagar Fort',
      prompt:
          'Which famous book did Jawaharlal Nehru write while imprisoned in Ahmednagar Fort (1942-1945)?',
      options: [
        'The Discovery of India',
        'Hind Swaraj',
        'Gitanjali',
        'My Experiments with Truth',
      ],
      expectedAnswer: 'The Discovery of India',
      hint: 'A sweeping history of Indian civilization.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Defender of Ahmednagar',
      prompt:
          'Which courageous 16th-century queen defended Ahmednagar Fort against Mughal forces?',
      expectedAnswer: 'Chand Bibi',
      hint: 'Also gives her popular name to Salabat Khan\'s Tomb.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Salabat Khan II Tomb (Chand Bibi Palace)',
    slug: 'salabat-khan-tomb-ahilyanagar',
    city: 'Ahilyanagar',
    taluka: 'Nagar',
    district: 'Ahilyanagar',
    latitude: 19.0933,
    longitude: 74.8403,
    geofenceRadiusMeters: 250.0,
    era: '1580 CE (Nizam Shahi)',
    category: 'historic_structure',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Three-Story Octagonal Stone Mausoleum',
    historicalSignificance:
        'Built on Shah Dongar hill for Salabat Khan II, minister of Murtaza Nizam Shah I.',
    description:
        'Three-story octagonal stone tomb perched on Shah Dongar hill east of Ahilyanagar, locally known as Chand Bibi Palace.',
    quiz: RegionalQuizSeed(
      title: 'True Occupant of the Hilltop Tomb',
      prompt:
          'Although popularly called Chand Bibi Palace, for whom was this three-story stone monument actually built?',
      options: [
        'Salabat Khan II',
        'Shah Jahan',
        'Shivaji Maharaj',
        'Tipu Sultan',
      ],
      expectedAnswer: 'Salabat Khan II',
      hint: 'Minister to Murtaza Nizam Shah I.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Shape of Salabat Khan\'s Tomb',
      prompt:
          'How many sides does the arched stone veranda of Salabat Khan II\'s tomb have?',
      expectedAnswer: '8',
      hint: 'It is an octagonal structure.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Bagh Rauza, Ahilyanagar',
    slug: 'bagh-rauza-ahilyanagar',
    city: 'Ahilyanagar',
    taluka: 'Nagar',
    district: 'Ahilyanagar',
    latitude: 19.0947,
    longitude: 74.7556,
    geofenceRadiusMeters: 200.0,
    era: 'Early 16th century CE (Nizam Shahi)',
    category: 'historic_structure',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Domed Stone Mausoleum with Carved Calligraphy',
    historicalSignificance:
        'Mausoleum of Ahmad Nizam Shah I, founder of the Ahmednagar Sultanate.',
    description:
        'ASI-protected domed stone mausoleum of Ahmad Nizam Shah I (d. 1508/1510 CE) in Ahilyanagar.',
    quiz: RegionalQuizSeed(
      title: 'Founder Buried at Bagh Rauza',
      prompt:
          'Bagh Rauza is the mausoleum of which founder of the Ahmednagar Sultanate?',
      options: [
        'Ahmad Nizam Shah I',
        'Adil Shah',
        'Qutb Shah',
        'Alauddin Khilji',
      ],
      expectedAnswer: 'Ahmad Nizam Shah I',
      hint: 'The city of Ahmednagar was named after him.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Meaning of Bagh Rauza',
      prompt: 'What does "Bagh" mean in Bagh Rauza?',
      expectedAnswer: 'Garden',
      hint: 'A landscaped enclosure around a tomb.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Damdi Masjid, Ahilyanagar',
    slug: 'damdi-masjid-ahilyanagar',
    city: 'Ahilyanagar',
    taluka: 'Nagar',
    district: 'Ahilyanagar',
    latitude: 19.1039,
    longitude: 74.7603,
    geofenceRadiusMeters: 150.0,
    era: '1567 CE (Nizam Shahi)',
    category: 'historic_structure',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Deccan Indo-Islamic Carved Stone Mosque',
    historicalSignificance:
        'Renowned for delicate stone carving funded by a one-damdi voluntary contribution by fort workers.',
    description:
        'Late 16th-century carved stone mosque near Ahmednagar Fort, famed for its slender corner minarets and fine stone tracery.',
    quiz: RegionalQuizSeed(
      title: 'Origin of Damdi Masjid\'s Name',
      prompt: 'Why is Damdi Masjid so named according to historical tradition?',
      options: [
        'Built from a one-damdi coin contribution by workers',
        'Built by Emperor Damdi',
        'Located on Damdi River',
        'Built in one day',
      ],
      expectedAnswer: 'Built from a one-damdi coin contribution by workers',
      hint: 'A damdi was a small copper coin.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Dynasty of Damdi Masjid',
      prompt:
          'During which Deccan sultanate\'s rule was Damdi Masjid constructed in 1567 CE?',
      expectedAnswer: 'Nizam Shahi',
      hint: 'Ruled Ahmednagar from 1490 to 1636.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Dhokeshwar Caves',
    slug: 'dhokeshwar-caves-parner',
    city: 'Takali Dhokeshwar',
    taluka: 'Parner',
    district: 'Ahilyanagar',
    latitude: 19.1772,
    longitude: 74.4122,
    geofenceRadiusMeters: 250.0,
    era: '6th century CE (Early Chalukya / Kalachuri)',
    category: 'cave',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Early Rock-Cut Brahmanical Cave',
    historicalSignificance:
        'Features a rock-cut Shiva sanctum, Nataraja, and Saptamatrika relief panels.',
    description:
        'ASI-protected 6th-century rock-cut Hindu cave temple near Takali Dhokeshwar in Parner taluka, Ahilyanagar.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Dhokeshwar',
      prompt:
          'In which taluka of Ahilyanagar district are the Dhokeshwar Caves located?',
      options: ['Parner', 'Karjat', 'Nevasa', 'Pathardi'],
      expectedAnswer: 'Parner',
      hint: 'Western taluka of Ahilyanagar.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Century of Dhokeshwar',
      prompt:
          'The Dhokeshwar rock-cut caves date back to approximately which century CE?',
      expectedAnswer: '6th century',
      hint: 'Around 550 CE.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Nakticha Deul, Karjat',
    slug: 'nakticha-deul-karjat',
    city: 'Karjat',
    taluka: 'Karjat',
    district: 'Ahilyanagar',
    latitude: 18.5536,
    longitude: 75.0119,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (Yadava Period)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Structural Stone Temple',
    historicalSignificance:
        'ASI-protected medieval Shiva temple showcasing regional Hemadpanti carving.',
    description:
        'Protected early medieval stone temple known as Nakticha Deul at Karjat in Ahilyanagar district.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Nakticha Deul',
      prompt:
          'In which taluka of Ahilyanagar district is Nakticha Deul situated?',
      options: ['Karjat', 'Parner', 'Shrigonda', 'Nagar'],
      expectedAnswer: 'Karjat',
      hint: 'Southern taluka of Ahilyanagar.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Style of Nakticha Deul',
      prompt:
          'Which mortarless Deccan stone-temple style does Nakticha Deul represent?',
      expectedAnswer: 'Hemadpanti',
      hint: 'Also seen at Sinnar and Zodga.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Siddheshwar, Devi & Vishnu Temples, Toka',
    slug: 'toka-temples-nevasa',
    city: 'Toka',
    taluka: 'Nevasa',
    district: 'Ahilyanagar',
    latitude: 19.6225,
    longitude: 75.0153,
    geofenceRadiusMeters: 250.0,
    era: '18th century CE (Maratha-Peshwa Period)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Maratha Stone Temple Complex & River Ghats',
    historicalSignificance:
        'Monumental 18th-century temple complex at the sangam of the Godavari and Pravara rivers.',
    description:
        'ASI-protected Maratha-era Siddheshwar Mahadev, Devi, and Vishnu temple complex at the Godavari-Pravara confluence in Toka.',
    quiz: RegionalQuizSeed(
      title: 'Confluence at Toka',
      prompt:
          'Toka\'s temple complex stands at the confluence of the Godavari with which tributary river?',
      options: ['Pravara', 'Bhima', 'Mula-Mutha', 'Purna'],
      expectedAnswer: 'Pravara',
      hint: 'Originates near Bhandardara.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Toka',
      prompt: 'In which taluka of Ahilyanagar district is Toka located?',
      expectedAnswer: 'Nevasa',
      hint: 'Associated with Saint Dnyaneshwar.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Five Stone Gates, Tisgaon',
    slug: 'five-stone-gates-tisgaon',
    city: 'Tisgaon',
    taluka: 'Pathardi',
    district: 'Ahilyanagar',
    latitude: 19.1889,
    longitude: 75.0711,
    geofenceRadiusMeters: 250.0,
    era: '16th-18th century CE',
    category: 'historic_structure',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Fortified Stone Town Gateways',
    historicalSignificance:
        'Five historic stone gateways guarding the fortified settlement of Tisgaon.',
    description:
        'ASI centrally protected group of five historic stone gateways at Tisgaon in Pathardi taluka, Ahilyanagar.',
    quiz: RegionalQuizSeed(
      title: 'Count of Tisgaon Gates',
      prompt:
          'How many protected historic stone gates stand at Tisgaon in Pathardi taluka?',
      options: ['5', '3', '7', '12'],
      expectedAnswer: '5',
      hint: 'In the monument\'s official name.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Tisgaon',
      prompt:
          'In which taluka of Ahilyanagar district are the Five Stone Gates of Tisgaon located?',
      expectedAnswer: 'Pathardi',
      hint: 'Eastern taluka of Ahilyanagar.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Shiva Temple, Parner',
    slug: 'shiva-temple-parner',
    city: 'Parner',
    taluka: 'Parner',
    district: 'Ahilyanagar',
    latitude: 19.0005,
    longitude: 74.4410,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Regional Stone Shiva Temple',
    historicalSignificance:
        'ASI-protected ancient Shiva shrine in Parner preserving medieval stone architecture.',
    description:
        'Centrally protected medieval Shiva temple in Parner, Ahilyanagar district.',
    quiz: RegionalQuizSeed(
      title: 'Protection of Parner Shiva Temple',
      prompt:
          'Which organization maintains the protected Shiva Temple at Parner?',
      options: [
        'Archaeological Survey of India',
        'UNESCO',
        'ISRO',
        'Forest Survey',
      ],
      expectedAnswer: 'Archaeological Survey of India',
      hint: 'India\'s national archaeological agency.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Parner',
      prompt: 'Which district of Maharashtra includes Parner taluka?',
      expectedAnswer: 'Ahilyanagar',
      hint: 'Formerly known as Ahmednagar.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Baleshwar Temple, Pedgaon',
    slug: 'baleshwar-temple-pedgaon',
    city: 'Pedgaon',
    taluka: 'Shrigonda',
    district: 'Ahilyanagar',
    latitude: 18.5078,
    longitude: 74.7039,
    geofenceRadiusMeters: 250.0,
    era: '12th-13th century CE (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Ornate Yadava-Bhumija Stone Temple',
    historicalSignificance:
        'Exquisitely sculpted Yadava-era Shiva temple inside Pedgaon (Bahadurgad) fort on the Bhima River.',
    description:
        'ASI-protected 12th-13th century Baleshwar Temple inside Pedgaon fort on the northern bank of the Bhima River.',
    quiz: RegionalQuizSeed(
      title: 'River Beside Pedgaon',
      prompt:
          'Baleshwar Temple at Pedgaon stands on the northern bank of which major Maharashtra river?',
      options: ['Bhima', 'Godavari', 'Tapi', 'Wardha'],
      expectedAnswer: 'Bhima',
      hint: 'Flows past Pandharpur.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Pedgaon',
      prompt: 'In which taluka of Ahilyanagar district is Pedgaon located?',
      expectedAnswer: 'Shrigonda',
      hint: 'Southern taluka bordering Pune district.',
    ),
  ),

  // ==================== JALGAON DISTRICT (43-50) ====================
  RegionalSiteSeed(
    name: 'Ancient Mound & Pawar\'s Gadhi, Bahal',
    slug: 'pawar-gadhi-bahal-jalgaon',
    city: 'Bahal',
    taluka: 'Chalisgaon',
    district: 'Jalgaon',
    latitude: 20.5903,
    longitude: 75.0486,
    geofenceRadiusMeters: 250.0,
    era: 'Chalcolithic to Early Historic & Medieval',
    category: 'archaeological_site',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Excavated Chalcolithic Mound & Earthen Gadhi',
    historicalSignificance:
        'Key Chalcolithic-to-Satavahana archaeological type-site excavated on the Girna River.',
    description:
        'ASI-protected ancient archaeological mound and Pawar\'s Gadhi at Bahal on the Girna River in Chalisgaon taluka.',
    quiz: RegionalQuizSeed(
      title: 'River at Bahal',
      prompt:
          'On the banks of which river was the ancient Chalcolithic mound at Bahal excavated?',
      options: ['Girna', 'Narmada', 'Ganga', 'Yamuna'],
      expectedAnswer: 'Girna',
      hint: 'A major tributary of the Tapi in Jalgaon.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Bahal',
      prompt: 'In which taluka of Jalgaon district is Bahal located?',
      expectedAnswer: 'Chalisgaon',
      hint: 'Southernmost taluka of Jalgaon district.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Temple of Changdev, Changdev',
    slug: 'changdev-temple-muktainagar',
    city: 'Changdev',
    taluka: 'Muktainagar',
    district: 'Jalgaon',
    latitude: 21.0754,
    longitude: 76.0001,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE (Yadava Period)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Stone Temple',
    historicalSignificance:
        'Associated with the 13th-century yogi-saint Changdev at the Tapi-Purna river confluence.',
    description:
        'ASI-protected medieval stone temple of Changdev at the confluence of the Tapi and Purna rivers in Muktainagar taluka.',
    quiz: RegionalQuizSeed(
      title: 'Confluence at Changdev',
      prompt:
          'The Temple of Changdev stands at the confluence of the Tapi with which river?',
      options: ['Purna', 'Godavari', 'Krishna', 'Koyna'],
      expectedAnswer: 'Purna',
      hint: 'Flows from Vidarbha into Jalgaon.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Changdev',
      prompt:
          'In which taluka of Jalgaon district is Changdev village located?',
      expectedAnswer: 'Muktainagar',
      hint: 'Named after Saint Muktabai.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Temple of Devi & Sambha, Dighi',
    slug: 'devi-sambha-temple-dighi',
    city: 'Dighi',
    taluka: 'Pachora',
    district: 'Jalgaon',
    latitude: 20.4814,
    longitude: 75.1797,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Stone Temple',
    historicalSignificance:
        'ASI-protected twin-shrine medieval temple in Pachora taluka.',
    description:
        'ASI centrally protected medieval Temple of Devi and Sambha at Dighi in Pachora taluka, Jalgaon district.',
    quiz: RegionalQuizSeed(
      title: 'Taluka of Dighi',
      prompt:
          'In which taluka of Jalgaon district is the Temple of Devi and Sambha at Dighi located?',
      options: ['Pachora', 'Muktainagar', 'Raver', 'Amalner'],
      expectedAnswer: 'Pachora',
      hint: 'Central-southern taluka of Jalgaon.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Dighi',
      prompt:
          'In which Maharashtra district is Dighi\'s ASI-protected temple situated?',
      expectedAnswer: 'Jalgaon',
      hint: 'Home to Bahal and Patnadevi.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Maheswara Temple, Patan',
    slug: 'maheswara-temple-patan-jalgaon',
    city: 'Patnadevi',
    taluka: 'Chalisgaon',
    district: 'Jalgaon',
    latitude: 20.3300,
    longitude: 74.9674,
    geofenceRadiusMeters: 200.0,
    era: '12th century CE (Yadava / Nikumbha Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Yadava-Period Stone Temple',
    historicalSignificance:
        'Part of the Patan (Patnadevi) Yadava-era monument group in the Gautala foothills.',
    description:
        'ASI-protected medieval Shiva (Maheswara) temple at Patan (Patnadevi) in Chalisgaon taluka, Jalgaon.',
    quiz: RegionalQuizSeed(
      title: 'Sanctuary Near Patan',
      prompt:
          'The Patan (Patnadevi) monument cluster lies in the foothills of which wildlife sanctuary?',
      options: ['Gautala Autramghat', 'Tadoba', 'Melghat', 'Bhimashankar'],
      expectedAnswer: 'Gautala Autramghat',
      hint: 'Straddles Jalgaon and Chhatrapati Sambhajinagar.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Deity of Maheswara',
      prompt: 'Maheswara is a traditional title of which Hindu deity?',
      expectedAnswer: 'Shiva',
      hint: 'Great Lord (Maha-Ishwara).',
    ),
  ),
  RegionalSiteSeed(
    name: 'Chandika Devi Temple, Patan',
    slug: 'chandika-devi-temple-patan-jalgaon',
    city: 'Patnadevi',
    taluka: 'Chalisgaon',
    district: 'Jalgaon',
    latitude: 20.3305,
    longitude: 74.9679,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Stone Temple & Inscription',
    historicalSignificance:
        'Famous 1207 CE stone inscription recording the lineage of astronomer Bhaskaracharya.',
    description:
        'ASI-protected Chandika Devi Temple at Patnadevi, renowned for its 1207 CE inscription honoring mathematician Bhaskaracharya.',
    quiz: RegionalQuizSeed(
      title: 'Astronomer Honored at Patan',
      prompt:
          'The 1207 CE inscription at Chandika Devi Temple in Patan records a matha founded in honor of which mathematician?',
      options: ['Bhaskaracharya', 'Aryabhata', 'Ramanujan', 'Brahmagupta'],
      expectedAnswer: 'Bhaskaracharya',
      hint: 'Author of Lilavati and Siddhanta Shiromani.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Patnadevi',
      prompt: 'In which taluka of Jalgaon district is Patnadevi located?',
      expectedAnswer: 'Chalisgaon',
      hint: 'Same taluka as Bahal.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Nag-Arjun Temple, Patan',
    slug: 'nag-arjun-temple-patan-jalgaon',
    city: 'Patnadevi',
    taluka: 'Chalisgaon',
    district: 'Jalgaon',
    latitude: 20.3296,
    longitude: 74.9669,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Medieval Stone Shrine',
    historicalSignificance:
        'ASI-protected medieval shrine within the Patan (Patnadevi) heritage complex.',
    description:
        'ASI centrally protected ancient Nag-Arjun Temple in the Patan monument cluster, Chalisgaon taluka.',
    quiz: RegionalQuizSeed(
      title: 'Monument Cluster of Nag-Arjun',
      prompt:
          'Nag-Arjun Temple belongs to which ASI-protected monument cluster in Chalisgaon taluka?',
      options: ['Patan (Patnadevi)', 'Balsane', 'Sinnar', 'Toka'],
      expectedAnswer: 'Patan (Patnadevi)',
      hint: 'In Jalgaon district.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'District of Nag-Arjun Temple',
      prompt:
          'Which district of Maharashtra hosts the Nag-Arjun Temple of Patan?',
      expectedAnswer: 'Jalgaon',
      hint: 'Eastern Khandesh district.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Shringar Chavdi, Patan',
    slug: 'shringar-chavdi-patan-jalgaon',
    city: 'Patnadevi',
    taluka: 'Chalisgaon',
    district: 'Jalgaon',
    latitude: 20.3302,
    longitude: 74.9666,
    geofenceRadiusMeters: 200.0,
    era: '12th-13th century CE (Yadava Era)',
    category: 'historic_structure',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Ornate Pillared Stone Pavilion',
    historicalSignificance:
        'Intricately carved open-pillared Yadava stone structure in the Patan monument group.',
    description:
        'ASI-protected medieval carved stone pavilion known as Shringar Chavdi in the Patan monument group, Jalgaon.',
    quiz: RegionalQuizSeed(
      title: 'Architecture of Shringar Chavdi',
      prompt:
          'Shringar Chavdi at Patan is best known for what architectural feature?',
      options: [
        'Intricately carved stone pillars',
        'Brick minarets',
        'Wooden dome',
        'Iron suspension bridge',
      ],
      expectedAnswer: 'Intricately carved stone pillars',
      hint: 'Typical of Yadava-era mandapas.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Era of Shringar Chavdi',
      prompt:
          'Under which medieval Deccan dynasty did the Patan monument group including Shringar Chavdi flourish?',
      expectedAnswer: 'Yadava',
      hint: 'Ruled from Devagiri.',
    ),
  ),
  RegionalSiteSeed(
    name: 'Mahadev Temple, Sangameshwar',
    slug: 'mahadev-temple-sangameshwar-jalgaon',
    city: 'Sangameshwar',
    taluka: 'Pachora',
    district: 'Jalgaon',
    latitude: 20.5795,
    longitude: 75.2026,
    geofenceRadiusMeters: 200.0,
    era: 'Medieval (Yadava Era)',
    category: 'temple',
    protectionCategory: 'ASI Centrally Protected',
    sourceReference: _asi,
    architecturalStyle: 'Hemadpanti Stone Temple',
    historicalSignificance:
        'ASI-protected medieval Shiva temple located near a local river confluence.',
    description:
        'ASI centrally protected medieval Mahadev Temple at Sangameshwar in Pachora taluka, Jalgaon district.',
    quiz: RegionalQuizSeed(
      title: 'Meaning of Sangameshwar',
      prompt:
          'What geographical feature does the place name "Sangameshwar" typically signify?',
      options: [
        'Confluence of rivers',
        'Desert oasis',
        'Glacial peak',
        'Coral reef',
      ],
      expectedAnswer: 'Confluence of rivers',
      hint: '"Sangam" means meeting/confluence.',
    ),
    riddle: RegionalRiddleSeed(
      title: 'Taluka of Sangameshwar',
      prompt:
          'In which taluka of Jalgaon district is this ASI-protected Mahadev Temple located?',
      expectedAnswer: 'Pachora',
      hint: 'Same taluka as Dighi.',
    ),
  ),
];
