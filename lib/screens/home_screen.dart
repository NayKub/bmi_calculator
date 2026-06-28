import 'package:flutter/material.dart';
import '../utils/bmi_logic.dart';
import 'results_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController weightController = TextEditingController();
  final TextEditingController heightController = TextEditingController();
  final TextEditingController feetController = TextEditingController();
  final TextEditingController inchController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String _selectedGender = 'MALE';
  String _weightUnit = 'KG';
  String _heightUnit = 'CM';

  void _calculateAndNavigate() {
    if (!_formKey.currentState!.validate()) return;

    double weight = double.parse(weightController.text);

    double height;

    if (_heightUnit == 'CM') {
      height = double.parse(heightController.text);
    } else {
      final feet = double.parse(feetController.text);
      final inch = double.parse(inchController.text);

      height = feet * 30.48 + inch * 2.54;
    }

    if (_weightUnit == 'LB') {
      weight *= 0.45359237;
    }
    
    final double bmi = BmiLogic.calculateBmi(weight, height);
    final category = BmiLogic.determineCategory(bmi);

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultsScreen(bmi: bmi, category: category),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _BackgroundPainter()),
          ),
          const Positioned(
            top: 80,
            left: 48,
            child: Text(
              'BMI (BODY MASS INDEX) IS A STANDARD SCREENING\nTOOL USED TO MEASURE BODY FATNESS BY\nCOMPARING YOUR WEIGHT AGAINST YOUR HEIGHT.',
              style: TextStyle(
                color: Colors.white70,
                fontSize: 12,
                height: 1.5,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 48.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text(
                        'B     M     I',
                        style: TextStyle(
                          fontSize: 72,
                          fontWeight: FontWeight.w200,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 32),

                      // Gender Toggle
                      _buildGenderToggle(),
                      const SizedBox(height: 16),

                      // Weight Input
                      Row(
                        children: [

                          Expanded(
                            child: _buildInputField(
                              weightController,
                              'WEIGHT',

                              validator: (val) {
                                if (val == null || val.isEmpty) {
                                  return 'Please enter your weight';
                                }

                                final n = double.tryParse(val);

                                if (n == null || n <= 0) {
                                  return 'Enter a valid weight';
                                }

                                return null;
                              },
                            ),
                          ),

                          const SizedBox(width: 12),
                          Padding(
                            padding: const EdgeInsets.only(top: 8),
                            child: _buildUnitDropdown(
                              value: _weightUnit,

                            items: const [
                              DropdownMenuItem(
                                value: 'KG',
                                child: Text('KG'),
                              ),
                              DropdownMenuItem(
                                value: 'LB',
                                child: Text('LB'),
                              ),
                            ],

                            onChanged: (value) {
                              setState(() {
                                _weightUnit = value!;
                              });
                            },
                          ),
                          

                      )],
                      
                      ),
                      const SizedBox(height: 16),

                      // Height Input
                      Column(
                        children: [

                          // Height Input
                          if (_heightUnit == 'CM')
                            Row(
                              children: [
                                Expanded(
                                  child: _buildInputField(
                                    heightController,
                                    'HEIGHT',
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Please enter your height';
                                      }

                                      final n = double.tryParse(val);

                                      if (n == null || n <= 0) {
                                        return 'Enter a valid height';
                                      }

                                      return null;
                                    },
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Padding(
                                  padding: const EdgeInsets.only(top: 8),
                                  child: _buildUnitDropdown(
                                    value: _heightUnit,

                                  items: const [
                                    DropdownMenuItem(
                                      value: 'CM',
                                      child: Text('CM'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'FT',
                                      child: Text('FT/IN'),
                                    ),
                                  ],

                                  onChanged: (value) {
                                    setState(() {
                                      _heightUnit = value!;
                                    });
                                  },
                                ),
                            )],
                            )
                          else
                            Row(
                              children: [
                                Expanded(
                                  child: _buildInputField(
                                    feetController,
                                    'FEET',
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Required';
                                      }

                                      final n = int.tryParse(val);

                                      if (n == null || n < 0) {
                                        return 'Invalid';
                                      }

                                      return null;
                                    },
                                  ),
                                ),

                                const SizedBox(width: 12),

                                Expanded(
                                  child: _buildInputField(
                                    inchController,
                                    'INCH',
                                    validator: (val) {
                                      if (val == null || val.isEmpty) {
                                        return 'Required';
                                      }

                                      final n = int.tryParse(val);

                                      if (n == null || n < 0 || n > 11) {
                                        return '0-11';
                                      }

                                      return null;
                                    },
                                  ),
                                ),

                                const SizedBox(width: 12),

                                _buildUnitDropdown(
                                  value: _heightUnit,

                                  items: const [
                                    DropdownMenuItem(
                                      value: 'CM',
                                      child: Text('CM'),
                                    ),
                                    DropdownMenuItem(
                                      value: 'FT',
                                      child: Text('FT/IN'),
                                    ),
                                  ],

                                  onChanged: (value) {
                                    setState(() {
                                      _heightUnit = value!;
                                    });
                                  },
                                ),
                              ],
                            ),
                        ],
                      ),
                      const SizedBox(height: 48),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: const Color(0xFF2C4AC7),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                          ),
                          onPressed: _calculateAndNavigate,
                          child: const Text(
                            'CALCULATE',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.0,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGenderToggle() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: Border.all(color: Colors.white, width: 1),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        children: ['MALE', 'FEMALE'].map((gender) {
          final isSelected = _selectedGender == gender;
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedGender = gender),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.white.withOpacity(0.2) : Colors.transparent,
                  borderRadius: BorderRadius.circular(3),
                ),
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      gender == 'MALE' ? Icons.male : Icons.female,
                      color: isSelected ? Colors.white : Colors.white38,
                      size: 18,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      gender,
                      style: TextStyle(
                        color: isSelected ? Colors.white : Colors.white38,
                        fontSize: 14,
                        fontWeight: isSelected ? FontWeight.w500 : FontWeight.w300,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildInputField(
    TextEditingController controller,
    String label, {
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textAlign: TextAlign.left,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 16,
      ),
      cursorColor: Colors.white,
      validator: validator,
      decoration: InputDecoration(
        hintText: label,
          hintStyle: const TextStyle(
            color: Colors.white54,
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 24,
          vertical: 16,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.white),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Colors.white,
            width: 1.5,
          ),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Colors.red,
            width: 1.5,
          ),
        ),
      ),
    );
  }
}

