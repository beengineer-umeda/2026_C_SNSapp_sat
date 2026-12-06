import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../models/post_form.dart';
import '../providers/post_list.dart';
import '../routes.dart';
import '../services/posts.dart';

/// 投稿作成の動作確認用です。確認後に削除してください。
///
/// ホームの＋ボタンから [open] で開きます。写真は送りません。
class DebugPostCreatePage extends ConsumerStatefulWidget {
  const DebugPostCreatePage({super.key});

  static void open(BuildContext context) {
    unawaited(context.push(Routes.debugPostCreate));
  }

  @override
  ConsumerState<DebugPostCreatePage> createState() =>
      _DebugPostCreatePageState();
}

class _DebugPostCreatePageState extends ConsumerState<DebugPostCreatePage> {
  final _controller = TextEditingController();
  var _isLoading = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final content = _controller.text.trim();
    if (content.isEmpty) {
      _showMessage('本文を入力してください');
      return;
    }

    setState(() => _isLoading = true);
    try {
      await PostsService().createPost(PostForm(content: content));
      ref.invalidate(postListProvider);
      if (!mounted) return;
      _showMessage('投稿しました');
      context.pop();
    } on DioException catch (e) {
      if (!mounted) return;
      final statusCode = e.response?.statusCode;
      _showMessage('投稿に失敗しました：${statusCode ?? e.message}');
    } catch (e) {
      if (!mounted) return;
      _showMessage('投稿に失敗しました：$e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('投稿（確認用）')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _controller,
              maxLength: 500,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: '本文',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isLoading ? null : _submit,
              child: _isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('投稿する'),
            ),
          ],
        ),
      ),
    );
  }
}
