import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/services/theme_service.dart';
import '../../../routes/app_routes.dart';
import '../controllers/home_controller.dart';

const _brandOrange = Color(0xFFF28C28);
const _darkBrandOrange = Color(0xFFB85A0A);
const _selectedOrange = Color(0xFFFFE6CC);
const _homeBackground = Color(0xFFFFFBF6);
const _darkHomeBackground = Color(0xFF1C1713);
const _darkSurface = Color(0xFF29231E);
const _primaryText = Color(0xFF3B3028);
const _darkPrimaryText = Color(0xFFFFF4E8);
const _mutedText = Color(0xFF76685D);
const _darkMutedText = Color(0xFFCCBEB0);
const _controlBorder = Color(0xFFE9D9C9);
const _darkControlBorder = Color(0xFF5C4635);
const _skeletonBase = Color(0xFFF1E8DE);
const _darkSkeletonBase = Color(0xFF41352A);

// APA: wajah Home dengan 4 state nyata: loading (shimmer), error + Coba Lagi,
//      empty (kontekstual), success (grid).
// KENAPA: rubrik 20 poin minta ketiga state terlihat, bukan cuma snackbar.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final brandOrange = isDark ? _darkBrandOrange : _brandOrange;
    final homeBackground = isDark ? _darkHomeBackground : _homeBackground;
    final surfaceColor = isDark ? _darkSurface : Colors.white;
    final primaryText = isDark ? _darkPrimaryText : _primaryText;
    final mutedText = isDark ? _darkMutedText : _mutedText;
    final controlBorder = isDark ? _darkControlBorder : _controlBorder;
    final skeletonBase = isDark ? _darkSkeletonBase : _skeletonBase;
    final scheme = Theme.of(context).colorScheme.copyWith(
      primary: brandOrange,
      onPrimary: Colors.white,
      primaryContainer: isDark ? const Color(0xFF663308) : _selectedOrange,
      onPrimaryContainer: primaryText,
      surface: surfaceColor,
      onSurface: primaryText,
      surfaceContainerHighest: skeletonBase,
      onSurfaceVariant: mutedText,
      outline: controlBorder,
    );
    return Scaffold(
      backgroundColor: homeBackground,
      appBar: AppBar(
        title: const Text('ResepKita'),
        backgroundColor: surfaceColor,
        foregroundColor: primaryText,
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        actions: [
          Obx(
            () => IconButton(
              tooltip: 'Ganti tema',
              icon: Icon(
                ThemeService.to.isDark.value
                    ? Icons.light_mode
                    : Icons.dark_mode,
              ),
              onPressed: ThemeService.to.toggle,
            ),
          ),
          IconButton(
            icon: Icon(Icons.bookmark_outline, color: brandOrange),
            onPressed: () => Get.toNamed(Routes.SAVED),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.search,
              textInputAction: TextInputAction.search,
              style: TextStyle(color: primaryText),
              decoration: InputDecoration(
                hintText: 'Cari nama resep...',
                hintStyle: TextStyle(color: mutedText),
                prefixIcon: Icon(Icons.search, color: brandOrange),
                filled: true,
                fillColor: surfaceColor,
                contentPadding: const EdgeInsets.symmetric(vertical: 15),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: controlBorder),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: controlBorder),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: brandOrange, width: 1.5),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Kategori',
                style: TextStyle(
                  color: primaryText,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          Obx(
            () => SizedBox(
              height: 42,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: ['', ...controller.categoryValues].map((value) {
                  final selected = controller.selectedCategory.value == value;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(controller.labelFor(value)),
                      selected: selected,
                      onSelected: (_) => controller.selectCategory(value),
                      showCheckmark: true,
                      selectedColor: brandOrange,
                      backgroundColor: surfaceColor,
                      checkmarkColor: Colors.white,
                      side: BorderSide(
                        color: selected ? brandOrange : controlBorder,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : primaryText,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) return _loadingGrid(scheme);
              if (controller.isError.value) {
                return _centerPanel(
                  icon: Icons.cloud_off,
                  message: controller.errorMessage.value,
                  actionLabel: 'Coba Lagi',
                  onAction: controller.loadAll,
                  scheme: scheme,
                );
              }
              if (controller.meals.isEmpty) {
                final filtered = controller.hasActiveFilter;
                return _centerPanel(
                  icon: filtered ? Icons.search_off : Icons.no_food,
                  message: filtered
                      ? 'Tidak ada resep untuk filter ini.'
                      : 'Belum ada resep yang bisa ditampilkan.',
                  actionLabel: filtered ? 'Reset Filter' : 'Coba Lagi',
                  onAction: filtered
                      ? controller.resetFilters
                      : controller.loadAll,
                  scheme: scheme,
                );
              }
              return GridView.builder(
                padding: const EdgeInsets.all(16),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.72,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: controller.meals.length,
                itemBuilder: (context, index) {
                  final meal = controller.meals[index];
                  return GestureDetector(
                    onTap: () => Get.toNamed(Routes.DETAIL, arguments: meal),
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      elevation: 2,
                      color: surfaceColor,
                      shadowColor: const Color(0x1A5B341D),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.network(
                            meal.imageUrl,
                            height: 120,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              height: 120,
                              color: skeletonBase,
                              child: Icon(Icons.broken_image, color: mutedText),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  meal.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  controller.labelFor(meal.category),
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _loadingGrid(ColorScheme scheme) {
    return Shimmer.fromColors(
      baseColor: scheme.surfaceContainerHighest,
      highlightColor: scheme.surface,
      child: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.72,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: 6,
        itemBuilder: (_, _) => Container(
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  Widget _centerPanel({
    required IconData icon,
    required String message,
    required String actionLabel,
    required VoidCallback onAction,
    required ColorScheme scheme,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: scheme.outline),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: scheme.onSurfaceVariant),
            ),
            const SizedBox(height: 16),
            FilledButton.tonal(onPressed: onAction, child: Text(actionLabel)),
          ],
        ),
      ),
    );
  }
}
