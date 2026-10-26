import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:long1eu/src/air/air_conditioner.dart';
import 'package:long1eu/src/theme.dart';
import 'package:long1eu/src/desk/desk_height.dart';
import 'package:long1eu/src/taper/taper.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _binary = 'long1eu';
const _uuid = 'eu.long1.streamdeck.flutter';

void main(List<String> args) {
  Logger.root.level = Level.ALL;
  HeadlessBinding.ensureInitialized();
  runHeadless(Plugin(connection: ConnectionInfo.fromArgs(args)));
}

class Plugin extends StatelessWidget {
  const Plugin({super.key, required this.connection});

  final ConnectionInfo connection;

  @override
  Widget build(BuildContext context) {
    return TaperProvider(
      child: Theme(
        data: cupertinoDarkTheme,
        child: StreamDeckPlugin(
          connection: connection,
          manifest: Manifest(
            uuid: _uuid,
            name: 'long1eu',
            author: 'Razvan Lung',
            description: 'A Stream Deck plugin built with Flutter with personal actions.',
            icon: 'res/images/plugin_icon',
            version: '0.0.1.0',
            sdkVersion: 2,
            codePath: '$_binary.app/Contents/MacOS/$_binary',
            category: 'long1eu',
            categoryIcon: 'res/images/monogram',
            os: const [ManifestOS(platform: 'mac', minimumVersion: '12')],
            software: const ManifestSoftware(minimumVersion: '6.9'),
            actions: [
              ManifestAction(
                id: 'taper',
                name: 'Taper',
                tooltip: 'Unified Taper Action. Shows progress on keypad, and interactive dosing/history on dial.',
                icon: 'res/images/taper_dose_mono',
                states: const [ManifestState(image: 'res/images/taper_dose_icon')],
                propertyInspectorPath: 'res/ui/taper.html',
                encoder: const ManifestEncoder(
                  triggerDescription: ManifestTriggerDescription(
                    rotate: 'Set dose / Scroll',
                    push: 'Log dose / Toggle history',
                    touch: 'Unit (L) / Route (R)',
                  ),
                ),
                build: (context) => const TaperAction(),
              ),
              ManifestAction(
                id: 'desk-height',
                name: 'Desk - Height',
                tooltip: 'Shows current desk height. Rotate to set target, press to move, tap to sit/stand.',
                icon: 'res/images/desk_mono',
                states: const [ManifestState(image: 'res/images/desk_icon')],
                encoder: const ManifestEncoder(
                  triggerDescription: ManifestTriggerDescription(
                    rotate: 'Set target height',
                    push: 'Move desk',
                    touch: 'Sit / Stand preset',
                  ),
                ),
                build: (context) => const DeskHeightAction(),
              ),
              ManifestAction(
                id: 'air-conditioner',
                name: 'Air Conditioner',
                tooltip:
                    'Control the AC. Rotate to adjust temp, push to cycle fan speed, touch for power/mode. Key toggles power.',
                icon: 'res/images/ac_mono',
                states: const [ManifestState(image: 'res/images/ac_icon')],
                propertyInspectorPath: 'res/ui/air_conditioner.html',
                encoder: const ManifestEncoder(
                  triggerDescription: ManifestTriggerDescription(
                    rotate: 'Adjust temperature',
                    push: 'Cycle fan speed',
                    touch: 'Power (L) / Mode (R)',
                  ),
                ),
                build: (context) => const AirConditionerAction(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
