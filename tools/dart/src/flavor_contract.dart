import 'dart:convert';
import 'dart:io';

final class FlavorDefinition {
  const FlavorDefinition({
    required this.name,
    required this.fnoxProfile,
    required this.androidIcon,
    required this.iosIcon,
    required this.auth0Scheme,
  });

  factory FlavorDefinition.fromJson(String name, Map<String, Object?> json) => FlavorDefinition(
    name: name,
    fnoxProfile: _requiredString(json, 'fnoxProfile'),
    androidIcon: _requiredString(json, 'androidIcon'),
    iosIcon: _requiredString(json, 'iosIcon'),
    auth0Scheme: _requiredString(json, 'auth0Scheme'),
  );

  final String name;
  final String fnoxProfile;
  final String androidIcon;
  final String iosIcon;
  final String auth0Scheme;
}

final class FlavorContract {
  const FlavorContract({
    required this.iosDeploymentTarget,
    required this.nativeBuildEnvironment,
    required this.webRuntimeEnvironment,
    required this.flavors,
  });

  factory FlavorContract.load(File file) {
    final decoded = jsonDecode(file.readAsStringSync());
    if (decoded is! Map<String, Object?>) throw const FormatException('Flavor contract must be a JSON object');
    if (decoded['schemaVersion'] != 1) throw const FormatException('Unsupported flavor contract schemaVersion');
    final requiredEnvironment = _requiredMap(decoded, 'requiredEnvironment');
    final flavorValues = _requiredMap(decoded, 'flavors');
    if (flavorValues.isEmpty) throw const FormatException('Flavor contract must define at least one flavor');
    return FlavorContract(
      iosDeploymentTarget: _requiredString(decoded, 'iosDeploymentTarget'),
      nativeBuildEnvironment: _requiredStringList(requiredEnvironment, 'nativeBuild'),
      webRuntimeEnvironment: _requiredStringList(requiredEnvironment, 'webRuntime'),
      flavors: {
        for (final entry in flavorValues.entries)
          entry.key: FlavorDefinition.fromJson(entry.key, _asMap(entry.value, 'flavors.${entry.key}')),
      },
    );
  }

  final String iosDeploymentTarget;
  final List<String> nativeBuildEnvironment;
  final List<String> webRuntimeEnvironment;
  final Map<String, FlavorDefinition> flavors;

  FlavorDefinition requireFlavor(String profile) {
    final matches = flavors.values.where((flavor) => flavor.fnoxProfile == profile).toList();
    if (matches.length != 1) {
      throw FormatException('FNOX_PROFILE must identify exactly one configured flavor: $profile');
    }
    return matches.single;
  }

  List<String> validateResolvedEnvironment(
    FlavorDefinition flavor,
    Map<String, String> environment,
    Directory repositoryRoot,
  ) {
    final errors = <String>[];
    for (final name in nativeBuildEnvironment) {
      if (environment[name]?.trim().isNotEmpty != true) {
        errors.add('fnox profile ${flavor.fnoxProfile} must provide non-empty $name');
      }
    }
    final androidId = environment['ANDROID_APPLICATION_ID'];
    final iosId = environment['IOS_BUNDLE_IDENTIFIER'];
    final displayName = environment['APP_DISPLAY_NAME_ENV'];
    final androidPattern = RegExp(r'^[A-Za-z][A-Za-z0-9_]*(\.[A-Za-z][A-Za-z0-9_]*)+$');
    final iosPattern = RegExp(r'^[A-Za-z0-9-]+(\.[A-Za-z0-9-]+)+$');
    if (androidId != null && androidId.isNotEmpty && !androidPattern.hasMatch(androidId)) {
      errors.add('ANDROID_APPLICATION_ID is not a valid Android application ID');
    }
    if (iosId != null && iosId.isNotEmpty && !iosPattern.hasMatch(iosId)) {
      errors.add('IOS_BUNDLE_IDENTIFIER is not a valid iOS bundle identifier');
    }
    if (displayName != null &&
        displayName.isNotEmpty &&
        (displayName.trim() != displayName || RegExp(r'[\x00-\x1F\x7F]').hasMatch(displayName))) {
      errors.add('APP_DISPLAY_NAME_ENV must not contain surrounding whitespace or control characters');
    }
    final fnox = File.fromUri(repositoryRoot.uri.resolve('fnox.toml')).readAsStringSync();
    for (final name in ['ANDROID_APPLICATION_ID', 'IOS_BUNDLE_IDENTIFIER']) {
      final resolved = environment[name];
      if (resolved == null || resolved.isEmpty) continue;
      for (final other in flavors.values.where((candidate) => candidate.fnoxProfile != flavor.fnoxProfile)) {
        if (resolved == _profileDefaultValue(fnox, other.fnoxProfile, name)) {
          errors.add('$name for ${flavor.fnoxProfile} matches the reserved identity of ${other.fnoxProfile}');
        }
      }
    }
    return errors;
  }

