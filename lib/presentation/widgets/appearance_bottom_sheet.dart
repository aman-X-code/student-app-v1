// lib/presentation/widgets/appearance_bottom_sheet.dart

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:student_app/core/providers/theme_provider.dart';

class AppearanceBottomSheet extends ConsumerStatefulWidget {
  const AppearanceBottomSheet({super.key});

  @override
  ConsumerState<AppearanceBottomSheet> createState() =>
      _AppearanceBottomSheetState();
}

class _AppearanceBottomSheetState extends ConsumerState<AppearanceBottomSheet> {
  late ThemeMode _selectedThemeMode;

  @override
  void initState() {
    super.initState();
    _selectedThemeMode = ref.read(themeModeProvider);
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'Light theme';
      case ThemeMode.dark:
        return 'Dark theme';
      case ThemeMode.system:
        return 'Use device theme';
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // --- FIX: Create a list with the desired display order ---
    const themeOptions = [ThemeMode.light, ThemeMode.dark, ThemeMode.system];
    // --- END OF FIX ---

    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Appearance',
                    style: theme.textTheme.headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              // --- FIX: Custom radio button implementation without deprecated APIs ---
              ...themeOptions.map((mode) {
                final isSelected = _selectedThemeMode == mode;
                return ListTile(
                  title: Text(_themeModeToString(mode)),
                  leading: GestureDetector(
                    onTap: () {
                      setState(() {
                        _selectedThemeMode = mode;
                      });
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? theme.colorScheme.primary
                              : theme.colorScheme.outline,
                          width: 2,
                        ),
                        color: isSelected
                            ? theme.colorScheme.primary
                            : Colors.transparent,
                      ),
                      child: isSelected
                          ? Icon(
                              Icons.circle,
                              size: 12,
                              color: theme.colorScheme.onPrimary,
                            )
                          : null,
                    ),
                  ),
                  onTap: () {
                    setState(() {
                      _selectedThemeMode = mode;
                    });
                  },
                  contentPadding: EdgeInsets.zero,
                );
              }),
              // --- END OF FIX ---
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    ref
                        .read(themeModeProvider.notifier)
                        .setThemeMode(_selectedThemeMode);
                    Navigator.of(context).pop();
                  },
                  child: const Text('Save Preference'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
