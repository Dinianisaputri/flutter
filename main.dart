import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Konversi Suhu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const MyHomePage(title: 'Konversi Suhu - Dini Anisa Putri'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  TextEditingController celciusController = TextEditingController();

  double fahrenheit = 0;
  double kelvin = 0;
  double reamur = 0;

  void konversiSuhu() {
    setState(() {
      double c = double.parse(celciusController.text);

      fahrenheit = (c * 9 / 5) + 32;
      kelvin = c + 273.15;
      reamur = c * 4 / 5;
    });
  }

  void reset() {
    setState(() {
      celciusController.clear();
      fahrenheit = 0;
      kelvin = 0;
      reamur = 0;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Masukkan Suhu Celcius",
                style: TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 10),

              TextField(
                controller: celciusController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: "Celcius",
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: konversiSuhu,
                child: const Text("Konversi"),
              ),

              const SizedBox(height: 20),

              Text(
                "Fahrenheit : $fahrenheit °F",
                style: const TextStyle(fontSize: 18),
              ),

              Text(
                "Kelvin : $kelvin K",
                style: const TextStyle(fontSize: 18),
              ),

              Text(
                "Reamur : $reamur °R",
                style: const TextStyle(fontSize: 18),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: reset,
                child: const Text("Reset"),
              ),

            ],
          ),
        ),
      ),
    );
  }
}