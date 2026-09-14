import 'package:flutter/material.dart';
import 'package:hello_flutter/firstScreens/Dashboard.dart';
//$env:Path += ";$env:LOCALAPPDATA\Pub\Cache\bin"
class FeedControl extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => _FeedControl();
}

class _FeedControl extends State<FeedControl> {
  String selectedAmount = "1kg";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            //Green Color Header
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
                            "Feed Control",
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
                ],
              ),
            ),
            //Camera UI placeholder
            Container(
              height: 250,
              width: double.infinity,
              color: Colors.black87,
              child: const Center(
                child: Icon(
                  Icons.videocam_outlined,
                  color: Colors.white,
                  size: 55,
                ),
              ),
            ),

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

            const Divider(height: 2),

            //Actions
            Text(
              "Feed Amount",
              style: TextStyle(
                color: Colors.black,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 10,),

            Row(
              children: [
                SizedBox(
                  width: 300,
                  height: 55,
                  child:
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green
                    ),
                    onPressed: () {
                      print("Feed $selectedAmount dispensed succesfully!");
                    },
                    child: const Text("Dispense Feed",
                      style: TextStyle(fontSize: 21,
                      color: Colors.black),
                    ),
                  ),
                ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: DropdownButtonFormField(
                    value: selectedAmount,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      contentPadding: EdgeInsets.symmetric(horizontal: 12),
                    ),

                    items: const[
                      DropdownMenuItem(
                      value:"0.5kg",
                      child: Text("0.5kg")),

                      DropdownMenuItem(
                          value:"1kg",
                          child: Text("1kg")),
                      DropdownMenuItem(
                          value:"1.5kg",
                          child: Text("1.5kg")),

                      DropdownMenuItem(
                          value:"2kg",
                          child: Text("2kg")),
                    ],
                    onChanged: (value){
                      setState(() {
                        selectedAmount = value!;
                      });
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
