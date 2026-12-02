import 'dart:async';

import 'package:flutter/material.dart';

import '../../../app/controllers/app_controller.dart';
import '../repositories/quran_repository.dart';
import '../services/qcf_mushaf_service.dart';
import 'quran_reader_view.dart';

final _opening = Expando<bool>();

/// Prepare before navigation so the first reader frame contains the actual page.
Future<void> openQuranReader(
  BuildContext context,
  AppController controller,
  ReadingPosition position,
) async {
  final navigator = Navigator.of(context);
  if (_opening[navigator] == true) return;
  _opening[navigator] = true;
  try {
    final page = QcfMushafService.pageFor(position);
    if (!controller.quranVertical && !QcfMushafService.isPagePrepared(page)) {
      await QcfMushafService.preparePage(page);
    }
    if (!context.mounted || !navigator.mounted) return;
    unawaited(
      navigator.push(
        MaterialPageRoute<void>(
          builder: (_) =>
              QuranReaderView(controller: controller, position: position),
        ),
      ),
    );
  } catch (_) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('تعذر فتح المصحف. أعد المحاولة.'),
          action: SnackBarAction(
            label: 'إعادة المحاولة',
            onPressed: () => openQuranReader(context, controller, position),
          ),
        ),
      );
    }
  } finally {
    _opening[navigator] = false;
  }
}
