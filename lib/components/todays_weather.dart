import 'package:flutter/material.dart';
import 'package:flutter_weather_bg_null_safety/bg/weather_bg.dart';
import 'package:flutter_weather_bg_null_safety/utils/weather_type.dart';
import 'package:intl/intl.dart';
import 'package:my_project/models/weather_model.dart';

class TodaysWeather extends StatelessWidget {
  const TodaysWeather({super.key, this.weatherModel});

  final WeatherModel? weatherModel;

  WeatherType getWeatherType(Current? current){
  if(current?.isDay == 1){

    if(current?.condition?.text == "Sunny"){
      return WeatherType.sunny;
    }else if(current?.condition?.text == "OverCast"){
      return WeatherType.overcast;
    }else if(current?.condition?.text == "Partly Cloudy"){
      return WeatherType.cloudy;
    }else if(current?.condition?.text == "Cloudy"){
      return WeatherType.cloudy;
    }else if(current?.condition?.text == "Mist"){
      return WeatherType.lightSnow;
    }else if(current!.condition!.text!.contains("Thunder")){
      return WeatherType.thunder;
    }else if(current!.condition!.text!.contains("rain")){
      return WeatherType.heavyRainy;
    }else if(current!.condition!.text!.contains("showers")){
      return WeatherType.middleSnow;
    }else if(current?.condition?.text == "Clear"){
      return WeatherType.sunny;
    }
  }else{
    if(current?.condition?.text == "Sunny"){
      return WeatherType.sunny;
    }else if(current?.condition?.text == "OverCast"){
      return WeatherType.overcast;
    }else if(current?.condition?.text == "Partly Cloudy"){
      return WeatherType.cloudyNight;
    }else if(current?.condition?.text == "Cloudy"){
      return WeatherType.cloudyNight;
    }else if(current?.condition?.text == "Mist"){
      return WeatherType.lightSnow;
    }else if(current!.condition!.text!.contains("Thunder")){
      return WeatherType.thunder;
    }else if(current!.condition!.text!.contains("rain")){
      return WeatherType.heavyRainy;
    }else if(current!.condition!.text!.contains("showers")){
      return WeatherType.middleSnow;
    }else if(current?.condition?.text == "Clear"){
      return WeatherType.sunnyNight;
    }

  }
  return WeatherType.thunder;
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        WeatherBg(
          weatherType: getWeatherType(weatherModel?.current),
          width: MediaQuery.of(context).size.width,
          height: 300,
        ),
        SizedBox(
          height: 300,
          width: double.infinity,
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  children: [
                    Text(
                      weatherModel?.location?.name ?? "",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                     DateFormat.yMMMMEEEEd().format(DateTime.parse(
                         weatherModel?.current?.lastUpdated.toString() ?? "")),
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  const SizedBox(width: 8),
                  Image.network(
                      "https:${weatherModel?.current?.condition?.icon ?? ""}"
                  ),
                  Spacer(),
                  Column(
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 8.0),
                            child: Text(weatherModel?.current?.tempC?.round().toString()?? "",style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 40,
                              color: Colors.pink
                            ),),
                          ),
                          Text('o',style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.pink,
                          ),)
                        ],
                      ),
                      Text(weatherModel?.current?.condition?.text ?? "",style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.white,
                      ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 8),
                ],
              ),
              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(30),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text('Feels Like',style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),

                            Text(
                              weatherModel?.current?.feelslikeC?.round()?.toString() ?? '',
                              style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'Wind',
                              style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),

                            Text(
                             " ${ weatherModel?.current?.windKph?.round()
                                  ?.toString() ?? ''}km/h",
                              style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text('Humidity',style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),

                            Text(
                              "${weatherModel?.current?.humidity?.round()
                                  ?.toString() ?? ''}%",
                              style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              'visibility',
                              style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),

                            Text(
                             " ${ weatherModel?.current?.visKm?.round()
                                  ?.toString() ?? ''}km",
                              style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ],
    );
  }
}
