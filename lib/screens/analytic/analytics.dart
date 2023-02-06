import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fete_artist/screens/analytic/indicator.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Analytics extends StatefulWidget {
  const Analytics({super.key});

  @override
  State<Analytics> createState() => _AnalyticsState();
}

class _AnalyticsState extends State<Analytics> {
  int touchedIndex = -1;
  late String uid;
  List? Followers;
  int? Streams;
  List? Listeners;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    uid = FirebaseAuth.instance.currentUser!.uid;
    _fetchUserData();
  }

  void _fetchUserData() async {
    try {
      FirebaseFirestore.instance
          .collection('artists')
          .doc('$uid')
          .get()
          .then((ds) {
        if (ds.exists) {
          setState(() {
            print("Running");
            Followers = ds.data()?['following'];
            Streams = ds.data()?['streams'];
            Listeners = ds.data()?['listeners'];
            loading = false;
          });
        }
      });
    } catch (e) {
      print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    //print("Check${Followers!.length}");
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      color: const Color(0xff362C22).withOpacity(0.95),
      height: 300,
      // width: width,
      child: Card(
        color: const Color(0xff362C22).withOpacity(0.95),
        child: Column(
          children: <Widget>[
            const SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                Indicator(
                  color: const Color(0xff0293ee),
                  text: 'Followers',
                  isSquare: false,
                  size: touchedIndex == 0 ? 18 : 16,
                  textColor: touchedIndex == 0 ? Colors.black : Colors.grey,
                ),
                Indicator(
                  color: const Color(0xfff8b250),
                  text: 'Streams',
                  isSquare: false,
                  size: touchedIndex == 1 ? 18 : 16,
                  textColor: touchedIndex == 1 ? Colors.black : Colors.grey,
                ),
                Indicator(
                  color: const Color(0xff845bef),
                  text: 'Listeners',
                  isSquare: false,
                  size: touchedIndex == 2 ? 18 : 16,
                  textColor: touchedIndex == 2 ? Colors.black : Colors.grey,
                ),
              ],
            ),
            const SizedBox(
              height: 18,
            ),
            loading == false
                ? SizedBox(
                    height: 300,
                    child: PieChart(
                      PieChartData(
                        pieTouchData: PieTouchData(
                          touchCallback:
                              (FlTouchEvent event, pieTouchResponse) {
                            setState(() {
                              if (!event.isInterestedForInteractions ||
                                  pieTouchResponse == null ||
                                  pieTouchResponse.touchedSection == null) {
                                touchedIndex = -1;
                                return;
                              }
                              touchedIndex = pieTouchResponse
                                  .touchedSection!.touchedSectionIndex;
                            });
                          },
                        ),
                        startDegreeOffset: 180,
                        borderData: FlBorderData(
                          show: false,
                        ),
                        sectionsSpace: 1,
                        centerSpaceRadius: 0,
                        sections: showingSections(),
                      ),
                    ),
                  )
                : const CircularProgressIndicator(
                    color: Colors.amber,
                  ),
            const SizedBox(
              height: 15,
            ),
            loading == false
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Followers :",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        '${Followers!.length}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      ),
                    ],
                  )
                : const CircularProgressIndicator(
                    color: Colors.amber,
                  ),
            const SizedBox(
              height: 10,
            ),
            loading == false
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Streams :",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Streams != null
                          ? Text(
                              '$Streams',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 20),
                            )
                          : const Text(
                              '0',
                              style:
                                  TextStyle(color: Colors.white, fontSize: 20),
                            )
                    ],
                  )
                : const CircularProgressIndicator(
                    color: Colors.amber,
                  ),
            const SizedBox(
              height: 10,
            ),
            loading == false
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Listeners :",
                        style: TextStyle(color: Colors.white, fontSize: 20),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Text(
                        '${Listeners!.length}',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 20),
                      )
                    ],
                  )
                : const CircularProgressIndicator(
                    color: Colors.amber,
                  )
          ],
        ),
      ),
    );
  }

  List<PieChartSectionData> showingSections() {
    return List.generate(
      3,
      (i) {
        final isTouched = i == touchedIndex;
        final opacity = isTouched ? 1.0 : 0.6;

        const color0 = Color(0xff0293ee);
        const color1 = Color(0xfff8b250);
        const color2 = Color(0xff845bef);

        double follow = double.parse('${Followers!.length}');
        double listen = double.parse('${Listeners!.length}');

        double steam = Streams!.toDouble();

        switch (i) {
          case 0:
            return follow == 0
                ? PieChartSectionData(
                    color: color0.withOpacity(opacity),
                    value: 1,
                    title: '',
                    radius: 80,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff044d7c),
                    ),
                    titlePositionPercentageOffset: 0.55,
                    borderSide: isTouched
                        ? const BorderSide(color: color0, width: 6)
                        : BorderSide(color: color0.withOpacity(0)),
                  )
                : PieChartSectionData(
                    color: color0.withOpacity(opacity),
                    value: follow,
                    title: '',
                    radius: 80,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff044d7c),
                    ),
                    titlePositionPercentageOffset: 0.55,
                    borderSide: isTouched
                        ? const BorderSide(color: color0, width: 6)
                        : BorderSide(color: color0.withOpacity(0)),
                  );
          case 1:
            return steam == 0
                ? PieChartSectionData(
                    color: color1.withOpacity(opacity),
                    value: 1,
                    title: '',
                    radius: 65,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff90672d),
                    ),
                    titlePositionPercentageOffset: 0.55,
                    borderSide: isTouched
                        ? const BorderSide(color: color1, width: 6)
                        : BorderSide(color: color2.withOpacity(0)),
                  )
                : PieChartSectionData(
                    color: color1.withOpacity(opacity),
                    value: steam,
                    title: '',
                    radius: 65,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff90672d),
                    ),
                    titlePositionPercentageOffset: 0.55,
                    borderSide: isTouched
                        ? const BorderSide(color: color1, width: 6)
                        : BorderSide(color: color2.withOpacity(0)),
                  );
          case 2:
            return listen == 0
                ? PieChartSectionData(
                    color: color2.withOpacity(opacity),
                    value: 1,
                    title: '',
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4c3788),
                    ),
                    titlePositionPercentageOffset: 0.6,
                    borderSide: isTouched
                        ? const BorderSide(color: color2, width: 6)
                        : BorderSide(color: color2.withOpacity(0)),
                  )
                : PieChartSectionData(
                    color: color2.withOpacity(opacity),
                    value: listen,
                    title: '',
                    radius: 60,
                    titleStyle: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xff4c3788),
                    ),
                    titlePositionPercentageOffset: 0.6,
                    borderSide: isTouched
                        ? const BorderSide(color: color2, width: 6)
                        : BorderSide(color: color2.withOpacity(0)),
                  );
          // case 3:
          //   return PieChartSectionData(
          //     color: color3.withOpacity(opacity),
          //     value: 10,
          //     title: '',
          //     radius: 70,
          //     titleStyle: const TextStyle(
          //       fontSize: 18,
          //       fontWeight: FontWeight.bold,
          //       color: Color(0xff0c7f55),
          //     ),
          //     titlePositionPercentageOffset: 0.55,
          //     borderSide: isTouched
          //         ? BorderSide(color: color3, width: 6)
          //         : BorderSide(color: color2.withOpacity(0)),
          //   );
          default:
            throw Error();
        }
      },
    );
  }
}
