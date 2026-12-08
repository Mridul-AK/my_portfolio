import 'package:flutter/material.dart';

/// All portfolio content lives here — edit this file to swap in real data.
class Profile {
  static const name = 'MRIDUL A K';
  static const role = 'Flutter Developer';
  static const initials = 'MA';
  static const tagline =
      'Mobile Application Developer with 3 years of experience crafting scalable '
      'cross-platform Flutter apps with Clean Architecture, Riverpod, offline-first '
      'SQLite caching, and RESTful APIs.';
  static const aboutLine1 =
      'I\'m a Mobile Application Developer with 3 years of experience specializing '
      'in the Flutter SDK and Dart across Android, iOS, and Web. I care deeply '
      'about Clean Architecture, modular test-driven code, and responsive Material 3 '
      'user experiences.';
  static const aboutLine2 =
      'From advanced state management (Riverpod, BLoC, Provider, GetX) and '
      'offline-first SQLite synchronization to enterprise Java backends, Cloud '
      'Firebase, NFC verification, and payment gateways (CCAvenue), I own '
      'mobile features end-to-end.';
  static const location = 'Kerala, India';
  static const email = 'mridulak068@gmail.com';
  static const phone = '+91 7511123713';
  static const github = 'https://github.com/Mridul-AK';
  static const linkedin = 'https://linkedin.com/in/mridul-a-k-215783273';
}

class Stat {
  final String value;
  final String label;
  const Stat(this.value, this.label);
}

const stats = <Stat>[
  Stat('3', 'Years experience'),
  Stat('6+', 'Production apps'),
  Stat('2', 'Companies'),
  Stat('B.Tech', 'Computer Science'),
];

class InfoItem {
  final String k;
  final String v;
  const InfoItem(this.k, this.v);
}

const info = <InfoItem>[
  InfoItem('Name', Profile.name),
  InfoItem('Location', Profile.location),
  InfoItem('Email', Profile.email),
  InfoItem('Phone', Profile.phone),
  InfoItem('Experience', '3 Years'),
  InfoItem('Freelance', 'Available'),
];

class Skill {
  final IconData icon;
  final String title;
  final String desc;
  final List<String> chips;
  const Skill(this.icon, this.title, this.desc, this.chips);
}

const skills = <Skill>[
  Skill(Icons.phone_iphone, 'Cross-Platform UI',
      'Responsive Material 3 interfaces built for Android, iOS, and Flutter Web.',
      ['Flutter SDK', 'Dart', 'Material 3', 'HTML5/CSS3']),
  Skill(Icons.account_tree_outlined, 'State & Architecture',
      'Clean Architecture and Feature-First patterns for scalable, testable state.',
      ['Riverpod', 'BLoC / Cubit', 'Provider', 'GetX']),
  Skill(Icons.cloud_outlined, 'Backend & Offline Sync',
      'Enterprise Java & Firebase backends paired with resilient SQLite caching.',
      ['RESTful APIs', 'Java Backend', 'Firebase', 'SQLite']),
  Skill(Icons.memory_outlined, 'Hardware & Testing',
      'NFC verification, payment gateways, automated testing, and app releases.',
      ['NFC', 'CCAvenue', 'Unit & Widget Tests', 'Git & Postman']),
];

class Job {
  final String role;
  final String company;
  final String date;
  final List<String> techStack;
  final List<String> points;
  const Job(
    this.role,
    this.company,
    this.date,
    this.points, {
    this.techStack = const [],
  });
}

const jobs = <Job>[
  Job(
    'Flutter Developer',
    'Telious Technologies',
    'Feb 2025 — Nov 2026',
    [
      'Apt Attendance App: Engineered an NFC-enabled supervisor app using MVVM architecture and Provider with cryptographic card verification, reducing manual attendance fraud by 95% with real-time Java REST API attendance sync and reporting.',
      'Apt Ess App: Built an Employee Self-Service portal using MVVM architecture for leave requests, shift rosters, and payslips with an offline-first SQLite caching engine delivering 100% outage availability and auto-sync.',
      'Pavapuri App: Developed a devotee-centric temple community app with GetX and REST payment gateways for online donations and instant receipts, plus a modular Material UI library cutting UI turnaround time by 30%.',
      'Movie Production App: Designed a show-by-show ticket collection and regional box-office analytics interface using Provider and automated REST API sales aggregation.',
    ],
    techStack: [
      'Flutter SDK',
      'Dart',
      'Java Backend',
      'SQLite',
      'REST APIs',
      'Provider',
      'GetX',
      'Postman',
    ],
  ),
  Job(
    'Flutter Developer',
    'TeamTech Media Pvt Ltd',
    'Jan 2024 — Jan 2025',
    [
      'Evaluator App: Developed a multi-factor automotive valuation tool in Flutter & Dart using Provider to decouple business logic from UI layers, maintaining smooth 60fps rendering on budget Android devices.',
      'Bidding App: Engineered a real-time vehicle auction platform with GetX supporting hundreds of live concurrent bidders, secure authentication, live bid updates, and payment endpoints with zero state sync discrepancies.',
    ],
    techStack: [
      'Flutter SDK',
      'Dart',
      'Firebase',
      'Provider',
      'GetX',
      'Git',
      'Postman',
    ],
  ),
];

class Project {
  final String name;
  final String desc;
  final List<String> chips;
  final IconData icon;
  final List<Color> banner;
  final String? liveUrl;
  final String? githubUrl;
  const Project(
    this.name,
    this.desc,
    this.chips,
    this.icon,
    this.banner, {
    this.liveUrl,
    this.githubUrl,
  });
}

const projects = <Project>[
  Project(
      'Food Delivery & Order Tracking',
      'Production-ready food delivery app with catalog browsing, dynamic cart via Riverpod Notifier, and live animated order tracking deployed to Firebase Hosting.',
      ['Flutter 3', 'Riverpod 3', 'Firestore', 'Firebase Auth'],
      Icons.delivery_dining_outlined,
      [Color(0xFF10D9A3), Color(0xFF06B6D4)],
      liveUrl: 'https://food-order-app-e8944.web.app',
      githubUrl: 'https://github.com/Mridul-AK/food_order_app'),
  Project(
      'BookEase — On-Demand Booking',
      'Appointment scheduling platform with a 14-day calendar strip, collision-free slot picker, specialist carousel, and 100% automated test coverage.',
      ['Flutter 3', 'Riverpod 3', 'Material 3', 'Automated Tests'],
      Icons.calendar_month_outlined,
      [Color(0xFF7C5CFF), Color(0xFF6366F1)],
      githubUrl: 'https://github.com/Mridul-AK/booking_app'),
  Project(
      'Apt Attendance App',
      'Enterprise NFC workforce attendance app built with MVVM architecture, cryptographic card verification (95% fraud reduction), and real-time Java REST API sync.',
      ['Flutter', 'MVVM', 'Provider', 'Java', 'NFC'],
      Icons.nfc_outlined,
      [Color(0xFF22C55E), Color(0xFF0EA5A3)]),
  Project(
      'Apt Ess App',
      'Employee Self-Service portal built with MVVM architecture for leave, shift rosters, and digital payslips backed by offline-first SQLite caching.',
      ['Flutter', 'MVVM', 'SQLite', 'Offline-First', 'REST APIs'],
      Icons.badge_outlined,
      [Color(0xFFF59E0B), Color(0xFFEF4444)]),
];
