import 'package:flutter/material.dart';

class SkillModel {
  const SkillModel({
    required this.name,
    required this.level,
    required this.icon,
  });

  final String name;
  final int level;
  final IconData icon;
}

class TechItem {
  const TechItem({
    required this.name,
    required this.icon,
    this.color,
  });

  final String name;
  final IconData icon;
  final Color? color;
}

class ProjectModel {
  const ProjectModel({
    required this.id,
    required this.title,
    required this.description,
    required this.technologies,
    required this.category,
    this.imageAsset = 'assets/images/project_placeholder.svg',
    this.demoUrl,
    this.githubUrl,
  });

  final String id;
  final String title;
  final String description;
  final List<String> technologies;
  final String category;
  final String imageAsset;
  final String? demoUrl;
  final String? githubUrl;
}

class ExperienceModel {
  const ExperienceModel({
    required this.period,
    required this.role,
    required this.company,
    required this.description,
  });

  final String period;
  final String role;
  final String company;
  final String description;
}

class ServiceModel {
  const ServiceModel({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}

class TestimonialModel {
  const TestimonialModel({
    required this.name,
    required this.role,
    required this.content,
    required this.rating,
  });

  final String name;
  final String role;
  final String content;
  final double rating;
}

class StatModel {
  const StatModel({
    required this.label,
    required this.value,
    required this.suffix,
  });

  final String label;
  final int value;
  final String suffix;
}
