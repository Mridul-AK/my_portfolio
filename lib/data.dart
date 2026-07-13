import 'package:flutter/material.dart';

/// All portfolio content lives here — edit this file to swap in real data.
class Profile {
  static const name = 'MRIDUL A K';
  static const role = 'Flutter Developer';
  static const initials = 'MA';
  static const tagline =
      'I build high-performance cross-platform Flutter applications. '
      'Experienced in developing robust mobile architectures with Java backends, '
      'SQLite caching, and REST APIs.';
  static const aboutLine1 =
      'I\'m a Flutter developer with 2.5 years of experience crafting '
      'cross-platform apps that feel native on every device. I care deeply '
      'about clean architecture, responsive UI designs, and shipping '
      'high-performance code.';
  static const aboutLine2 =
      'From state management (BLoC, Provider, GetX) and REST API integrations '
      'to backend communication (Java) and offline storage (SQLite), I own '
      'mobile features end-to-end and build seamless digital experiences.';
  static const location = 'Kerala, India';
  static const email = 'mridulak068@gmail.com';
  static const phone = '7511123713';
  static const github = 'https://github.com/Mridul-AK';
  static const linkedin = 'https://linkedin.com/in/mridul-a-k-215783273';
}

class Stat {
  final String value;
  final String label;
  const Stat(this.value, this.label);
}

const stats = <Stat>[
  Stat('2.5', 'Years experience'),
  Stat('8', 'Apps developed'),
  Stat('2', 'Companies'),
  Stat('BTech', 'Computer Science'),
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
  InfoItem('Experience', '2.5 Years'),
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
  Skill(Icons.phone_iphone, 'Cross-platform UI',
      'Pixel-perfect, responsive UI for mobile and web environments.',
      ['Flutter', 'Dart', 'HTML/CSS']),
  Skill(Icons.account_tree_outlined, 'State & Architecture',
      'Scalable, testable patterns for complex application state.',
      ['BLoC', 'Provider', 'GetX']),
  Skill(Icons.cloud_outlined, 'Backend & APIs',
      'Connecting apps to robust backends, local databases, and integrations.',
      ['Java Backend', 'REST APIs', 'Firebase', 'SQLite']),
  Skill(Icons.rocket_launch_outlined, 'Tools & Development',
      'Version control and modern mobile software development cycles.',
      ['Git', 'Mobile App Development', 'Python']),
];

class Job {
  final String role;
  final String company;
  final String date;
  final List<String> points;
  const Job(this.role, this.company, this.date, this.points);
}

const jobs = <Job>[
  Job('Flutter Developer', 'Telious technology', 'May 2025 — Present', [
    'Developed Apt Attendance App: NFC-enabled employee check-in and project allocation tracking system with Java backend integration.',
    'Built Apt Ess App: Employee Self-Service app for leave management, payslip requests, shift views, and offline SQLite caching.',
    'Created Pavapuri App: Temple community app facilitating online donations and charity tracking via REST APIs.',
    'Designed Movie Production App: Ticket sales collection and real-time statistics reporting interface.',
  ]),
  Job('Flutter Developer', 'TeamTech Media Pvt Ltd', 'Jan 2024 — Feb 2025', [
    'Developed Evaluator App: Data-driven car valuation tool analyzing market trends and conditions for instant pricing.',
    'Created Bidding App: Real-time vehicle bidding platform with secure user authentication and live bid tracking.',
  ]),
];

class Project {
  final String name;
  final String desc;
  final List<String> chips;
  final IconData icon;
  final List<Color> banner;
  const Project(this.name, this.desc, this.chips, this.icon, this.banner);
}

const projects = <Project>[
  Project(
      'Apt Attendance App',
      'An NFC-enabled employee attendance and project tracking app with Java backend integration.',
      ['Flutter', 'Java', 'NFC'],
      Icons.pin_drop_outlined,
      [Color(0xFF10D9A3), Color(0xFF06B6D4)]),
  Project(
      'Apt Ess App',
      'An Employee Self-Service app for leave management, payslip requests, and SQLite offline caching.',
      ['Flutter', 'SQLite', 'REST APIs'],
      Icons.badge_outlined,
      [Color(0xFF7C5CFF), Color(0xFF6366F1)]),
  Project(
      'Recipe App',
      'A dynamic recipe app integrating Firebase Firestore for real-time sync and Provider for state management.',
      ['Flutter', 'Firebase', 'Provider'],
      Icons.restaurant_menu,
      [Color(0xFF22C55E), Color(0xFF0EA5A3)]),
  Project(
      'Spot-On',
      'A college spot admission allotment software helping manage vacant seat allocations.',
      ['Flutter', 'Firebase', 'Academic'],
      Icons.school_outlined,
      [Color(0xFFF59E0B), Color(0xFFEF4444)]),
];
