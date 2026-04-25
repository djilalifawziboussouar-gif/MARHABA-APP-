import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/admin/admin_provider.dart';
import '../../models/points_config_model.dart';

class PointsConfigScreen extends StatefulWidget {
  const PointsConfigScreen({super.key});

  @override
  State<PointsConfigScreen> createState() => _PointsConfigScreenState();
}

class _PointsConfigScreenState extends State<PointsConfigScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _visitPointsCtrl;
  late TextEditingController _reviewPointsCtrl;
  late TextEditingController _sharePointsCtrl;
  late TextEditingController _dailyLoginPointsCtrl;
  late TextEditingController _secretUnlockPointsCtrl;
  late TextEditingController _maxPointsPerDayCtrl;

  @override
  void initState() {
    super.initState();
    final config = Provider.of<AdminProvider>(context, listen: false).pointsConfig;
    _visitPointsCtrl = TextEditingController(text: config.visitPoints.toString());
    _reviewPointsCtrl = TextEditingController(text: config.reviewPoints.toString());
    _sharePointsCtrl = TextEditingController(text: config.sharePoints.toString());
    _dailyLoginPointsCtrl = TextEditingController(text: config.dailyLoginPoints.toString());
    _secretUnlockPointsCtrl = TextEditingController(text: config.secretSiteUnlockPoints.toString());
    _maxPointsPerDayCtrl = TextEditingController(text: config.maxPointsPerDay.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Points Config', style: TextStyle(fontFamily: 'Poppins')),
        backgroundColor: const Color(0xFF006D77),
        foregroundColor: Colors.white,
      ),
      body: Consumer<AdminProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: ListView(
                children: [
                  _buildTextField(_visitPointsCtrl, "Visit Points"),
                  _buildTextField(_reviewPointsCtrl, "Review Points"),
                  _buildTextField(_sharePointsCtrl, "Share Points"),
                  _buildTextField(_dailyLoginPointsCtrl, "Daily Login Points"),
                  _buildTextField(_secretUnlockPointsCtrl, "Secret Site Unlock Points"),
                  _buildTextField(_maxPointsPerDayCtrl, "Max Points Per Day"),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        final updatedConfig = PointsConfigModel(
                          visitPoints: int.parse(_visitPointsCtrl.text),
                          reviewPoints: int.parse(_reviewPointsCtrl.text),
                          sharePoints: int.parse(_sharePointsCtrl.text),
                          dailyLoginPoints: int.parse(_dailyLoginPointsCtrl.text),
                          secretSiteUnlockPoints: int.parse(_secretUnlockPointsCtrl.text),
                          maxPointsPerDay: int.parse(_maxPointsPerDayCtrl.text),
                        );
                        provider.updatePointsConfig(updatedConfig);
                        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Config Updated')));
                      }
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFC4A454)),
                    child: const Text('Save Configuration', style: TextStyle(color: Colors.white, fontFamily: 'Poppins')),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
        keyboardType: TextInputType.number,
        validator: (value) => value == null || value.isEmpty ? 'Required' : null,
      ),
    );
  }
}
