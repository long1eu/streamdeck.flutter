import 'dart:convert';

import 'package:streamdeck_client/streamdeck_client.dart';
import 'package:test/test.dart';

void main() {
  group('DeviceType tolerant decode', () {
    test('an unknown device type decodes to DeviceType.unknown instead of throwing', () {
      // The Stream Deck app reports newer virtual devices (e.g. "MCP Actions",
      // type 14) that this enum predates. Parsing must not crash the plugin.
      final device = DeviceInfo.fromJson({
        'id': 'abc',
        'name': 'MCP Actions',
        'size': {'columns': 8, 'rows': 4},
        'type': 14,
      });
      expect(device.type, DeviceType.unknown);
    });

    test('RegistrationParameters.fromArgs tolerates a device with an unknown type', () {
      final info = {
        'application': {
          'font': '.AppleSystemUIFont',
          'language': 'en',
          'platform': 'mac',
          'platformVersion': '26.5.1',
          'version': '7.4.2.22730',
        },
        'colors': <String, dynamic>{},
        'devicePixelRatio': 1,
        'devices': [
          {
            'id': 'a',
            'name': 'Stream Deck +',
            'size': {'columns': 4, 'rows': 2},
            'type': 7,
          },
          {
            'id': 'b',
            'name': 'MCP Actions',
            'size': {'columns': 8, 'rows': 4},
            'type': 14,
          },
        ],
        'plugin': {'uuid': 'eu.long1.test', 'version': '0.0.0.0'},
      };
      final args = ['-port', '1', '-pluginUUID', 'x', '-registerEvent', 'registerPlugin', '-info', jsonEncode(info)];
      expect(RegistrationParameters.fromArgs(args).info.devices.map((d) => d.type), [
        DeviceType.streamDeckPlus,
        DeviceType.unknown,
      ]);
    });
  });
}
