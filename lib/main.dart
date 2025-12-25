import 'package:flutter/material.dart';

void main() {
  runApp(basketball_point_counter_app());
}

class basketball_point_counter_app extends StatefulWidget {
  @override
  State<basketball_point_counter_app> createState() =>
      _basketball_point_counter_appState();
}

class _basketball_point_counter_appState
    extends State<basketball_point_counter_app> {
  int teamAPoints = 0;

  int teamBPoints = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Color(0xffFE9800),
          title: Text('Point counter'),
        ),

        body: Padding(
          padding: const EdgeInsets.only(top: 32.0),
          child: Column(
            children: [
              SizedBox(
                height: 500,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,

                  children: [
                    Column(
                      children: [
                        Text('Team A', style: TextStyle(fontSize: 32)),
                        Text('$teamAPoints', style: TextStyle(fontSize: 150)),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamAPoints++;
                            });
                          },
                          child: Text(
                            'Add 1 point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamAPoints += 2;
                            });
                          },
                          child: Text(
                            'Add 2 Point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamAPoints += 3;
                            });
                          },
                          child: Text(
                            'Add 3 Point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),

                    VerticalDivider(
                      thickness: 2,
                      indent: 30,
                      endIndent: 50,
                      color: Colors.grey[400],
                    ),
                    Column(
                      children: [
                        Text('Team B', style: TextStyle(fontSize: 32)),
                        Text('$teamBPoints', style: TextStyle(fontSize: 150)),

                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamBPoints++;
                            });
                          },
                          child: Text(
                            'Add 1 point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamBPoints += 2;
                            });
                          },
                          child: Text(
                            'Add 2 Point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                        SizedBox(height: 16),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xffFE9800),
                          ),

                          onPressed: () {
                            setState(() {
                              teamBPoints += 3;
                            });
                          },
                          child: Text(
                            'Add 3 Point',
                            style: TextStyle(color: Colors.black),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 50),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffFE9800),
                ),
                onPressed: () {
                  setState(() {
                    teamAPoints = 0;
                    teamBPoints = 0;
                  });
                },
                child: Text(
                  'Reset',
                  style: TextStyle(
                    color: Color.fromARGB(255, 3, 2, 0),
                    fontSize: 17,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
