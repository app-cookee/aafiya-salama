import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/application/network_bloc/network_bloc.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_toast.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/primary_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

/// Full-screen offline state shown when [NetworkBloc] emits [NetworkFailure].
class NoNetworkWidget extends StatelessWidget {
  const NoNetworkWidget({super.key, this.onTryAgain});

  final VoidCallback? onTryAgain;

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Material(
      color: colors.scaffoldBg,
      child: SafeArea(
        top: false,
        child: Center(
          child: Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: EdgeInsetsDirectional.all(26.dp),
                  decoration: BoxDecoration(
                    color: colors.cardBg,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: colors.shadowColor.withValues(alpha: 0.12),
                        offset: Offset(0, 8.dp),
                        blurRadius: 24.dp,
                      ),
                    ],
                  ),
                  child: SvgPicture.asset(
                    AppImages.icWifiOff,
                    width: 34.dp,
                    height: 34.dp,
                    colorFilter: ColorFilter.mode(
                      colors.primary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
                Gap(18.dp),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: l10n.noConnectionTitlePrefix,
                        style: AppTypography.light(context).copyWith(
                          fontSize: 20.sp,
                          height: 1.31,
                          color: colors.textPrimary,
                        ),
                      ),
                      TextSpan(
                        text: l10n.noConnectionTitleEmphasis,
                        style: AppTypography.semiBold(context).copyWith(
                          fontSize: 20.sp,
                          height: 1.31,
                          color: colors.textPrimary,
                        ),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
                Gap(4.dp),
                Text(
                  l10n.noConnectionSubtitle,
                  textAlign: TextAlign.center,
                  style: AppTypography.regular(context).copyWith(
                    fontSize: 12.sp,
                    letterSpacing: (-0.036).sp,
                    color: colors.textSecondary,
                  ),
                ),
                Gap(32.dp),
                PrimaryButtonWidget(
                  label: l10n.tryAgainAction,
                  leadingIconAsset: AppImages.icRefreshCcw,
                  matchIconDirection: false,
                  onTap:
                      onTryAgain ??
                      () {
                        context.read<NetworkBloc>().add(
                          const NetworkEvent.observe(),
                        );
                        CustomToast.show(
                          context,
                          title: l10n.toastNoInternetTitle,
                          message: l10n.noConnectionSubtitle,
                          type: ToastType.error,
                        );
                      },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
