import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:iconsax/iconsax.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../core/constants/app_constants.dart';
import '../../viewmodels/profile_viewmodel.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileViewModel>().loadProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProfileViewModel>(
      builder: (context, vm, _) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: AppColors.background,
              body: vm.isLoading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary))
                  : _buildContent(context, vm),
            ),
            if (vm.showLogoutDialog) _buildLogoutOverlay(context, vm),
          ],
        );
      },
    );
  }

  Widget _buildContent(BuildContext context, ProfileViewModel vm) {
    final user = vm.user;
    final textTheme = Theme.of(context).textTheme;

    return CustomScrollView(
      slivers: [
        // Header
        SliverToBoxAdapter(
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + AppSizes.spacingM,
              bottom: AppSizes.spacingXL,
              left: AppSizes.spacingM,
              right: AppSizes.spacingM,
            ),
            child: Column(
              children: [
                // Three dots menu
                Align(
                  alignment: Alignment.centerRight,
                  child: IconButton(
                    onPressed: () {},
                    icon: const Icon(Iconsax.more_circle,
                        color: AppColors.white),
                  ),
                ),
                // Avatar
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.white, width: 3),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ClipOval(
                    child: CachedNetworkImage(
                      imageUrl: user?.imageUrl ?? '',
                      width: 90,
                      height: 90,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Container(
                        width: 90,
                        height: 90,
                        color: AppColors.primaryLight,
                        child: const Icon(
                          Iconsax.user,
                          color: AppColors.primary,
                          size: 40,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppSizes.spacingM),
                Text(
                  user?.name ?? '',
                  style: textTheme.headlineMedium?.copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: AppSizes.spacingL),

                // Stats row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _StatItem(
                      value: '${user?.heartRate ?? 0}bpm',
                      label: AppStrings.heartRate,
                      icon: Iconsax.heart,
                    ),
                    Container(
                        width: 1, height: 40, color: Colors.white30),
                    _StatItem(
                      value: '${user?.calories ?? 0}cal',
                      label: AppStrings.calories,
                      icon: Iconsax.flash_1,
                    ),
                    Container(
                        width: 1, height: 40, color: Colors.white30),
                    _StatItem(
                      value: '${user?.weightLbs.toInt() ?? 0}lbs',
                      label: AppStrings.weight,
                      icon: Iconsax.weight,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppSizes.spacingL)),

        // Menu items
        SliverToBoxAdapter(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: AppSizes.spacingM),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Column(
              children: [
                _ProfileMenuItem(
                  icon: Iconsax.bookmark,
                  label: AppStrings.profileMySaved,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.calendar,
                  label: AppStrings.profileAppointment,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.card,
                  label: AppStrings.profilePayment,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.message_question,
                  label: AppStrings.profileFaqs,
                  iconColor: AppColors.primary,
                  onTap: () {},
                ),
                _divider(),
                _ProfileMenuItem(
                  icon: Iconsax.logout,
                  label: AppStrings.profileLogout,
                  iconColor: AppColors.error,
                  textColor: AppColors.error,
                  onTap: () =>
                      context.read<ProfileViewModel>().showLogoutConfirmation(),
                  showArrow: true,
                ),
              ],
            ),
          ),
        ),

        const SliverToBoxAdapter(child: SizedBox(height: AppSizes.spacingXL)),
      ],
    );
  }

  Widget _divider() => const Divider(
        height: 1,
        indent: AppSizes.spacingM,
        endIndent: AppSizes.spacingM,
        color: AppColors.divider,
      );

  Widget _buildLogoutOverlay(BuildContext context, ProfileViewModel vm) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: vm.dismissLogoutDialog,
      child: Container(
        color: Colors.black.withOpacity(0.5),
        child: Center(
          child: GestureDetector(
            onTap: () {}, // prevent dismiss on dialog tap
            child: Container(
              margin: const EdgeInsets.all(AppSizes.spacingL),
              padding: const EdgeInsets.all(AppSizes.spacingL),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(AppSizes.radiusXL),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primaryLight,
                      borderRadius:
                          BorderRadius.circular(AppSizes.radiusL),
                    ),
                    child: const Icon(
                      Iconsax.logout,
                      color: AppColors.primary,
                      size: 32,
                    ),
                  ),
                  const SizedBox(height: AppSizes.spacingM),
                  Text(
                    AppStrings.logoutTitle,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSizes.spacingL),
                  ElevatedButton(
                    onPressed: vm.isLoggingOut
                        ? null
                        : () async {
                            final success = await vm.confirmLogout();
                            if (success && context.mounted) {
                              // Navigate to login or show success
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                    content: Text('Logged out successfully')),
                              );
                            }
                          },
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    child: vm.isLoggingOut
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : Text(AppStrings.logoutConfirm),
                  ),
                  const SizedBox(height: AppSizes.spacingS),
                  TextButton(
                    onPressed: vm.dismissLogoutDialog,
                    child: Text(
                      AppStrings.logoutCancel,
                      style: textTheme.bodyLarge?.copyWith(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String value;
  final String label;
  final IconData icon;

  const _StatItem({
    required this.value,
    required this.label,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Icon(icon, color: AppColors.white, size: 20),
        const SizedBox(height: 4),
        Text(
          value,
          style: textTheme.titleMedium?.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: Colors.white70),
        ),
      ],
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;
  final Color? textColor;
  final VoidCallback? onTap;
  final bool showArrow;

  const _ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.iconColor,
    this.textColor,
    this.onTap,
    this.showArrow = true,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppSizes.spacingM,
        vertical: AppSizes.spacingXS,
      ),
      leading: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          borderRadius: BorderRadius.circular(AppSizes.radiusS),
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        label,
        style: textTheme.bodyLarge?.copyWith(
          fontWeight: FontWeight.w500,
          color: textColor ?? AppColors.textPrimary,
        ),
      ),
      trailing: showArrow
          ? Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: textColor ?? AppColors.textLight,
            )
          : null,
    );
  }
}
