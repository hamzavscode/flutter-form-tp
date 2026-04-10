import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "DevOAM",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ), // ThemeData
      home: MyHomePage(title: "First Page"),
    ); // MaterialApp
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;
  @override
  State<StatefulWidget> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _nomController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  String _genre = 'Homme';
  bool _codage = false;
  bool _design = false;
  bool _gaming = false;
  double _competanceLevel = 1.0;
  String _formation = "Informatique";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "saisir votre nom",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _nomController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "entrez votre nom",
                ),
              ),
              Text(
                "saisir votre age",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 10),
              TextField(
                controller: _ageController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: "entrez votre age",
                ),
                keyboardType: TextInputType.number,
              ),

              Text(
                "Genre :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              Row(
                children: [
                  Radio<String>(
                    value: "Homme",
                    groupValue: _genre,
                    onChanged: (String? value) {
                      setState(() {
                        _genre = value!;
                      });
                    },
                  ), // Radio
                  Text("Homme"),
                  SizedBox(width: 12),
                  Radio<String>(
                    value: "femme",
                    groupValue: _genre,
                    onChanged: (String? value) {
                      setState(() {
                        _genre = value!;
                      });
                    },
                  ),
                  Text("femme"),
                ],
              ),
              SizedBox(height: 20),

              Text(
                "Centre d'intérêt :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              CheckboxListTile(
                title: Text("Codage"),
                value: _codage,
                onChanged: (bool? value) {
                  setState(() {
                    _codage = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: Text("Design"),
                value: _design,
                onChanged: (bool? value) {
                  setState(() {
                    _design = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              CheckboxListTile(
                title: Text("Gaming"),
                value: _gaming,
                onChanged: (bool? value) {
                  setState(() {
                    _gaming = value!;
                  });
                },
                controlAffinity: ListTileControlAffinity.leading,
              ),
              Text(
                "Niveau de programmation :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              Row(
                children: [
                  Text("Débutant"),
                  Expanded(
                    child: Slider(
                      value: _competanceLevel,
                      min: 1.0,
                      max: 5.0,
                      divisions: 4,
                      onChanged: (double value) {
                        setState(() {
                          _competanceLevel = value;
                        });
                      },
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                "Formation :",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              DropdownButton<String>(
                value: _formation,
                onChanged: (String? newValue) {
                  setState(() {
                    _formation = newValue!;
                  });
                },
                items:
                    <String>[
                      'Informatique',
                      'Design',
                      'Marketing',
                      'Finance',
                    ].map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    }).toList(),
              ),
              SizedBox(height: 12),

              Center(
                child: ElevatedButton(
                  onPressed: () {
                    String nom = _nomController.text;
                    String age = _ageController.text;
                    List<String> interets = [];
                    if (_codage) interets.add("Codage");
                    if (_design) interets.add("Design");
                    if (_gaming) interets.add("Gaming");
                    String interetsText = interets.isEmpty
                        ? "Aucun"
                        : interets.join(", ");

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'bonsoir $nom , vous avez $age ans, Genre: $_genre, Intérêts: $interetsText, Formation: $_formation, Niveau: ${_competanceLevel.toStringAsFixed(1)}',
                        ),
                      ),
                    );
                  },
                  child: Text("valide"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nomController.dispose();
    _ageController.dispose();
    super.dispose();
  }
}