Widget _buildUnitDropdown({
  required String value,
  required List<DropdownMenuItem<String>> items,
  required ValueChanged<String?> onChanged,
}) {
  return SizedBox(
    width: 120,
    height: 56,
    child: DropdownButtonFormField<String>(
      value: value,
      onChanged: onChanged,

      dropdownColor: const Color(0xFF2844B9),

      style: const TextStyle(
        color: Colors.white,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),

      iconEnabledColor: Colors.white,

      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Colors.white,
          ),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
          borderSide: const BorderSide(
            color: Colors.white,
            width: 1.5,
          ),
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(4),
        ),

        filled: true,
        fillColor: Colors.transparent,
      ),

      items: items,
    ),
  );
}

class _BackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint1 = Paint()
      ..color = const Color(0xFF2844B9)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(0, size.height), size.width * 0.5, paint1);
    canvas.drawCircle(Offset(0, size.height), size.width * 0.4, paint1..color = const Color(0xFF253EB1));
    canvas.drawCircle(Offset(0, size.height), size.width * 0.3, paint1..color = const Color(0xFF21369B));
    canvas.drawCircle(Offset(0, size.height), size.width * 0.2, paint1..color = const Color(0xFF1D308A));

    final path = Path();
    path.moveTo(size.width, size.height * 0.18);
    path.quadraticBezierTo(size.width * 0.75, size.height * 0.3, size.width * 0.8, size.height * 0.7);
    path.quadraticBezierTo(size.width * 0.85, size.height * 0.95, size.width, size.height);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, Paint()
      ..color = const Color(0xFF3355D6)
      ..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}