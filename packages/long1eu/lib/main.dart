import 'package:flutter/material.dart';
import 'package:logging/logging.dart';
import 'package:long1eu/src/counter/counter_action.dart';
import 'package:long1eu/src/desk/desk_height.dart';
import 'package:long1eu/src/taper/dose.dart';
import 'package:long1eu/src/taper/history.dart';
import 'package:long1eu/src/animation/animated_action.dart';
import 'package:long1eu/src/animation/animation_test.dart';
import 'package:long1eu/src/animation/painters.dart';
import 'package:long1eu/src/quality/quality_test.dart';
import 'package:long1eu/src/taper/info.dart';
import 'package:long1eu/src/taper/provider.dart';
import 'package:streamdeck_flutter/streamdeck_flutter.dart';

const _binary = 'long1eu';
const _uuid = 'eu.long1.streamdeck.flutter';

typedef _Anim = ({
  String id,
  String name,
  CustomPainter Function(double t) painter,
});

const List<_Anim> _animations = [
  (id: 'anim-wave', name: 'Wave', painter: WavePainter.new),
  (id: 'anim-pulse', name: 'Pulse', painter: PulsePainter.new),
  (id: 'anim-orbit', name: 'Orbit', painter: OrbitPainter.new),
  (id: 'anim-bars', name: 'Bars', painter: BarsPainter.new),
  (id: 'anim-spiral', name: 'Spiral', painter: SpiralPainter.new),
  (id: 'anim-bounce', name: 'Bounce', painter: BouncePainter.new),
  (id: 'anim-starburst', name: 'Starburst', painter: StarburstPainter.new),
  (id: 'anim-comet', name: 'Comet', painter: CometPainter.new),
];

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
      child: StreamDeckPlugin(
        connection: connection,
        maxFps: 16,
        manifest: Manifest(
          uuid: _uuid,
          name: 'long1eu',
          author: 'Razvan Lung',
          description:
              'A Stream Deck plugin built with Flutter with personal actions.',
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
              id: 'counter',
              name: 'Counter',
              tooltip: 'A simple tap counter.',
              icon: 'res/images/counter',
              states: const [ManifestState(image: 'res/images/counter')],
              build: (context) => const CounterAction(),
            ),
            ManifestAction(
              id: 'quality-test',
              name: 'Quality Test',
              tooltip:
                  'Renders gradient/text/bars to judge image encoding on the panel.',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              build: (context) => const QualityTestAction(),
            ),
            ManifestAction(
              id: AnimationTestAction.actionId,
              name: 'Animation Test',
              tooltip:
                  'Continuously animating ring — verifies headless animation.',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              build: (context) => const AnimationTestAction(),
            ),
            for (final anim in _animations)
              ManifestAction(
                id: anim.id,
                name: anim.name,
                tooltip: '${anim.name} — animated, works on keys and dials.',
                icon: 'res/images/icon',
                states: const [ManifestState(image: 'res/images/icon-1')],
                build: (context) => AnimatedAction(painter: anim.painter),
              ),
            ManifestAction.keypad(
              id: 'taper-info',
              name: 'Taper - Info',
              tooltip: 'Show details about a container',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              propertyInspectorPath: 'res/ui/taper_source.html',
              build: (context) => const TaperInfoAction(),
            ),
            ManifestAction.encoder(
              id: 'taper-dose',
              name: 'Taper - Dose',
              tooltip: 'Daily usage + dial to set dose, press to log.',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              propertyInspectorPath: 'res/ui/taper_dose.html',
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Set dose',
                  push: 'Log dose',
                  touch: 'Log dose',
                ),
              ),
              build: (context) => const TaperDoseAction(),
            ),
            ManifestAction.encoder(
              id: 'taper-history',
              name: 'Taper - History',
              tooltip: 'Recent dose history. Rotate to scroll, tap to refresh.',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Scroll',
                  touch: 'Refresh',
                ),
              ),
              build: (context) => const TaperHistoryAction(),
            ),
            ManifestAction(
              id: 'desk-height',
              name: 'Desk - Height',
              tooltip:
                  'Shows current desk height. Rotate to set, press to move, tap to sit/stand.',
              icon: 'res/images/icon',
              states: const [ManifestState(image: 'res/images/icon-1')],
              encoder: const ManifestEncoder(
                triggerDescription: ManifestTriggerDescription(
                  rotate: 'Set desk height',
                  push: 'Sit / Stand desk',
                  touch: 'Sit / Stand desk',
                ),
              ),
              build: (context) => const DeskHeightAction(),
            ),
          ],
        ),
      ),
    );
  }
}
