import 'package:flutter/material.dart';

class FitTracker extends StatefulWidget {
  const new({super.key});

  @override
  State<FitTracker> createState() => _FitTrackerState();
}

class _FitTrackerState extends State<FitTracker> {
  bool notificationsEnabled = true;
  final Map<String, bool> trainingCategories = {
    'Cardio': false,
    'Krafttraining': false,
    'Yoga': false,
    'Laufen': false,
  };
  final Map<String, String> difficultyLevels = {
    'Anfänger': 'beginner',
    'Fortgeschritten': 'advanced',
    'Experte': 'expert',
  };
  String selectedLevel = 'beginner';
  double traningDailyGoal = 30.0;
  int maxGoalsPerDay = 1;
  final List<String> languages = ['Deutsch', 'English', 'Español'];
  String selectedLanguage = 'Deutsch';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Einstellungen'),
      ),
      body: Center(
        child: Container(
          padding: EdgeInsets.all(16),
          width: 600,
          child: ListView(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Card(
                  child: ListTile(
                    title: Text('Push-Benachrichtigung'),
                    trailing: Switch(
                      value: notificationsEnabled,
                      onChanged: (value) {
                        setState(() {
                          notificationsEnabled = value;
                        });
                      },
                    ),
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text('Trainings-Kategorien'),
                      for (MapEntry<String, bool> entry
                          in trainingCategories.entries)
                        CheckboxListTile(
                          title: Text(entry.key),
                          value: entry.value,
                          onChanged: (bool? value) {
                            setState(() {
                              trainingCategories[entry.key] = value ?? false;
                            });
                          },
                        ),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: RadioGroup<String>(
                    groupValue: selectedLevel,
                    onChanged: (String? value) {
                      setState(() {
                        selectedLevel = value!;
                      });
                    },
                    child: Column(
                      children: [
                        Text('Schwierigkeitsgrad'),
                        for (MapEntry<String, String> entry
                            in difficultyLevels.entries)
                          RadioListTile(
                            title: Text(entry.key),
                            value: entry.value,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text('Tägliches Trainingsziel'),
                      Slider(
                        value: maxGoalsPerDay.toDouble(),
                        min: 1.0,
                        max: 30.0,
                        divisions: 30,
                        onChanged: (double value) {
                          setState(() {
                            maxGoalsPerDay = value.round();
                          });
                        },
                      ),
                      Text('Trainigsziel: $maxGoalsPerDay pro Tag'),
                    ],
                  ),
                ),
              ),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text('Sprache'),
                      SizedBox(height: 16),
                      DropdownButton<String>(
                        value: selectedLanguage,
                        itemHeight: 48,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        borderRadius: BorderRadius.circular(8),
                        onChanged: (String? newValue) {
                          setState(() {
                            selectedLanguage = newValue!;
                          });
                        },
                        items: languages.map<DropdownMenuItem<String>>((
                          String value,
                        ) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              child: Row(children: [Text(value)]),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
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
