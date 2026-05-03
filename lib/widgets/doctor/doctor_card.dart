import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:iconsax/iconsax.dart';
import '../../core/constants/app_constants.dart';
import '../../data/models/doctor_model.dart';

class DoctorListCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onTap;

  const DoctorListCard({
    super.key,
    required this.doctor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSizes.spacingM),
        padding: const EdgeInsets.all(AppSizes.spacingM),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Row(
          children: [
            // Doctor Image
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
              child: CachedNetworkImage(
                imageUrl: doctor.imageUrl,
                width: AppSizes.avatarL,
                height: AppSizes.avatarL,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  width: AppSizes.avatarL,
                  height: AppSizes.avatarL,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
                errorWidget: (_, __, ___) => Container(
                  width: AppSizes.avatarL,
                  height: AppSizes.avatarL,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(width: AppSizes.spacingM),

            // Doctor Info
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    doctor.name,
                    style: textTheme.titleMedium,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    doctor.specialty,
                    style: textTheme.bodyMedium,
                  ),
                  const SizedBox(height: AppSizes.spacingXS),
                  Row(
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        size: 16,
                        color: AppColors.star,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        doctor.rating.toString(),
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.textPrimary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(width: AppSizes.spacingS),
                      const Icon(
                        Iconsax.location,
                        size: 13,
                        color: AppColors.textLight,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        doctor.distanceLabel,
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Arrow
            const Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: AppColors.textLight,
            ),
          ],
        ),
      ),
    );
  }
}

class DoctorSmallCard extends StatelessWidget {
  final DoctorModel doctor;
  final VoidCallback? onTap;

  const DoctorSmallCard({
    super.key,
    required this.doctor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 110,
        padding: const EdgeInsets.all(AppSizes.spacingS),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSizes.radiusM),
              child: CachedNetworkImage(
                imageUrl: doctor.imageUrl,
                width: double.infinity,
                height: 80,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  height: 80,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
                errorWidget: (_, __, ___) => Container(
                  height: 80,
                  color: AppColors.primaryLight,
                  child: const Icon(Iconsax.user, color: AppColors.primary),
                ),
              ),
            ),
            const SizedBox(height: AppSizes.spacingXS),
            Text(
              doctor.name,
              style: textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              doctor.specialty,
              style: textTheme.labelMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.star_rounded, size: 11, color: AppColors.star),
                const SizedBox(width: 2),
                Text(
                  doctor.rating.toString(),
                  style: textTheme.labelMedium?.copyWith(
                    color: AppColors.textPrimary,
                  ),
                ),
              ],
            ),
            Text(
              doctor.distanceLabel,
              style: textTheme.labelMedium,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
