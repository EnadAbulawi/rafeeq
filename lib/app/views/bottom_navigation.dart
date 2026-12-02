import 'package:flutter/material.dart';

class RafeeqBottomNavigation extends StatelessWidget {
  const RafeeqBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) => BottomAppBar(
    height: 72,
    padding: EdgeInsets.zero,
    elevation: 0,
    color: Theme.of(context).colorScheme.surface,
    surfaceTintColor: Colors.transparent,
    shape: const CircularNotchedRectangle(),
    notchMargin: 8,
    child: MediaQuery.withClampedTextScaling(
      maxScaleFactor: 1.3,
      child: Row(
        children: [
          _item(context, 0, 'الرئيسية', Icons.home_outlined, Icons.home),
          _item(context, 1, 'الأذكار', Icons.wb_sunny_outlined, Icons.wb_sunny),
          Expanded(
            child: InkResponse(
              onTap: () => onSelected(2),
              excludeFromSemantics: true,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Align(
                  alignment: Alignment.bottomCenter,
                  child: _label(context, 'المصحف', 2),
                ),
              ),
            ),
          ),
          _item(
            context,
            3,
            'المسبحة',
            Icons.radio_button_unchecked,
            Icons.radio_button_checked,
          ),
          _item(
            context,
            4,
            'الإعدادات',
            Icons.settings_outlined,
            Icons.settings,
          ),
        ],
      ),
    ),
  );

  Widget _label(BuildContext context, String label, int index) => Text(
    label,
    textAlign: TextAlign.center,
    style: TextStyle(
      fontSize: 10,
      height: 1.2,
      fontWeight: FontWeight.w600,
      color: selectedIndex == index
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  );

  Widget _item(
    BuildContext context,
    int index,
    String label,
    IconData icon,
    IconData selectedIcon,
  ) => Expanded(
    child: Semantics(
      button: true,
      onTap: () => onSelected(index),
      selected: selectedIndex == index,
      label: label,
      excludeSemantics: true,
      child: Tooltip(
        message: label,
        child: InkResponse(
          key: ValueKey('nav-$index'),
          onTap: () => onSelected(index),
          containedInkWell: true,
          highlightShape: BoxShape.rectangle,
          child: SizedBox(
            height: 72,
            width: double.infinity,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  selectedIndex == index ? selectedIcon : icon,
                  size: 22,
                  color: selectedIndex == index
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurfaceVariant,
                ),
                const SizedBox(height: 6),
                _label(context, label, index),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
