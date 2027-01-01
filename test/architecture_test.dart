import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

final _isDependency = RegExp('^(import|export) ');

/// Service -> data source -> repository -> provider -> screen.
void main() {
  const services = [
    'package:dio/',
    'package:shared_preferences/',
    'package:supabase_flutter/',
    'package:google_sign_in/',
    'package:image_picker/',
    'package:image/',
    'package:package_info_plus/',
    'package:drift',
    'package:flutter_local_notifications/',
    'package:timezone/',
    'package:url_launcher/',
    'package:workmanager/',
    'core/database/',
    'core/di/',
    'core/network/client/',
    'core/services/',
  ];

  final rules =
      <String, ({bool Function(String path) files, List<String> bans})>{
        'screens, widgets and notifiers use neither services nor data': (
          files: (path) =>
              path.contains('/presentation/') &&
              !path.endsWith('_di_providers.dart'),
          bans: [...services, '/data/'],
        ),
        'repositories reach services only through data sources': (
          files: (path) => path.contains('/data/repositories/'),
          bans: services,
        ),
        'data sources reach the database only through its services': (
          files: (path) =>
              path.contains('/features/') || path.contains('/app/'),
          bans: [
            'package:drift',
            'core/database/app_database',
            'core/database/converters/',
            'core/database/sync/',
            'core/database/tables/',
          ],
        ),
        'domain depends on no other layer': (
          files: (path) => path.contains('/domain/'),
          bans: [...services, '/data/', '/presentation/', 'package:flutter'],
        ),
        'screens and widgets reach repositories only through notifiers': (
          files: (path) =>
              path.contains('/screens/') ||
              path.contains('/widgets/') ||
              path.endsWith('_providers.dart') &&
                  !path.endsWith('_di_providers.dart') &&
                  path.contains('/features/'),
          bans: ['_di_providers.dart'],
        ),
        'core does not depend on features': (
          files: (path) => path.contains('/core/'),
          bans: ['/features/', '/app/'],
        ),
        'meals do not depend on the features built on them': (
          files: (path) => path.contains('/features/meals/'),
          bans: [
            '/features/payments/',
            '/features/survey/',
            '/features/sync/',
            '/features/home/',
            '/app/',
          ],
        ),
        'payments do not depend on the features built on them': (
          files: (path) => path.contains('/features/payments/'),
          bans: [
            '/features/survey/',
            '/features/sync/',
            '/features/home/',
            '/app/',
          ],
        ),
        'sync works for every feature, so it depends on few': (
          files: (path) => path.contains('/features/sync/'),
          bans: [
            '/features/home/',
            '/features/onboarding/',
            '/features/payments/',
            '/features/profile/',
            '/features/survey/',
            '/app/',
          ],
        ),
        'auth depends on no other feature': (
          files: (path) => path.contains('/features/auth/'),
          bans: [
            '/features/home/',
            '/features/meals/',
            '/features/onboarding/',
            '/features/payments/',
            '/features/profile/',
            '/features/survey/',
            '/features/sync/',
          ],
        ),
        'data does not depend on presentation': (
          files: (path) => path.contains('/data/'),
          bans: ['/presentation/', 'core/common/widgets/'],
        ),
      };

  final sources = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .map((file) => (file.path.replaceAll(r'\', '/'), file));

  for (final MapEntry(key: name, value: rule) in rules.entries) {
    test(name, () {
      final checked = sources.where((source) => rule.files(source.$1));
      final violations = [
        for (final (path, file) in checked)
          for (final line in file.readAsLinesSync())
            if (_isDependency.hasMatch(line) && rule.bans.any(line.contains))
              '$path: $line',
      ];

      expect(checked, isNotEmpty);
      expect(violations, isEmpty);
    });
  }

  test('only the database services use the database', () {
    final users = [
      for (final (path, file) in sources)
        if (!path.contains('/core/database/') &&
            !path.contains('/core/services/database/') &&
            !path.contains('/core/di/') &&
            file.readAsStringSync().contains(RegExp('[aA]ppDatabase')))
          path,
    ];

    expect(users, isEmpty);
  });
}
