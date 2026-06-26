import 'package:flutter/material.dart';

// ─── MOOD MODEL ───────────────────────────────────────────────────────────────
class Mood {
  final String emoji;
  final String label;
  final String message;
  const Mood(this.emoji, this.label, this.message);
}

const List<Mood> moods = [
  Mood('😊', 'Happy', 'Pinned! Campus thanks you!'),
  Mood('😔', 'Sad', 'Sending you a virtual hug 💜'),
  Mood('😤', 'Stressed', 'Hang in there! Check resources below.'),
  Mood('😴', 'Tired', 'Rest up, champ. You deserve it.'),
  Mood('🤩', 'Excited', 'Love the energy! Spreading it to the map!'),
];

// ─── CAMPUS ZONE MODEL ────────────────────────────────────────────────────────
class CampusZone {
  final String emoji;
  final String name;
  final String vibe;
  final int checkins;
  final Color bgColor;
  final Color textColor;
  final Color subColor;
  const CampusZone({
    required this.emoji,
    required this.name,
    required this.vibe,
    required this.checkins,
    required this.bgColor,
    required this.textColor,
    required this.subColor,
  });
}

const List<CampusZone> zones = [
  CampusZone(
    emoji: '😊',
    name: 'Canteen',
    vibe: 'Mostly happy',
    checkins: 42,
    bgColor: Color(0xFFEAF3DE),
    textColor: Color(0xFF27500A),
    subColor: Color(0xFF3B6D11),
  ),
  CampusZone(
    emoji: '😤',
    name: 'Library',
    vibe: 'Stressed',
    checkins: 38,
    bgColor: Color(0xFFFCEBEB),
    textColor: Color(0xFF791F1F),
    subColor: Color(0xFFA32D2D),
  ),
  CampusZone(
    emoji: '😴',
    name: 'Hostel',
    vibe: 'Tired',
    checkins: 29,
    bgColor: Color(0xFFFAEEDA),
    textColor: Color(0xFF633806),
    subColor: Color(0xFF854F0B),
  ),
  CampusZone(
    emoji: '🤩',
    name: 'Grounds',
    vibe: 'Excited',
    checkins: 55,
    bgColor: Color(0xFFE6F1FB),
    textColor: Color(0xFF0C447C),
    subColor: Color(0xFF185FA5),
  ),
];

// ─── FEED MODEL ───────────────────────────────────────────────────────────────
class FeedPost {
  final String emoji;
  final String location;
  final String text;
  final String time;

  const FeedPost(this.emoji, this.location, this.text, this.time);
}

