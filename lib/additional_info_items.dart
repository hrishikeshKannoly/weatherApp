import 'package:flutter/material.dart';

class AdditionalInfoItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final String value;

  const AdditionalInfoItem({
    super.key,
    required this.icon,
    required this.label,
    required this.value
  });

  @override
  State<AdditionalInfoItem> createState() => _AdditionalInfoItemState();
}

class _AdditionalInfoItemState extends State<AdditionalInfoItem> {
  @override
  Widget build(BuildContext context) {
    return  Container(
            height: 130,
            width: 110,
            padding: EdgeInsets.symmetric(horizontal: 8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  widget.icon,
                  size: 40,
                ),
              SizedBox(height: 5,),
              Text(widget.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 5,),
              Text(widget.value,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold
                ),
              ),
              ],
            ),
          );
  }
}