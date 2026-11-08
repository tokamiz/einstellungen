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

  double traningDailyGoal = 30.0;
  double maxGoalsPerDay = 1;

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

  final Map<String, bool> notificationTimes = {
    '6:00': false,
    '7:00': false,
    '8:00': false,
    '9:00': false,
    '10:00': false,
  };

  final Map<String, String> notificationTypes = {
    'Erinnerungen': 'reminders',
    'Erfolge': 'achievements',
    'Wochenziele': 'weeklyTargets',
    'Updates': 'updates',
  };

  String selectedNotificationsType = 'achievements';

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
                        currentValue: maxGoalsPerDay,
                        divisionsSize: 29,
                        minValue: 1,
                        maxValue: 30,
                        onChanged: (value) {
                          setState(() {
                            maxGoalsPerDay = value;
                          });
                        },
                      ),
                      Text('Trainingsziel: ${maxGoalsPerDay.round()} pro Tag'),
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
                      TrainingsCheckbox(
                        checkboxs: notificationTimes,
                        onChanged: (key, value) => setState(() {
                          notificationTimes[key] = value ?? false;
                        }),
                      ),
                      Divider(thickness: 1),
                      Text('Benachrichtigungstypen'),
                      TrainingsRadioButton(
                        buttons: notificationTypes,
                        selected: selectedNotificationsType,
                        direction: Axis.vertical,
                        onChanged: (value) => setState(() {
                          selectedNotificationsType = value!;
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
