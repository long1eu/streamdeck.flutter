import 'package:freezed_annotation/freezed_annotation.dart';

part 'status.freezed.dart';
part 'status.g.dart';

enum Unit {
  ml,
  mg;

  String get label => name.split('.').last;
}

enum Source {
  diluted,
  stock,
  solid;

  String get label => name.split('.').last;
}

enum Route {
  im,
  iv,
  oral,
  buf;

  String get label => name.split('.').last;
}

@freezed
sealed class Status with _$Status {
  const factory Status({
    required DateTime timestamp,
    @Default(Summary()) Summary total,
    @Default(Summary()) Summary stock,
    @Default(Summary()) Summary diluted,
    @Default(Summary()) Summary solid,
    @Default([]) List<RouteSummary> routes,
    @Default([]) List<String> warnings,
  }) = _Status;

  factory Status.fromJson(Map<String, dynamic> json) => _$StatusFromJson(json);

  const Status._();

  List<Summary> get containers => [stock, diluted, solid];
}

@freezed
sealed class Summary with _$Summary {
  const factory Summary({
    @Default(0) num today,
    @Default(0) num remaining,
    @Default(0) num size,
    @Default(1) num concentration,
    @Default(1) num density,
    @Default(Unit.mg) Unit unit,
    @Default(Source.diluted) Source source,
  }) = _Summary;

  const Summary._();

  factory Summary.fromJson(Map<String, dynamic> json) =>
      _$SummaryFromJson(json);

  Summary get mg => convert(.mg);

  Summary get ml => convert(.ml);

  Summary convert(Unit target) {
    if (unit == target) return this;
    // First convert to mg as the base unit.
    final c = concentration;
    final baseTodayMg = switch (unit) {
      .ml => today * c,
      .mg => today,
    };
    final baseRemainingMg = switch (unit) {
      .ml => remaining * c,
      .mg => remaining,
    };
    // Then convert from mg to the target unit.
    return switch (target) {
      .mg => copyWith(
        today: baseTodayMg,
        remaining: baseRemainingMg,
        unit: target,
      ),
      .ml => copyWith(
        today: baseTodayMg / c,
        remaining: baseRemainingMg / c,
        unit: target,
      ),
    };
  }
}

@freezed
sealed class RouteSummary with _$RouteSummary {
  const factory RouteSummary({
    required Route route,
    required num today,
    required Unit unit,
  }) = _RouteSummary;

  factory RouteSummary.fromJson(Map<String, dynamic> json) =>
      _$RouteSummaryFromJson(json);
}

@freezed
sealed class LogRequest with _$LogRequest {
  const factory LogRequest({
    required double value,
    @Default(Unit.ml) Unit unit,
    @Default(Source.diluted) Source source,
    @Default(Route.iv) Route route,
  }) = _LogRequest;

  factory LogRequest.fromJson(Map<String, dynamic> json) =>
      _$LogRequestFromJson(json);
}

@freezed
sealed class HistoryEntry with _$HistoryEntry {
  const factory HistoryEntry({
    required DateTime time,
    required double amount,
    @Default(Unit.mg) Unit unit,
    @Default(Source.diluted) Source source,
    @Default(Route.iv) Route route,
  }) = _HistoryEntry;

  factory HistoryEntry.fromJson(Map<String, dynamic> json) =>
      _$HistoryEntryFromJson(json);
}
