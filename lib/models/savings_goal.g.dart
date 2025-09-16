// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'savings_goal.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class SavingsGoalAdapter extends TypeAdapter<SavingsGoal> {
  @override
  final int typeId = 22;

  @override
  SavingsGoal read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return SavingsGoal(
      id: fields[0] as String?,
      title: fields[1] as String,
      description: fields[2] as String,
      targetAmount: fields[3] as double,
      currentAmount: fields[4] as double,
      targetDate: fields[5] as DateTime,
      priority: fields[6] as SavingsGoalPriority,
      iconName: fields[7] as String?,
      colorValue: fields[8] as int?,
      isCompleted: fields[9] as bool,
      createdAt: fields[10] as DateTime?,
      updatedAt: fields[11] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, SavingsGoal obj) {
    writer
      ..writeByte(12)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.targetAmount)
      ..writeByte(4)
      ..write(obj.currentAmount)
      ..writeByte(5)
      ..write(obj.targetDate)
      ..writeByte(6)
      ..write(obj.priority)
      ..writeByte(7)
      ..write(obj.iconName)
      ..writeByte(8)
      ..write(obj.colorValue)
      ..writeByte(9)
      ..write(obj.isCompleted)
      ..writeByte(10)
      ..write(obj.createdAt)
      ..writeByte(11)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavingsGoalAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class SavingsGoalPriorityAdapter extends TypeAdapter<SavingsGoalPriority> {
  @override
  final int typeId = 23;

  @override
  SavingsGoalPriority read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return SavingsGoalPriority.low;
      case 1:
        return SavingsGoalPriority.medium;
      case 2:
        return SavingsGoalPriority.high;
      default:
        return SavingsGoalPriority.low;
    }
  }

  @override
  void write(BinaryWriter writer, SavingsGoalPriority obj) {
    switch (obj) {
      case SavingsGoalPriority.low:
        writer.writeByte(0);
        break;
      case SavingsGoalPriority.medium:
        writer.writeByte(1);
        break;
      case SavingsGoalPriority.high:
        writer.writeByte(2);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is SavingsGoalPriorityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
