// import 'package:flutter/material.dart';
// import 'package:svr_employe/Constants/app_colors.dart';

// class ProfileScreen extends StatelessWidget {
//   const ProfileScreen({super.key});

//   final Map<String, dynamic> profileData = const {
//     "name": "aakash",
//     "employeeId": "SVR250002",
//     "gender": "Male",
//     "email": "abcd@gmail.com",
//     "mobile": "9760203435",
//     "alternateMobile": "9760203435",
//     "address": "lucknow",
//     "pincode": "123456",
//     "status": "active",
//     "designation": {
//       "name": "Supervisor",
//     },
//   };

//   @override
//   Widget build(BuildContext context) {
//     final String name = profileData["name"];
//     final String designation = profileData["designation"]["name"];
//     final String employeeId = profileData["employeeId"];
//     final String gender = profileData["gender"];
//     final String email = profileData["email"];
//     final String mobile = profileData["mobile"];
//     final String altMobile = profileData["alternateMobile"];
//     final String address = profileData["address"];
//     final String pincode = profileData["pincode"];
//     final String status = profileData["status"];

//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("My Profile"),
//         backgroundColor: AppColors.primary,
//         foregroundColor: AppColors.white,
//         elevation: 0,
//         automaticallyImplyLeading: false,
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               // Profile Card
//               Card(
//                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
//                 elevation: 2,
//                 child: Padding(
//                   padding: const EdgeInsets.all(20),
//                   child: Row(
//                     children: [
//                       // Profile Image Placeholder
//                       CircleAvatar(
//                         radius: 35,
//                         backgroundColor: Colors.teal.shade100,
//                         child: Text(
//                           name[0].toUpperCase(),
//                           style: const TextStyle(fontSize: 28, color: Colors.white),
//                         ),
//                       ),
//                       const SizedBox(width: 20),
//                       // Name & Role
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(name,
//                                 style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
//                             const SizedBox(height: 4),
//                             Text(designation, style: const TextStyle(color: Colors.grey)),
//                             const SizedBox(height: 4),
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                               decoration: BoxDecoration(
//                                 color: status == "active" ? Colors.green[100] : Colors.red[100],
//                                 borderRadius: BorderRadius.circular(8),
//                               ),
//                               child: Text(
//                                 status.toUpperCase(),
//                                 style: TextStyle(
//                                   color: status == "active" ? Colors.green : Colors.red,
//                                   fontWeight: FontWeight.bold,
//                                   fontSize: 12,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 20),
        
//               // Info Sections
//               _buildInfoTile("Employee ID", employeeId),
//               _buildInfoTile("Gender", gender),
//               _buildInfoTile("Email", email),
//               _buildInfoTile("Mobile", mobile),
//               _buildInfoTile("Alternate Mobile", altMobile),
//               _buildInfoTile("Address", "$address - $pincode"),
        
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: () {
//                   // TODO: Logout or edit profile
//                 },
//                 icon: const Icon(Icons.logout),
//                 label: const Text("Logout"),
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.redAccent,
//                   foregroundColor: Colors.white,
//                   shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//                   minimumSize: const Size(double.infinity, 50),
//                 ),
//               )
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildInfoTile(String label, String value) {
//     return ListTile(
//       contentPadding: const EdgeInsets.symmetric(vertical: 4),
//       title: Text(label, style: const TextStyle(color: Colors.grey)),
//       subtitle: Text(value, style: const TextStyle(fontSize: 16)),
//       leading: const Icon(Icons.info_outline_rounded, color: Colors.teal),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:svr_employe/Constants/app_colors.dart';
import 'package:svr_employe/viewmodels/employee_profile_controller.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ProfileProvider>(context);
    final profile = provider.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text("My Profile",style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        centerTitle: true,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : profile == null
              ? Center(child: Text(provider.errorMessage))
              : SafeArea(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        Card(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 35,
                                  backgroundColor: Colors.teal.shade100,
                                  child: Text(
                                    profile.name[0].toUpperCase(),
                                    style: const TextStyle(fontSize: 28, color: Colors.white),
                                  ),
                                ),
                                const SizedBox(width: 20),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(profile.name,
                                          style: const TextStyle(
                                              fontSize: 20, fontWeight: FontWeight.bold)),
                                      const SizedBox(height: 4),
                                      Text(profile.designation.name,
                                          style: const TextStyle(color: Colors.grey)),
                                      const SizedBox(height: 4),
                                      // Container(
                                      //   padding: const EdgeInsets.symmetric(
                                      //       horizontal: 8, vertical: 4),
                                      //   decoration: BoxDecoration(
                                      //     color: profile.status == "active"
                                      //         ? Colors.green[100]
                                      //         : Colors.red[100],
                                      //     borderRadius: BorderRadius.circular(8),
                                      //   ),
                                      //   child: Text(
                                      //     profile.status.toUpperCase(),
                                      //     style: TextStyle(
                                      //       color: profile.status == "active"
                                      //           ? Colors.green
                                      //           : Colors.red,
                                      //       fontWeight: FontWeight.bold,
                                      //       fontSize: 12,
                                      //     ),
                                      //   ),
                                      // )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Dynamic Info
                        _buildInfoTile("Employee ID", profile.employeeId),
                        _buildInfoTile("Gender", profile.gender),
                        _buildInfoTile("Email", profile.email),
                        _buildInfoTile("Mobile", profile.mobile),
                        // _buildInfoTile("Alternate Mobile", profile.alternateMobile),
                        _buildInfoTile("Address", "${profile.address} - ${profile.pincode}"),

                        const SizedBox(height: 20),
                        ElevatedButton.icon(
                          onPressed: () {
                            provider.logout(context);
                          },
                          icon: const Icon(Icons.logout),
                          label: const Text("Logout"),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24)),
                            minimumSize: const Size(double.infinity, 50),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
    );
  }

  Widget _buildInfoTile(String label, String value) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      title: Text(label, style: const TextStyle(color: Colors.grey)),
      subtitle: Text(value, style: const TextStyle(fontSize: 16)),
      leading: const Icon(Icons.info_outline_rounded, color: Colors.teal),
    );
  }
}
