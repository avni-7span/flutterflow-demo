// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class JokeModelStruct extends BaseStruct {
  JokeModelStruct({
    String? setup,
    String? delivery,
  })  : _setup = setup,
        _delivery = delivery;

  // "setup" field.
  String? _setup;
  String get setup => _setup ?? '';
  set setup(String? val) => _setup = val;

  bool hasSetup() => _setup != null;

  // "delivery" field.
  String? _delivery;
  String get delivery => _delivery ?? '';
  set delivery(String? val) => _delivery = val;

  bool hasDelivery() => _delivery != null;

  static JokeModelStruct fromMap(Map<String, dynamic> data) => JokeModelStruct(
        setup: data['setup'] as String?,
        delivery: data['delivery'] as String?,
      );

  static JokeModelStruct? maybeFromMap(dynamic data) => data is Map
      ? JokeModelStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'setup': _setup,
        'delivery': _delivery,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'setup': serializeParam(
          _setup,
          ParamType.String,
        ),
        'delivery': serializeParam(
          _delivery,
          ParamType.String,
        ),
      }.withoutNulls;

  static JokeModelStruct fromSerializableMap(Map<String, dynamic> data) =>
      JokeModelStruct(
        setup: deserializeParam(
          data['setup'],
          ParamType.String,
          false,
        ),
        delivery: deserializeParam(
          data['delivery'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'JokeModelStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is JokeModelStruct &&
        setup == other.setup &&
        delivery == other.delivery;
  }

  @override
  int get hashCode => const ListEquality().hash([setup, delivery]);
}

JokeModelStruct createJokeModelStruct({
  String? setup,
  String? delivery,
}) =>
    JokeModelStruct(
      setup: setup,
      delivery: delivery,
    );
