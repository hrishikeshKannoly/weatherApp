
import 'dart:convert';
import 'dart:ui';
import 'package:weather_app/additional_info_items.dart';
import 'package:weather_app/hourly_forcast_Card.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/secrets.dart';

class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
  double currentTemp = 0;

  Future<Map<String,dynamic>> getCurrentWeather() async{
    try{
      String cityName = 'Thrissur';
      final res = await http.get(
        Uri.parse(
          'http://api.openweathermap.org/data/2.5/forecast?q=$cityName&APPID=$OpenWeatherAPIAppKey')
      );

      final data = jsonDecode(res.body);
      if(int.parse(data['cod'])!= 200){
        throw 'un enexpected message occured';
      }
      return data;
      //currentTemp = (data['list'][0]['main']['temp']);
        
    } catch (e) {
      throw e.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Weather App',
          style: 
          TextStyle(
            fontSize: 32,
            fontWeight: FontWeight.bold
          )
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {
              getCurrentWeather();
            },
            icon: Icon(Icons.refresh)),
          ],
      ),
      body: 
      FutureBuilder(
        future: getCurrentWeather(),
        builder: (context, snapshot) {
          if(snapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError){
            return Text(snapshot.error.toString());
          }

          final data = snapshot.data!;

          final currentWeatherData = data['list'][0];

          final currentTemp = currentWeatherData['main']['temp'];

          final currentWeather = currentWeatherData['weather'][0]['main'];

          //additional info
          final humidity = currentWeatherData['main']['humidity'];
          final windSpeed = currentWeatherData['wind']['speed'];
          final pressure = currentWeatherData['main']['pressure'];

          return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 30,),
            //main card
            Container(
              height: 250,
              width: double.infinity,
              child: Card(
                color: const Color.fromARGB(255, 43, 43, 59),
                shadowColor: const Color.fromARGB(255, 35, 31, 45),
                elevation: 20,
                margin: EdgeInsets.symmetric(
                  horizontal: 12
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadiusGeometry.circular(30)
                ),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(30
                  ),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaY: 10, sigmaX: 10 
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 30),
                        Text('$currentTemp K',
                         style: TextStyle(
                          fontSize: 33,
                          fontWeight: FontWeight.bold
                         ),
                        ),
                        SizedBox(height: 20),
                        Icon(
                          currentWeather == 'Clouds' || currentWeather == 'Rain'                        
                          ?Icons.cloud_rounded
                          : Icons.sunny,
                          size: 70,
                        ),
                        SizedBox(height: 20),
                      Text(currentWeather,
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.grey[300]
                        ),                
                      )
                    ],
                    ),
                  ),
                )
              ),
            ),
            SizedBox(height: 20,),
            //weather forcast heading
            Padding(
              padding: const EdgeInsets.only(left: 15, bottom: 10),
              child: Text('Hourly Forcast',
                style:TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            SizedBox(height: 20,),
            //additional info heading
             Padding(
              padding: const EdgeInsets.only(left: 15, bottom: 10),
              child: Text('Additional information',
                style:TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            SizedBox(
              height: 120,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 20,
                itemBuilder: (context, index){
                  final hourlyTemp = data['list'][index+1]['main']['temp'];
                  return HourlyForcastCard(
                    time: data['list'][index+1]['dt_txt'].split(' ')[1].substring(0, 5), 
                    icon: hourlyTemp == 'Clouds' || hourlyTemp=='Rain'?
                      Icons.cloud
                     :Icons.sunny, 
                    temp: data['list'][index+1]['main']['temp'].toString(),
                  );
              
                },
              ),
            ),
            //extra info
            SizedBox(height: 10,),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                AdditionalInfoItem(
                  icon: Icons.water_drop,
                  label: 'humidity',
                  value: '$humidity',
                ),
                AdditionalInfoItem(
                  icon: Icons.air,
                  label: 'Wind Speed',
                  value: '$windSpeed',
                ),
                AdditionalInfoItem(
                  icon: Icons.av_timer_outlined,
                  label: 'Pressure',
                  value: '$pressure',
                ),
              ],
            )
          ],
        ); 
        },
      ),
    );
  }
}
