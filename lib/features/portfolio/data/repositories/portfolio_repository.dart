import 'package:flutter/material.dart';
import 'package:page_adham/core/constants/app_constants.dart';
import 'package:page_adham/features/portfolio/domain/models/portfolio_models.dart';

class PortfolioRepository {
  const PortfolioRepository();

  List<SkillModel> getSkills() => const [
        SkillModel(name: 'Flutter', level: 95, icon: Icons.phone_android),
        SkillModel(name: 'Dart', level: 92, icon: Icons.code),
        SkillModel(name: 'State Management', level: 90, icon: Icons.hub),
        SkillModel(name: 'UI/UX', level: 88, icon: Icons.palette_outlined),
        SkillModel(name: 'Firebase', level: 85, icon: Icons.cloud_outlined),
        SkillModel(name: 'Clean Architecture', level: 90, icon: Icons.architecture),
      ];

  List<TechItem> getTechStack() => const [
        TechItem(name: 'Flutter', icon: Icons.flutter_dash, color: Color(0xFF54C5F8)),
        TechItem(name: 'Dart', icon: Icons.code, color: Color(0xFF0175C2)),
        TechItem(name: 'Firebase', icon: Icons.local_fire_department, color: Color(0xFFFFCA28)),
        TechItem(name: 'Supabase', icon: Icons.storage, color: Color(0xFF3ECF8E)),
        TechItem(name: 'REST API', icon: Icons.api, color: Color(0xFF9B7EDE)),
        TechItem(name: 'Bloc/Cubit', icon: Icons.account_tree, color: Color(0xFF42A5F5)),
        TechItem(name: 'Git', icon: Icons.source, color: Color(0xFFF4511E)),
        TechItem(name: 'CI/CD', icon: Icons.sync, color: Color(0xFF66BB6A)),
        TechItem(name: 'Clean Architecture', icon: Icons.layers, color: Color(0xFFC9A962)),
        TechItem(name: 'Responsive UI', icon: Icons.devices, color: Color(0xFFAB47BC)),
      ];

  List<ProjectModel> getProjects() => const [
        ProjectModel(
          id: 'luxefinance',
          title: 'LuxeFinance',
          description:
              'A premium personal finance app with real-time analytics, biometric security, and elegant dark-mode UI.',
          technologies: ['Flutter', 'Bloc', 'Firebase', 'Charts'],
          category: 'Finance',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
        ProjectModel(
          id: 'voyager',
          title: 'Voyager Travel',
          description:
              'Travel companion app featuring itinerary planning, offline maps, and immersive destination guides.',
          technologies: ['Flutter', 'Supabase', 'Maps', 'REST API'],
          category: 'Travel',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
        ProjectModel(
          id: 'pulsefit',
          title: 'PulseFit Pro',
          description:
              'Fitness tracking platform with workout plans, health metrics, and social challenges.',
          technologies: ['Flutter', 'Firebase', 'HealthKit', 'CI/CD'],
          category: 'Health',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
        ProjectModel(
          id: 'artisan',
          title: 'Artisan Market',
          description:
              'E-commerce marketplace for handcrafted goods with AR product preview and secure payments.',
          technologies: ['Flutter', 'Stripe', 'Bloc', 'Responsive UI'],
          category: 'E-Commerce',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
        ProjectModel(
          id: 'nexus',
          title: 'Nexus Chat',
          description:
              'Real-time messaging platform with end-to-end encryption and rich media sharing.',
          technologies: ['Flutter', 'WebSocket', 'Supabase', 'Clean Architecture'],
          category: 'Social',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
        ProjectModel(
          id: 'edulearn',
          title: 'EduLearn',
          description:
              'Interactive learning platform with video courses, quizzes, and progress tracking.',
          technologies: ['Flutter', 'Firebase', 'Video Player', 'Analytics'],
          category: 'Education',
          demoUrl: 'https://example.com',
          githubUrl: 'https://github.com/adhamDeveloper',
        ),
      ];

  List<String> getProjectCategories() => [
        'All',
        ...getProjects().map((p) => p.category).toSet(),
      ];

  List<ExperienceModel> getExperience() => const [
        ExperienceModel(
          period: '2022 — Present',
          role: 'Senior Flutter Developer',
          company: 'TechVenture Labs',
          description:
              'Lead mobile development for enterprise clients. Architected scalable Flutter apps serving 500K+ users.',
        ),
        ExperienceModel(
          period: '2020 — 2022',
          role: 'Flutter Developer',
          company: 'Digital Craft Studio',
          description:
              'Built cross-platform apps for startups. Implemented CI/CD pipelines and reduced build times by 40%.',
        ),
        ExperienceModel(
          period: '2018 — 2020',
          role: 'Mobile Developer',
          company: 'AppForge Solutions',
          description:
              'Developed native and hybrid mobile applications. Migrated legacy apps to Flutter.',
        ),
      ];

  List<ServiceModel> getServices() => const [
        ServiceModel(
          title: 'Flutter App Development',
          description:
              'End-to-end mobile app development with Clean Architecture, robust state management, and premium UI.',
          icon: Icons.phone_android,
        ),
        ServiceModel(
          title: 'UI Implementation',
          description:
              'Pixel-perfect implementation of Figma designs with smooth animations and responsive layouts.',
          icon: Icons.design_services,
        ),
        ServiceModel(
          title: 'Backend Integration',
          description:
              'Seamless integration with Firebase, Supabase, REST APIs, and real-time data synchronization.',
          icon: Icons.cloud_sync,
        ),
        ServiceModel(
          title: 'Performance Optimization',
          description:
              'Profiling, memory optimization, and frame-rate improvements for buttery-smooth experiences.',
          icon: Icons.speed,
        ),
        ServiceModel(
          title: 'Publishing',
          description:
              'App Store and Google Play deployment, ASO optimization, and release management.',
          icon: Icons.publish,
        ),
      ];

  List<StatModel> getStatistics() => const [
        StatModel(label: 'Projects', value: 45, suffix: '+'),
        StatModel(label: 'Clients', value: 28, suffix: '+'),
        StatModel(label: 'Downloads', value: 250, suffix: 'K'),
        StatModel(label: 'Years', value: AppConstants.yearsExperience, suffix: ''),
      ];

  List<TestimonialModel> getTestimonials() => const [
        TestimonialModel(
          name: 'Sarah Mitchell',
          role: 'CEO, TechVenture Labs',
          content:
              'Adham delivered an exceptional app that exceeded our expectations. His attention to detail and technical expertise are outstanding.',
          rating: 5,
        ),
        TestimonialModel(
          name: 'James Chen',
          role: 'Product Manager, Digital Craft',
          content:
              'Working with Adham was a pleasure. He transformed our vision into a polished, high-performance mobile experience.',
          rating: 5,
        ),
        TestimonialModel(
          name: 'Emily Rodriguez',
          role: 'Founder, PulseFit',
          content:
              'The app Adham built for us has received rave reviews from users. His Flutter skills are truly world-class.',
          rating: 5,
        ),
      ];
}
