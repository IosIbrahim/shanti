import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/core.dart';
import '../models/home_card_item_model.dart';

class HomeCardItem extends StatelessWidget {
  final HomeCardItemModel item;
  final bool isDarkMode;
  final VoidCallback? onTap;

  const HomeCardItem({
    super.key,
    required this.item,
    this.isDarkMode = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final titleColor = colorDarkOrLightMode(
      isDarkMode,
      AppColors.white,
      AppColors.navy,
    );
    final subtitleColor = colorDarkOrLightMode(
      isDarkMode,
      AppColors.colorGray9D,
      AppColors.colorGrayA7,
    );
    final countColor = colorDarkOrLightMode(
      isDarkMode,
      AppColors.white,
      AppColors.navy,
    );

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadius.r20),
        child: Ink(
          padding: const EdgeInsets.all(AppPadding.p12),
          decoration: BoxDecoration(
            color: colorDarkOrLightMode(isDarkMode, AppColors.colorGray37, AppColors.white),
            borderRadius: BorderRadius.circular(AppRadius.r20),
            boxShadow: [
              BoxShadow(color: Colors.black.withValues(alpha: 0.06),
                blurRadius: AppRadius.r16, offset: const Offset(0, AppRadius.r4),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(child: _buildIconContainer()),
                  const SizedBox(height: AppGap.g8),
                  Text(
                    item.title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getBoldStyle(
                      color: titleColor,
                      fontSize: AppFontSize.f16,
                    ),
                  ),
                  Text(
                    item.subtitle,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: getRegularStyle(
                      color: subtitleColor,
                      fontSize: AppFontSize.f12,
                    ),
                  ),
                ],
              ),
              _buildFooter(countColor),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildIconContainer() {
    return Container(
      width: AppDimension.d48,
      height: AppDimension.d48,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.r12),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [item.iconColor, item.iconColorEnd],
        ),
      ),
      child: Center(child: _buildIcon()),
    );
  }

  Widget _buildIcon() {
    if (item.iconUrl != null && item.iconUrl!.isNotEmpty) {
      return Image.network(
        item.iconUrl!,
        width: AppIconSize.i28,
        height: AppIconSize.i28,
        color: AppColors.white,
        errorBuilder: (_, __, ___) => _buildFallbackIcon(),
      );
    }

    if (item.iconAsset != null && item.iconAsset!.isNotEmpty) {
      final asset = item.iconAsset!;
      if (asset.endsWith('.svg')) {
        return SvgPicture.asset(
          asset,
          width: AppIconSize.i28,
          height: AppIconSize.i28,
          colorFilter: ColorFilter.mode(
            AppColors.white,
            BlendMode.srcIn,
          ),
        );
      }

      return Image.asset(
        asset,
        width: AppIconSize.i28,
        height: AppIconSize.i28,
        color: AppColors.white,
      );
    }

    return _buildFallbackIcon();
  }

  Widget _buildFallbackIcon() {
    return Icon(
      Icons.medical_services_outlined,
      color: AppColors.white,
      size: AppIconSize.i28,
    );
  }

  Widget _buildFooter(Color countColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: AppPadding.p8,
        horizontal: AppPadding.p8,
      ),
      decoration: BoxDecoration(
        color: item.footerBackgroundColor,
        borderRadius: BorderRadius.circular(AppRadius.r12),
      ),
      child: Column(
        children: [
          Text(
            item.count,
            style: getBoldStyle(
              color: countColor,
              fontSize: AppFontSize.f20,
            ),
          ),
          Text(
            item.countLabel,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: getRegularStyle(
              color: countColor,
              fontSize: AppFontSize.f12,
            ),
          ),
        ],
      ),
    );
  }
}