  List<String> validateRepository(Directory repositoryRoot) {
    final errors = <String>[];
    final profiles = flavors.values.map((flavor) => flavor.fnoxProfile).toList();
    if (profiles.toSet().length != profiles.length) errors.add('fnoxProfile values must be unique');

    final fnox = _read(repositoryRoot, 'fnox.toml', errors);
    final android = _read(repositoryRoot, 'android/app/build.gradle.kts', errors);
    final androidManifest = _read(repositoryRoot, 'android/app/src/main/AndroidManifest.xml', errors);
    final xcode = _read(repositoryRoot, 'ios/Runner.xcodeproj/project.pbxproj', errors);
    final iosEntitlements = _read(repositoryRoot, 'ios/Runner/Runner.entitlements', errors);
    final iosDebugConfig = _read(repositoryRoot, 'ios/Flutter/Debug.xcconfig', errors);
    final iosReleaseConfig = _read(repositoryRoot, 'ios/Flutter/Release.xcconfig', errors);
    final schemesDirectory = Directory.fromUri(
      repositoryRoot.uri.resolve('ios/Runner.xcodeproj/xcshareddata/xcschemes/'),
    );
    final androidResources = Directory.fromUri(repositoryRoot.uri.resolve('android/app/src/main/res/drawable/'));
    final iosAssets = Directory.fromUri(repositoryRoot.uri.resolve('ios/Runner/Assets.xcassets/'));
    _expect(iosEntitlements, r'webcredentials:$(AUTH0_DOMAIN)', 'iOS Auth0 associated domain', errors);
    for (final name in ['ANDROID_APPLICATION_ID', 'IOS_BUNDLE_IDENTIFIER', 'APP_DISPLAY_NAME_ENV']) {
      if (!nativeBuildEnvironment.contains(name)) errors.add('nativeBuild must require $name');
    }
    _expect(android, 'applicationId = androidApplicationId', 'Android application ID environment binding', errors);
    _expect(
      android,
      'manifestPlaceholders["appDisplayName"] = appDisplayName',
      'Android display name environment binding',
      errors,
    );
    _expect(androidManifest, r'android:label="${appDisplayName}"', 'Android manifest display name binding', errors);
    _expect(
      android,
      'requiredEnvironment("ANDROID_APPLICATION_ID")',
      'Android application ID environment source',
      errors,
    );
    _expect(android, 'requiredEnvironment("APP_DISPLAY_NAME_ENV")', 'Android display name environment source', errors);

    for (final flavor in flavors.values) {
      _expect(fnox, '[profiles.${flavor.fnoxProfile}.secrets]', 'fnox profile ${flavor.fnoxProfile}', errors);
      for (final name in {...nativeBuildEnvironment, ...webRuntimeEnvironment}) {
        _expectProfileSecret(fnox, flavor.fnoxProfile, name, errors);
      }
      if (flavor.name == 'dev') _expectProfileSecret(fnox, flavor.fnoxProfile, 'APPLE_TEAM_ID', errors);
      _validateAndroid(flavor, android, androidResources, errors);
      _validateIos(flavor, iosDeploymentTarget, xcode, schemesDirectory, iosAssets, errors);
    }
    for (final name in ['ANDROID_APPLICATION_ID', 'IOS_BUNDLE_IDENTIFIER']) {
      final seen = <String, String>{};
      for (final flavor in flavors.values) {
        final value = _profileDefaultValue(fnox, flavor.fnoxProfile, name);
        if (value == null) continue;
        final previous = seen[value];
        if (previous != null) {
          errors.add('$name defaults must differ between fnox profiles $previous and ${flavor.fnoxProfile}');
        } else {
          seen[value] = flavor.fnoxProfile;
        }
      }
    }
    for (final config in {'Debug.xcconfig': iosDebugConfig, 'Release.xcconfig': iosReleaseConfig}.entries) {
      _expect(
        config.value,
        'IPHONEOS_DEPLOYMENT_TARGET=$iosDeploymentTarget',
        'iOS ${config.key} deployment target',
        errors,
      );
      _expect(config.value, 'CLANG_ENABLE_MODULES=YES', 'iOS ${config.key} Clang modules', errors);
      _expect(
        config.value,
        r'LD_RUNPATH_SEARCH_PATHS=$(inherited) @executable_path/Frameworks',
        'iOS ${config.key} runtime framework search path',
        errors,
      );
    }
    _expect(iosDebugConfig, 'ONLY_ACTIVE_ARCH=YES', 'iOS Debug active architecture', errors);
    _expect(android, 'requiredEnvironment("AUTH0_DOMAIN")', 'Android Auth0 callback domain', errors);
    final auth0Schemes = flavors.values.map((flavor) => flavor.auth0Scheme).toSet();
    if (auth0Schemes.length != 1) {
      errors.add(
        'Android currently requires one shared auth0Scheme; use flavor placeholders before configuring distinct schemes',
      );
    } else {
      _expect(android, '"auth0Scheme" to "${auth0Schemes.single}"', 'Android Auth0 callback scheme', errors);
    }
    return errors;
  }
}

