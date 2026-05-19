// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'workout_session_model.dart';

// **************************************************************************
// IsarCollectionGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

extension GetWorkoutSessionModelCollection on Isar {
  IsarCollection<WorkoutSessionModel> get workoutSessionModels =>
      this.collection();
}

const WorkoutSessionModelSchema = CollectionSchema(
  name: r'WorkoutSessionModel',
  id: -8663853471533367136,
  properties: {
    r'angleLog': PropertySchema(
      id: 0,
      name: r'angleLog',
      type: IsarType.objectList,
      target: r'JointAngleFrameModel',
    ),
    r'bestFormKeyframe': PropertySchema(
      id: 1,
      name: r'bestFormKeyframe',
      type: IsarType.objectList,
      target: r'PoseKeyframeModel',
    ),
    r'endTime': PropertySchema(
      id: 2,
      name: r'endTime',
      type: IsarType.dateTime,
    ),
    r'exerciseId': PropertySchema(
      id: 3,
      name: r'exerciseId',
      type: IsarType.string,
    ),
    r'feedbackLog': PropertySchema(
      id: 4,
      name: r'feedbackLog',
      type: IsarType.stringList,
    ),
    r'formScore': PropertySchema(
      id: 5,
      name: r'formScore',
      type: IsarType.double,
    ),
    r'holdDurationSeconds': PropertySchema(
      id: 6,
      name: r'holdDurationSeconds',
      type: IsarType.long,
    ),
    r'reps': PropertySchema(
      id: 7,
      name: r'reps',
      type: IsarType.long,
    ),
    r'startTime': PropertySchema(
      id: 8,
      name: r'startTime',
      type: IsarType.dateTime,
    ),
    r'uid': PropertySchema(
      id: 9,
      name: r'uid',
      type: IsarType.string,
    ),
    r'userId': PropertySchema(
      id: 10,
      name: r'userId',
      type: IsarType.string,
    )
  },
  estimateSize: _workoutSessionModelEstimateSize,
  serialize: _workoutSessionModelSerialize,
  deserialize: _workoutSessionModelDeserialize,
  deserializeProp: _workoutSessionModelDeserializeProp,
  idName: r'id',
  indexes: {},
  links: {},
  embeddedSchemas: {
    r'JointAngleFrameModel': JointAngleFrameModelSchema,
    r'PoseKeyframeModel': PoseKeyframeModelSchema,
    r'LandmarkPointModel': LandmarkPointModelSchema
  },
  getId: _workoutSessionModelGetId,
  getLinks: _workoutSessionModelGetLinks,
  attach: _workoutSessionModelAttach,
  version: '3.1.0+1',
);

