import 'package:flutter/material.dart';

// 確認用
import '../screens/debug_post_create.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      elevation: 1,
      tooltip: '投稿する',
      backgroundColor: Theme.of(context).colorScheme.primary,
      shape: const CircleBorder(),
      child: Icon(Icons.add, color: Theme.of(context).colorScheme.onPrimary),
      // 確認用。確認後は () {} に戻し、debug_post_create.dart を削除する。
      onPressed: () => DebugPostCreatePage.open(context),
    );
  }
}