Directory findRepositoryRoot(Directory start) {
  var candidate = start.absolute;
  while (true) {
    if (File.fromUri(candidate.uri.resolve('config/flavors.json')).existsSync() &&
        File.fromUri(candidate.uri.resolve('mise.toml')).existsSync()) {
      return candidate;
    }
    final parent = candidate.parent;
    if (parent.path == candidate.path) throw StateError('Could not locate repository root from ${start.path}');
    candidate = parent;
  }
}

void _validateAndroid(FlavorDefinition flavor, String source, Directory resources, List<String> errors) {
  final block = _namedBlock(source, 'create("${flavor.name}")');
  if (block == null) {
    errors.add('Android product flavor is missing: ${flavor.name}');
    return;
  }
  if (block.contains('applicationId') || block.contains('app_name')) {
    errors.add('Android ${flavor.name} must use the shared fnox identity bindings');
  }
  _expect(
    block,
    'manifestPlaceholders["appIcon"] = "@drawable/${flavor.androidIcon}"',
    'Android icon ${flavor.name}',
    errors,
  );
  final icon = File.fromUri(resources.uri.resolve('${flavor.androidIcon}.xml'));
  if (!icon.existsSync()) errors.add('${icon.path}: configured Android icon does not exist');
}

void _validateIos(
  FlavorDefinition flavor,
  String deploymentTarget,
  String source,
  Directory schemesDirectory,
  Directory assets,
  List<String> errors,
) {
  for (final mode in ['Debug', 'Profile', 'Release']) {
    _expect(
      source,
      '/* $mode-${flavor.name} */ = {isa = XCBuildConfiguration; buildSettings = '
          '{IPHONEOS_DEPLOYMENT_TARGET = $deploymentTarget;',
      'iOS project deployment target $mode-${flavor.name}',
      errors,
    );
    final expected =
        r'APP_DISPLAY_NAME = "$(APP_DISPLAY_NAME_ENV)"; '
        'ASSETCATALOG_COMPILER_APPICON_NAME = "${flavor.iosIcon}"; '
        'CODE_SIGN_ENTITLEMENTS = Runner/Runner.entitlements; '
        '${flavor.name == 'dev' ? r'DEVELOPMENT_TEAM = "$(APPLE_TEAM_ID)"; ' : ''}'
        'INFOPLIST_FILE = Runner/Info.plist; '
        r'PRODUCT_BUNDLE_IDENTIFIER = "$(IOS_BUNDLE_IDENTIFIER)";';
    _expect(source, expected, 'iOS $mode-${flavor.name} settings', errors);
    _expect(source, 'name = "$mode-${flavor.name}";', 'iOS build configuration $mode-${flavor.name}', errors);
  }
  final scheme = File.fromUri(schemesDirectory.uri.resolve('${flavor.name}.xcscheme'));
  if (!scheme.existsSync()) {
    errors.add('${scheme.path}: configured iOS scheme does not exist');
  } else {
    final contents = scheme.readAsStringSync();
    for (final mode in ['Debug', 'Profile', 'Release']) {
      _expect(contents, '$mode-${flavor.name}', 'iOS scheme ${flavor.name} $mode mapping', errors);
    }
    const lldbInit = r'customLLDBInitFile="$(SRCROOT)/Flutter/ephemeral/flutter_lldbinit"';
    if (RegExp(RegExp.escape(lldbInit)).allMatches(contents).length < 2) {
      errors.add('iOS scheme ${flavor.name} must configure Flutter LLDB init for Run and Test');
    }
  }
  final icon = Directory.fromUri(assets.uri.resolve('${flavor.iosIcon}.appiconset/'));
  if (!icon.existsSync() || !File.fromUri(icon.uri.resolve('Contents.json')).existsSync()) {
    errors.add('${icon.path}: configured iOS icon set does not exist');
  }
}

