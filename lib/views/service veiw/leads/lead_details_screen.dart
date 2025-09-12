import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../../../Constants/app_colors.dart';
import '../../../viewmodels/lead_detail_controller.dart';

class LeadDetailsScreen extends StatelessWidget {
  final String leadId;

  const LeadDetailsScreen({super.key, required this.leadId});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => LeadDetailController()..fetchLeadById(leadId),
      child: Consumer<LeadDetailController>(
        builder: (context, controller, _) {
          if (controller.isLoading) return const _LoadingWidget();
          if (controller.errorMessage != null)
            return _ErrorWidget(
              errorMessage: controller.errorMessage!,
              onRetry: () => controller.fetchLeadById(leadId),
            );

          final lead = controller.lead!;
          return Scaffold(
            backgroundColor: AppColors.white,
            body: _LeadDetailsContent(lead: lead, leadId: leadId),
          );
        },
      ),
    );
  }
}

/// ------------------- Loading Widget -------------------
class _LoadingWidget extends StatelessWidget {
  const _LoadingWidget();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppColors.primary, strokeWidth: 3),
            const SizedBox(height: 20),
            Text(
              'Loading lead details...',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ------------------- Error Widget -------------------
class _ErrorWidget extends StatelessWidget {
  final String errorMessage;
  final VoidCallback onRetry;

  const _ErrorWidget({required this.errorMessage, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        title: const Text(
          "Lead Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
            ),
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.red.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Icon(
                  Icons.error_outline_rounded,
                  size: 64,
                  color: Colors.red,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Unable to load lead details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                errorMessage,
                style: const TextStyle(color: Colors.red, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text('Retry'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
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

/// ------------------- Lead Details Content -------------------
class _LeadDetailsContent extends StatelessWidget {
  final dynamic lead;
  final String leadId;

  const _LeadDetailsContent({required this.lead, required this.leadId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Lead Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        backgroundColor: AppColors.primary,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [AppColors.primary, AppColors.primary.withOpacity(0.8)],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _LeadHeader(lead: lead, leadId: leadId),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Column(
                children: [
                  _LeadSectionCard(
                    title: 'Requirement Details',
                    icon: Icons.info_outline,
                    children: [
                      _LeadDetailRow(
                        title: 'Requirement',
                        value: lead.subject,
                        icon: Icons.subject,
                        iconColor: AppColors.alertRed,
                        onTap: () => _makePhoneCall(lead.mobile),
                      ),
                    ]
                  ),
                  const SizedBox(height: 20),
                  _LeadSectionCard(
                    title: 'Contact Information',
                    icon: Icons.contact_phone_rounded,
                    children: [
                      _LeadDetailRow(
                        title: 'Mobile',
                        value: lead.mobile,
                        icon: Icons.phone_rounded,
                        iconColor: Colors.green,
                        onTap: () => _makePhoneCall(lead.mobile),
                      ),
                      _LeadDetailRow(
                        title: 'Email',
                        value: lead.email,
                        icon: Icons.email_rounded,
                        iconColor: Colors.blue,
                        onTap: () => _sendEmail(lead.email),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _LeadSectionCard(
                    title: 'Location Details',
                    icon: Icons.location_on_rounded,
                    children: [
                      _LeadDetailRow(
                        title: 'City',
                        value: lead.city,
                        icon: Icons.location_city_rounded,
                        iconColor: Colors.orange,
                      ),
                      _LeadDetailRow(
                        title: 'Pincode',
                        value: lead.pincode,
                        icon: Icons.pin_drop_rounded,
                        iconColor: Colors.purple,
                      ),
                      _LeadDetailRow(
                        title: 'Address',
                        value: lead.address,
                        icon: Icons.home_rounded,
                        iconColor: Colors.teal,
                        isMultiline: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _LeadSectionCard(
                    title: 'Lead Details',
                    icon: Icons.info_rounded,
                    children: [
                      _LeadDetailRow(
                        title: 'Remarks',
                        value: lead.remark ?? 'No remarks available',
                        icon: Icons.notes_rounded,
                        iconColor: Colors.grey[600]!,
                        isMultiline: true,
                      ),
                    ],
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LeadHeader extends StatelessWidget {
  final dynamic lead;
  final String leadId;

  const _LeadHeader({required this.lead, required this.leadId});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 0),

      // decoration: BoxDecoration(
      //   gradient: LinearGradient(
      //     begin: Alignment.topCenter,
      //     end: Alignment.bottomCenter,
      //     colors: [AppColors.lightPrimary, AppColors.lightestPrimary],
      //   ),
      //   borderRadius: const BorderRadius.only(
      //     bottomLeft: Radius.circular(32),
      //     bottomRight: Radius.circular(32),
      //   ),
      // ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Hero(
            tag: 'lead_avatar_$leadId',
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [Colors.white.withOpacity(0.8), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  lead.name[0].toUpperCase(),
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            lead.name,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: AppColors.black,
            ),
            textAlign: TextAlign.center,
          )         
        ],
      ),
    );
  }
}

class _LeadSectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _LeadSectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightestPrimary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 24),
                ),
                const SizedBox(width: 16),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// ------------------- Lead Detail Row -------------------
class _LeadDetailRow extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color iconColor;
  final bool isMultiline;
  final VoidCallback? onTap;

  const _LeadDetailRow({
    required this.title,
    required this.value,
    required this.icon,
    required this.iconColor,
    this.isMultiline = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.withOpacity(0.2), width: 1),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, color: iconColor, size: 18),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.black87,
                      ),
                      maxLines: isMultiline ? null : 1,
                      overflow: isMultiline ? null : TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// ------------------- Helper Methods -------------------
void _makePhoneCall(String phoneNumber) {
  print('Calling: $phoneNumber');
}

void _sendEmail(String email) {
  print('Emailing: $email');
}