int _workoutSessionModelEstimateSize(
  WorkoutSessionModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.angleLog.length * 3;
  {
    final offsets = allOffsets[JointAngleFrameModel]!;
    for (var i = 0; i < object.angleLog.length; i++) {
      final value = object.angleLog[i];
      bytesCount +=
          JointAngleFrameModelSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.bestFormKeyframe.length * 3;
  {
    final offsets = allOffsets[PoseKeyframeModel]!;
    for (var i = 0; i < object.bestFormKeyframe.length; i++) {
      final value = object.bestFormKeyframe[i];
      bytesCount +=
          PoseKeyframeModelSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  bytesCount += 3 + object.exerciseId.length * 3;
  bytesCount += 3 + object.feedbackLog.length * 3;
  {
    for (var i = 0; i < object.feedbackLog.length; i++) {
      final value = object.feedbackLog[i];
      bytesCount += value.length * 3;
    }
  }
  bytesCount += 3 + object.uid.length * 3;
  bytesCount += 3 + object.userId.length * 3;
  return bytesCount;
}

void _workoutSessionModelSerialize(
  WorkoutSessionModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObjectList<JointAngleFrameModel>(
    offsets[0],
    allOffsets,
    JointAngleFrameModelSchema.serialize,
    object.angleLog,
  );
  writer.writeObjectList<PoseKeyframeModel>(
    offsets[1],
    allOffsets,
    PoseKeyframeModelSchema.serialize,
    object.bestFormKeyframe,
  );
  writer.writeDateTime(offsets[2], object.endTime);
  writer.writeString(offsets[3], object.exerciseId);
  writer.writeStringList(offsets[4], object.feedbackLog);
  writer.writeDouble(offsets[5], object.formScore);
  writer.writeLong(offsets[6], object.holdDurationSeconds);
  writer.writeLong(offsets[7], object.reps);
  writer.writeDateTime(offsets[8], object.startTime);
  writer.writeString(offsets[9], object.uid);
  writer.writeString(offsets[10], object.userId);
}

WorkoutSessionModel _workoutSessionModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = WorkoutSessionModel();
  object.angleLog = reader.readObjectList<JointAngleFrameModel>(
        offsets[0],
        JointAngleFrameModelSchema.deserialize,
        allOffsets,
        JointAngleFrameModel(),
      ) ??
      [];
  object.bestFormKeyframe = reader.readObjectList<PoseKeyframeModel>(
        offsets[1],
        PoseKeyframeModelSchema.deserialize,
        allOffsets,
        PoseKeyframeModel(),
      ) ??
      [];
  object.endTime = reader.readDateTimeOrNull(offsets[2]);
  object.exerciseId = reader.readString(offsets[3]);
  object.feedbackLog = reader.readStringList(offsets[4]) ?? [];
  object.formScore = reader.readDouble(offsets[5]);
  object.holdDurationSeconds = reader.readLong(offsets[6]);
  object.id = id;
  object.reps = reader.readLong(offsets[7]);
  object.startTime = reader.readDateTime(offsets[8]);
  object.uid = reader.readString(offsets[9]);
  object.userId = reader.readString(offsets[10]);
  return object;
}

P _workoutSessionModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectList<JointAngleFrameModel>(
            offset,
            JointAngleFrameModelSchema.deserialize,
            allOffsets,
            JointAngleFrameModel(),
          ) ??
          []) as P;
    case 1:
      return (reader.readObjectList<PoseKeyframeModel>(
            offset,
            PoseKeyframeModelSchema.deserialize,
            allOffsets,
            PoseKeyframeModel(),
          ) ??
          []) as P;
    case 2:
      return (reader.readDateTimeOrNull(offset)) as P;
    case 3:
      return (reader.readString(offset)) as P;
    case 4:
      return (reader.readStringList(offset) ?? []) as P;
    case 5:
      return (reader.readDouble(offset)) as P;
    case 6:
      return (reader.readLong(offset)) as P;
    case 7:
      return (reader.readLong(offset)) as P;
    case 8:
      return (reader.readDateTime(offset)) as P;
    case 9:
      return (reader.readString(offset)) as P;
    case 10:
      return (reader.readString(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

Id _workoutSessionModelGetId(WorkoutSessionModel object) {
  return object.id;
}

List<IsarLinkBase<dynamic>> _workoutSessionModelGetLinks(
    WorkoutSessionModel object) {
  return [];
}

void _workoutSessionModelAttach(
    IsarCollection<dynamic> col, Id id, WorkoutSessionModel object) {
  object.id = id;
}

extension WorkoutSessionModelQueryWhereSort
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QWhere> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhere> anyId() {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(const IdWhereClause.any());
    });
  }
}

extension WorkoutSessionModelQueryWhere
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QWhereClause> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhereClause>
      idEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: id,
        upper: id,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhereClause>
      idNotEqualTo(Id id) {
    return QueryBuilder.apply(this, (query) {
      if (query.whereSort == Sort.asc) {
        return query
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            )
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            );
      } else {
        return query
            .addWhereClause(
              IdWhereClause.greaterThan(lower: id, includeLower: false),
            )
            .addWhereClause(
              IdWhereClause.lessThan(upper: id, includeUpper: false),
            );
      }
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhereClause>
      idGreaterThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.greaterThan(lower: id, includeLower: include),
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhereClause>
      idLessThan(Id id, {bool include = false}) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(
        IdWhereClause.lessThan(upper: id, includeUpper: include),
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterWhereClause>
      idBetween(
    Id lowerId,
    Id upperId, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addWhereClause(IdWhereClause.between(
        lower: lowerId,
        includeLower: includeLower,
        upper: upperId,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension WorkoutSessionModelQueryFilter on QueryBuilder<WorkoutSessionModel,
    WorkoutSessionModel, QFilterCondition> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'angleLog',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'bestFormKeyframe',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeIsNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeIsNotNull() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(const FilterCondition.isNotNull(
        property: r'endTime',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeEqualTo(DateTime? value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeGreaterThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeLessThan(
    DateTime? value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'endTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      endTimeBetween(
    DateTime? lower,
    DateTime? upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'endTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'exerciseId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'exerciseId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'exerciseId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'exerciseId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      exerciseIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'exerciseId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'feedbackLog',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'feedbackLog',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'feedbackLog',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'feedbackLog',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogElementIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'feedbackLog',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      feedbackLogLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'feedbackLog',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      formScoreEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'formScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      formScoreGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'formScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      formScoreLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'formScore',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      formScoreBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'formScore',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      holdDurationSecondsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'holdDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      holdDurationSecondsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'holdDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      holdDurationSecondsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'holdDurationSeconds',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      holdDurationSecondsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'holdDurationSeconds',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      idEqualTo(Id value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      idGreaterThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      idLessThan(
    Id value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'id',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      idBetween(
    Id lower,
    Id upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'id',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      repsEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      repsGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      repsLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'reps',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      repsBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'reps',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      startTimeEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      startTimeGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      startTimeLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'startTime',
        value: value,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      startTimeBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'startTime',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'uid',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'uid',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'uid',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      uidIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'uid',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'userId',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'userId',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'userId',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'userId',
        value: '',
      ));
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      userIdIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'userId',
        value: '',
      ));
    });
  }
}

extension WorkoutSessionModelQueryObject on QueryBuilder<WorkoutSessionModel,
    WorkoutSessionModel, QFilterCondition> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      angleLogElement(FilterQuery<JointAngleFrameModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'angleLog');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterFilterCondition>
      bestFormKeyframeElement(FilterQuery<PoseKeyframeModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'bestFormKeyframe');
    });
  }
}

extension WorkoutSessionModelQueryLinks on QueryBuilder<WorkoutSessionModel,
    WorkoutSessionModel, QFilterCondition> {}

extension WorkoutSessionModelQuerySortBy
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QSortBy> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByExerciseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'exerciseId', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByExerciseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'exerciseId', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByFormScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formScore', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByFormScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formScore', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByHoldDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holdDurationSeconds', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByHoldDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holdDurationSeconds', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByReps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reps', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByRepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reps', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      sortByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension WorkoutSessionModelQuerySortThenBy
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QSortThenBy> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByEndTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'endTime', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByExerciseId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'exerciseId', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByExerciseIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'exerciseId', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByFormScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formScore', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByFormScoreDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'formScore', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByHoldDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holdDurationSeconds', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByHoldDurationSecondsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'holdDurationSeconds', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenById() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'id', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByReps() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reps', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByRepsDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'reps', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByStartTimeDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'startTime', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByUid() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByUidDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'uid', Sort.desc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByUserId() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.asc);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QAfterSortBy>
      thenByUserIdDesc() {
    return QueryBuilder.apply(this, (query) {
      return query.addSortBy(r'userId', Sort.desc);
    });
  }
}

