import 'package:flutter/material.dart';

class SearchScreen extends StatefulWidget {
  @override
  _SearchScreenState createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _allSkills = [
    {
      'name': 'Flutter Development',
      'icon': '📱',
      'learners': 234,
      'teachers': 45,
      'rating': 4.9,
      'level': 'Intermediate',
      'duration': '8 weeks',
      'sessions': 24,
      'description': 'Learn to build beautiful cross-platform mobile apps using Flutter and Dart. Covers widgets, state management, Firebase integration, and app deployment.',
      'topics': ['Widgets', 'State Management', 'Firebase', 'UI Design', 'API Integration'],
      'teachersList': [
        {'name': 'Ahmed Khan', 'rating': '⭐ 4.9', 'sessions': '45 sessions', 'avatar': 'A'},
        {'name': 'Bilal Siddiqui', 'rating': '⭐ 4.8', 'sessions': '32 sessions', 'avatar': 'B'},
        {'name': 'Fatima Hassan', 'rating': '⭐ 4.7', 'sessions': '28 sessions', 'avatar': 'F'},
      ]
    },
    {
      'name': 'Graphic Design',
      'icon': '🎨',
      'learners': 567,
      'teachers': 89,
      'rating': 4.8,
      'level': 'Beginner',
      'duration': '6 weeks',
      'sessions': 18,
      'description': 'Master the art of visual communication. Learn color theory, typography, layout design, and tools like Figma and Adobe Illustrator.',
      'topics': ['Color Theory', 'Typography', 'Figma', 'Logo Design', 'Branding'],
      'teachersList': [
        {'name': 'Sana Ali', 'rating': '⭐ 4.9', 'sessions': '38 sessions', 'avatar': 'S'},
        {'name': 'Omar Riaz', 'rating': '⭐ 4.7', 'sessions': '25 sessions', 'avatar': 'O'},
        {'name': 'Zara Khan', 'rating': '⭐ 4.8', 'sessions': '30 sessions', 'avatar': 'Z'},
      ]
    },
    {
      'name': 'Python Programming',
      'icon': '🐍',
      'learners': 890,
      'teachers': 120,
      'rating': 4.7,
      'level': 'Beginner',
      'duration': '10 weeks',
      'sessions': 30,
      'description': 'Start your coding journey with Python. Learn variables, loops, functions, OOP, and build real-world projects.',
      'topics': ['Basics', 'Functions', 'OOP', 'File Handling', 'Projects'],
      'teachersList': [
        {'name': 'Ali Raza', 'rating': '⭐ 4.8', 'sessions': '50 sessions', 'avatar': 'A'},
        {'name': 'Sarah Ahmed', 'rating': '⭐ 4.9', 'sessions': '42 sessions', 'avatar': 'S'},
      ]
    },
    {
      'name': 'Canva Design',
      'icon': '🖼️',
      'learners': 345,
      'teachers': 67,
      'rating': 4.6,
      'level': 'Beginner',
      'duration': '4 weeks',
      'sessions': 12,
      'description': 'Create stunning designs easily with Canva. Perfect for social media, presentations, and marketing materials.',
      'topics': ['Templates', 'Social Media', 'Presentations', 'Brand Kit', 'Animation'],
      'teachersList': [
        {'name': 'Hira Khan', 'rating': '⭐ 4.7', 'sessions': '20 sessions', 'avatar': 'H'},
      ]
    },
    {
      'name': 'Video Editing',
      'icon': '🎬',
      'learners': 456,
      'teachers': 78,
      'rating': 4.8,
      'level': 'Intermediate',
      'duration': '8 weeks',
      'sessions': 24,
      'description': 'Learn professional video editing using CapCut and Premiere Pro. From basic cuts to advanced effects.',
      'topics': ['Timeline', 'Transitions', 'Effects', 'Audio', 'Color Grading'],
      'teachersList': [
        {'name': 'Hamza Ali', 'rating': '⭐ 4.9', 'sessions': '35 sessions', 'avatar': 'H'},
      ]
    },
    {
      'name': 'Cooking',
      'icon': '🍳',
      'learners': 234,
      'teachers': 34,
      'rating': 4.9,
      'level': 'All Levels',
      'duration': '6 weeks',
      'sessions': 18,
      'description': 'Learn delicious Pakistani and international cuisine. From basic recipes to restaurant-style dishes.',
      'topics': ['Pakistani', 'Chinese', 'Baking', 'BBQ', 'Desserts'],
      'teachersList': [
        {'name': 'Sana Ali', 'rating': '⭐ 4.9', 'sessions': '40 sessions', 'avatar': 'S'},
      ]
    },
    {
      'name': 'English Speaking',
      'icon': '🗣️',
      'learners': 678,
      'teachers': 90,
      'rating': 4.7,
      'level': 'Beginner',
      'duration': '12 weeks',
      'sessions': 36,
      'description': 'Improve your English speaking and communication skills. Practice with native speakers.',
      'topics': ['Grammar', 'Vocabulary', 'Speaking', 'Listening', 'Writing'],
      'teachersList': [
        {'name': 'Sir John', 'rating': '⭐ 4.8', 'sessions': '60 sessions', 'avatar': 'J'},
      ]
    },
    {
      'name': 'UI/UX Design',
      'icon': '📐',
      'learners': 345,
      'teachers': 56,
      'rating': 4.8,
      'level': 'Intermediate',
      'duration': '8 weeks',
      'sessions': 24,
      'description': 'Design user-friendly interfaces. Learn user research, wireframing, prototyping, and usability testing.',
      'topics': ['Wireframing', 'Prototyping', 'Figma', 'User Research', 'Testing'],
      'teachersList': [
        {'name': 'Zain Malik', 'rating': '⭐ 4.9', 'sessions': '28 sessions', 'avatar': 'Z'},
      ]
    },
    {
      'name': 'Excel',
      'icon': '📊',
      'learners': 456,
      'teachers': 67,
      'rating': 4.6,
      'level': 'Beginner',
      'duration': '4 weeks',
      'sessions': 12,
      'description': 'Master Excel from basics to advanced. Formulas, Pivot Tables, Charts, and Data Analysis.',
      'topics': ['Formulas', 'Pivot Tables', 'Charts', 'VLOOKUP', 'Macros'],
      'teachersList': [
        {'name': 'Nadia Khan', 'rating': '⭐ 4.7', 'sessions': '25 sessions', 'avatar': 'N'},
      ]
    },
    {
      'name': 'Photography',
      'icon': '📸',
      'learners': 234,
      'teachers': 45,
      'rating': 4.9,
      'level': 'All Levels',
      'duration': '6 weeks',
      'sessions': 18,
      'description': 'Capture stunning photos with any camera. Learn composition, lighting, editing, and more.',
      'topics': ['Composition', 'Lighting', 'Portrait', 'Landscape', 'Editing'],
      'teachersList': [
        {'name': 'Harris Khan', 'rating': '⭐ 4.8', 'sessions': '22 sessions', 'avatar': 'H'},
      ]
    },
  ];

