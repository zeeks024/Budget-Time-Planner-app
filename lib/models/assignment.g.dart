// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assignment.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class AssignmentAdapter extends TypeAdapter<Assignment> {
  @override
  final int typeId = 27;

  @override
  Assignment read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Assignment(
      id: fields[0] as String?,
      title: fields[1] as String,
      description: fields[2] as String,
      subject: fields[3] as String,
      type: fields[4] as AssignmentType,
      dueDate: fields[5] as DateTime,
      priority: fields[6] as AssignmentPriority,
      status: fields[7] as AssignmentStatus,
      progressPercentage: fields[8] as double,
      estimatedHours: fields[9] as int,
      spentHours: fields[10] as int,
      attachmentPath: fields[11] as String?,
      grade: fields[12] as double?,
      feedback: fields[13] as String?,
      createdAt: fields[14] as DateTime?,
      updatedAt: fields[15] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Assignment obj) {
    writer
      ..writeByte(16)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.subject)
      ..writeByte(4)
      ..write(obj.type)
      ..writeByte(5)
      ..write(obj.dueDate)
      ..writeByte(6)
      ..write(obj.priority)
      ..writeByte(7)
      ..write(obj.status)
      ..writeByte(8)
      ..write(obj.progressPercentage)
      ..writeByte(9)
      ..write(obj.estimatedHours)
      ..writeByte(10)
      ..write(obj.spentHours)
      ..writeByte(11)
      ..write(obj.attachmentPath)
      ..writeByte(12)
      ..write(obj.grade)
      ..writeByte(13)
      ..write(obj.feedback)
      ..writeByte(14)
      ..write(obj.createdAt)
      ..writeByte(15)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssignmentAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssignmentTypeAdapter extends TypeAdapter<AssignmentType> {
  @override
  final int typeId = 28;

  @override
  AssignmentType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AssignmentType.homework;
      case 1:
        return AssignmentType.project;
      case 2:
        return AssignmentType.essay;
      case 3:
        return AssignmentType.presentation;
      case 4:
        return AssignmentType.research;
      case 5:
        return AssignmentType.lab;
      case 6:
        return AssignmentType.quiz;
      case 7:
        return AssignmentType.other;
      default:
        return AssignmentType.homework;
    }
  }

  @override
  void write(BinaryWriter writer, AssignmentType obj) {
    switch (obj) {
      case AssignmentType.homework:
        writer.writeByte(0);
        break;
      case AssignmentType.project:
        writer.writeByte(1);
        break;
      case AssignmentType.essay:
        writer.writeByte(2);
        break;
      case AssignmentType.presentation:
        writer.writeByte(3);
        break;
      case AssignmentType.research:
        writer.writeByte(4);
        break;
      case AssignmentType.lab:
        writer.writeByte(5);
        break;
      case AssignmentType.quiz:
        writer.writeByte(6);
        break;
      case AssignmentType.other:
        writer.writeByte(7);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssignmentTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssignmentPriorityAdapter extends TypeAdapter<AssignmentPriority> {
  @override
  final int typeId = 29;

  @override
  AssignmentPriority read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AssignmentPriority.low;
      case 1:
        return AssignmentPriority.medium;
      case 2:
        return AssignmentPriority.high;
      case 3:
        return AssignmentPriority.urgent;
      default:
        return AssignmentPriority.low;
    }
  }

  @override
  void write(BinaryWriter writer, AssignmentPriority obj) {
    switch (obj) {
      case AssignmentPriority.low:
        writer.writeByte(0);
        break;
      case AssignmentPriority.medium:
        writer.writeByte(1);
        break;
      case AssignmentPriority.high:
        writer.writeByte(2);
        break;
      case AssignmentPriority.urgent:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssignmentPriorityAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class AssignmentStatusAdapter extends TypeAdapter<AssignmentStatus> {
  @override
  final int typeId = 30;

  @override
  AssignmentStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return AssignmentStatus.notStarted;
      case 1:
        return AssignmentStatus.inProgress;
      case 2:
        return AssignmentStatus.underReview;
      case 3:
        return AssignmentStatus.completed;
      case 4:
        return AssignmentStatus.submitted;
      default:
        return AssignmentStatus.notStarted;
    }
  }

  @override
  void write(BinaryWriter writer, AssignmentStatus obj) {
    switch (obj) {
      case AssignmentStatus.notStarted:
        writer.writeByte(0);
        break;
      case AssignmentStatus.inProgress:
        writer.writeByte(1);
        break;
      case AssignmentStatus.underReview:
        writer.writeByte(2);
        break;
      case AssignmentStatus.completed:
        writer.writeByte(3);
        break;
      case AssignmentStatus.submitted:
        writer.writeByte(4);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AssignmentStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
