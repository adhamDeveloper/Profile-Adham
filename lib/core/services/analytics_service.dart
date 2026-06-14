import 'package:flutter/foundation.dart';

/// Analytics-ready service stub. Wire to Firebase Analytics, GA4, or Plausible.
class AnalyticsService {
  AnalyticsService._();
  static final AnalyticsService instance = AnalyticsService._();

  bool _enabled = false;

  void initialize({bool enabled = false}) {
    _enabled = enabled;
  }

  void logEvent(String name, {Map<String, Object>? parameters}) {
    if (!_enabled) return;
    if (kDebugMode) {
      debugPrint('Analytics: $name ${parameters ?? ''}');
    }
  }

  void logPageView(String pageName) => logEvent('page_view', parameters: {'page': pageName});

  void logCtaClick(String label) => logEvent('cta_click', parameters: {'label': label});

  void logProjectView(String projectId) =>
      logEvent('project_view', parameters: {'project': projectId});
}