  List<Map<String, dynamic>> _filteredSkills = [];
  List<String> _recentSearches = ['Flutter', 'Graphic Design', 'Canva'];

  @override
  void initState() {
    super.initState();
    _filteredSkills = _allSkills;
  }

  void _onSearch(String query) {
    setState(() {
      if (query.isEmpty) {
        _filteredSkills = _allSkills;
      } else {
        _filteredSkills = _allSkills
            .where((s) => s['name'].toString().toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        title: Text('Search Skills', style: TextStyle(fontWeight: FontWeight.w600)),
      ),
      body: Column(
        children: [
          // Search Bar
          Container(
            padding: EdgeInsets.all(16),
            color: Color(0xFF6C63FF),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearch,
              decoration: InputDecoration(
                hintText: 'Search for a skill...',
                prefixIcon: Icon(Icons.search, color: Color(0xFF6C63FF)),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(Icons.clear, color: Colors.grey),
                        onPressed: () {
                          _searchController.clear();
                          _onSearch('');
                        },
                      )
                    : null,
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
                contentPadding: EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Recent Searches
                  if (_searchController.text.isEmpty && _recentSearches.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('🕐 Recent Searches',
                                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
                              TextButton(onPressed: () => setState(() => _recentSearches.clear()), child: Text('Clear All')),
                            ],
                          ),
                          SizedBox(height: 8),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: _recentSearches.map((search) {
                              return Chip(
                                label: Text(search),
                                backgroundColor: Color(0xFFF0EFFF),
                                labelStyle: TextStyle(color: Color(0xFF6C63FF), fontSize: 13),
                                deleteIcon: Icon(Icons.close, size: 16, color: Color(0xFF6C63FF)),
                                onDeleted: () => setState(() => _recentSearches.remove(search)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                              );
                            }).toList(),
                          ),
                        ],
                      ),
                    ),

                  // Trending Section
                  if (_searchController.text.isEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text('🔥 Trending Skills',
                          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
                    ),

                  // Results Count
                  if (_searchController.text.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Text('${_filteredSkills.length} skills found',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
                    ),

                  // Skills List
                  if (_filteredSkills.isEmpty)
                    Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.search_off, size: 64, color: Colors.grey.shade300),
                            SizedBox(height: 12),
                            Text('No skills found', style: TextStyle(color: Colors.grey, fontSize: 16)),
                          ],
                        ),
                      ),
                    )
                  else
                    ..._filteredSkills.map((skill) => _buildSkillCard(context, skill)),
                  
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(BuildContext context, Map<String, dynamic> skill) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          if (!_recentSearches.contains(skill['name'])) {
            setState(() {
              _recentSearches.insert(0, skill['name']);
              if (_recentSearches.length > 5) _recentSearches.removeLast();
            });
          }
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => CourseDetailScreen(course: skill),
            ),
          );
        },
        child: Padding(
          padding: EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: Color(0xFFF0EFFF),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(child: Text(skill['icon'], style: TextStyle(fontSize: 26))),
              ),
              SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(skill['name'],
                        style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
                    SizedBox(height: 4),
                    Row(children: [
                      Icon(Icons.star, size: 14, color: Color(0xFFFFC107)),
                      SizedBox(width: 2),
                      Text('${skill['rating']}', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                      SizedBox(width: 8),
                      Text('👤 ${skill['learners']} learners', style: TextStyle(fontSize: 11, color: Colors.grey)),
                    ]),
                    SizedBox(height: 2),
                    Text('🧑‍🏫 ${skill['teachers']} teachers  •  ${skill['level']}',
                        style: TextStyle(fontSize: 11, color: Colors.grey.shade600)),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 18, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }
}

