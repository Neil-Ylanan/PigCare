import 'package:flutter/material.dart';
import 'FeedControl.dart';

enum ActiveControl { none, feed, clean, cool }

class DashboardLiveCam extends StatefulWidget {
  const DashboardLiveCam({super.key});

  @override
  State<DashboardLiveCam> createState() => _DashboardLiveCamState();
}

class _DashboardLiveCamState extends State<DashboardLiveCam> {
  bool showFeedControl = false;
  ActiveControl activeControl = ActiveControl.none;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            ///Green Color Header
            Container(
              height: 70,
              width: double.infinity,
              decoration: const BoxDecoration(color: Color(0xFF16A34A)),
              child: Row(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: Padding(
                        padding: const EdgeInsets.only(left: 120),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            activeControl == ActiveControl.feed
                                ? "Feed Now"
                                : activeControl == ActiveControl.clean
                                ? "Clean Pen"
                                : activeControl == ActiveControl.cool
                                ? "Cooldown Pen Temp"
                                : "",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  //Setting button
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.settings_outlined,
                      color: Colors.white,
                      size: 29,
                    ),
                  ),
                ],
              ),
            ),

            //Camera UI placeholder
            Container(
              width: double.infinity,
              height: 250,
              color: Colors.black87,
              child: const Center(
                child: Icon(
                  Icons.videocam_outlined,
                  color: Colors.white,
                  size: 55,
                ),
              ),
            ),

            //Camera CONTROLS UI
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 18),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  cameraButton(Icons.volume_up, "sound"),
                  cameraButton(Icons.mic, "Talk"),
                  cameraButton(Icons.videocam, "record"),
                  cameraButton(Icons.fullscreen, "Fullscreen"),
                ],
              ),
            ),

            const Divider(height: 1),

            //QUICK ACTIONS
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Quick Action",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    actionButton(
                      Icons.cleaning_services,
                      "Clean Pen",
                      "Start cleaning system",
                      Colors.blue,
                      onTap: () {
                        setState(() {
                          activeControl = ActiveControl.clean;
                        });
                      },
                    ),
                    actionButton(
                      Icons.local_dining,
                      "Feed Now",
                      "Dispense Feed to pen",
                      const Color(0xFF16A34A),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FeedControl(),
                          ),
                        );
                      },
                    ),

                    actionButton(
                      Icons.water_drop,
                      "Cooldown Pigs Temperature",
                      "Start Cooling",
                      Colors.blueAccent,
                      onTap: () {
                        setState(() {
                          activeControl = ActiveControl.cool;
                        });
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget cameraButton(IconData icon, String title) {
  return Column(
    children: [
      Icon(icon, size: 30, color: Colors.black),
      const SizedBox(height: 6),
      Text(title, style: const TextStyle(fontSize: 13)),
    ],
  );
}

Widget actionButton(
  IconData icon,
  String title,
  String subtitle,
  Color iconColor, {
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.black12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 35, color: iconColor),

          const SizedBox(width: 18),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  subtitle,
                  style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                ),
              ],
            ),
          ),

          const Icon(Icons.chevron_right, size: 30),
        ],
      ),
    ),
  );
}
