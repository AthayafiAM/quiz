import 'package:flutter/material.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();

  double? _bmiResult;
  String _status = "";
  String _message = ""; 

  // Warna diperbarui ke Light Cyan (0xFF00BCD4)
  static const Color primaryCyan = Color(0xFF00BCD4); 
  static const Color lightCyanBg = Color(0xFFE0F7FA);

  void _calculateBMI() {
    double? height = double.tryParse(_heightController.text);
    double? weight = double.tryParse(_weightController.text);

    if (height != null && weight != null && height > 0) {
      setState(() {
        _bmiResult = weight / ((height / 100) * (height / 100));
        
        if (_bmiResult! < 18.5) {
          _status = "Underweight";
          _message = "eat food you skeleton, need some more of the fat";
        } else if (_bmiResult! < 25) {
          _status = "Normal Range";
          _message = "you okay, keep at it";
        } else {
          _status = "Overweight";
          _message = "you fat, lose some weight fatty";
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFBFDFD),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.menu, color: primaryCyan),
        title: const Text(
          'Calculator',
          style: TextStyle(color: Colors.black87, fontWeight: FontWeight.bold, fontSize: 18),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Health\nAtelier.',
              style: TextStyle(
                fontSize: 36, 
                fontWeight: FontWeight.bold, 
                height: 1.1,
                color: Color(0xFF1A1D1F),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Refine your physical equilibrium through architectural precision.',
              style: TextStyle(color: Colors.blueGrey, fontSize: 14),
            ),
            const SizedBox(height: 30),

            _buildInputCard("DIMENSIONS", "Height (cm)", _heightController, Icons.straighten),
            const SizedBox(height: 16),
            
            _buildInputCard("MASS", "Weight (kg)", _weightController, Icons.monitor_weight_outlined),
            
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton.icon(
                onPressed: _calculateBMI,
                icon: const Icon(Icons.analytics_outlined, color: Colors.white),
                label: const Text(
                  "Calculate Result", 
                  style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryCyan,
                  elevation: 0,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),

            const SizedBox(height: 30),

            if (_bmiResult != null) _buildResultCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildInputCard(String tag, String label, TextEditingController controller, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F8F7),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(tag, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: primaryCyan, letterSpacing: 1.1)),
              Icon(icon, size: 20, color: primaryCyan),
            ],
          ),
          const SizedBox(height: 8),
          Text(label, style: const TextStyle(fontSize: 13, color: Colors.blueGrey)),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              border: InputBorder.none,
              hintText: '0',
              hintStyle: TextStyle(color: Colors.black26),
            ),
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: primaryCyan),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: lightCyanBg),
        boxShadow: [
          BoxShadow(
            color: primaryCyan.withOpacity(0.04), 
            blurRadius: 20, 
            offset: const Offset(0, 10)
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("CURRENT INDEX", style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                _bmiResult!.toStringAsFixed(1), 
                style: const TextStyle(fontSize: 54, fontWeight: FontWeight.bold, color: Color(0xFF1A1D1F))
              ),
              const SizedBox(width: 6),
              const Text("kg/m²", style: TextStyle(color: Colors.blueGrey, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: lightCyanBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: primaryCyan, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "STATUS: $_status", 
                    style: const TextStyle(fontWeight: FontWeight.bold, color: primaryCyan, fontSize: 15)
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _message,
            style: const TextStyle(
              color: Colors.redAccent,
              fontSize: 14, 
              fontWeight: FontWeight.w600,
              fontStyle: FontStyle.italic,
              height: 1.5,
            ),
          )
        ],
      ),
    );
  }
}