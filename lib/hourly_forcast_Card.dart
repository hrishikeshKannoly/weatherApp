import 'dart:ui';
import 'package:flutter/material.dart';


class HourlyForcastCard extends StatefulWidget {
  final String time;
  final IconData icon;
  final String temp;

  const HourlyForcastCard({
    super.key,
    required this.time,
    required this.icon, 
    required this.temp,
    }
  );

  @override
  State<HourlyForcastCard> createState() => _HourlyForcastCardState();
}

class _HourlyForcastCardState extends State<HourlyForcastCard> {
  @override
  Widget build(BuildContext context) {
    return Card(
                color: const Color.fromARGB(255, 43, 43, 59),
                shadowColor: const Color.fromARGB(255, 35, 31, 45),
                elevation: 20,
                margin: EdgeInsets.symmetric(
                  horizontal: 12
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(10)
                ),
                child: Container(
                  width: 100,
                  height: 120,
                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(10
                    ),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaY: 10, sigmaX: 10 
                      ),
                      child: Column(
                        children: [
                          SizedBox(height: 15),
                          Text(widget.time,
                           style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold
                           ),
                          ),
                          SizedBox(height: 10),
                          Icon(
                            widget.icon,
                            size: 30,
                          ),
                          SizedBox(height: 10),
                        Text(widget.temp,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey[300]
                          ),                
                        )
                      ],
                      ),
                    ),
                  ),
                )
              );
  }
}