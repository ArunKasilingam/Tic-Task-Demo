import 'package:flutter/material.dart';

class SessionsScreen extends StatefulWidget {
  const SessionsScreen({super.key});

  @override
  State<SessionsScreen> createState() => _SessionsScreenState();
}

class _SessionsScreenState extends State<SessionsScreen> {
  final Color accentColor = Colors.orange;
  bool showAllSessions = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar
            Row(
              children: [
                const CircleAvatar(
                  radius: 24,
                  backgroundImage: AssetImage('assets/avatar.png'),
                ),
                const Spacer(),
                Stack(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.notifications_none, size: 26),
                      onPressed: () {},
                    ),
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        height: 14,
                        width: 14,
                        decoration: BoxDecoration(
                          color: accentColor,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            "3",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ],
            ),

            const SizedBox(height: 26),

            // Upcoming session
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF1E6),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Upcoming Session",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    "Sahana V, MSc in Clinical Psychology",
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    "7:30 PM – 8:30 PM",
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.black54,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        "Join Now",
                        style: TextStyle(
                          fontSize: 15,
                          color: accentColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        Icons.play_circle_fill,
                        color: accentColor,
                        size: 20,
                      ),
                    ],
                  )
                ],
              ),
            ),

            const SizedBox(height: 30),

            // All sessions toggle
            InkWell(
              onTap: () {
                setState(() {
                  showAllSessions = !showAllSessions;
                });
              },
              child: Row(
                children: [
                  const Text(
                    "All Sessions",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Icon(
                    showAllSessions
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            if (showAllSessions) ...[
              _sessionCard(
                avatar: 'assets/avatar one.png',
                name: "Sahana V",
                subtitle: "MSc in Clinical Psychology",
                date: "31st March ’22",
                time: "7:30 PM – 8:30 PM",
                primaryText: "Reschedule",
                secondaryText: "Join Now",
              ),
              const SizedBox(height: 20),
              _sessionCard(
                avatar: 'assets/avatar two.png',
                name: "Sahana V",
                subtitle: "MSc in Clinical Psychology",
                date: "28th March ’22",
                time: "6:00 PM – 7:00 PM",
                primaryText: "Re-book",
                secondaryText: "View Profile",
              ),
              const SizedBox(height: 20),
              _sessionCard(
                avatar: 'assets/avatar three.png',
                name: "Anita R",
                subtitle: "Clinical Therapist",
                date: "22nd March ’22",
                time: "5:00 PM – 6:00 PM",
                primaryText: "Re-book",
                secondaryText: "View Profile",
              ),
              const SizedBox(height: 20),
              _sessionCard(
                avatar: 'assets/avatar four.png',
                name: "Rahul K",
                subtitle: "Counselling Psychologist",
                date: "15th March ’22",
                time: "4:00 PM – 5:00 PM",
                primaryText: "Re-book",
                secondaryText: "View Profile",
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _sessionCard({
    required String avatar,
    required String name,
    required String subtitle,
    required String date,
    required String time,
    required String primaryText,
    required String secondaryText,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 22),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF6EE),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: AssetImage(avatar),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(
                Icons.calendar_today,
                size: 14,
                color: Colors.black54,
              ),
              const SizedBox(width: 6),
              Text(date, style: const TextStyle(fontSize: 13)),
              const SizedBox(width: 18),
              const Icon(
                Icons.access_time,
                size: 14,
                color: Colors.black54,
              ),
              const SizedBox(width: 6),
              Text(time, style: const TextStyle(fontSize: 13)),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: accentColor,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: Text(
                      primaryText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accentColor),
                  ),
                  child: Center(
                    child: Text(
                      secondaryText,
                      style: TextStyle(
                        color: accentColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
