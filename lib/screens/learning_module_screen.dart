import 'package:flutter/material.dart';

class LearningModuleScreen extends StatefulWidget {
  const LearningModuleScreen({super.key});

  @override
  State<LearningModuleScreen> createState() => _LearningModuleScreenState();
}

class _LearningModuleScreenState extends State<LearningModuleScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _learningStreak = 7;
  List<Map<String, dynamic>> _completedLessons = [];
  List<Map<String, dynamic>> _inProgressLessons = [];
  List<Map<String, dynamic>> _availableLessons = [];
  List<Map<String, dynamic>> _badges = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadLearningData();
  }

  void _loadLearningData() {
    // Mock data for learning modules
    _completedLessons = [
      {
        "id": 1,
        "title": "CPR Basics",
        "description": "Learn how to perform CPR on adults, children, and infants",
        "duration": "15 min",
        "completed": true,
        "badge": "CPR Ready",
        "icon": Icons.emergency,
        "color": Colors.red,
      },
      {
        "id": 2,
        "title": "Choking Response",
        "description": "How to help someone who is choking using the Heimlich maneuver",
        "duration": "10 min",
        "completed": true,
        "badge": "First Aid Ready",
        "icon": Icons.airline_seat_recline_normal,
        "color": Colors.orange,
      },
      {
        "id": 3,
        "title": "Bleeding Control",
        "description": "Stop severe bleeding using direct pressure and tourniquets",
        "duration": "12 min",
        "completed": true,
        "badge": "Emergency Ready",
        "icon": Icons.healing,
        "color": Colors.redAccent,
      },
    ];

    _inProgressLessons = [
      {
        "id": 4,
        "title": "Accident Response",
        "description": "How to safely respond to road accidents and other emergencies",
        "duration": "20 min",
        "completed": false,
        "progress": 0.6,
        "icon": Icons.car_crash,
        "color": Colors.blue,
      },
      {
        "id": 5,
        "title": "Fire Safety",
        "description": "Learn fire prevention and evacuation procedures",
        "duration": "18 min",
        "completed": false,
        "progress": 0.3,
        "icon": Icons.local_fire_department,
        "color": Colors.orange,
      },
    ];

    _availableLessons = [
      {
        "id": 6,
        "title": "Stroke Detection",
        "description": "Recognize stroke symptoms using the FAST method",
        "duration": "8 min",
        "completed": false,
        "icon": Icons.health_and_safety,
        "color": Colors.green,
      },
      {
        "id": 7,
        "title": "Burn Treatment",
        "description": "Proper first aid for different types of burns",
        "duration": "14 min",
        "completed": false,
        "icon": Icons.whatshot,
        "color": Colors.deepOrange,
      },
      {
        "id": 8,
        "title": "Poison Response",
        "description": "How to respond to poisoning emergencies",
        "duration": "16 min",
        "completed": false,
        "icon": Icons.warning,
        "color": Colors.purple,
      },
      {
        "id": 9,
        "title": "Allergic Reactions",
        "description": "Recognize and treat severe allergic reactions",
        "duration": "12 min",
        "completed": false,
        "icon": Icons.medication,
        "color": Colors.pink,
      },
    ];

    _badges = [
      {
        "title": "CPR Ready",
        "description": "Completed CPR training",
        "icon": Icons.emergency,
        "color": Colors.red,
        "earned": true,
      },
      {
        "title": "First Aid Ready",
        "description": "Completed basic first aid training",
        "icon": Icons.medical_services,
        "color": Colors.blue,
        "earned": true,
      },
      {
        "title": "Emergency Ready",
        "description": "Completed emergency response training",
        "icon": Icons.security,
        "color": Colors.green,
        "earned": true,
      },
      {
        "title": "Daily Learner",
        "description": "7-day learning streak",
        "icon": Icons.local_fire_department,
        "color": Colors.orange,
        "earned": true,
      },
      {
        "title": "Advanced Responder",
        "description": "Complete all modules",
        "icon": Icons.star,
        "color": Colors.purple,
        "earned": false,
      },
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _startLesson(Map<String, dynamic> lesson) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: isDark ? const Color(0xFF1A2A4A) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text(
            "Start Lesson",
            style: TextStyle(
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
              fontSize: 20,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: (lesson['color'] as Color).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  lesson['icon'] as IconData,
                  color: lesson['color'],
                  size: 40,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                lesson['title'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF2C3E50),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                lesson['description'],
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.timer_outlined,
                    size: 16,
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                  const SizedBox(width: 4),
                  Text(
                    lesson['duration'],
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                "Cancel",
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(ctx);
                  // TODO: Navigate to actual lesson content
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text("Starting lesson: ${lesson['title']}"),
                      backgroundColor: const Color(0xFF1E40AF),
                      behavior: SnackBarBehavior.floating,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text(
                  "Start Learning",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTodayChallengeTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Daily Streak Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1E40AF),
                  const Color(0xFF3B82F6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1E40AF).withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.1),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white.withOpacity(0.2), width: 2),
                  ),
                  child: const Icon(
                    Icons.local_fire_department,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$_learningStreak Day Streak',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Keep learning daily to maintain your streak!',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 12),
                      LinearProgressIndicator(
                        value: _learningStreak / 30,
                        backgroundColor: Colors.white.withOpacity(0.2),
                        color: const Color(0xFFFCA311),
                        minHeight: 8,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Goal: 30 days',
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.white.withOpacity(0.8),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Today's Challenge
          Text(
            "Today's Challenge",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          
          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF1A2A4A) : Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black26 : Colors.black.withOpacity(0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(
                color: const Color(0xFF10B981).withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(
                        Icons.quiz,
                        color: Color(0xFF10B981),
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Scenario: Choking Emergency",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              color: isDark ? Colors.white : const Color(0xFF2C3E50),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "What would you do if...?",
                            style: TextStyle(
                              fontSize: 14,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  "A person is choking and cannot speak or breathe. What are the first three steps you should take?",
                  style: TextStyle(
                    fontSize: 15,
                    color: isDark ? Colors.grey[300] : Colors.grey[700],
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF10B981), Color(0xFF34D399)],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      // TODO: Navigate to scenario challenge
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text(
                      "Take Today's Challenge",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Quick Lessons
          Text(
            "Quick Lessons (5-10 min)",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          
          const SizedBox(height: 16),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: _availableLessons.take(4).length,
            itemBuilder: (context, index) {
              final lesson = _availableLessons[index];
              return _buildLessonCard(lesson, isDark, isSmall: true);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildLessonsTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // In Progress Lessons
          if (_inProgressLessons.isNotEmpty) ...[
            Text(
              "Continue Learning",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
              ),
            ),
            const SizedBox(height: 16),
            ..._inProgressLessons.map((lesson) {
              return _buildLessonCard(lesson, isDark);
            }).toList(),
            const SizedBox(height: 24),
          ],

          // Available Lessons
          Text(
            "Available Lessons",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          ..._availableLessons.map((lesson) {
            return _buildLessonCard(lesson, isDark);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildProgressTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Stats Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF1E40AF),
                  const Color(0xFF3B82F6),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1E40AF).withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _buildStatItem('Completed', _completedLessons.length, Icons.check_circle, isDark),
                    _buildStatItem('In Progress', _inProgressLessons.length, Icons.timelapse, isDark),
                    _buildStatItem('Available', _availableLessons.length, Icons.book, isDark),
                  ],
                ),
                const SizedBox(height: 20),
                LinearProgressIndicator(
                  value: _completedLessons.length / (_completedLessons.length + _inProgressLessons.length + _availableLessons.length),
                  backgroundColor: Colors.white.withOpacity(0.2),
                  color: const Color(0xFFFCA311),
                  minHeight: 12,
                  borderRadius: BorderRadius.circular(6),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Overall Progress",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.9),
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      "${((_completedLessons.length / (_completedLessons.length + _inProgressLessons.length + _availableLessons.length)) * 100).toStringAsFixed(0)}%",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Badges Section
          Text(
            "Your Badges",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.8,
            ),
            itemCount: _badges.length,
            itemBuilder: (context, index) {
              final badge = _badges[index];
              return _buildBadgeCard(badge, isDark);
            },
          ),

          const SizedBox(height: 24),

          // Completed Lessons
          Text(
            "Completed Lessons",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          const SizedBox(height: 16),
          ..._completedLessons.map((lesson) {
            return _buildCompletedLessonCard(lesson, isDark);
          }).toList(),
        ],
      ),
    );
  }

  Widget _buildLessonCard(Map<String, dynamic> lesson, bool isDark, {bool isSmall = false}) {
    final isCompleted = lesson['completed'] == true;
    final progress = lesson['progress'] ?? 0.0;
    
    return GestureDetector(
      onTap: () => _startLesson(lesson),
      child: Container(
        margin: EdgeInsets.only(bottom: isSmall ? 0 : 16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1A2A4A) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black26 : Colors.black.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: EdgeInsets.all(isSmall ? 12 : 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: isSmall ? 40 : 48,
                    height: isSmall ? 40 : 48,
                    decoration: BoxDecoration(
                      color: (lesson['color'] as Color).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      lesson['icon'] as IconData,
                      color: lesson['color'],
                      size: isSmall ? 20 : 24,
                    ),
                  ),
                  SizedBox(width: isSmall ? 8 : 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lesson['title'],
                          style: TextStyle(
                            fontSize: isSmall ? 14 : 16,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : const Color(0xFF2C3E50),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        if (!isSmall) const SizedBox(height: 4),
                        if (!isSmall)
                          Text(
                            lesson['duration'],
                            style: TextStyle(
                              fontSize: 12,
                              color: isDark ? Colors.grey[400] : Colors.grey[600],
                            ),
                          ),
                      ],
                    ),
                  ),
                  if (isCompleted)
                    Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: isSmall ? 16 : 20,
                    ),
                ],
              ),
              if (!isSmall) ...[
                const SizedBox(height: 12),
                Text(
                  lesson['description'],
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? Colors.grey[300] : Colors.grey[700],
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                if (progress > 0) ...[
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: progress,
                    backgroundColor: isDark ? Colors.grey[800] : Colors.grey[200],
                    color: const Color(0xFF3B82F6),
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "${(progress * 100).toInt()}% complete",
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF1E40AF),
                        const Color(0xFF3B82F6),
                      ],
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ElevatedButton(
                    onPressed: () => _startLesson(lesson),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: EdgeInsets.symmetric(horizontal: isSmall ? 8 : 16, vertical: isSmall ? 6 : 10),
                    ),
                    child: Text(
                      isCompleted ? "Review" : "Start",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: isSmall ? 12 : 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCompletedLessonCard(Map<String, dynamic> lesson, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2A4A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: (lesson['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            lesson['icon'] as IconData,
            color: lesson['color'],
            size: 24,
          ),
        ),
        title: Text(
          lesson['title'],
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
        ),
        subtitle: Text(
          lesson['description'],
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.grey[600],
            fontSize: 12,
          ),
        ),
        trailing: Chip(
          label: Text(
            lesson['badge'],
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white,
            ),
          ),
          backgroundColor: const Color(0xFF10B981),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 0),
          visualDensity: VisualDensity.compact,
        ),
      ),
    );
  }

  Widget _buildBadgeCard(Map<String, dynamic> badge, bool isDark) {
    final isEarned = badge['earned'] == true;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1A2A4A) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: isDark ? Colors.black26 : Colors.black.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
        border: Border.all(
          color: isEarned ? (badge['color'] as Color).withOpacity(0.3) : Colors.grey.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: isEarned ? (badge['color'] as Color).withOpacity(0.1) : Colors.grey.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              badge['icon'] as IconData,
              color: isEarned ? badge['color'] : Colors.grey[400],
              size: 28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            badge['title'],
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          if (!isEarned) ...[
            const SizedBox(height: 4),
            Text(
              "Locked",
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[500],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStatItem(String label, int count, IconData icon, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(height: 8),
          Text(
            count.toString(),
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              color: Colors.white.withOpacity(0.9),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1419) : const Color(0xFFF8FAFA),
  
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTodayChallengeTab(),
          _buildLessonsTab(),
          _buildProgressTab(),
        ],
      ),
      floatingActionButton: _tabController.index == 1
          ? Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1E40AF).withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: () {
                  // Start a random lesson
                  final availableLessons = _availableLessons.where((lesson) => lesson['completed'] == false).toList();
                  if (availableLessons.isNotEmpty) {
                    _startLesson(availableLessons[0]);
                  }
                },
                backgroundColor: Colors.transparent,
                elevation: 0,
                child: const Icon(
                  Icons.play_arrow_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            )
          : null,
    );
  }
}