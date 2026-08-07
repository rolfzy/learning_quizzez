import 'package:flutter/material.dart';
// 1. Data Utama Pengguna (Profile Header)
final Map<String, dynamic> userData = {
'name': 'John Doe',
'email': 'johndoe@email.com',
'profileImg': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?q=80&w=200&auto=format&fit=crop',
'totalPoints': 500,
'completedQuizzes': 12,
};

// 2. List Menu Pengaturan / Opsi Profile
final List<Map<String, dynamic>> profileMenuItems = [
{
'icon': Icons.person_outline,
'title': 'Edit Profile',
},
{
'icon': Icons.history,
'title': 'Quiz History',
},
{
'icon': Icons.notifications_none,
'title': 'Notifications',
},
{
'icon': Icons.help_outline,
'title': 'Help & Support',
},
{
'icon': Icons.logout,
'title': 'Logout',
'isLogout': true, // Untuk penanda jika ingin diberi warna merah
},
];