import 'package:fitness_app/display_settings.dart';
import 'package:fitness_app/font_size_slider.dart';
import 'package:fitness_app/units_system.dart';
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
  final Map<String, bool> dataProtectionSettings = {
    'Daten teilen': false,
    'Analytics erlauben': false,
    'Standort verwenden': false,
  };
  final Map<String, String> unitSystem = {
    'Metrisch': 'metric',
    'Imperial': 'imperial',
  };
  String selectedUnit = 'metric';
  final Map<String, String> designModus = {
    'Hell': 'bright',
    'Dunkel': 'dark',
    'Automatisch': 'automatically',
  };
  String selectedDesign = 'automatically';
  double currentFontSize = 18;
  int maxStep = 1;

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
          width: 650,
          child: ListView(
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: ListTile(
                    title: Text(
                      'Push-Benachrichtigung',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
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
                      Text(
                        'Trainings-Kategorien',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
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
                        Text(
                          'Schwierigkeitsgrad',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Divider(thickness: 1),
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
                      Text(
                        'Tägliches Trainingsziel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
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
                      Text(
                        'Sprache',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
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
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(
                        'Datenschutz-Einstellungen',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
                      for (MapEntry<String, bool> entry
                          in dataProtectionSettings.entries)
                        CheckboxListTile(
                          title: Text(entry.key),
                          value: entry.value,
                          onChanged: (bool? value) {
                            setState(() {
                              dataProtectionSettings[entry.key] =
                                  value ?? false;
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
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          'Anzeigeeinstellungen',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      Divider(thickness: 1),
                      Text('Einheiten-System'),
                      UnitsSystem(
                        units: unitSystem,
                        selected: selectedUnit,
                        onChanged: (value) => setState(() {
                          selectedUnit = value!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Design-Modus'),
                      DisplaySettings(
                        designs: designModus,
                        selected: selectedDesign,
                        onChanged: (value) => setState(() {
                          selectedDesign = value!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Schriftgröße'),
                      FontSizeSlider(currentFontSize: currentFontSize, divisionsSize: 12, minValue: 12, maxValue: 24, onChanged: (value) => setState(() {
                        currentFontSize = value;
                      })),
                      Text('Schriftgröße: ${currentFontSize.round()} px'),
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