List<FeedPost> posts =
    []; // ─── HOME PAGE ────────────────────────────────────────────────────────────────

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedMoodIndex = -1; // -1 means none selected yet
  int selectedTabIndex = 0;
  int selectedZoneIndex = -1;
  String selectedMood = '';
  String noteText = '';
  String _getGreeting() {
    final hour = DateTime.now().hour;

    if (hour < 12) {
      return 'Good morning, Shamil 👋';
    } else if (hour < 17) {
      return 'Good afternoon, Shamil ☀️';
    } else {
      return 'Good evening, Shamil 🌙';
    }
  }

  static const purpleDark = Color(0xFF7F77DD);
  static const purpleLight = Color(0xFFEEEDFE);
  static const purpleMid = Color(0xFFCECBF6);
  static const purpleDeep = Color(0xFF3C3489);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            // ── Scrollable content ──
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildHeader(),
                    const SizedBox(height: 16),
                    _buildHeatmap(),
                    const SizedBox(height: 16),
                    _buildQuote(),
                    const SizedBox(height: 16),
                    _buildFeed(),
                    const SizedBox(height: 16),
                    _buildResources(),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            // ── Bottom nav ──
            _buildBottomNav(),
          ],
        ),
      ),
    );
  }

  // ─── HEADER + MOOD CHECK-IN ─────────────────────────────────────────────────
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: purpleDark,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Greeting row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}',
                    style: const TextStyle(color: purpleMid, fontSize: 12),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _getGreeting(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              // Avatar circle
              CircleAvatar(
                radius: 20,
                backgroundColor: const Color(0xFFAFA9EC),
                child: const Text(
                  'S',
                  style: TextStyle(
                    color: purpleDeep,
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Mood check-in box
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'How are you feeling right now?',
                  style: TextStyle(color: purpleLight, fontSize: 12),
                ),
                const SizedBox(height: 10),

                // Emoji buttons row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(moods.length, (i) {
                    final isSelected = selectedMoodIndex == i;
                    return GestureDetector(
                      onTap: () => setState(() => selectedMoodIndex = i),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isSelected ? 58 : 52,
                        padding: EdgeInsets.symmetric(
                          vertical: isSelected ? 12 : 8,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.white.withOpacity(0.35)
                              : Colors.white.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? Colors.white.withOpacity(0.7)
                                : Colors.white.withOpacity(0.2),
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              moods[i].emoji,
                              style: const TextStyle(fontSize: 22),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              moods[i].label,
                              style: const TextStyle(
                                color: purpleLight,
                                fontSize: 10,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),

                // Feedback message after selection
                if (selectedMoodIndex >= 0) ...[
                  const SizedBox(height: 10),
                  Text(
                    moods[selectedMoodIndex].message,
                    style: const TextStyle(color: purpleMid, fontSize: 11),
                    textAlign: TextAlign.center,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ─── CAMPUS HEATMAP ─────────────────────────────────────────────────────────
  Widget _buildHeatmap() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.location_on, color: purpleDark, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Campus mood map',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFEAF3DE),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'Live',
                  style: TextStyle(fontSize: 11, color: Color(0xFF3B6D11)),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // 2x2 grid using GridView
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true, // important inside SingleChildScrollView
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1.6,
            children: List.generate(
              zones.length,
              (index) => _buildZoneCard(zones[index], index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildZoneCard(CampusZone zone, int index) {
    final isSelected = selectedZoneIndex == index;

    return GestureDetector(
      onTap: () async {
        setState(() {
          selectedZoneIndex = index;
        });

        await showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (context) {
            return StatefulBuilder(
              builder: (context, setSheetState) {
                return Container(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        zone.name,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 10),

                      const Text('How are you feeling here?'),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '🟢 Positive',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('😊 Happy'),
                            selected: selectedMood == 'Happy',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Happy';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('🤩 Excited'),
                            selected: selectedMood == 'Excited',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Excited';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('😌 Relaxed'),
                            selected: selectedMood == 'Relaxed',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Relaxed';
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '🟡 Neutral',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('😕 Confused'),
                            selected: selectedMood == 'Confused',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Confused';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('☕ Need Coffee'),
                            selected: selectedMood == 'Need Coffee',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Need Coffee';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('🫠 Numbness'),
                            selected: selectedMood == 'Numbness',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Numbness';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('💀 Surviving'),
                            selected: selectedMood == 'Surviving',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Surviving';
                              });
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '🔴 Negative',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          ChoiceChip(
                            label: const Text('😔 Sad'),
                            selected: selectedMood == 'Sad',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Sad';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('😤 Stressed'),
                            selected: selectedMood == 'Stressed',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Stressed';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('😴 Tired'),
                            selected: selectedMood == 'Tired',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Tired';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('😡 Angry'),
                            selected: selectedMood == 'Angry',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Angry';
                              });
                            },
                          ),

                          ChoiceChip(
                            label: const Text('🥺 Lonely'),
                            selected: selectedMood == 'Lonely',
                            onSelected: (value) {
                              setSheetState(() {
                                selectedMood = 'Lonely';
                              });
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      GestureDetector(
                        onTap: () async {
                          final controller = TextEditingController(
                            text: noteText,
                          );

                          final result = await showDialog<String>(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                title: const Text('Add Note'),
                                content: TextField(
                                  controller: controller,
                                  maxLength: 100,
                                  maxLines: 4,
                                  decoration: const InputDecoration(
                                    hintText: 'Type your note...',
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      Navigator.pop(context, controller.text);
                                    },
                                    child: const Text('OK'),
                                  ),
                                ],
                              );
                            },
                          );

                          if (result != null) {
                            setSheetState(() {
                              noteText = result;
                            });
                          }
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.grey.shade300),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '📝 Optional Note',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                noteText.isEmpty
                                    ? 'Tap to add a note...'
                                    : noteText,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: noteText.isEmpty
                                      ? Colors.grey
                                      : Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6C63FF),
                            foregroundColor: Colors.white,
                          ),
                          onPressed: selectedMood.isEmpty
                              ? null
                              : () {
                                  if (noteText.trim().isNotEmpty) {
                                    posts.insert(
                                      0,
                                      FeedPost(
                                        selectedMood == 'Happy'
                                            ? '😊'
                                            : selectedMood == 'Excited'
                                            ? '🤩'
                                            : selectedMood == 'Relaxed'
                                            ? '😌'
                                            : selectedMood == 'Confused'
                                            ? '😕'
                                            : selectedMood == 'Need Coffee'
                                            ? '☕'
                                            : selectedMood == 'Numbness'
                                            ? '🫠'
                                            : selectedMood == 'Surviving'
                                            ? '💀'
                                            : selectedMood == 'Sad'
                                            ? '😔'
                                            : selectedMood == 'Stressed'
                                            ? '😤'
                                            : selectedMood == 'Tired'
                                            ? '😴'
                                            : selectedMood == 'Angry'
                                            ? '😡'
                                            : '🥺',
                                        zone.name,
                                        noteText,
                                        'Just now',
                                      ),
                                    );
                                  }

                                  Navigator.pop(context);

                                  setState(() {});

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text(
                                        'Checked in at ${zone.name} with mood $selectedMood',
                                      ),
                                    ),
                                  );
                                },
                          child: const Text('Check In'),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          },
        );
        setState(() {
          selectedZoneIndex = -1;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        transform: isSelected
            ? (Matrix4.identity()..scale(1.05))
            : Matrix4.identity(),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: zone.bgColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: zone.subColor.withOpacity(isSelected ? 0.8 : 0.4),
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: zone.subColor.withOpacity(0.25),
                    blurRadius: 10,
                    spreadRadius: 2,
                  ),
                ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              zone.name,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: zone.textColor,
              ),
            ),
            Text(
              '${zone.vibe} · ${zone.checkins} checkins',
              style: TextStyle(fontSize: 10, color: zone.subColor),
            ),
          ],
        ),
      ),
    );
  }

  // ─── QUOTE OF THE DAY ───────────────────────────────────────────────────────
  Widget _buildQuote() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFFEEEDFE),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFCECBF6)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            Text(
              'QUOTE OF THE DAY',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w500,
                color: Color(0xFF534AB7),
                letterSpacing: 0.5,
              ),
            ),
            SizedBox(height: 6),
            Text(
              '"Your feelings are valid. Even on the hard days, you belong here."',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF3C3489),
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── COMMUNITY FEED ─────────────────────────────────────────────────────────
  Widget _buildFeed() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.chat_bubble_outline, color: purpleDark, size: 16),
                  SizedBox(width: 4),
                  Text(
                    'Campus feed',
                    style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                  ),
                ],
              ),
              const Text(
                'See all',
                style: TextStyle(fontSize: 12, color: Color(0xFF534AB7)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...posts.map((post) => _buildFeedCard(post)),
        ],
      ),
    );
  }

  Widget _buildFeedCard(FeedPost post) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Anonymous · ${post.location} · ${post.time}',
                style: const TextStyle(fontSize: 11, color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            post.text,
            style: const TextStyle(fontSize: 13, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // ─── CAMPUS RESOURCES ───────────────────────────────────────────────────────
  Widget _buildResources() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.favorite_outline,
                  color: Color(0xFFD4537E),
                  size: 16,
                ),
                SizedBox(width: 4),
                Text(
                  'Campus resources',
                  style: TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildResourceTile(
                  Icons.phone_outlined,
                  'Counseling',
                  const Color(0xFFFBEAF0),
                  const Color(0xFF993556),
                ),
                const SizedBox(width: 8),
                _buildResourceTile(
                  Icons.menu_book_outlined,
                  'Self-help',
                  const Color(0xFFEAF3DE),
                  const Color(0xFF3B6D11),
                ),
                const SizedBox(width: 8),
                _buildResourceTile(
                  Icons.group_outlined,
                  'Groups',
                  const Color(0xFFE6F1FB),
                  const Color(0xFF185FA5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResourceTile(
    IconData icon,
    String label,
    Color bg,
    Color iconColor,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(icon, color: iconColor, size: 22),
            const SizedBox(height: 4),
            Text(label, style: TextStyle(fontSize: 11, color: iconColor)),
          ],
        ),
      ),
    );
  }

  // ─── BOTTOM NAVIGATION ──────────────────────────────────────────────────────
  Widget _buildBottomNav() {
    final tabs = [
      {'icon': Icons.home_outlined, 'label': 'Home'},
      {'icon': Icons.map_outlined, 'label': 'Map'},
      {'icon': Icons.chat_bubble_outline, 'label': 'Feed'},
      {'icon': Icons.person_outline, 'label': 'Profile'},
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(tabs.length, (i) {
          final isActive = selectedTabIndex == i;
          return GestureDetector(
            onTap: () => setState(() => selectedTabIndex = i),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  tabs[i]['icon'] as IconData,
                  size: 22,
                  color: isActive ? purpleDark : Colors.grey,
                ),
                const SizedBox(height: 2),
                Text(
                  tabs[i]['label'] as String,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: isActive ? FontWeight.w500 : FontWeight.normal,
                    color: isActive ? purpleDark : Colors.grey,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}
