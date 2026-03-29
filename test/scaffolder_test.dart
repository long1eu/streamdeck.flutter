import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:streamdeck_flutter/src/scaffolder.dart';

void main() {
  group('validateSnakeName', () {
    test('accepts valid names', () {
      expect(validateSnakeName('foo'), isTrue);
      expect(validateSnakeName('foo_bar'), isTrue);
      expect(validateSnakeName('a1'), isTrue);
      expect(validateSnakeName('my_counter'), isTrue);
    });

    test('rejects invalid names', () {
      expect(validateSnakeName(''), isFalse);
      expect(validateSnakeName('_foo'), isFalse);
      expect(validateSnakeName('Foo'), isFalse);
      expect(validateSnakeName('foo-bar'), isFalse);
      expect(validateSnakeName('1foo'), isFalse);
      expect(validateSnakeName('foo bar'), isFalse);
    });
  });

  group('snakeToPascal', () {
    test('converts single word', () {
      expect(snakeToPascal('foo'), 'Foo');
    });

    test('converts multi-word', () {
      expect(snakeToPascal('my_counter'), 'MyCounter');
    });

    test('converts three words', () {
      expect(snakeToPascal('a_b_c'), 'ABC');
    });
  });

  group('snakeToKebab', () {
    test('converts underscores to hyphens', () {
      expect(snakeToKebab('my_counter'), 'my-counter');
    });

    test('single word unchanged', () {
      expect(snakeToKebab('foo'), 'foo');
    });
  });

  group('pascalToSpaced', () {
    test('inserts spaces', () {
      expect(pascalToSpaced('MyCounter'), 'My Counter');
    });

    test('single word unchanged', () {
      expect(pascalToSpaced('Foo'), 'Foo');
    });
  });

  group('generateUuidLine', () {
    test('produces correct constant', () {
      expect(
        generateUuidLine(
          pascalName: 'MyCounter',
          uuid: 'eu.long1.flutter.my-counter',
        ),
        "const actionMyCounter = 'eu.long1.flutter.my-counter';",
      );
    });
  });

  group('generateManifestEntry', () {
    test('includes both controllers by default', () {
      final entry = generateManifestEntry(
        pascalName: 'MyCounter',
        uuid: 'eu.long1.flutter.my-counter',
        hasKeypad: true,
        hasEncoder: true,
      );
      expect(entry['UUID'], 'eu.long1.flutter.my-counter');
      expect(entry['Name'], 'My Counter');
      expect(entry['Controllers'], ['Keypad', 'Encoder']);
      expect(entry['Encoder'], isNotNull);
    });

    test('keypad-only omits encoder section', () {
      final entry = generateManifestEntry(
        pascalName: 'MyCounter',
        uuid: 'eu.long1.flutter.my-counter',
        hasKeypad: true,
        hasEncoder: false,
      );
      expect(entry['Controllers'], ['Keypad']);
      expect(entry['Encoder'], isNull);
    });

    test('encoder-only omits keypad controller', () {
      final entry = generateManifestEntry(
        pascalName: 'MyCounter',
        uuid: 'eu.long1.flutter.my-counter',
        hasKeypad: false,
        hasEncoder: true,
      );
      expect(entry['Controllers'], ['Encoder']);
      expect(entry['Encoder'], isNotNull);
    });
  });

  group('generateWidgetSource', () {
    test('contains class name and imports', () {
      final source = generateWidgetSource(
        packageName: 'my_app',
        snakeName: 'my_counter',
        pascalName: 'MyCounter',
        hasKeypad: true,
        hasEncoder: true,
      );
      expect(source, contains('class MyCounterAction'));
      expect(source, contains("import 'package:my_app/widgets/"));
      expect(source, contains('keypadChild:'));
      expect(source, contains('encoderChild:'));
    });

    test('keypad-only omits encoderChild', () {
      final source = generateWidgetSource(
        packageName: 'my_app',
        snakeName: 'my_counter',
        pascalName: 'MyCounter',
        hasKeypad: true,
        hasEncoder: false,
      );
      expect(source, contains('keypadChild:'));
      expect(source, isNot(contains('encoderChild:')));
    });

    test('encoder-only omits keypadChild', () {
      final source = generateWidgetSource(
        packageName: 'my_app',
        snakeName: 'my_counter',
        pascalName: 'MyCounter',
        hasKeypad: false,
        hasEncoder: true,
      );
      expect(source, isNot(contains('keypadChild:')));
      expect(source, contains('encoderChild:'));
    });
  });

  group('generateSettingsSource', () {
    test('contains freezed boilerplate', () {
      final source = generateSettingsSource(
        snakeName: 'my_counter',
        pascalName: 'MyCounter',
      );
      expect(source, contains('sealed class MyCounterSettings'));
      expect(source, contains("part 'my_counter_settings.freezed.dart'"));
      expect(source, contains("part 'my_counter_settings.g.dart'"));
      expect(source, contains('_\$MyCounterSettingsFromJson'));
    });
  });

  group('manifestUuids', () {
    test('extracts UUIDs from manifest JSON', () {
      final json = jsonEncode({
        'UUID': 'com.example',
        'Actions': [
          {'UUID': 'com.example.foo'},
          {'UUID': 'com.example.bar'},
        ],
      });
      expect(manifestUuids(json), {'com.example.foo', 'com.example.bar'});
    });
  });

  group('actionsFileUuids', () {
    test('extracts UUIDs from actions.dart source', () {
      const source = '''
const actionFoo = 'com.example.foo';
const actionBar = 'com.example.bar';
''';
      expect(
        actionsFileUuids(source),
        {'com.example.foo', 'com.example.bar'},
      );
    });
  });

  group('validateUuids', () {
    test('reports matching UUIDs', () {
      final manifest = jsonEncode({
        'UUID': 'com.example',
        'Actions': [
          {'UUID': 'com.example.foo'},
        ],
      });
      const actions = "const actionFoo = 'com.example.foo';";
      final result = validateUuids(manifest, actions);
      expect(result.matched, {'com.example.foo'});
      expect(result.onlyInManifest, isEmpty);
      expect(result.onlyInActions, isEmpty);
    });

    test('reports UUIDs only in manifest', () {
      final manifest = jsonEncode({
        'UUID': 'com.example',
        'Actions': [
          {'UUID': 'com.example.foo'},
          {'UUID': 'com.example.bar'},
        ],
      });
      const actions = "const actionFoo = 'com.example.foo';";
      final result = validateUuids(manifest, actions);
      expect(result.onlyInManifest, {'com.example.bar'});
    });

    test('reports UUIDs only in actions', () {
      final manifest = jsonEncode({
        'UUID': 'com.example',
        'Actions': [
          {'UUID': 'com.example.foo'},
        ],
      });
      const actions = '''
const actionFoo = 'com.example.foo';
const actionGhost = 'com.example.ghost';
''';
      final result = validateUuids(manifest, actions);
      expect(result.onlyInActions, {'com.example.ghost'});
    });
  });

  group('generateActionsSource', () {
    test('generates consts and class from manifest', () {
      final manifest = jsonEncode({
        'UUID': 'com.example',
        'Actions': [
          {
            'UUID': 'com.example.my-thing',
            'Name': 'My Thing',
            'Tooltip': 'Does stuff.',
            'Icon': 'assets/imgs/icon',
            'Controllers': ['Keypad', 'Encoder'],
          },
          {
            'UUID': 'com.example.other',
            'Name': 'Other',
            'Tooltip': 'Other action.',
            'Icon': 'assets/imgs/icon',
            'Controllers': ['Keypad'],
            'PropertyInspectorPath': 'assets/ui/other.html',
          },
        ],
      });
      final source = generateActionsSource(
        manifest,
        libraryPackage: 'streamdeck_flutter',
      );
      expect(source, contains("const pluginUuid = 'com.example'"));
      expect(source, contains('final actionMyThing = ManifestAction('));
      expect(source, contains("uuid: 'com.example.my-thing'"));
      expect(source, contains("controllers: ['Keypad', 'Encoder']"));
      expect(source, contains('final actionOther = ManifestAction('));
      expect(
        source,
        contains("propertyInspectorPath: 'assets/ui/other.html'"),
      );
      expect(
        source,
        contains(
          "import 'package:streamdeck_flutter/streamdeck_flutter.dart'",
        ),
      );
    });
  });

  group('insertManifestEntry', () {
    test('appends to actions array', () {
      final manifest = jsonEncode({
        'UUID': 'eu.long1.flutter',
        'Actions': [
          {'UUID': 'eu.long1.flutter.existing', 'Name': 'Existing'},
        ],
      });
      final entry = {'UUID': 'eu.long1.flutter.new', 'Name': 'New'};
      final result = insertManifestEntry(manifest, entry);
      final parsed = jsonDecode(result) as Map<String, dynamic>;
      final actions = parsed['Actions'] as List;
      expect(actions, hasLength(2));
      expect(actions[1]['UUID'], 'eu.long1.flutter.new');
    });
  });
}
