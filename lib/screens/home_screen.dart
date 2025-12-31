import 'dart:convert';
import 'package:client/screens/YogaPoseAnalysisScreen.dart';
import 'package:client/services/secure_storage_service.dart';
import '../component/custom_snackbar.dart.dart';
import '../services/info.dart';
import 'login_screen.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import '../screens/notification_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:http/http.dart' as http;
import 'report_instance_screen.dart';
import 'YogaPoseAnalysisScreen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with TickerProviderStateMixin {
  bool _isDoctor = false;
  bool _isMedical = false;
  bool _isResponder = false;
  int _learningStreak = 7;
  int _completedModules = 3;
  late AnimationController _fadeController;
  late AnimationController _slideController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  // Daily Safety Tips
  final List<String> _dailySafetyTips = [
    "CPR Tip: Push hard and fast in the center of the chest at 100-120 compressions per minute.",
    "Fire Safety: Know two ways out of every room and establish a meeting spot outside.",
    "Choking Response: Perform 5 back blows followed by 5 abdominal thrusts (Heimlich maneuver).",
    "Bleeding Control: Apply direct pressure with a clean cloth and elevate the injured area.",
    "Road Safety: Always check for breathing before moving an accident victim.",
    "Burn Treatment: Cool the burn with cool (not cold) running water for 10-20 minutes.",
    "Stroke Detection: Remember FAST - Face drooping, Arm weakness, Speech difficulty, Time to call emergency."
  ];

  // Quick Access Cards
  final List<Map<String, dynamic>> _quickAccessCards = [
    {
      'icon': Icons.school_outlined,
      'label': 'Learn First Aid',
      'color': Color(0xFFFCA311),
      'route': '/learn-first-aid'
    },
    {
      'icon': Icons.emergency_outlined,
      'label': 'Emergency Guide',
      'color': Color(0xFFE63946),
      'route': '/emergency-guide'
    },
    {
      'icon': Icons.person_outline,
      'label': 'My Profile',
      'color': Color(0xFF457B9D),
      'route': '/profile'
    },
  ];

  // Learning Modules Progress
  final List<Map<String, dynamic>> _learningModules = [
    {
      'title': 'CPR Basics',
      'completed': true,
      'progress': 1.0,
      'badge': 'CPR Ready'
    },
    {
      'title': 'Choking Response',
      'completed': true,
      'progress': 1.0,
      'badge': 'First Aid Ready'
    },
    {
      'title': 'Bleeding Control',
      'completed': true,
      'progress': 1.0,
      'badge': 'Emergency Ready'
    },
    {
      'title': 'Accident Response',
      'completed': false,
      'progress': 0.6,
      'badge': 'In Progress'
    },
    {
      'title': 'Fire Safety',
      'completed': false,
      'progress': 0.3,
      'badge': 'Started'
    },
  ];

  // Nearby Activity Indicators
  bool _nearbyRespondersActive = true;
  int _activeRespondersNearby = 3;
  String _currentSafetyTip = "";

  @override
  void initState() {
    super.initState();
    _getUserData();
    _initAnimations();
    _setDailySafetyTip();
  }

  void _initAnimations() {
    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeOutCubic),
    );

    _fadeController.forward();
    _slideController.forward();
  }

  void _setDailySafetyTip() {
    final now = DateTime.now();
    final dayOfYear = now.difference(DateTime(now.year, 1, 1)).inDays;
    setState(() {
      _currentSafetyTip = _dailySafetyTips[dayOfYear % _dailySafetyTips.length];
    });
  }

  @override
  void dispose() {
    _fadeController.dispose();
    _slideController.dispose();
    super.dispose();
  }

  Future<void> _getUserData() async {
    try {
      const String apiUrl = 'http://192.168.0.107:8000/api/authentication/user';
      var token = await SecureStorageService().getJwtToken();

      final response = await http.get(
        Uri.parse(apiUrl),
        headers: <String, String>{
          'Content-Type': 'application/json; charset=UTF-8',
          'Authorization': '$token',
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseData = jsonDecode(response.body);
        bool doctor = responseData['is_doctor'];
        bool medical = responseData['is_medical_store'];
        bool responder = responseData['is_responder'] ?? false;

        setState(() {
          _isDoctor = doctor;
          _isMedical = medical;
          _isResponder = responder;
        });

        Info().setDoctor(doctor);
        Info().setMedical(medical);
      } else {
        final errorData = jsonDecode(response.body);
        print(errorData);
        String errorMessage = "Registration failed";
        if (errorData.containsKey('message')) {
          errorMessage = errorData['message'];
        } else if (errorData.containsKey('error')) {
          errorMessage = errorData['error'];
        }
        AwesomeSnackbar.error(context, "Error", errorMessage);
      }
    } catch (error) {
      print(error);
      AwesomeSnackbar.error(
        context,
        "Network Error",
        "Please check your internet connection and try again",
      );
    }
  }

  // Add additional widgets from original code
  Widget _buildUploadSection(bool isDark, BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: () {
            // TODO: Implement file upload
            AwesomeSnackbar.info(
              context,
              "Coming Soon",
              "Document upload feature will be available soon",
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  isDark ? Color(0xFF14213D).withOpacity(0.3) : Colors.white,
                  isDark ? Color(0xFF14213D).withOpacity(0.1) : Color(0xFFF8F9FA),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isDark ? Color(0xFF14213D).withOpacity(0.5) : Color(0xFFE5E5E5),
                width: 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: isDark ? Colors.black.withOpacity(0.3) : Colors.grey.withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Color(0xFFFCA311).withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cloud_upload_outlined,
                    size: 40,
                    color: Color(0xFFFCA311),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Upload Medical Documents',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Color(0xFF14213D),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Keep your health records organized and accessible',
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? Color(0xFFE5E5E5).withOpacity(0.8) : Colors.grey[600],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildYogaPoseAnalysisSection(bool isDark) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const YogaPoseAnalysisScreen(),
          ),
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              isDark ? Color(0xFF1A237E).withOpacity(0.3) : Colors.white,
              isDark ? Color(0xFF1A237E).withOpacity(0.1) : Color(0xFFE8EAF6),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.03) : Color(0xFFC5CAE9),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: Color(0xFF3F51B5).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.fitness_center_outlined,
                size: 34,
                color: Color(0xFF3F51B5),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Yoga Pose Analysis",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Color(0xFF1A237E),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Get real-time feedback on your yoga poses",
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white.withOpacity(0.8) : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNearestAshaSection(bool isDark) {
    return InkWell(
      onTap: () {
        // TODO: Implement ASHA worker finder
        AwesomeSnackbar.info(
          context,
          "Coming Soon",
          "ASHA worker finder feature will be available soon",
        );
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              isDark ? Color(0xFF0F1724).withOpacity(0.3) : Colors.white,
              isDark ? Color(0xFF0F1724).withOpacity(0.1) : Color(0xFFF8F9FA),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isDark ? Colors.white.withOpacity(0.03) : Color(0xFFEDEDED),
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 62,
              height: 62,
              decoration: BoxDecoration(
                color: Color(0xFFFCA311).withOpacity(0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.local_hospital_outlined,
                size: 34,
                color: Color(0xFFFCA311),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Find Community Health Workers",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white : Color(0xFF14213D),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Locate nearby ASHA workers for support",
                    style: TextStyle(
                      fontSize: 13,
                      color: isDark ? Colors.white.withOpacity(0.8) : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _triggerEmergency() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Emergency Alert", style: TextStyle(color: Colors.red)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_amber, size: 60, color: Colors.red),
            SizedBox(height: 20),
            Text(
              "Are you sure you want to trigger emergency alert?",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            SizedBox(height: 10),
            Text(
              "Your location will be shared with nearby responders and emergency services.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              // TODO: Implement emergency trigger logic
              AwesomeSnackbar.success(
                context,
                "Emergency Alert Sent",
                "Help is on the way. Follow on-screen instructions.",
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: Text("SEND EMERGENCY", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyButton(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: ElevatedButton(
        onPressed: _triggerEmergency,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          padding: EdgeInsets.symmetric(vertical: 20, horizontal: 24),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 8,
          shadowColor: Colors.red.withOpacity(0.4),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.emergency, size: 28, color: Colors.white),
            SizedBox(width: 12),
            Text(
              "EMERGENCY / SOS",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDailyReadinessSnapshot(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.lightbulb_outline, color: Color(0xFFF59E0B), size: 24),
              SizedBox(width: 10),
              Text(
                "Today's Safety Tip",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            _currentSafetyTip,
            style: TextStyle(
              fontSize: 16,
              color: isDark ? Color(0xFFCBD5E1) : Color(0xFF475569),
              height: 1.5,
            ),
          ),
          SizedBox(height: 16),
          Divider(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Daily rotation • Updated every 24h",
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Color(0xFF94A3B8) : Color(0xFF64748B),
                ),
              ),
              IconButton(
                onPressed: () {
                  setState(() {
                    _setDailySafetyTip();
                  });
                },
                icon: Icon(Icons.refresh, size: 18),
                color: Color(0xFF3B82F6),
                padding: EdgeInsets.zero,
                constraints: BoxConstraints(),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLearningProgress(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Learning Progress",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: isDark ? Colors.white : Color(0xFF1E293B),
                ),
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Color(0xFF10B981).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Icon(Icons.local_fire_department, size: 16, color: Color(0xFF10B981)),
                    SizedBox(width: 4),
                    Text(
                      "$_learningStreak days",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF10B981),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          LinearProgressIndicator(
            value: _completedModules / _learningModules.length,
            backgroundColor: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0),
            color: Color(0xFF3B82F6),
            minHeight: 8,
            borderRadius: BorderRadius.circular(4),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Completed: $_completedModules/${_learningModules.length} modules",
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Color(0xFF94A3B8) : Color(0xFF64748B),
                ),
              ),
              Text(
                "${((_completedModules / _learningModules.length) * 100).toInt()}%",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3B82F6),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _learningModules.map((module) {
              return Chip(
                label: Text(module['title']),
                avatar: module['completed']
                    ? Icon(Icons.check_circle, size: 16, color: Colors.green)
                    : Icon(Icons.radio_button_unchecked, size: 16, color: Colors.blue),
                backgroundColor: module['completed']
                    ? Color(0xFF10B981).withOpacity(0.1)
                    : Color(0xFF3B82F6).withOpacity(0.1),
                labelStyle: TextStyle(
                  color: isDark ? Colors.white : Color(0xFF1E293B),
                  fontSize: 12,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildNearbyActivityIndicator(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _nearbyRespondersActive
                  ? Color(0xFF10B981).withOpacity(0.1)
                  : Color(0xFF6B7280).withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.people_alt_outlined,
              color: _nearbyRespondersActive ? Color(0xFF10B981) : Color(0xFF6B7280),
              size: 20,
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Nearby Activity",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : Color(0xFF1E293B),
                  ),
                ),
                SizedBox(height: 2),
                Text(
                  _nearbyRespondersActive
                      ? "$_activeRespondersNearby trained responders active nearby"
                      : "No nearby activity detected",
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Color(0xFF94A3B8) : Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          if (_isResponder)
            Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Color(0xFF3B82F6).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Icon(Icons.verified, size: 12, color: Color(0xFF3B82F6)),
                  SizedBox(width: 4),
                  Text(
                    "Responder",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3B82F6),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCards(bool isDark) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Quick Access",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Color(0xFF1E293B),
            ),
          ),
          SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: _quickAccessCards.length,
            itemBuilder: (context, index) {
              final card = _quickAccessCards[index];
              return _buildQuickAccessCard(card, isDark);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAccessCard(Map<String, dynamic> card, bool isDark) {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to respective route
        AwesomeSnackbar.info(
          context,
          "Coming Soon",
          "${card['label']} feature will be available soon",
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: (card['color'] as Color).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                card['icon'] as IconData,
                color: card['color'] as Color,
                size: 24,
              ),
            ),
            SizedBox(height: 12),
            Text(
              card['label'] as String,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : Color(0xFF1E293B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? Color(0xFF0F172A) : Color(0xFFF8FAFC),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height,
            ),
            child: Column(
              children: [
                // Header Banner with Doctor Icon
                _buildTopBanner(isDark),

                SlideTransition(
                  position: _slideAnimation,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Column(
                      children: [
                        SizedBox(height: 20),

                        // Primary Emergency Button
                        _buildEmergencyButton(isDark),

                        // Daily Readiness Snapshot
                        _buildDailyReadinessSnapshot(isDark),

                        // Learning Progress Indicator
                        _buildLearningProgress(isDark),

                        // Nearby Activity Awareness
                        _buildNearbyActivityIndicator(isDark),

                        // Quick Access Cards
                        _buildQuickAccessCards(isDark),

                        SizedBox(height: 20),

                        // Additional Features from Original App
                        if (_isDoctor || _isMedical)
                          _buildMedicalFeaturesSection(isDark),

                        // Yoga Pose Analysis Section
                        _buildYogaPoseAnalysisSection(isDark),
                        SizedBox(height: 16),

                        // ASHA Worker Section
                        _buildNearestAshaSection(isDark),
                        SizedBox(height: 16),

                        // Upload Section
                        _buildUploadSection(isDark, context),
                        SizedBox(height: 32),

                        // User Profile Link
                        _buildProfileLink(isDark),

                        SizedBox(height: 40),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBanner(bool isDark) {
    return Container(
      width: double.infinity,
      height: 170,
      margin: EdgeInsets.only(top: MediaQuery.of(context).padding.top),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            isDark ? Color(0xFF14213D) : Color(0xFF14213D).withOpacity(0.9),
            isDark ? Color(0xFF14213D).withOpacity(0.8) : Color(0xFF14213D).withOpacity(0.7),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Doctor Image Icon (Kept as requested)
          Positioned(
            right: 5,
            bottom: 0,
            child: Container(
              height: 260,
              width: 200,
              child: ClipRRect(
                borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(24),
                ),
                child: Image.asset(
                  'assets/doctor.png',
                  fit: BoxFit.contain,
                  alignment: Alignment.bottomCenter,
                ),
              ),
            ),
          ),
          // Text Content for First Pulse
          Positioned(
            left: 28,
            top: 0,
            bottom: 0,
            child: Container(
              width: MediaQuery.of(context).size.width * 0.48,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.health_and_safety,
                        color: Color(0xFFFCA311),
                        size: 28,
                      ),
                      SizedBox(width: 10),
                      Text(
                        'First Pulse',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 23,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Your Daily Safety',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Companion',
                    style: TextStyle(
                      color: Color(0xFFFCA311),
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMedicalFeaturesSection(bool isDark) {
    return Column(
      children: [
        Text(
          _isDoctor ? "Doctor Features" : "Medical Services",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: isDark ? Colors.white : Color(0xFF1E293B),
          ),
        ),
        SizedBox(height: 12),
        Container(
          padding: EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Color(0xFF1E293B) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
          ),
          child: Row(
            children: [
              Icon(
                _isDoctor ? Icons.medical_services : Icons.local_pharmacy,
                color: Color(0xFF3B82F6),
                size: 24,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  _isDoctor
                      ? "Access patient reports and provide consultations"
                      : "Manage medicine inventory and prescriptions",
                  style: TextStyle(
                    color: isDark ? Color(0xFFCBD5E1) : Color(0xFF475569),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  Widget _buildProfileLink(bool isDark) {
    return GestureDetector(
      onTap: () {
        // TODO: Navigate to profile screen
        AwesomeSnackbar.info(
          context,
          "Coming Soon",
          "Profile feature will be available soon",
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20),
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Color(0xFF334155) : Color(0xFFE2E8F0)),
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: Color(0xFF3B82F6).withOpacity(0.1),
              child: Icon(Icons.person, color: Color(0xFF3B82F6)),
            ),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Your Safety Profile",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : Color(0xFF1E293B),
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Update medical info, emergency contacts, and view certifications",
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? Color(0xFF94A3B8) : Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 16, color: Color(0xFF94A3B8)),
          ],
        ),
      ),
    );
  }
}