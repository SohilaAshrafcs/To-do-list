import 'package:hive/hive.dart';

// 1. Model class
class Task {
  final String title;
  final String content;

  Task({required this.title, required this.content});
}

// 2. Manual TypeAdapter
class TaskAdapter extends TypeAdapter<Task> {
  @override
  final int typeId = 0; // Type ID فريد لـ Hive

  @override
  Task read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (int i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return Task(
      title: fields[0] as String,
      content: fields[1] as String,
    );
  }

  @override
  void write(BinaryWriter writer, Task obj) {
    writer.writeByte(2); // عدد الحقول
    writer.writeByte(0); // Index الحقل الأول
    writer.write(obj.title);
    writer.writeByte(1); // Index الحقل الثاني
    writer.write(obj.content);
  }
}