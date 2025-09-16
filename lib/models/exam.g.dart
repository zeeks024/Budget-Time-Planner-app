// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exam.dart';

// **************************************************************************
// TypeAdapterGenerator
// **************************************************************************

class ExamAdapter extends TypeAdapter<Exam> {
  @override
  final int typeId = 31;

  @override
  Exam read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Exam(
      id: fields[0] as String?,
      title: fields[1] as String,
      subject: fields[2] as String,
      type: fields[3] as ExamType,
      examDate: fields[4] as DateTime,
      location: fields[5] as String,
      duration: fields[6] as int,
      grade: fields[7] as double?,
      notes: fields[8] as String?,
      status: fields[9] as ExamStatus,
      studyHoursPlanned: fields[10] as int,
      studyHoursCompleted: fields[11] as int,
      createdAt: fields[12] as DateTime?,
      updatedAt: fields[13] as DateTime?,
    );
  }

  @override
  void write(BinaryWriter writer, Exam obj) {
    writer
      ..writeByte(14)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.subject)
      ..writeByte(3)
      ..write(obj.type)
      ..writeByte(4)
      ..write(obj.examDate)
      ..writeByte(5)
      ..write(obj.location)
      ..writeByte(6)
      ..write(obj.duration)
      ..writeByte(7)
      ..write(obj.grade)
      ..writeByte(8)
      ..write(obj.notes)
      ..writeByte(9)
      ..write(obj.status)
      ..writeByte(10)
      ..write(obj.studyHoursPlanned)
      ..writeByte(11)
      ..write(obj.studyHoursCompleted)
      ..writeByte(12)
      ..write(obj.createdAt)
      ..writeByte(13)
      ..write(obj.updatedAt);
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExamAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ExamTypeAdapter extends TypeAdapter<ExamType> {
  @override
  final int typeId = 32;

  @override
  ExamType read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ExamType.quiz;
      case 1:
        return ExamType.midterm;
      case 2:
        return ExamType.finalExam;
      case 3:
        return ExamType.practical;
      case 4:
        return ExamType.oral;
      case 5:
        return ExamType.project;
      default:
        return ExamType.quiz;
    }
  }

  @override
  void write(BinaryWriter writer, ExamType obj) {
    switch (obj) {
      case ExamType.quiz:
        writer.writeByte(0);
        break;
      case ExamType.midterm:
        writer.writeByte(1);
        break;
      case ExamType.finalExam:
        writer.writeByte(2);
        break;
      case ExamType.practical:
        writer.writeByte(3);
        break;
      case ExamType.oral:
        writer.writeByte(4);
        break;
      case ExamType.project:
        writer.writeByte(5);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExamTypeAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}

class ExamStatusAdapter extends TypeAdapter<ExamStatus> {
  @override
  final int typeId = 33;

  @override
  ExamStatus read(BinaryReader reader) {
    switch (reader.readByte()) {
      case 0:
        return ExamStatus.scheduled;
      case 1:
        return ExamStatus.completed;
      case 2:
        return ExamStatus.missed;
      case 3:
        return ExamStatus.cancelled;
      default:
        return ExamStatus.scheduled;
    }
  }

  @override
  void write(BinaryWriter writer, ExamStatus obj) {
    switch (obj) {
      case ExamStatus.scheduled:
        writer.writeByte(0);
        break;
      case ExamStatus.completed:
        writer.writeByte(1);
        break;
      case ExamStatus.missed:
        writer.writeByte(2);
        break;
      case ExamStatus.cancelled:
        writer.writeByte(3);
        break;
    }
  }

  @override
  int get hashCode => typeId.hashCode;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ExamStatusAdapter &&
          runtimeType == other.runtimeType &&
          typeId == other.typeId;
}
