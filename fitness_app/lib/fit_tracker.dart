import 'package:fitness_app/trainings_checkbox.dart';
import 'package:fitness_app/trainings_dropdown_menu.dart';
import 'package:fitness_app/trainings_radio_button.dart';
import 'package:fitness_app/trainings_slider.dart';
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

  double trainingDailyGoal = 30.0;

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

  final Map<String, String> notificationTimes = {
    '6:00': 'six',
    '7:00': 'seven',
    '8:00': 'eight',
    '9:00': 'nine',
    '10:00': 'ten',
  };
  String selectedNotificationsTime = 'seven';

  final Map<String, bool> notificationTypes = {
    'Erinnerungen': false,
    'Erfolge': false,
    'Wochenziele': false,
    'Updates': false,
  };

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
                      'Push-Benachrichtigungen',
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
                      TrainingsCheckbox(
                        checkboxs: trainingCategories,
                        onChanged: (key, value) => setState(() {
                          trainingCategories[key] = value ?? false;
                        }),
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
                        'Schwierigkeitsgrad',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
                      TrainingsRadioButton(
                        buttons: difficultyLevels,
                        selected: selectedLevel,
                        direction: Axis.vertical,
                        onChanged: (value) => setState(() {
                          selectedLevel = value!;
                        }),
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
                        'Tägliches Trainingsziel',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
                      TrainingsSlider(
                        currentValue: trainingDailyGoal,
                        divisionsSize: 30,
                        minValue: 30,
                        maxValue: 180,
                        onChanged: (value) {
                          setState(() {
                            trainingDailyGoal = value;
                          });
                        },
                      ),
                      Text(
                        'Trainingsziel: ${trainingDailyGoal.round()} pro Minuten',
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
                        'Sprache',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
                      SizedBox(height: 16),
                      TrainingsDropdownMenu(
                        menuItems: languages,
                        selectedItem: selectedLanguage,
                        onChanged: (String? newValue) => setState(() {
                          selectedLanguage = newValue!;
                        }),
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
                      TrainingsCheckbox(
                        checkboxs: dataProtectionSettings,
                        onChanged: (key, value) => setState(() {
                          dataProtectionSettings[key] = value ?? false;
                        }),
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
                      TrainingsRadioButton(
                        buttons: unitSystem,
                        selected: selectedUnit,
                        direction: Axis.horizontal,
                        onChanged: (value) => setState(() {
                          selectedUnit = value!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Design-Modus'),
                      TrainingsRadioButton(
                        buttons: designModus,
                        selected: selectedDesign,
                        direction: Axis.horizontal,
                        onChanged: (value) => setState(() {
                          selectedDesign = value!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Schriftgröße'),
                      TrainingsSlider(
                        currentValue: currentFontSize,
                        divisionsSize: 12,
                        minValue: 12,
                        maxValue: 24,
                        onChanged: (value) => setState(() {
                          currentFontSize = value;
                        }),
                      ),
                      Text('Schriftgröße: ${currentFontSize.round()} px'),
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
                        'Benachrichtigungsdetails',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Divider(thickness: 1),
                      Text('Benachrichtigungszeit'),
                      TrainingsRadioButton(
                        buttons: notificationTimes,
                        selected: selectedNotificationsTime,
                        direction: Axis.vertical,
                        onChanged: (value) => setState(() {
                          selectedNotificationsTime = value!;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Benachrichtigungstypen'),
                      TrainingsCheckbox(
                        checkboxs: notificationTypes,
                        onChanged: (key, value) => setState(() {
                          notificationTypes[key] = value ?? false;
                        }),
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
