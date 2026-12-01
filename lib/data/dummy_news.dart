import 'package:aho_news/models/news.dart';

/// Daftar kategori untuk filter. 'All' menampilkan semua berita.
const List<String> newsCategories = [
  'All',
  'Politics',
  'Sports',
  'Technology',
  'Business',
  'Health',
];

const List<News> dummyNews = [
  News(
    id: 1,
    title: 'Parliament passes new budget bill after marathon debate',
    category: 'Politics',
    author: 'Rina Wulandari',
    imageUrl: 'https://picsum.photos/seed/news1/600/400',
    timeAgo: '2 hrs ago',
    content:
        'Lawmakers approved the national budget bill late on Thursday night after more than twelve hours of debate. The bill passed with a comfortable majority, although several members raised concerns about spending on infrastructure.\n\n'
        'The finance minister said the budget focuses on education, public health, and job creation. Opposition members asked the government to publish quarterly reports so citizens can track how the money is used.\n\n'
        'The bill now moves to the president\'s desk, where it is expected to be signed into law next week.',
  ),
  News(
    id: 2,
    title: 'Regional leaders agree on joint climate declaration',
    category: 'Politics',
    author: 'Budi Santoso',
    imageUrl: 'https://picsum.photos/seed/news2/600/400',
    timeAgo: '4 hrs ago',
    content:
        'Leaders from six neighboring regions signed a joint declaration on Monday, pledging to cut emissions and protect coastal areas.\n\n'
        'The agreement includes shared funding for mangrove restoration and a plan to expand public transport networks over the next five years.\n\n'
        'Environmental groups welcomed the move but urged leaders to set clear deadlines and publish progress every year.',
  ),
  News(
    id: 3,
    title: 'Underdogs stun league leaders in last-minute thriller',
    category: 'Sports',
    author: 'Dimas Pratama',
    imageUrl: 'https://picsum.photos/seed/news3/600/400',
    timeAgo: '5 hrs ago',
    content:
        'A last-minute goal gave the underdogs a 2-1 win over the league leaders on Saturday night, shocking a packed stadium.\n\n'
        'The winning goal came in the 89th minute after a long throw-in found the substitute unmarked near the far post. The coach praised his players for staying calm under pressure.\n\n'
        'The result tightens the title race, with just three points separating the top four teams.',
  ),
  News(
    id: 4,
    title: 'Young sprinter breaks national record at city games',
    category: 'Sports',
    author: 'Sari Anggraini',
    imageUrl: 'https://picsum.photos/seed/news4/600/400',
    timeAgo: '8 hrs ago',
    content:
        'An eighteen-year-old sprinter shaved two tenths of a second off the national record in the 100 meters at the city games on Sunday.\n\n'
        'She said months of early-morning training and a new running technique made the difference. Officials confirmed that the time will be sent for ratification.\n\n'
        'Coaches say she is now a strong candidate for the upcoming regional championship.',
  ),
  News(
    id: 5,
    title: 'Startup unveils pocket-sized AI translator for travelers',
    category: 'Technology',
    author: 'Andre Kusuma',
    imageUrl: 'https://picsum.photos/seed/news5/600/400',
    timeAgo: '1 day ago',
    content:
        'A local startup revealed a pocket-sized translator on Tuesday that can convert speech between twenty languages without needing an internet connection.\n\n'
        'The device is about the size of a matchbox and runs for two days on a single charge. Early testers said it handled everyday conversation well, though it struggled with strong regional accents.\n\n'
        'The company plans to start selling the device early next year.',
  ),
  News(
    id: 6,
    title: 'New battery design promises a week of phone use',
    category: 'Technology',
    author: 'Maya Putri',
    imageUrl: 'https://picsum.photos/seed/news6/600/400',
    timeAgo: '1 day ago',
    content:
        'Researchers have developed a new battery design that could let a smartphone run for up to a week on a single charge.\n\n'
        'The design replaces a key material inside the battery with a more stable alternative, which also reduces the risk of overheating. Lab tests showed little loss in capacity after one thousand charge cycles.\n\n'
        'The team says it is now talking with manufacturers about testing the battery in real devices.',
  ),
  News(
    id: 7,
    title: 'Local coffee chain expands to ten new cities',
    category: 'Business',
    author: 'Hendra Wijaya',
    imageUrl: 'https://picsum.photos/seed/news7/600/400',
    timeAgo: '2 days ago',
    content:
        'A local coffee chain announced plans to open stores in ten new cities over the next year, adding about three hundred jobs.\n\n'
        'The founder said the company will keep sourcing beans directly from small farmers and will introduce a loyalty program in its mobile app.\n\n'
        'Analysts say the expansion reflects growing demand for specialty coffee among young professionals.',
  ),
  News(
    id: 8,
    title: 'Stock markets rally as inflation cools',
    category: 'Business',
    author: 'Lina Marlina',
    imageUrl: 'https://picsum.photos/seed/news8/600/400',
    timeAgo: '2 days ago',
    content:
        'Stock markets climbed on Wednesday after new data showed inflation easing for the third month in a row.\n\n'
        'Investors were encouraged by signs that central banks may slow the pace of interest rate increases. Technology and banking shares led the gains.\n\n'
        'Economists cautioned that the recovery could be uneven and advised investors to stay diversified.',
  ),
  News(
    id: 9,
    title: 'Study links daily walking to better sleep quality',
    category: 'Health',
    author: 'Dr. Fajar Nugroho',
    imageUrl: 'https://picsum.photos/seed/news9/600/400',
    timeAgo: '3 days ago',
    content:
        'A new study of two thousand adults found that people who walked at least thirty minutes a day reported better sleep quality than those who did not.\n\n'
        'Participants who walked in the morning fell asleep faster and woke up less often during the night. Researchers believe regular movement helps regulate the body\'s internal clock.\n\n'
        'Doctors say a daily walk is a simple, low-cost habit that can support overall health, but it is not a replacement for medical treatment of sleep disorders.',
  ),
  News(
    id: 10,
    title: 'Hospitals launch free health screening program this month',
    category: 'Health',
    author: 'Citra Dewi',
    imageUrl: 'https://picsum.photos/seed/news10/600/400',
    timeAgo: '3 days ago',
    content:
        'Public hospitals across the region will offer free health screenings throughout this month, covering blood pressure, blood sugar, and cholesterol checks.\n\n'
        'Residents over the age of thirty are encouraged to register online or visit the nearest hospital with their ID card. No appointment is needed on weekends.\n\n'
        'Health officials say early detection is the best way to prevent serious illness and reduce long-term costs.',
  ),
];