extension WorkoutSessionModelQueryWhereDistinct
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct> {
  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByEndTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'endTime');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByExerciseId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'exerciseId', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByFeedbackLog() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'feedbackLog');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByFormScore() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'formScore');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByHoldDurationSeconds() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'holdDurationSeconds');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByReps() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'reps');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByStartTime() {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'startTime');
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByUid({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'uid', caseSensitive: caseSensitive);
    });
  }

  QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QDistinct>
      distinctByUserId({bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addDistinctBy(r'userId', caseSensitive: caseSensitive);
    });
  }
}

extension WorkoutSessionModelQueryProperty
    on QueryBuilder<WorkoutSessionModel, WorkoutSessionModel, QQueryProperty> {
  QueryBuilder<WorkoutSessionModel, int, QQueryOperations> idProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'id');
    });
  }

  QueryBuilder<WorkoutSessionModel, List<JointAngleFrameModel>,
      QQueryOperations> angleLogProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'angleLog');
    });
  }

  QueryBuilder<WorkoutSessionModel, List<PoseKeyframeModel>, QQueryOperations>
      bestFormKeyframeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'bestFormKeyframe');
    });
  }

  QueryBuilder<WorkoutSessionModel, DateTime?, QQueryOperations>
      endTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'endTime');
    });
  }

  QueryBuilder<WorkoutSessionModel, String, QQueryOperations>
      exerciseIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'exerciseId');
    });
  }

  QueryBuilder<WorkoutSessionModel, List<String>, QQueryOperations>
      feedbackLogProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'feedbackLog');
    });
  }

  QueryBuilder<WorkoutSessionModel, double, QQueryOperations>
      formScoreProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'formScore');
    });
  }

  QueryBuilder<WorkoutSessionModel, int, QQueryOperations>
      holdDurationSecondsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'holdDurationSeconds');
    });
  }

  QueryBuilder<WorkoutSessionModel, int, QQueryOperations> repsProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'reps');
    });
  }

  QueryBuilder<WorkoutSessionModel, DateTime, QQueryOperations>
      startTimeProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'startTime');
    });
  }

  QueryBuilder<WorkoutSessionModel, String, QQueryOperations> uidProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'uid');
    });
  }

  QueryBuilder<WorkoutSessionModel, String, QQueryOperations> userIdProperty() {
    return QueryBuilder.apply(this, (query) {
      return query.addPropertyName(r'userId');
    });
  }
}

