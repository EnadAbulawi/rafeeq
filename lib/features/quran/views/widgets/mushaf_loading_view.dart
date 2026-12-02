import 'package:flutter/material.dart';

/// A quiet cover only for uncached page turns; opening routes pre-load first.
class MushafLoadingView extends StatelessWidget {
  const MushafLoadingView({super.key});
  @override
  Widget build(BuildContext context) => ColoredBox(
    color: Theme.of(context).scaffoldBackgroundColor,
    child: Center(
      child: SizedBox.square(
        dimension: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          semanticsLabel: 'تحميل صفحة المصحف',
        ),
      ),
    ),
  );
}
