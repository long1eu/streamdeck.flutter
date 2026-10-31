import 'dart:convert';
import 'dart:io';

import 'package:streamdeck_simulator/src/simulator.dart';
import 'package:streamdeck_simulator/src/slot.dart';

/// A local HTTP API that can do everything the window can, so scripts and agents can drive a plugin.
///
/// - `GET /state`: status, actions, slots, warnings and recent log lines.
/// - `GET /slots/<id>/image`: the slot's latest image, as sent by the plugin.
/// - `POST /slots/<id>/place` with `{"action": "<uuid>"}`, and `POST /slots/<id>/remove`.
/// - `POST /slots/<id>/keyDown`, `/keyUp`, `/dialDown`, `/dialUp`.
/// - `POST /slots/<id>/dialRotate` with `{"ticks": 1, "pressed": false}`.
/// - `POST /slots/<id>/touchTap` with `{"x": 100, "y": 50, "hold": false}`.
/// - `POST /plugin/restart`.
class ControlServer {
  ControlServer(this._simulator);

  final Simulator _simulator;
  HttpServer? _server;

  int get port => _server!.port;

  Future<void> start(int port) async {
    _server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
    _server!.listen(_handle);
  }

  Future<void> stop() async {
    await _server?.close(force: true);
    _server = null;
  }

  Future<void> _handle(HttpRequest request) async {
    try {
      await _route(request);
    } on ArgumentError catch (error) {
      _json(request, HttpStatus.badRequest, {'error': '${error.message}'});
    } on FormatException catch (error) {
      _json(request, HttpStatus.badRequest, {'error': error.message});
    }
  }

  Future<void> _route(HttpRequest request) async {
    final segments = request.uri.pathSegments;
    final method = request.method;
    if (method == 'GET' && segments.length == 1 && segments[0] == 'state') {
      _json(request, HttpStatus.ok, _simulator.toJson());
    } else if (method == 'POST' && segments.join('/') == 'plugin/restart') {
      await _simulator.restartPlugin();
      _json(request, HttpStatus.ok, _simulator.toJson());
    } else if (segments.length == 3 && segments[0] == 'slots') {
      final slot = _simulator.slotById(segments[1]);
      if (method == 'GET' && segments[2] == 'image') {
        await _image(request, slot);
      } else if (method == 'POST') {
        _input(slot, segments[2], await _body(request));
        _json(request, HttpStatus.ok, slot.toJson());
      } else {
        _json(request, HttpStatus.methodNotAllowed, {'error': 'Use POST for ${segments[2]}'});
      }
    } else {
      _json(request, HttpStatus.notFound, {'error': 'No route ${request.method} ${request.uri.path}'});
    }
  }

  Future<void> _image(HttpRequest request, Slot slot) async {
    final image = slot.image;
    if (image == null) {
      _json(request, HttpStatus.notFound, {'error': '${slot.id} has no image yet'});
      return;
    }
    request.response
      ..headers.contentType = ContentType('image', 'png')
      ..add(image);
    await request.response.close();
  }

  void _input(Slot slot, String command, Map<String, dynamic> body) {
    switch (command) {
      case 'place':
        final action = body['action'];
        if (action is! String) throw ArgumentError('place needs {"action": "<uuid>"}');
        _simulator.place(slot, action);
      case 'remove':
        _simulator.remove(slot);
      case 'keyDown':
        _simulator.keyDown(slot);
      case 'keyUp':
        _simulator.keyUp(slot);
      case 'dialDown':
        _simulator.dialDown(slot);
      case 'dialUp':
        _simulator.dialUp(slot);
      case 'dialRotate':
        final ticks = body['ticks'];
        if (ticks is! int) throw ArgumentError('dialRotate needs {"ticks": <int>}');
        _simulator.dialRotate(slot, ticks, pressed: body['pressed'] == true);
      case 'touchTap':
        final x = body['x'];
        final y = body['y'];
        if (x is! int || y is! int) throw ArgumentError('touchTap needs {"x": <int>, "y": <int>}');
        _simulator.touchTap(slot, x, y, hold: body['hold'] == true);
      default:
        throw ArgumentError('Unknown command "$command"');
    }
  }

  Future<Map<String, dynamic>> _body(HttpRequest request) async {
    final text = await utf8.decodeStream(request);
    if (text.trim().isEmpty) return const {};
    final decoded = jsonDecode(text);
    if (decoded is! Map<String, dynamic>) throw const FormatException('The body must be a JSON object');
    return decoded;
  }

  void _json(HttpRequest request, int status, Object? body) {
    request.response
      ..statusCode = status
      ..headers.contentType = ContentType.json
      ..write(jsonEncode(body))
      ..close();
  }
}
