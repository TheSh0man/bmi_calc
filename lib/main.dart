import 'package:flutter/material.dart';

void main() {
  runApp(BMICalculatorApp());
}

// ==================== APP ====================
class BMICalculatorApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BMI Calculator',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Color(0xFF090E21),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xFF272A4E), // Match cards color
          surfaceTintColor: Colors.transparent, // Fix Material 3 tinting issue
          elevation: 0, // Remove shadow that might alter perception
          centerTitle: true,
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        fontFamily: 'Roboto',
      ),
      home: HomeScreen(),
    );
  }
}

enum Gender { male, female }

// ==================== HOME SCREEN ====================
class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Gender? _selectedGender;
  double _height = 170;
  double _weight = 60.0;
  double _age = 25.0;

  void _calculate() {
    if (_selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select your gender'),
          backgroundColor: Color(0xFFFF0000),
        ),
      );
      return;
    }

    double heightInMeters = _height / 100;
    double bmi = _weight / (heightInMeters * heightInMeters);

    String category;
    String description;
    Color categoryColor;

    if (bmi < 18.5) {
      category = 'UNDERWEIGHT';
      description = 'You have a lower than normal body weight. You can eat a bit more.';
      categoryColor = Colors.blueAccent;
    } else if (bmi < 25) {
      category = 'NORMAL';
      description = 'You have a normal body weight. Good job!';
      categoryColor = Colors.greenAccent;
    } else if (bmi < 30) {
      category = 'OVERWEIGHT';
      description = 'You have a higher than normal body weight. Try to exercise more.';
      categoryColor = Colors.orangeAccent;
    } else {
      category = 'OBESE';
      description = 'You have a much higher than normal body weight. Consider consulting a doctor.';
      categoryColor = Colors.redAccent;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultScreen(
          bmi: bmi,
          category: category,
          description: description,
          categoryColor: categoryColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF272A4E),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text('BMI calculator'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // 1. Gender Selection Row
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(25, 25, 25, 15),
              child: Row(
                children: [
                  Expanded(
                    child: GenderCard(
                      icon: Icons.female,
                      label: 'FEMALE',
                      isSelected: _selectedGender == Gender.female,
                      onTap: () {
                        setState(() {
                          _selectedGender = Gender.female;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 25),
                  Expanded(
                    child: GenderCard(
                      icon: Icons.male,
                      label: 'MALE',
                      isSelected: _selectedGender == Gender.male,
                      onTap: () {
                        setState(() {
                          _selectedGender = Gender.male;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 2. Height Card
          Expanded(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 25, vertical: 15),
              child: HeightCard(
                height: _height,
                onChanged: (value) {
                  setState(() {
                    _height = value;
                  });
                },
              ),
            ),
          ),

          // 3. Weight & Age Row
          Expanded(
            child: Padding(
              padding: EdgeInsets.fromLTRB(25, 15, 25, 25),
              child: Row(
                children: [
                  Expanded(
                    child: CounterCard(
                      label: 'WEIGHT',
                      value: _weight,
                      onDecrement: () {
                        setState(() {
                          if (_weight > 0) _weight -= 0.5;
                        });
                      },
                      onIncrement: () {
                        setState(() {
                          _weight += 0.5;
                        });
                      },
                    ),
                  ),
                  SizedBox(width: 25),
                  Expanded(
                    child: CounterCard(
                      label: 'AGE',
                      value: _age,
                      onDecrement: () {
                        setState(() {
                          if (_age > 0) _age -= 1;
                        });
                      },
                      onIncrement: () {
                        setState(() {
                          _age += 1;
                        });
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 4. Calculate Button
          SizedBox(
            width: double.infinity,
            height: 70,
            child: ElevatedButton(
              onPressed: _calculate,
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF0000),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                textStyle: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              child: Text('CALCULATE'),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== RESULT SCREEN ====================
class ResultScreen extends StatelessWidget {
  final double bmi;
  final String category;
  final String description;
  final Color categoryColor;

  ResultScreen({
    required this.bmi,
    required this.category,
    required this.description,
    required this.categoryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF272A4E),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text('BMI RESULT'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsets.only(left: 25, top: 20, bottom: 10),
            child: Text(
              'Your Result',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          Expanded(
            child: Container(
              margin: EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: Color(0xFF272A4E),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    category,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: categoryColor,
                      letterSpacing: 2,
                    ),
                  ),
                  Text(
                    bmi.toStringAsFixed(1),
                    style: TextStyle(
                      fontSize: 80,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 30),
                    child: Text(
                      description,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            height: 70,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFF0000),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.zero,
                ),
                textStyle: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              child: Text('RE-CALCULATE'),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== GENDER CARD WIDGET ====================
class GenderCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  GenderCard({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF4CAF50) : Color(0xFF272A4E),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 80,
              color: Colors.white,
            ),
            SizedBox(height: 15),
            Text(
              label,
              style: TextStyle(
                fontSize: 22, // Larger text
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ==================== HEIGHT CARD WIDGET ====================
class HeightCard extends StatelessWidget {
  final double height;
  final ValueChanged<double> onChanged;

  HeightCard({
    required this.height,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF272A4E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                'HEIGHT',
                style: TextStyle(
                  fontSize: 22, // Larger text
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 2,
                ),
              ),
              SizedBox(width: 5),
              Text(
                'cm',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white70,
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: Color(0xFF6C63FF),
              inactiveTrackColor: Colors.white24,
              thumbColor: Color(0xFFFF0000),
              overlayColor: Color(0xFFFF0000).withOpacity(0.2),
              thumbShape: CustomThumbShape(),
              trackHeight: 3.0,
            ),
            child: Slider(
              value: height,
              min: 100,
              max: 220,
              onChanged: onChanged,
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== CUSTOM SLIDER THUMB ====================
class CustomThumbShape extends SliderComponentShape {
  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size(40, 80); // Provide enough bounds so drawing isn't clipped
  }

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    Canvas canvas = context.canvas;

    Paint redPaint = Paint()
      ..color = Color(0xFFFF0000)
      ..style = PaintingStyle.fill;

    // Small dot directly on the slider track
    canvas.drawCircle(center, 7, redPaint);

    // Large circle floating above the track
    Offset topCircleCenter = Offset(center.dx, center.dy - 35);
    canvas.drawCircle(topCircleCenter, 18, redPaint);

    // Triangle connecting the top circle to the small dot
    Path triangle = Path()
      ..moveTo(center.dx, center.dy - 5) // Bottom tip near the dot
      ..lineTo(center.dx - 12, center.dy - 25) // Top left
      ..lineTo(center.dx + 12, center.dy - 25) // Top right
      ..close();
    canvas.drawPath(triangle, redPaint);

    // Text "170" inside the floating top circle
    int heightVal = (100 + (220 - 100) * value).toInt();
    TextSpan span = TextSpan(
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
      text: heightVal.toString(),
    );
    TextPainter tp = TextPainter(
      text: span,
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(
      canvas,
      Offset(topCircleCenter.dx - tp.width / 2, topCircleCenter.dy - tp.height / 2),
    );
  }
}

// ==================== COUNTER CARD WIDGET ====================
class CounterCard extends StatelessWidget {
  final String label;
  final double value;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  CounterCard({
    required this.label,
    required this.value,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Color(0xFF272A4E),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 22, // Larger text
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 10),
          Text(
            value % 1 == 0 ? value.toInt().toString() : value.toStringAsFixed(1),
            style: TextStyle(
              fontSize: 45,
              fontWeight: FontWeight.w900,
              color: Colors.white,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              RoundButton(
                icon: Icons.remove,
                onTap: onDecrement,
              ),
              SizedBox(width: 15),
              RoundButton(
                icon: Icons.add,
                onTap: onIncrement,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ==================== ROUND BUTTON WIDGET ====================
class RoundButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  RoundButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return RawMaterialButton(
      onPressed: onTap,
      elevation: 2,
      constraints: BoxConstraints.tightFor(
        width: 50,
        height: 50,
      ),
      shape: CircleBorder(),
      fillColor: Colors.white,
      child: Icon(
        icon,
        color: Color(0xFF272A4E),
        size: 30,
      ),
    );
  }
}