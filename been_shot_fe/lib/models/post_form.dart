import 'package:dio/dio.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:image_picker/image_picker.dart';

part 'post_form.freezed.dart';

@freezed
abstract class PostForm with _$PostForm {
  const factory PostForm({required String content, XFile? photo}) = _PostForm;
  const PostForm._();

  Future<FormData> toFormData() async {
    final map = <String, dynamic>{'content': content};
    if (photo != null) {
      final bytes = await photo!.readAsBytes();
      map['photo'] = MultipartFile.fromBytes(bytes, filename: photo!.name);
    }
    return FormData.fromMap(map);
  }
}

// import 'dart:io';

// import 'package:dio/dio.dart';
// import 'package:freezed_annotation/freezed_annotation.dart';

// part 'post_form.freezed.dart';

// @freezed
// abstract class PostForm with _$PostForm {
//   const factory PostForm({required String content, File? photo}) = _PostForm;

//   const PostForm._();

//   Future<FormData> toFormData() async {
//     final map = <String, dynamic>{'content': content};

//     if (photo != null) {
//       map['photo'] = await MultipartFile.fromFile(photo!.path);
//     }

//     return FormData.fromMap(map);
//   }
// }