// **************************************************************************
// IsarEmbeddedGenerator
// **************************************************************************

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const JointAngleFrameModelSchema = Schema(
  name: r'JointAngleFrameModel',
  id: -8916099066331250952,
  properties: {
    r'anglesJson': PropertySchema(
      id: 0,
      name: r'anglesJson',
      type: IsarType.string,
    ),
    r'timestamp': PropertySchema(
      id: 1,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _jointAngleFrameModelEstimateSize,
  serialize: _jointAngleFrameModelSerialize,
  deserialize: _jointAngleFrameModelDeserialize,
  deserializeProp: _jointAngleFrameModelDeserializeProp,
);

int _jointAngleFrameModelEstimateSize(
  JointAngleFrameModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.anglesJson.length * 3;
  return bytesCount;
}

void _jointAngleFrameModelSerialize(
  JointAngleFrameModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeString(offsets[0], object.anglesJson);
  writer.writeDateTime(offsets[1], object.timestamp);
}

JointAngleFrameModel _jointAngleFrameModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = JointAngleFrameModel();
  object.anglesJson = reader.readString(offsets[0]);
  object.timestamp = reader.readDateTime(offsets[1]);
  return object;
}

P _jointAngleFrameModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readString(offset)) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension JointAngleFrameModelQueryFilter on QueryBuilder<JointAngleFrameModel,
    JointAngleFrameModel, QFilterCondition> {
  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonEqualTo(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonGreaterThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonLessThan(
    String value, {
    bool include = false,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonBetween(
    String lower,
    String upper, {
    bool includeLower = true,
    bool includeUpper = true,
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'anglesJson',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonStartsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.startsWith(
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonEndsWith(
    String value, {
    bool caseSensitive = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.endsWith(
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
          QAfterFilterCondition>
      anglesJsonContains(String value, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.contains(
        property: r'anglesJson',
        value: value,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
          QAfterFilterCondition>
      anglesJsonMatches(String pattern, {bool caseSensitive = true}) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.matches(
        property: r'anglesJson',
        wildcard: pattern,
        caseSensitive: caseSensitive,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'anglesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> anglesJsonIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        property: r'anglesJson',
        value: '',
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<JointAngleFrameModel, JointAngleFrameModel,
      QAfterFilterCondition> timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension JointAngleFrameModelQueryObject on QueryBuilder<JointAngleFrameModel,
    JointAngleFrameModel, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const LandmarkPointModelSchema = Schema(
  name: r'LandmarkPointModel',
  id: -774402314028708687,
  properties: {
    r'landmarkType': PropertySchema(
      id: 0,
      name: r'landmarkType',
      type: IsarType.long,
    ),
    r'x': PropertySchema(
      id: 1,
      name: r'x',
      type: IsarType.double,
    ),
    r'y': PropertySchema(
      id: 2,
      name: r'y',
      type: IsarType.double,
    ),
    r'z': PropertySchema(
      id: 3,
      name: r'z',
      type: IsarType.double,
    )
  },
  estimateSize: _landmarkPointModelEstimateSize,
  serialize: _landmarkPointModelSerialize,
  deserialize: _landmarkPointModelDeserialize,
  deserializeProp: _landmarkPointModelDeserializeProp,
);

int _landmarkPointModelEstimateSize(
  LandmarkPointModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  return bytesCount;
}

void _landmarkPointModelSerialize(
  LandmarkPointModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeLong(offsets[0], object.landmarkType);
  writer.writeDouble(offsets[1], object.x);
  writer.writeDouble(offsets[2], object.y);
  writer.writeDouble(offsets[3], object.z);
}

LandmarkPointModel _landmarkPointModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = LandmarkPointModel();
  object.landmarkType = reader.readLong(offsets[0]);
  object.x = reader.readDouble(offsets[1]);
  object.y = reader.readDouble(offsets[2]);
  object.z = reader.readDouble(offsets[3]);
  return object;
}

P _landmarkPointModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readLong(offset)) as P;
    case 1:
      return (reader.readDouble(offset)) as P;
    case 2:
      return (reader.readDouble(offset)) as P;
    case 3:
      return (reader.readDouble(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension LandmarkPointModelQueryFilter
    on QueryBuilder<LandmarkPointModel, LandmarkPointModel, QFilterCondition> {
  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      landmarkTypeEqualTo(int value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'landmarkType',
        value: value,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      landmarkTypeGreaterThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'landmarkType',
        value: value,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      landmarkTypeLessThan(
    int value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'landmarkType',
        value: value,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      landmarkTypeBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'landmarkType',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      xEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'x',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      xGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'x',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      xLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'x',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      xBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'x',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      yEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'y',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      yGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'y',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      yLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'y',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      yBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'y',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      zEqualTo(
    double value, {
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'z',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      zGreaterThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'z',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      zLessThan(
    double value, {
    bool include = false,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'z',
        value: value,
        epsilon: epsilon,
      ));
    });
  }

  QueryBuilder<LandmarkPointModel, LandmarkPointModel, QAfterFilterCondition>
      zBetween(
    double lower,
    double upper, {
    bool includeLower = true,
    bool includeUpper = true,
    double epsilon = Query.epsilon,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'z',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
        epsilon: epsilon,
      ));
    });
  }
}

extension LandmarkPointModelQueryObject
    on QueryBuilder<LandmarkPointModel, LandmarkPointModel, QFilterCondition> {}

// coverage:ignore-file
// ignore_for_file: duplicate_ignore, non_constant_identifier_names, constant_identifier_names, invalid_use_of_protected_member, unnecessary_cast, prefer_const_constructors, lines_longer_than_80_chars, require_trailing_commas, inference_failure_on_function_invocation, unnecessary_parenthesis, unnecessary_raw_strings, unnecessary_null_checks, join_return_with_assignment, prefer_final_locals, avoid_js_rounded_ints, avoid_positional_boolean_parameters, always_specify_types

const PoseKeyframeModelSchema = Schema(
  name: r'PoseKeyframeModel',
  id: 2078160361735358647,
  properties: {
    r'landmarks': PropertySchema(
      id: 0,
      name: r'landmarks',
      type: IsarType.objectList,
      target: r'LandmarkPointModel',
    ),
    r'timestamp': PropertySchema(
      id: 1,
      name: r'timestamp',
      type: IsarType.dateTime,
    )
  },
  estimateSize: _poseKeyframeModelEstimateSize,
  serialize: _poseKeyframeModelSerialize,
  deserialize: _poseKeyframeModelDeserialize,
  deserializeProp: _poseKeyframeModelDeserializeProp,
);

int _poseKeyframeModelEstimateSize(
  PoseKeyframeModel object,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  var bytesCount = offsets.last;
  bytesCount += 3 + object.landmarks.length * 3;
  {
    final offsets = allOffsets[LandmarkPointModel]!;
    for (var i = 0; i < object.landmarks.length; i++) {
      final value = object.landmarks[i];
      bytesCount +=
          LandmarkPointModelSchema.estimateSize(value, offsets, allOffsets);
    }
  }
  return bytesCount;
}

void _poseKeyframeModelSerialize(
  PoseKeyframeModel object,
  IsarWriter writer,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  writer.writeObjectList<LandmarkPointModel>(
    offsets[0],
    allOffsets,
    LandmarkPointModelSchema.serialize,
    object.landmarks,
  );
  writer.writeDateTime(offsets[1], object.timestamp);
}

PoseKeyframeModel _poseKeyframeModelDeserialize(
  Id id,
  IsarReader reader,
  List<int> offsets,
  Map<Type, List<int>> allOffsets,
) {
  final object = PoseKeyframeModel();
  object.landmarks = reader.readObjectList<LandmarkPointModel>(
        offsets[0],
        LandmarkPointModelSchema.deserialize,
        allOffsets,
        LandmarkPointModel(),
      ) ??
      [];
  object.timestamp = reader.readDateTime(offsets[1]);
  return object;
}

P _poseKeyframeModelDeserializeProp<P>(
  IsarReader reader,
  int propertyId,
  int offset,
  Map<Type, List<int>> allOffsets,
) {
  switch (propertyId) {
    case 0:
      return (reader.readObjectList<LandmarkPointModel>(
            offset,
            LandmarkPointModelSchema.deserialize,
            allOffsets,
            LandmarkPointModel(),
          ) ??
          []) as P;
    case 1:
      return (reader.readDateTime(offset)) as P;
    default:
      throw IsarError('Unknown property with id $propertyId');
  }
}

extension PoseKeyframeModelQueryFilter
    on QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QFilterCondition> {
  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksLengthEqualTo(int length) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        length,
        true,
        length,
        true,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksIsEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        0,
        true,
        0,
        true,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksIsNotEmpty() {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        0,
        false,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksLengthLessThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        0,
        true,
        length,
        include,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksLengthGreaterThan(
    int length, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        length,
        include,
        999999,
        true,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksLengthBetween(
    int lower,
    int upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.listLength(
        r'landmarks',
        lower,
        includeLower,
        upper,
        includeUpper,
      );
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      timestampEqualTo(DateTime value) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.equalTo(
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      timestampGreaterThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.greaterThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      timestampLessThan(
    DateTime value, {
    bool include = false,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.lessThan(
        include: include,
        property: r'timestamp',
        value: value,
      ));
    });
  }

  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      timestampBetween(
    DateTime lower,
    DateTime upper, {
    bool includeLower = true,
    bool includeUpper = true,
  }) {
    return QueryBuilder.apply(this, (query) {
      return query.addFilterCondition(FilterCondition.between(
        property: r'timestamp',
        lower: lower,
        includeLower: includeLower,
        upper: upper,
        includeUpper: includeUpper,
      ));
    });
  }
}

extension PoseKeyframeModelQueryObject
    on QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QFilterCondition> {
  QueryBuilder<PoseKeyframeModel, PoseKeyframeModel, QAfterFilterCondition>
      landmarksElement(FilterQuery<LandmarkPointModel> q) {
    return QueryBuilder.apply(this, (query) {
      return query.object(q, r'landmarks');
    });
  }
}
