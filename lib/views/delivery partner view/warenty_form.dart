import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../Constants/app_colors.dart';
import '../../models/request/delivery request/warrenty_registration_request.dart';
import '../../models/response/delivery reponse/assigned_delivery_details_response.dart';
import '../../viewmodels/delivery viewmodels/warretny_registration_controller.dart';
import '../service veiw/dashboard/dashboard_screen.dart';

class WarrantyFormScreen extends StatefulWidget {
  final AssignedDeliveryDetailData order;
  const WarrantyFormScreen({super.key, required this.order});

  @override
  State<WarrantyFormScreen> createState() => _WarrantyFormScreenState();
}

class _WarrantyFormScreenState extends State<WarrantyFormScreen> {
  final List<TextEditingController> _controllers = [];

  @override
  void initState() {
    super.initState();
    _controllers.add(TextEditingController());
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  /// ➕ Add new serial number field
  void _addField() {
    setState(() => _controllers.add(TextEditingController()));
  }

  /// ✅ Submit warranty API call
  Future<void> _submit() async {
    final serialNumbers = _controllers
        .map((c) => c.text.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (serialNumbers.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter at least one Serial No.')),
      );
      return;
    }

    final provider = Provider.of<WarrantyRegistrationProvider>(
      context,
      listen: false,
    );

    bool success = true;

    for (final serial in serialNumbers) {
      final request = WarrentyRegistrationRequest(
        userId: widget.order.order.userId,
        orderId: widget.order.orderId,
        serialNo: serial,
      );

      final result = await provider.registerWarranty(request);

      // 👇 yaha logic ulta tha, maine correct kiya
      if (result == false) success = false;
    }

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Warranty submitted successfully')),
      );
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Failed to submit warranty')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Warranty Registration'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
      ),

      // ✅ Bottom full-width Submit button
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.all(16),
        child: Consumer<WarrantyRegistrationProvider>(
          builder: (context, provider, _) {
            return SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: provider.isLoading ? null : _submit,
                icon: provider.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          color: Colors.white,
                          strokeWidth: 2,
                        ),
                      )
                    : const Icon(Icons.check_circle_outline),
                label: provider.isLoading
                    ? const Text('Submitting...')
                    : const Text('Submit Warranty'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: AppColors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            );
          },
        ),
      ),

      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addField,
        icon: const Icon(Icons.add),
        label: const Text('Add Serial'),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: ListView.builder(
          padding: const EdgeInsets.only(top: 16, bottom: 80),
          itemCount: _controllers.length,
          itemBuilder: (context, index) {
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 3,
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 2),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _controllers[index],
                  decoration: InputDecoration(
                    labelText: 'Serial No ${index + 1}',
                    prefixIcon: const Icon(Icons.qr_code_scanner),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
