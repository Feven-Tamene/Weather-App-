import 'package:flutter/material.dart';
import '../services/weather_service.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final controller = TextEditingController();
  final service = WeatherService();

  Map<String, dynamic>? weather;
  bool loading = false;

  final List<String> cities = [
    "Addis Ababa",
    "London",
    "New York",
    "Tokyo",
    "Dubai",
  ];

  void search() async {
    if (controller.text.isEmpty) return;

    setState(() => loading = true);

    final result = await service.getWeather(controller.text);

    setState(() {
      weather = result;
      loading = false;
    });
  }

  Future<Map<String, dynamic>?> fetchCity(String city) async {
    return await service.getWeather(city);
  }

  Color getWeatherColor() {
    if (weather == null) return const Color(0xff4A90E2);

    String main = weather!["weather"][0]["main"];

    switch (main) {
      case "Clouds":
        return const Color(0xff7F8FA6);
      case "Rain":
        return const Color(0xff4A69BD);
      case "Clear":
        return const Color(0xff2ECC71);
      case "Thunderstorm":
        return const Color(0xff2F3640);
      default:
        return const Color(0xff4A90E2);
    }
  }

  Widget suggestionCard(String city, Map<String, dynamic>? data) {
    return GestureDetector(
      onTap: () {
        controller.text = city;
        search();
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            )
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.location_on, color: Color.fromARGB(255, 78, 157, 221)),

            const SizedBox(width: 10),

            Expanded(
              child: Text(
                city,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color.fromARGB(255, 30, 28, 45),
                ),
              ),
            ),

            if (data != null)
              Row(
                children: [
                  Image.network(
                    "https://openweathermap.org/img/wn/${data["weather"][0]["icon"]}@2x.png",
                    width: 40,
                  ),
                  Text(
                    "${data["main"]["temp"].round()}°",
                    
                    style: const TextStyle(fontWeight: FontWeight.bold,color: Color.fromARGB(255, 2, 1, 89),),
                  ),
          
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget weatherInfo(IconData icon, String title, String value) {
    return Column(
      children: [
        Icon(icon, color: Colors.blue),
        const SizedBox(height: 5),
        Text(title, style: const TextStyle(color: Color.fromARGB(255, 41, 40, 40))),
        Text(value,
            style: const TextStyle(
              color: Color.fromARGB(255, 1, 196, 255),
              fontWeight: FontWeight.bold,
            )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final color = getWeatherColor();

    return Scaffold(
      backgroundColor: const Color(0xffF2F6FC),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // 🔵 HEADER (NO EMPTY SPACE FIXED)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withOpacity(0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(40),
                    bottomRight: Radius.circular(40),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Weather App",
                      style: TextStyle(
                        fontSize: 32,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // SEARCH
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.25),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: TextField(
                        controller: controller,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          hintText: "Search city...",
                          hintStyle: const TextStyle(color: Color.fromARGB(179, 119, 119, 119)),
                          icon: const Icon(Icons.location_city_sharp, color: Colors.white),
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.search, color: Colors.white),
                            onPressed: search,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // LOADING
              if (loading)
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: CircularProgressIndicator(),
                ),

              // WEATHER CARD
              if (weather != null)
                Container(
                  margin: const EdgeInsets.all(20),
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                      )
                    ],
                  ),
                  child: Column(
                    children: [

                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          icon: const Icon(Icons.close),
                          onPressed: () {
                            setState(() {
                              weather = null;
                            });
                          },
                        ),
                      ),

                      Text(
                        weather!["name"],
                        style: const TextStyle(
                          fontSize: 26,
                          color: Color.fromARGB(255, 2, 1, 89),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Image.network(
                        "https://openweathermap.org/img/wn/${weather!["weather"][0]["icon"]}@4x.png",
                        width: 120,
                      ),

                      Text(
                        "${weather!["main"]["temp"].round()}°",
                        style: const TextStyle(
                          fontSize: 60,
                          color: Color.fromARGB(255, 166, 202, 243),
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        weather!["weather"][0]["description"],
                        style: const TextStyle(color: Colors.grey),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          weatherInfo(Icons.water_drop, "Humidity",
                              "${weather!["main"]["humidity"]}%"),
                          weatherInfo(Icons.air, "Wind",
                              "${weather!["wind"]["speed"]}"),
                          weatherInfo(Icons.thermostat, "Feels",
                              "${weather!["main"]["feels_like"].round()}°"),
                        ],
                      ),
                    ],
                  ),
                ),

              // CITIES
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Popular Cities",
                    style: TextStyle(
                      fontSize: 22,
                      color: Color.fromARGB(255, 20, 18, 37),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              ListView(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: cities.map((city) {
                  return FutureBuilder(
                    future: fetchCity(city),
                    builder: (context, snapshot) {
                      return suggestionCard(city, snapshot.data);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}