// ================ COURSE DETAIL SCREEN (COMPLETELY FIXED) ================
class CourseDetailScreen extends StatelessWidget {
  final Map<String, dynamic> course;
  const CourseDetailScreen({required this.course});

  void _showTeacherDialog(BuildContext context, Map<String, dynamic> teacher) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [
          CircleAvatar(
            backgroundColor: Color(0xFFF0EFFF),
            radius: 22,
            child: Text(teacher['avatar'], style: TextStyle(color: Color(0xFF6C63FF), fontSize: 18, fontWeight: FontWeight.w700)),
          ),
          SizedBox(width: 12),
          Text(teacher['name'], style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        ]),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(teacher['rating'], style: TextStyle(fontSize: 16, color: Color(0xFFFFC107))),
            SizedBox(height: 8),
            Text('📚 ${teacher['sessions']} completed', style: TextStyle(fontSize: 13)),
            SizedBox(height: 4),
            Text('⭐ Expert in ${course['name']}', style: TextStyle(fontSize: 13)),
            SizedBox(height: 4),
            Text('💬 "Love teaching this course!"', style: TextStyle(fontSize: 13, fontStyle: FontStyle.italic)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Close', style: TextStyle(color: Color(0xFF6C63FF))),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('📅 Session booked with ${teacher['name']}! You earned 25 SkillCoins'),
                  backgroundColor: Color(0xFF20C997),
                  behavior: SnackBarBehavior.floating,
                  duration: Duration(seconds: 2),
                )
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFF20C997),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('📅 Book Session →', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showAllTeachersDialog(BuildContext context) {
    final teachers = course['teachersList'] as List<Map<String, dynamic>>;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('🧑‍🏫 All Teachers', style: TextStyle(fontWeight: FontWeight.w700)),
        content: Container(
          width: double.maxFinite,
          child: ListView.separated(
            shrinkWrap: true,
            itemCount: teachers.length,
            separatorBuilder: (_, __) => Divider(),
            itemBuilder: (ctx, index) {
              final teacher = teachers[index];
              return ListTile(
                leading: CircleAvatar(backgroundColor: Color(0xFFF0EFFF), child: Text(teacher['avatar'], style: TextStyle(color: Color(0xFF6C63FF)))),
                title: Text(teacher['name'], style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: Text('${teacher['rating']}  •  ${teacher['sessions']}'),
                trailing: Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
                onTap: () {
                  Navigator.pop(ctx);
                  _showTeacherDialog(context, teacher);
                },
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Close', style: TextStyle(color: Color(0xFF6C63FF))),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final topics = course['topics'] as List<String>;
    final teachers = course['teachersList'] as List<Map<String, dynamic>>;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        title: Text(course['name'], style: TextStyle(fontWeight: FontWeight.w600)),
        actions: [IconButton(icon: Icon(Icons.share_outlined), onPressed: () {})],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Card
            Container(
              padding: EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: [Color(0xFF6C63FF), Color(0xFF8B83FF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              ),
              child: Column(
                children: [
                  Text(course['icon'], style: TextStyle(fontSize: 60)),
                  SizedBox(height: 12),
                  Text(course['name'], textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w700)),
                  SizedBox(height: 8),
                  Text(course['description'], textAlign: TextAlign.center, style: TextStyle(color: Colors.white70, fontSize: 14, height: 1.5)),
                ],
              ),
            ),

            // Stats Row - Clickable
            Padding(
              padding: EdgeInsets.all(20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('⭐ Rating: ${course['rating']}/5.0'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildInfoChip('⭐', '${course['rating']}', 'Rating'),
                  ),
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('📚 ${course['sessions']} sessions total'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildInfoChip('📚', '${course['sessions']}', 'Sessions'),
                  ),
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('⏰ ${course['duration']} duration'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildInfoChip('⏰', course['duration'], 'Duration'),
                  ),
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('📊 Level: ${course['level']}'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildInfoChip('📊', course['level'], 'Level'),
                  ),
                ],
              ),
            ),

            // Stats Details - Clickable
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('👤 ${course['learners']} learners enrolled'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildStatCard('👤', '${course['learners']}', 'Learners'),
                  ),
                  GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('🧑‍🏫 ${course['teachers']} teachers available'), backgroundColor: Color(0xFF6C63FF))),
                    child: _buildStatCard('🧑‍🏫', '${course['teachers']}', 'Teachers'),
                  ),
                ],
              ),
            ),

            SizedBox(height: 20),

            // Topics
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Text('📋 Topics Covered', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
            ),
            SizedBox(height: 12),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                children: topics.map((topic) {
                  return GestureDetector(
                    onTap: () => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('📖 $topic'), backgroundColor: Color(0xFF6C63FF))),
                    child: Chip(
                      label: Text(topic, style: TextStyle(fontSize: 12)),
                      backgroundColor: Color(0xFFF0EFFF),
                      labelStyle: TextStyle(color: Color(0xFF6C63FF)),
                      avatar: Icon(Icons.check_circle, size: 16, color: Color(0xFF20C997)),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 24),

            // Teachers Section - COMPLETELY FIXED (No textAlign error)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('🧑‍🏫 Top Teachers', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: Color(0xFF1A1A2E))),
                  GestureDetector(
                    onTap: () => _showAllTeachersDialog(context),
                    child: Text('View All', style: TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.w600)),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                itemCount: teachers.length,
                itemBuilder: (context, index) {
                  final teacher = teachers[index];
                  return GestureDetector(
                    onTap: () => _showTeacherDialog(context, teacher),
                    child: Container(
                      width: 130,
                      margin: EdgeInsets.symmetric(horizontal: 4),
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Color(0xFFEEEEEE)),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 20,
                            backgroundColor: Color(0xFFF0EFFF),
                            child: Text(
                              teacher['avatar'],
                              style: TextStyle(color: Color(0xFF6C63FF), fontWeight: FontWeight.w700, fontSize: 18)
                            )
                          ),
                          SizedBox(height: 8),
                          Text(
                            teacher['name'],
                            textAlign: TextAlign.center,
                            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 12)
                          ),
                          SizedBox(height: 2),
                          Text(teacher['rating'], style: TextStyle(fontSize: 10, color: Color(0xFFFFC107))),
                          Text(teacher['sessions'], style: TextStyle(fontSize: 10, color: Colors.grey)),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoChip(String emoji, String value, String label) {
    return Column(children: [
      Text(emoji, style: TextStyle(fontSize: 22)),
      SizedBox(height: 4),
      Text(value, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: Color(0xFF1A1A2E))),
      Text(label, style: TextStyle(fontSize: 11, color: Colors.grey)),
    ]);
  }

  Widget _buildStatCard(String emoji, String value, String label) {
    return Container(
      width: 140,
      padding: EdgeInsets.all(14),
      decoration: BoxDecoration(color: Color(0xFFF8F9FA), borderRadius: BorderRadius.circular(14)),
      child: Row(children: [
        Text(emoji, style: TextStyle(fontSize: 24)),
        SizedBox(width: 10),
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(value, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 18, color: Color(0xFF6C63FF))),
          Text(label, style: TextStyle(fontSize: 12, color: Colors.grey)),
        ]),
      ]),
    );
  }
}