String? _namedBlock(String source, String marker) {
  final start = source.indexOf(marker);
  if (start < 0) return null;
  final opening = source.indexOf('{', start + marker.length);
  if (opening < 0) return null;
  var depth = 0;
  for (var index = opening; index < source.length; index++) {
    if (source[index] == '{') depth++;
    if (source[index] == '}') depth--;
    if (depth == 0) return source.substring(opening + 1, index);
  }
  return null;
}

void _expectProfileSecret(String source, String profile, String name, List<String> errors) {
  final block = _tomlProfileBlock(source, profile);
  if (block == null || !RegExp('^${RegExp.escape(name)}\\s*=', multiLine: true).hasMatch(block)) {
    errors.add('fnox profile $profile does not declare required value $name');
  }
}

String? _tomlProfileBlock(String source, String profile) {
  final marker = '[profiles.$profile.secrets]';
  final start = source.indexOf(marker);
  if (start < 0) return null;
  final next = source.indexOf('\n[', start + marker.length);
  return source.substring(start + marker.length, next < 0 ? source.length : next);
}

String? _profileDefaultValue(String source, String profile, String name) {
  final block = _tomlProfileBlock(source, profile);
  if (block == null) return null;
  final line = RegExp('^${RegExp.escape(name)}\\s*=\\s*\\{[^\\n]*', multiLine: true).firstMatch(block)?.group(0);
  if (line == null) return null;
  return RegExp(r'\bdefault\s*=\s*"([^"]*)"').firstMatch(line)?.group(1);
}

String _read(Directory root, String relative, List<String> errors) {
  final file = File.fromUri(root.uri.resolve(relative));
  if (!file.existsSync()) {
    errors.add('${file.path}: required flavor integration file is missing');
    return '';
  }
  return file.readAsStringSync();
}

void _expect(String source, String expected, String label, List<String> errors) {
  if (!source.contains(expected)) errors.add('$label does not match config/flavors.json');
}

Map<String, Object?> _requiredMap(Map<String, Object?> json, String key) => _asMap(json[key], key);

Map<String, Object?> _asMap(Object? value, String key) {
  if (value is! Map<String, Object?>) throw FormatException('$key must be an object');
  return value;
}

String _requiredString(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value is! String || value.trim().isEmpty) throw FormatException('$key must be a non-empty string');
  return value;
}

List<String> _requiredStringList(Map<String, Object?> json, String key) {
  final value = json[key];
  if (value is! List<Object?> || value.isEmpty || value.any((item) => item is! String || item.trim().isEmpty)) {
    throw FormatException('$key must be a non-empty string array');
  }
  return value.cast<String>();
}
