import 'package:flutter/material.dart';
import 'package:weather_app/HourlyForecastItem.dart';
import 'package:weather_app/AdditionalInfoitem.dart';
import 'package:http/http.dart' as http;
import 'package:weather_app/api.dart';
import 'dart:ui';
import 'dart:convert';








class WeatherScreen extends StatefulWidget {
  const WeatherScreen({super.key});

  @override
  State<WeatherScreen> createState() => _WeatherScreenState();
}

class _WeatherScreenState extends State<WeatherScreen> {
    late double temp=0.0;
    late String currentSky='';

    @override 
    void initState()
    {
        super.initState();
      
        getCurrentWeather();
    }






  Future getCurrentWeather() async {
  
    try {

    String cityname= 'London';
    final res = await http.get(
        Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityname&APPID=$openWeatherAPIKey'),

    );
      


    final data = jsonDecode(res.body);
    if(data['cod']!='200')
    {
        print('Error: ${data['message']}');

    }

    setState(() {
      temp = data['list'][0]['main']['temp'];
      var currentSky = data['list'][0]['weather'][0]['main'];
    });



    }
    catch (e) 
    {
      print('Error fetching weather data: $e');
    }

  }

  @override
  Widget build(BuildContext context) {
      
    return Scaffold(
      appBar: AppBar(
     elevation: 0,
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        title: Text(
          'OWeather',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {
              print('refresh button clicked ');
            },
            icon: Icon(Icons.refresh),
          ),
        ], //actions
      ),


      body: temp == 0.0? LinearProgressIndicator(
            color: const Color.fromARGB(255, 28, 119, 255),) : Padding(
              padding: const EdgeInsets.all(10.0),
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  children: [
              SizedBox(
                width: double.infinity,
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  elevation: 20,

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        Text(
                          '$temp K',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.cloud, size: 40),
                        Text(
                          currentSky,
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: Colors.black
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Weather Forecast',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 10),

              SingleChildScrollView(
                scrollDirection: Axis.horizontal,

                child: Row(
                  children: [
                    HourlyForecastItem(
                        time :'00:00',
                        tempareture: '320°C',
                        icon : Icons.cloud,
                    ),

                    HourlyForecastItem(
                        time :'03:00',
                        tempareture: '300.52°K',
                        icon : Icons.sunny,
                    ),

                    HourlyForecastItem(
                        time :'06:00',
                        tempareture: '302.22°K',
                        icon : Icons.cloud,
                    ),

                    HourlyForecastItem(
                        time :'09:00',
                        tempareture: '300.12°K',
                        icon : Icons.cloud,
                        ),
                    HourlyForecastItem(
                        time :'12:00',
                        tempareture: '304.12°K',
                        icon : Icons.cloud,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Additional Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
              SizedBox(height: 10),
              Row(
                mainAxisAlignment : MainAxisAlignment.spaceAround,
                children: [
                AdditionalInfoitem(
                    icon : Icons.water_drop,
                    label : 'humidity',
                    value : '60%',
                ),
                AdditionalInfoitem(
                    icon : Icons.air,
                    label : 'wind speed',
                    value : '10 km/h'
                    ),
                AdditionalInfoitem(
                    icon : Icons.thermostat_auto,
                    label : 'temperature',
                    value : '25°C'
                    ),
                ]),
            ],
          ),
        ),
      ),
      backgroundColor:  Colors.blue,
    );
  }
}

