import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:url_launcher/url_launcher.dart';

class EmergencyModuleScreen extends StatefulWidget {
  const EmergencyModuleScreen({super.key});

  @override
  State<EmergencyModuleScreen> createState() => _EmergencyModuleScreenState();
}

class _EmergencyModuleScreenState extends State<EmergencyModuleScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  bool _emergencyActive = false;
  Position? _currentPosition;
  String _locationStatus = "Not shared";
  List<Map<String, dynamic>> _activeResponders = [];
  List<Map<String, dynamic>> _emergencyContacts = [];
  List<Map<String, dynamic>> _emergencyGuides = [];
  bool _isSharingLocation = false;
  String _emergencyType = "Medical Emergency";

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
    _loadEmergencyData();
    _requestLocationPermission();
  }

  void _requestLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      await Geolocator.requestPermission();
    }
  }

  void _loadEmergencyData() {
    // Mock data for emergency contacts
    _emergencyContacts = [
      {
        "id": 1,
        "name": "John Smith",
        "relationship": "Father",
        "phone": "+1 (555) 123-4567",
        "notified": false,
      },
      {
        "id": 2,
        "name": "Sarah Johnson",
        "relationship": "Mother",
        "phone": "+1 (555) 987-6543",
        "notified": false,
      },
      {
        "id": 3,
        "name": "Dr. Michael Chen",
        "relationship": "Primary Care",
        "phone": "+1 (555) 456-7890",
        "notified": false,
      },
    ];

    // Mock data for emergency guides
    _emergencyGuides = [
      {
        "id": 1,
        "title": "CPR Steps",
        "steps": [
          "Check for responsiveness",
          "Call emergency services (911)",
          "Position hands in center of chest",
          "Push hard and fast (100-120 compressions/min)",
          "Give 2 rescue breaths after 30 compressions",
          "Continue until help arrives",
        ],
        "icon": Icons.emergency,
        "color": Colors.red,
      },
      {
        "id": 2,
        "title": "Bleeding Control",
        "steps": [
          "Apply direct pressure with clean cloth",
          "Elevate the injured area above heart",
          "Add more dressing if blood soaks through",
          "Apply pressure to arterial points if needed",
          "Use tourniquet for life-threatening bleeding",
          "Keep victim calm and still",
        ],
        "icon": Icons.healing,
        "color": Colors.redAccent,
      },
      {
        "id": 3,
        "title": "Choking Response",
        "steps": [
          "Ask 'Are you choking?'",
          "If can cough, encourage to keep coughing",
          "If cannot breathe, perform Heimlich maneuver",
          "Stand behind person, wrap arms around waist",
          "Make fist above navel, thrust inward and upward",
          "Repeat until object is expelled",
        ],
        "icon": Icons.airline_seat_recline_normal,
        "color": Colors.orange,
      },
      {
        "id": 4,
        "title": "Stroke Detection",
        "steps": [
          "F - Face drooping (ask to smile)",
          "A - Arm weakness (raise both arms)",
          "S - Speech difficulty (repeat simple sentence)",
          "T - Time to call emergency",
          "Note time symptoms started",
          "Do NOT give food, drink, or medication",
        ],
        "icon": Icons.health_and_safety,
        "color": Colors.blue,
      },
    ];

    // Mock data for active responders
    _activeResponders = [
      {
        "id": 1,
        "name": "EMS Unit 101",
        "type": "Ambulance",
        "distance": "1.2 km",
        "eta": "4 min",
        "status": "En route",
        "contact": "911",
      },
      {
        "id": 2,
        "name": "Fire Station 5",
        "type": "Fire Department",
        "distance": "2.8 km",
        "eta": "7 min",
        "status": "Standby",
        "contact": "+1 (555) 555-0111",
      },
      {
        "id": 3,
        "name": "Police Unit 34",
        "type": "Police",
        "distance": "3.5 km",
        "eta": "9 min",
        "status": "Dispatched",
        "contact": "911",
      },
    ];
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _getCurrentLocation() async {
    try {
      setState(() {
        _isSharingLocation = true;
      });

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      setState(() {
        _currentPosition = position;
        _locationStatus = "Location shared: ${position.latitude.toStringAsFixed(4)}, ${position.longitude.toStringAsFixed(4)}";
        _isSharingLocation = false;
      });
    } catch (e) {
      setState(() {
        _locationStatus = "Location error: ${e.toString()}";
        _isSharingLocation = false;
      });
    }
  }

  void _triggerEmergency() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1A2A4A) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.warning_amber, color: Colors.red, size: 28),
            SizedBox(width: 12),
            Text(
              "Emergency Alert",
              style: TextStyle(
                color: Colors.red,
                fontSize: 22,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Are you sure you want to trigger an emergency alert?",
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.red.withOpacity(0.3)),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.info_outline, color: Colors.red, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "This will:",
                        style: TextStyle(
                          color: Colors.red,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  Text(
                    "• Share your exact location with emergency services\n• Notify nearby trained responders\n• Alert your emergency contacts",
                    style: TextStyle(
                      color: isDark ? Colors.white : const Color(0xFF2C3E50),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _emergencyType,
              decoration: InputDecoration(
                labelText: "Emergency Type",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                prefixIcon: Icon(Icons.emergency),
              ),
              items: [
                "Medical Emergency",
                "Fire Emergency",
                "Accident",
                "Natural Disaster",
                "Crime in Progress",
                "Other Emergency",
              ].map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _emergencyType = value ?? "Medical Emergency";
                });
              },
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
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.red, Colors.redAccent],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.red.withOpacity(0.3),
                  blurRadius: 8,
                  offset: Offset(0, 4),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(ctx);
                _activateEmergency();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: Text(
                  "ACTIVATE EMERGENCY",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _activateEmergency() async {
    setState(() {
      _emergencyActive = true;
    });

    // Start location sharing
    await _getCurrentLocation();

    // Simulate notifying contacts
    for (var contact in _emergencyContacts) {
      await Future.delayed(Duration(milliseconds: 500));
      setState(() {
        contact['notified'] = true;
      });
    }

    // Simulate responders being alerted
    await Future.delayed(Duration(seconds: 2));
    setState(() {
      _activeResponders[0]['status'] = "En route";
      _activeResponders[1]['status'] = "Dispatched";
      _activeResponders[2]['status'] = "Dispatched";
    });

    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Emergency alert activated. Help is on the way."),
        backgroundColor: Colors.red,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _cancelEmergency() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? const Color(0xFF1A2A4A) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          "Cancel Emergency",
          style: TextStyle(
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
            fontSize: 20,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          "Are you sure you want to cancel the emergency alert? This will stop location sharing and notifications.",
          style: TextStyle(
            color: isDark ? Colors.grey[300] : Colors.grey[700],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text(
              "Keep Active",
              style: TextStyle(
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              setState(() {
                _emergencyActive = false;
                _locationStatus = "Not shared";
                for (var contact in _emergencyContacts) {
                  contact['notified'] = false;
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Emergency alert cancelled"),
                  backgroundColor: Colors.grey,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.grey,
            ),
            child: Text("CANCEL ALERT"),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyStatusTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Emergency Status Card
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: _emergencyActive
                    ? [Colors.red, Colors.redAccent]
                    : [Color(0xFF1E40AF), Color(0xFF3B82F6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: (_emergencyActive ? Colors.red : Color(0xFF1E40AF)).withOpacity(0.3),
                  blurRadius: 15,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              children: [
                Icon(
                  _emergencyActive ? Icons.warning_amber : Icons.security,
                  color: Colors.white,
                  size: 64,
                ),
                SizedBox(height: 16),
                Text(
                  _emergencyActive ? "EMERGENCY ACTIVE" : "SYSTEM READY",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 1,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  _emergencyActive
                      ? "Help is on the way. Follow instructions below."
                      : "System ready to activate in case of emergency.",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.9),
                  ),
                ),
                SizedBox(height: 24),
                if (!_emergencyActive)
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.red, Colors.redAccent],
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.red.withOpacity(0.4),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      onPressed: _triggerEmergency,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 32),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.emergency, color: Colors.white, size: 28),
                          SizedBox(width: 12),
                          Text(
                            "ACTIVATE EMERGENCY",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (_emergencyActive) ...[
                  Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withOpacity(0.2)),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white, size: 20),
                            SizedBox(width: 8),
                            Text(
                              "Location Status",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          _locationStatus,
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.9),
                            fontSize: 14,
                          ),
                        ),
                        if (_isSharingLocation) ...[
                          SizedBox(height: 12),
                          LinearProgressIndicator(
                            backgroundColor: Colors.white.withOpacity(0.2),
                            color: Colors.white,
                          ),
                        ],
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.2)),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Icon(Icons.people, color: Colors.white, size: 28),
                              SizedBox(height: 8),
                              Text(
                                "${_emergencyContacts.where((c) => c['notified'] == true).length}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "Contacts Notified",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white.withOpacity(0.2)),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              Icon(Icons.local_hospital, color: Colors.white, size: 28),
                              SizedBox(height: 8),
                              Text(
                                "${_activeResponders.where((r) => r['status'] != 'Standby').length}",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 24,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "Responders Alerted",
                                style: TextStyle(
                                  color: Colors.white.withOpacity(0.9),
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _cancelEmergency,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: Text(
                      "CANCEL EMERGENCY",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),

          SizedBox(height: 24),

          // Live Assistance Section
          if (_emergencyActive) ...[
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
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.live_help, color: Color(0xFF3B82F6), size: 24),
                      SizedBox(width: 12),
                      Text(
                        "Live Assistance",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : const Color(0xFF2C3E50),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    "Step-by-step instructions while help arrives",
                    style: TextStyle(
                      color: isDark ? Colors.grey[400] : Colors.grey[600],
                      fontSize: 15,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Color(0xFF3B82F6).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Color(0xFF3B82F6).withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Current Step: Stay Calm",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: isDark ? Colors.white : const Color(0xFF2C3E50),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "• Remain calm and assess the situation\n• Check if the area is safe for you and the victim\n• Do not move the victim unless in immediate danger\n• Keep talking to the victim to keep them conscious\n• Follow the CPR guide if needed",
                          style: TextStyle(
                            color: isDark ? Colors.grey[300] : Colors.grey[700],
                            fontSize: 14,
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Implement voice assistance
                          },
                          icon: Icon(Icons.record_voice_over),
                          label: Text("Voice Guide"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF3B82F6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            // TODO: Implement text chat
                          },
                          icon: Icon(Icons.chat),
                          label: Text("Text Chat"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFF10B981),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
          ],

          // Emergency Guides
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Emergency Guides",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF2C3E50),
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  "Quick access to step-by-step instructions",
                  style: TextStyle(
                    color: isDark ? Colors.grey[400] : Colors.grey[600],
                  ),
                ),
                SizedBox(height: 16),
                ..._emergencyGuides.take(2).map((guide) {
                  return _buildEmergencyGuideCard(guide, isDark);
                }).toList(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRespondersTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Emergency Responders",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Real-time status of emergency services",
            style: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              fontSize: 15,
            ),
          ),
          SizedBox(height: 24),

          // Responders List
          ..._activeResponders.map((responder) {
            return _buildResponderCard(responder, isDark);
          }).toList(),

          SizedBox(height: 24),

          // Emergency Services Numbers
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Emergency Services",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF2C3E50),
                  ),
                ),
                SizedBox(height: 16),
                _buildEmergencyServiceButton(
                  "Police",
                  "911",
                  Icons.local_police,
                  Colors.blue,
                  isDark,
                ),
                SizedBox(height: 12),
                _buildEmergencyServiceButton(
                  "Fire Department",
                  "911",
                  Icons.local_fire_department,
                  Colors.red,
                  isDark,
                ),
                SizedBox(height: 12),
                _buildEmergencyServiceButton(
                  "Ambulance",
                  "911",
                  Icons.local_hospital,
                  Colors.green,
                  isDark,
                ),
                SizedBox(height: 12),
                _buildEmergencyServiceButton(
                  "Poison Control",
                  "1-800-222-1222",
                  Icons.warning,
                  Colors.orange,
                  isDark,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactsTab() {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Emergency Contacts",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF2C3E50),
            ),
          ),
          SizedBox(height: 12),
          Text(
            "Will be automatically notified during emergencies",
            style: TextStyle(
              color: isDark ? Colors.grey[400] : Colors.grey[600],
              fontSize: 15,
            ),
          ),
          SizedBox(height: 24),

          // Contacts List
          ..._emergencyContacts.map((contact) {
            return _buildContactCard(contact, isDark);
          }).toList(),

          SizedBox(height: 24),

          // Add Contact Button
          Container(
            decoration: BoxDecoration(
              border: Border.all(
                color: Color(0xFF3B82F6),
                width: 2,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              onTap: () {
                // TODO: Implement add contact
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text("Add contact feature coming soon"),
                    backgroundColor: Color(0xFF3B82F6),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                );
              },
              leading: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Color(0xFF3B82F6).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.add,
                  color: Color(0xFF3B82F6),
                ),
              ),
              title: Text(
                "Add Emergency Contact",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF2C3E50),
                ),
              ),
              subtitle: Text(
                "Add family, friends, or doctors",
                style: TextStyle(
                  color: isDark ? Colors.grey[400] : Colors.grey[600],
                ),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: Color(0xFF3B82F6),
              ),
            ),
          ),

          SizedBox(height: 24),

          // Emergency Guides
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
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Quick Guides",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF2C3E50),
                  ),
                ),
                SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.2,
                  ),
                  itemCount: _emergencyGuides.length,
                  itemBuilder: (context, index) {
                    return _buildQuickGuideCard(_emergencyGuides[index], isDark);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponderCard(Map<String, dynamic> responder, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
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
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: _getResponderColor(responder['type']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    _getResponderIcon(responder['type']),
                    color: _getResponderColor(responder['type']),
                    size: 32,
                  ),
                ),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        responder['name'],
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: isDark ? Colors.white : const Color(0xFF2C3E50),
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        responder['type'],
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark ? Colors.grey[400] : Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: _getStatusColor(responder['status']).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: _getStatusColor(responder['status']).withOpacity(0.3),
                    ),
                  ),
                  child: Text(
                    responder['status'],
                    style: TextStyle(
                      color: _getStatusColor(responder['status']),
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            Row(
              children: [
                _buildResponderInfo(
                  Icons.location_on,
                  "${responder['distance']} away",
                  isDark,
                ),
                SizedBox(width: 16),
                _buildResponderInfo(
                  Icons.timer,
                  "ETA: ${responder['eta']}",
                  isDark,
                ),
                Spacer(),
                IconButton(
                  onPressed: () async {
                    final url = Uri.parse('tel:${responder['contact']}');
                    if (await canLaunchUrl(url)) {
                      await launchUrl(url);
                    }
                  },
                  icon: Icon(Icons.call, color: Color(0xFF3B82F6)),
                  tooltip: "Call ${responder['name']}",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactCard(Map<String, dynamic> contact, bool isDark) {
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Color(0xFF3B82F6).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              contact['name'][0],
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w700,
                color: Color(0xFF3B82F6),
              ),
            ),
          ),
        ),
        title: Text(
          contact['name'],
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
        ),
        subtitle: Text(
          "${contact['relationship']} • ${contact['phone']}",
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
        trailing: contact['notified']
            ? Container(
                padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle, size: 12, color: Colors.green),
                    SizedBox(width: 4),
                    Text(
                      "Notified",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.green,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
            : IconButton(
                onPressed: () async {
                  final url = Uri.parse('tel:${contact['phone']}');
                  if (await canLaunchUrl(url)) {
                    await launchUrl(url);
                  }
                },
                icon: Icon(Icons.call, color: Color(0xFF3B82F6)),
                tooltip: "Call ${contact['name']}",
              ),
      ),
    );
  }

  Widget _buildEmergencyGuideCard(Map<String, dynamic> guide, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF2C3E50) : Colors.grey[50],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: (guide['color'] as Color).withOpacity(0.3),
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: (guide['color'] as Color).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            guide['icon'] as IconData,
            color: guide['color'],
            size: 24,
          ),
        ),
        title: Text(
          guide['title'],
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
        ),
        subtitle: Text(
          "${(guide['steps'] as List).length} steps",
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
        trailing: IconButton(
          onPressed: () {
            _showGuideDetails(guide, isDark);
          },
          icon: Icon(Icons.arrow_forward_ios, size: 16, color: guide['color']),
        ),
      ),
    );
  }

  Widget _buildQuickGuideCard(Map<String, dynamic> guide, bool isDark) {
    return GestureDetector(
      onTap: () {
        _showGuideDetails(guide, isDark);
      },
      child: Container(
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF2C3E50) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Colors.grey[700]! : Colors.grey[200]!),
          boxShadow: [
            BoxShadow(
              color: isDark ? Colors.black26 : Colors.black.withOpacity(0.05),
              blurRadius: 6,
              offset: const Offset(0, 2),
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
                color: (guide['color'] as Color).withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                guide['icon'] as IconData,
                color: guide['color'],
                size: 24,
              ),
            ),
            SizedBox(height: 12),
            Text(
              guide['title'],
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white : const Color(0xFF2C3E50),
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 8),
            Text(
              "${(guide['steps'] as List).length} steps",
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.grey[400] : Colors.grey[600],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmergencyServiceButton(String title, String number, IconData icon, Color color, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : const Color(0xFF2C3E50),
          ),
        ),
        subtitle: Text(
          number,
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.grey[600],
          ),
        ),
        trailing: IconButton(
          onPressed: () async {
            final url = Uri.parse('tel:$number');
            if (await canLaunchUrl(url)) {
              await launchUrl(url);
            }
          },
          icon: Icon(Icons.call, color: color),
          tooltip: "Call $title",
        ),
      ),
    );
  }

  Widget _buildResponderInfo(IconData icon, String text, bool isDark) {
    return Row(
      children: [
        Icon(icon, size: 16, color: isDark ? Colors.grey[400] : Colors.grey[600]),
        SizedBox(width: 4),
        Text(
          text,
          style: TextStyle(
            color: isDark ? Colors.grey[400] : Colors.grey[600],
            fontSize: 13,
          ),
        ),
      ],
    );
  }

  void _showGuideDetails(Map<String, dynamic> guide, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.7,
          maxChildSize: 0.9,
          minChildSize: 0.5,
          builder: (context, scrollController) {
            return Container(
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2A4A) : Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Column(
                children: [
                  // Modal handle
                  Container(
                    margin: const EdgeInsets.only(top: 12),
                    width: 48,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.grey[600] : Colors.grey[300],
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  
                  // Content
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: SingleChildScrollView(
                        controller: scrollController,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 60,
                                  height: 60,
                                  decoration: BoxDecoration(
                                    color: (guide['color'] as Color).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Icon(
                                    guide['icon'] as IconData,
                                    color: guide['color'],
                                    size: 32,
                                  ),
                                ),
                                SizedBox(width: 16),
                                Expanded(
                                  child: Text(
                                    guide['title'],
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: isDark ? Colors.white : const Color(0xFF2C3E50),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 24),
                            Text(
                              "Step-by-Step Instructions:",
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w600,
                                color: isDark ? Colors.white : const Color(0xFF2C3E50),
                              ),
                            ),
                            SizedBox(height: 16),
                            ...(guide['steps'] as List<String>).asMap().entries.map((entry) {
                              final index = entry.key;
                              final step = entry.value;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      width: 32,
                                      height: 32,
                                      decoration: BoxDecoration(
                                        color: (guide['color'] as Color).withOpacity(0.2),
                                        shape: BoxShape.circle,
                                      ),
                                      child: Center(
                                        child: Text(
                                          '${index + 1}',
                                          style: TextStyle(
                                            color: guide['color'],
                                            fontWeight: FontWeight.w700,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(width: 12),
                                    Expanded(
                                      child: Text(
                                        step,
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: isDark ? Colors.grey[300] : Colors.grey[700],
                                          height: 1.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Color _getResponderColor(String type) {
    switch (type) {
      case 'Ambulance':
        return Colors.green;
      case 'Fire Department':
        return Colors.red;
      case 'Police':
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  IconData _getResponderIcon(String type) {
    switch (type) {
      case 'Ambulance':
        return Icons.local_hospital;
      case 'Fire Department':
        return Icons.local_fire_department;
      case 'Police':
        return Icons.local_police;
      default:
        return Icons.security;
    }
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'en route':
        return Colors.green;
      case 'dispatched':
        return Colors.orange;
      case 'standby':
        return Colors.grey;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F1419) : const Color(0xFFF8FAFA),

      body: TabBarView(
        controller: _tabController,
        children: [
          _buildEmergencyStatusTab(),
          _buildRespondersTab(),
          _buildContactsTab(),
        ],
      ),
      floatingActionButton: !_emergencyActive
          ? Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color.fromARGB(255, 40, 43, 207), const Color.fromARGB(255, 43, 26, 235)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(255, 147, 131, 130).withOpacity(0.4),
                    blurRadius: 15,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: FloatingActionButton(
                onPressed: _triggerEmergency,
                backgroundColor: Colors.transparent,  
                elevation: 0,
                child: const Icon(
                  Icons.emergency,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            )
          : null,
    );
  }
}