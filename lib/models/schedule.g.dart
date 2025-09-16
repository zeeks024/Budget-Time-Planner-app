// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'schedule.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ScheduleAdapter extends TypeAdapter<Schedule> {
  @override
  final int typeId = 0;

  @override
  Schedule read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Schedule(
      id: fields[0] as String?,
      title: fields[1] as String,
      description: fields[2] as String,
      startTime: fields[3] as DateTime,
      endTime: fields[4] as DateTime,
      priority: fields[5] as SchedulePriority,
      isCompleted: fields[6] as bool,
      category: fields[7] as String?,
      createdAt: fields[8] as DateTime?,
      updatedAt: fields[9] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Schedule obj) {
    writer
      ..writeByte(10)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.startTime)
      ..writeByte(4)
      ..write(obj.endTime)
      ..writeByte(5)
      ..write(obj.priority)
      ..writeByte(6)
      ..write(obj.isCompleted)
      ..writeByte(7)
      ..write(obj.category)
      ..writeByte(8)
      ..write(obj.createdAt)
      ..writeByte(9)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ScheduleAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SchedulePriorityAdapter extends TypeAdapter<SchedulePriority> {
  @override
  final int typeId = 1;

  @override
  SchedulePriority read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SchedulePriority.low;
      case 1:
        return SchedulePriority.medium;
      case 2:
        return SchedulePriority.high;
      default:
        return SchedulePriority.low;
    }
  }

  @override
  void write(BinaryWriter writer, SchedulePriority obj) {
    switch (obj) {
      case SchedulePriority.low:
        writer.writeByte(0);
        break;
      case SchedulePriority.medium:
        writer.writeByte(1);
        break;
      case SchedulePriority.high:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SchedulePriorityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
