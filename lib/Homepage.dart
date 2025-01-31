import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather/weather.dart';
import 'consts.dart';
import 'dart:async';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  Color getBackgroundColor() {
    int hour = DateTime.now().hour;

    if (hour >= 6 && hour < 10) {
      return Color(0xFFFFFAF0); // Morning
    } else if (hour >= 10 && hour < 16) {
      return Color(0xFF87CEEB); // Daytime
    } else if (hour >= 16 && hour < 19) {
      return Color(0xFFFF8C42); // Evening
    } else {
      return Color(0xFF1E293B); // Night
    }
  }

  Color getTextColor() {
    int hour = DateTime.now().hour;
    if (hour >= 6 && hour < 10) {
      return Color(0xFF1E293B);
      // Morning
    } else if (hour >= 10 && hour < 16) {
      return Color.fromARGB(255, 6, 65, 88); // Daytime
    } else if (hour >= 16 && hour < 19) {
      return Color.fromARGB(255, 224, 238, 238); // Evening
    } else {
      return Color(0xFFFFFAF0); // Night
    }
  }

  String? selectedCity;
  List<String> cities = [
    "New York",
    "London",
    "Tokyo",
    "Lagos",
    "Berlin"
  ]; // Replace with API data

  // Function to fetch cities from API
  Future<List<String>> fetchCities() async {
    return [
      "New York",
      "London",
      "Tokyo",
      "Lagos",
      "Berlin"
    ]; // Simulated API response
  }

  void _showCityDropdown() async {
    List<String> fetchedCities = await fetchCities();

    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Container(
          height: 300,
          child: ListView.builder(
            itemCount: fetchedCities.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(fetchedCities[index]),
                onTap: () {
                  setState(() {
                    selectedCity = fetchedCities[index];
                  });
                  Navigator.pop(context);
                  _updateWeather();
                },
              );
            },
          ),
        );
      },
    );
  }

  void _updateWeather() {
    if (selectedCity == null || selectedCity!.isEmpty) return;

    print("Fetching weather for $selectedCity...");
    _wf.currentWeatherByCityName(selectedCity!).then((w) {
      if (w != null) {
        setState(() {
          _weather = w;
          selectedCity = _weather?.areaName ?? "Lagos"; // Ensure a valid city
        });
        print("Weather updated for $selectedCity.");
      } else {
        print("Weather data is null.");
      }
    }).catchError((error) {
      print("Error fetching weather: $error");
    });
  }

  final WeatherFactory _wf = WeatherFactory(OPEN_WEATHER_API_KEY);

  Timer? _timer;
  Weather? _weather;

  @override
  void initState() {
    super.initState();
    selectedCity = "Lagos"; // Default city

    _updateWeather();
    // Fetch weather at startup
    // Start a timer to update the time every second
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel(); // Cancel the timer when widget is disposed
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
          color: getBackgroundColor(),
          height: MediaQuery.of(context).size.height,
          child: Padding(
            padding: const EdgeInsets.all(15.0),
            child: BodyUI(),
          )),
    );
  }

  Widget BodyUI() {
    if (_weather == null) {
      return (Center(
        child: Container(
          child: CircularProgressIndicator(
            color: Colors.blueAccent,
          ),
        ),
      ));
    }
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      height: MediaQuery.of(context).size.width,
      child: Column(
        children: [
          _locationHeader(),
          SizedBox(height: MediaQuery.of(context).size.height * 0.08),
          _dateTimeInfo(),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.05,
          ),
          _weatherIcon(),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          _currentTemp(),
          SizedBox(
            height: MediaQuery.of(context).size.height * 0.02,
          ),
          _extraInfo()
        ],
      ),
    );
  }

  Widget _locationHeader() {
    return InkWell(
      onTap: _showCityDropdown, // Opens city selection dropdown
      child: Text(
        selectedCity ?? "Select City",
        style: TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }

  // Widget _dateTimeInfo() {
  //   DateTime now = _weather!.date!;
  //   return Column(children: [
  //     Text(DateFormat("h:mm a").format(now),
  //         style: TextStyle(fontSize: 35, color: getTextColor())),
  //     SizedBox(height: 10),
  //     Row(
  //       mainAxisAlignment: MainAxisAlignment.center,
  //       crossAxisAlignment: CrossAxisAlignment.center,
  //       children: [
  //         Padding(
  //           padding: const EdgeInsets.symmetric(horizontal: 8.0),
  //           child: Text(DateFormat("EEEE").format(now),
  //               style: TextStyle(
  //                   fontSize: 35,
  //                   fontWeight: FontWeight.w700,
  //                   color: getTextColor())),
  //         ),
  //         Text("${DateFormat("d.MM.y").format(now)}",
  //             style: TextStyle(
  //                 fontSize: 35,
  //                 fontWeight: FontWeight.w700,
  //                 color: getTextColor())),
  //       ],
  //     )
  //   ]);
  // }

  Widget _dateTimeInfo() {
    if (_weather == null || _weather!.date == null) {
      return SizedBox(); // Prevent errors if weather is not yet fetched
    }

    // Get the elapsed time since the last weather update
    DateTime updatedTime = _weather!.date!.add(Duration(
      seconds: DateTime.now().difference(_weather!.date!).inSeconds,
    ));

    return Column(children: [
      Text(
        DateFormat("h:mm a").format(updatedTime), // Format for time
        style: TextStyle(fontSize: 35, color: getTextColor()),
      ),
      SizedBox(height: 10),
      Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Text(
              DateFormat("EEEE").format(updatedTime), // Format for day
              style: TextStyle(
                  fontSize: 35,
                  fontWeight: FontWeight.w700,
                  color: getTextColor()),
            ),
          ),
          Text(
            DateFormat("d.MM.y").format(updatedTime), // Format for date
            style: TextStyle(
                fontSize: 35,
                fontWeight: FontWeight.w700,
                color: getTextColor()),
          ),
        ],
      ),
    ]);
  }

  Widget _weatherIcon() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.2,
          decoration: BoxDecoration(
              image: DecorationImage(
                  image: NetworkImage(
                      "http://openweathermap.org/img/wn/${_weather?.weatherIcon}@4x.png"))),
        ),
        Text(
          _weather?.weatherDescription ?? "",
          style: TextStyle(color: getTextColor(), fontSize: 20),
        )
      ],
    );
  }

  Widget _currentTemp() {
    return Text(
      "${_weather?.temperature?.celsius?.toStringAsFixed(0)}\u00B0C",
      style: TextStyle(
          color: getTextColor(), fontSize: 90, fontWeight: FontWeight.w500),
    );
  }

  Widget _extraInfo() {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.15,
      width: MediaQuery.sizeOf(context).width * 0.80,
      decoration: BoxDecoration(
          color: Colors.deepPurpleAccent,
          borderRadius: BorderRadius.circular(20)),
      padding: EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Max: ${_weather?.tempMax?.celsius?.toStringAsFixed(0)}\u00B0C",
                style: TextStyle(color: getTextColor(), fontSize: 15),
              ),
              Text(
                "Min: ${_weather?.tempMin?.celsius?.toStringAsFixed(0)}\u00B0C",
                style: TextStyle(color: getTextColor(), fontSize: 15),
              )
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Wind: ${_weather?.windSpeed?.toStringAsFixed(0)}m/s",
                style: TextStyle(color: getTextColor(), fontSize: 15),
              ),
              Text(
                "Humidity: ${_weather?.humidity?.toStringAsFixed(0)}%",
                style: TextStyle(color: getTextColor(), fontSize: 15),
              )
            ],
          )
        ],
      ),
    );
  }
}
