import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:long1eu/src/air/air_conditioner.dart';
import 'package:long1eu/src/theme.dart';
import 'package:long1eu/src/desk/desk_height.dart';
import 'package:long1eu/src/taper/dose.dart';
import 'package:long1eu/src/taper/history.dart';
import 'package:long1eu/src/animation/animation_action.dart';
import 'package:long1eu/src/taper/info.dart';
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
          os: const [ManifestOS(platform: 'mac', minimumVersion: '10.15')],
          software: const ManifestSoftware(minimumVersion: '6.9'),
          actions: [
            ManifestAction(
              id: 'animation',
              name: 'Animation',
              tooltip: 'Animated tile — pick a style and speed in the inspector.',
              icon: 'res/images/animation_mono',
              states: const [ManifestState(image: 'res/images/animation_icon')],
              propertyInspectorPath: 'res/ui/animation.html',
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Adjust speed',
                  push: 'Next style',
                  touch: 'Next style',
                ),
              ),
              build: (context) => const AnimationAction(),
            ),
            ManifestAction.keypad(
              id: 'taper-info',
              name: 'Taper - Info',
              tooltip: 'Show details about a container',
              icon: 'res/images/taper_info_mono',
              states: const [ManifestState(image: 'res/images/taper_info_icon')],
              propertyInspectorPath: 'res/ui/taper_source.html',
              build: (context) => const TaperInfoAction(),
            ),
            ManifestAction.encoder(
              id: 'taper-dose',
              name: 'Taper - Dose',
              tooltip: 'Daily usage + dial to set dose, press to log.',
              icon: 'res/images/taper_dose_mono',
              states: const [ManifestState(image: 'res/images/taper_dose_icon')],
              propertyInspectorPath: 'res/ui/taper_dose.html',
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(rotate: 'Set dose', push: 'Log dose', touch: 'Log dose'),
              ),
              build: (context) => const TaperDoseAction(),
            ),
            ManifestAction.encoder(
              id: 'taper-history',
              name: 'Taper - History',
              tooltip: 'Recent dose history. Rotate to scroll, tap to refresh.',
              icon: 'res/images/taper_history_mono',
              states: const [ManifestState(image: 'res/images/taper_history_icon')],
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(rotate: 'Scroll', touch: 'Refresh'),
              ),
              build: (context) => const TaperHistoryAction(),
            ),
            ManifestAction(
              id: 'desk-height',
              name: 'Desk - Height',
              tooltip: 'Shows current desk height. Rotate to set, press to move, tap to sit/stand.',
              icon: 'res/images/desk_mono',
              states: const [ManifestState(image: 'res/images/desk_icon')],
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Set desk height',
                  push: 'Sit / Stand desk',
                  touch: 'Sit / Stand desk',
                ),
              ),
              build: (context) => const DeskHeightAction(),
            ),
            ManifestAction(
              id: 'air-conditioner',
              name: 'Air Conditioner',
              tooltip: 'Control the AC. Rotate to adjust, push to switch field (temp/mode/fan), touch for power. Key toggles power.',
              icon: 'res/images/ac_mono',
              states: const [ManifestState(image: 'res/images/ac_icon')],
              propertyInspectorPath: 'res/ui/air_conditioner.html',
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Adjust',
                  push: 'Switch field',
                  touch: 'Power',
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
