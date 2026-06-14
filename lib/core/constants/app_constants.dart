abstract final class AppConstants {
  static const String name = 'Adham Alashi';
  static const String title = 'Senior Flutter Developer';
  static const String tagline =
      'I build premium Flutter applications — polished UI, solid architecture, and products that scale.';
  static const String profileImage = 'assets/images/profile.png';
  static const String availability = 'Available for new projects';
  static const String email = 'adhammheeb99@gmail.com';
  static const String githubUrl = 'https://github.com/adhamDeveloper';
  static const String linkedInUrl = 'https://www.linkedin.com/in/adham-alashi/';
  static const String khamsatUrl = 'https://khamsat.com/user/adham_alashi';
  static const String mostaqlUrl = 'https://mostaql.com/u/Adham_Al_Ashi';
  static const int yearsExperience = 6;

  static const String aboutIntro =
      'I design and engineer Flutter applications with the discipline of industrial design — '
      'every interaction considered, every surface intentional. Six years building products '
      'that feel effortless at scale.';

  static const String seoTitle = 'Adham Alashi | Senior Flutter Developer';
  static const String seoDescription =
      'Senior Flutter Developer crafting refined mobile experiences.';

  static const String emailJsServiceId = 'YOUR_SERVICE_ID';
  static const String emailJsTemplateId = 'YOUR_TEMPLATE_ID';
  static const String emailJsPublicKey = 'YOUR_PUBLIC_KEY';
}

abstract final class SectionIds {
  static const String hero = 'hero';
  static const String about = 'about';
  static const String techStack = 'tech-stack';
  static const String projects = 'projects';
  static const String experience = 'experience';
  static const String services = 'services';
  static const String testimonials = 'testimonials';
  static const String contact = 'contact';
}

abstract final class NavBarLayout {
  static const double barHeight = 76;
  static const double mobileMenuHeight = 300;
}

abstract final class NavItems {
  static const List<Map<String, String>> items = [
    {'label': 'Work', 'id': SectionIds.projects},
    {'label': 'About', 'id': SectionIds.about},
    {'label': 'Contact', 'id': SectionIds.contact},
  ];
}
