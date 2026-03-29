part of '../../../streamdeck_flutter.dart';

@freezed
sealed class ManifestAction with _$ManifestAction {
  const factory ManifestAction({
    @JsonKey(name: 'UUID') required String id,
    @JsonKey(name: 'Name') required String name,
    @JsonKey(name: 'States') required List<ManifestState> states,
    @JsonKey(name: 'Icon') String? icon,
    @JsonKey(name: 'Tooltip') String? tooltip,
    @JsonKey(name: 'Controllers')
    @Default([ControllerType.keypad, ControllerType.encoder])
    List<ControllerType> controllers,
    @JsonKey(name: 'PropertyInspectorPath') String? propertyInspectorPath,
    @JsonKey(name: 'SupportedInMultiActions') @Default(true) bool supportedInMultiActions,
    @JsonKey(name: 'DisableCaching') @Default(false) bool disableCaching,
    @JsonKey(name: 'DisableAutomaticStates') @Default(false) bool disableAutomaticStates,
    @JsonKey(name: 'VisibleInActionsList') @Default(true) bool visibleInActionsList,
    @JsonKey(name: 'UserTitleEnabled') @Default(true) bool userTitleEnabled,
    @JsonKey(name: 'Encoder') ManifestEncoder? encoder,
    @JsonKey(includeFromJson: false, includeToJson: false) WidgetBuilder? builder,
  }) = _ManifestAction;

  factory ManifestAction.keypad({
    required String id,
    required String name,
    required List<ManifestState> states,
    String? icon,
    String? tooltip,
    String? propertyInspectorPath,
    WidgetBuilder? builder,
  }) => ManifestAction(
    id: id,
    name: name,
    states: states,
    icon: icon,
    tooltip: tooltip,
    controllers: const [ControllerType.keypad],
    propertyInspectorPath: propertyInspectorPath,
    builder: builder,
  );

  factory ManifestAction.encoder({
    required String id,
    required String name,
    required List<ManifestState> states,
    String? icon,
    String? tooltip,
    ManifestEncoder? encoder,
    String? propertyInspectorPath,
    WidgetBuilder? builder,
  }) => ManifestAction(
    id: id,
    name: name,
    states: states,
    icon: icon,
    tooltip: tooltip,
    controllers: const [ControllerType.encoder],
    encoder: encoder,
    propertyInspectorPath: propertyInspectorPath,
    builder: builder,
  );

  factory ManifestAction.fromJson(Map<String, dynamic> json) => _$ManifestActionFromJson(json);

  const ManifestAction._();

  bool get hasKeypad => controllers.contains(ControllerType.keypad);

  bool get hasEncoder => controllers.contains(ControllerType.encoder);
}
