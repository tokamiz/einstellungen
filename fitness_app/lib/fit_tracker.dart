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
  double traningDailygoyl = 30;
  final List<String> languages = ['Deutsch', 'English', 'Español'];
  String language = 'Deutsch';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text('Einstellungen'),
      ),
      body: Center(
        child: Column(
          children: [
            Card(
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
            Card(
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
            Card(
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
                      RadioListTile(title: Text(entry.key), value: entry.value),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
