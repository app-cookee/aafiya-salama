import 'package:aafiya_salama/app/constants/app_sizes.dart';
import 'package:aafiya_salama/app/flavors/brand_theme.dart';
import 'package:aafiya_salama/app/theme/app_typography.dart';
import 'package:aafiya_salama/src/presentation/core/constants/app_images.dart';
import 'package:aafiya_salama/src/presentation/core/extensions/l10n_ext.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/custom_page_header.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/filter_pill_button.dart';
import 'package:aafiya_salama/src/presentation/core/widgets/tap_scale.dart';
import 'package:aafiya_salama/src/presentation/views/notifications/models/notification_item.dart';
import 'package:aafiya_salama/src/presentation/views/notifications/widgets/notification_card.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:the_responsive_builder/the_responsive_builder.dart';

enum _NotificationFilter { all, unread }

/// Notifications center displaying unread and previous notifications.
@RoutePage()
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final ValueNotifier<_NotificationFilter> _filter =
      ValueNotifier<_NotificationFilter>(_NotificationFilter.all);
  final ValueNotifier<List<NotificationItem>> _items =
      ValueNotifier<List<NotificationItem>>([]);
  bool _seeded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_seeded) return;
    _seeded = true;
    final l10n = context.l10n;
    _items.value = [
      NotificationItem(
        id: 'notif-1',
        title: l10n.sampleNotificationTitle,
        body: l10n.sampleNotificationBody,
        statusLabel: l10n.sampleNotificationStatus,
        typeLabel: l10n.sampleNotificationType,
        dateLabel: '02 Nov 2026',
        timeLabel: '09:04AM',
        isUnread: true,
        group: NotificationGroup.today,
      ),
      NotificationItem(
        id: 'notif-2',
        title: l10n.sampleNotificationTitle,
        body: l10n.sampleNotificationBody,
        statusLabel: l10n.sampleNotificationStatus,
        typeLabel: l10n.sampleNotificationType,
        dateLabel: '02 Nov 2026',
        timeLabel: '09:04AM',
        isUnread: true,
        group: NotificationGroup.today,
      ),
      NotificationItem(
        id: 'notif-3',
        title: l10n.sampleNotificationTitle,
        body: l10n.sampleNotificationBody,
        statusLabel: l10n.sampleNotificationStatus,
        typeLabel: l10n.sampleNotificationType,
        dateLabel: '02 Nov 2026',
        timeLabel: '09:04AM',
        isUnread: false,
        group: NotificationGroup.previous,
      ),
      NotificationItem(
        id: 'notif-4',
        title: l10n.sampleNotificationTitle,
        body: l10n.sampleNotificationBody,
        statusLabel: l10n.sampleNotificationStatus,
        typeLabel: l10n.sampleNotificationType,
        dateLabel: '02 Nov 2026',
        timeLabel: '09:04AM',
        isUnread: false,
        group: NotificationGroup.previous,
      ),
    ];
  }

  @override
  void dispose() {
    _filter.dispose();
    _items.dispose();
    super.dispose();
  }

  void _markAllAsRead() {
    _items.value = _items.value
        .map((item) => item.isUnread ? item.copyWith(isUnread: false) : item)
        .toList(growable: false);
  }

  void _markAsRead(String id) {
    _items.value = _items.value
        .map(
          (item) => item.id == id && item.isUnread
              ? item.copyWith(isUnread: false)
              : item,
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.brandColors;
    final l10n = context.l10n;

    return Scaffold(
      backgroundColor: colors.scaffoldBg,
      body: ValueListenableBuilder<List<NotificationItem>>(
        valueListenable: _items,
        builder: (context, items, _) {
          final unreadCount = items.where((item) => item.isUnread).length;

          return Column(
            children: [
              Gap(6.h),
              CustomPageHeader(
                titlePrefix: '',
                titleEmphasis: l10n.notificationsTitle,
                padding: EdgeInsetsDirectional.fromSTEB(24.dp, 0, 24.dp, 16.dp),
                trailing: unreadCount > 0
                    ? Container(
                        width: 22.dp,
                        height: 22.dp,
                        decoration: BoxDecoration(
                          color: colors.error,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: colors.onPrimary,
                            width: 2.dp,
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '$unreadCount',
                          style: AppTypography.semiBold(context).copyWith(
                            fontSize: unreadCount > 9 ? 10.sp : 12.sp,
                            height: 1.0,
                            color: colors.onPrimary,
                          ),
                        ),
                      )
                    : null,
              ),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(horizontal: 24.dp),
                child: ValueListenableBuilder<_NotificationFilter>(
                  valueListenable: _filter,
                  builder: (context, activeFilter, _) => Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          FilterPillButton(
                            label: l10n.notificationsFilterAll,
                            isSelected: activeFilter == _NotificationFilter.all,
                            onTap: () =>
                                _filter.value = _NotificationFilter.all,
                          ),
                          Gap(7.dp),
                          FilterPillButton(
                            label: l10n.notificationsFilterUnread(unreadCount),
                            isSelected:
                                activeFilter == _NotificationFilter.unread,
                            onTap: () =>
                                _filter.value = _NotificationFilter.unread,
                          ),
                        ],
                      ),
                      TapScale(
                        onTap: unreadCount > 0 ? _markAllAsRead : null,
                        child: Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            vertical: 6.dp,
                          ),
                          child: Text(
                            l10n.markAllAsRead,
                            style: AppTypography.semiBold(context).copyWith(
                              fontSize: 12.sp,
                              letterSpacing: (-0.036).sp,
                              color: unreadCount > 0
                                  ? colors.textPrimary
                                  : colors.textMuted,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(16.dp),
              Expanded(
                child: ValueListenableBuilder<_NotificationFilter>(
                  valueListenable: _filter,
                  builder: (context, activeFilter, _) {
                    final visible = activeFilter == _NotificationFilter.all
                        ? items
                        : items.where((item) => item.isUnread).toList();

                    if (visible.isEmpty) {
                      return Center(
                        child: Padding(
                          padding: EdgeInsetsDirectional.symmetric(
                            horizontal: 32.dp,
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 72.dp,
                                height: 72.dp,
                                decoration: BoxDecoration(
                                  color: colors.subtleSurface,
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: SvgPicture.asset(
                                  AppImages.icBell,
                                  width: 30.dp,
                                  height: 30.dp,
                                  colorFilter: ColorFilter.mode(
                                    colors.primary,
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                              Gap(16.dp),
                              Text.rich(
                                TextSpan(
                                  children: [
                                    TextSpan(
                                      text: l10n.notificationsEmptyTitlePrefix,
                                      style: AppTypography.light(context)
                                          .copyWith(
                                            fontSize: 18.sp,
                                            color: colors.textPrimary,
                                          ),
                                    ),
                                    TextSpan(
                                      text:
                                          l10n.notificationsEmptyTitleEmphasis,
                                      style: AppTypography.semiBold(context)
                                          .copyWith(
                                            fontSize: 18.sp,
                                            color: colors.textPrimary,
                                          ),
                                    ),
                                  ],
                                ),
                                textAlign: TextAlign.center,
                              ),
                              Gap(6.dp),
                              Text(
                                l10n.notificationsEmptySubtitle,
                                textAlign: TextAlign.center,
                                style: AppTypography.regular(context).copyWith(
                                  fontSize: 13.sp,
                                  color: colors.textSecondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    final todayItems = visible
                        .where((item) => item.group == NotificationGroup.today)
                        .toList(growable: false);
                    final previousItems = visible
                        .where(
                          (item) => item.group == NotificationGroup.previous,
                        )
                        .toList(growable: false);
                    final todayUnread = todayItems
                        .where((item) => item.isUnread)
                        .length;

                    return SingleChildScrollView(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        24.dp,
                        0,
                        24.dp,
                        24.dp + context.bottomSafeArea,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (todayItems.isNotEmpty) ...[
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  l10n.notificationsToday,
                                  style: AppTypography.semiBold(context)
                                      .copyWith(
                                        fontSize: 14.sp,
                                        height: 20 / 14,
                                        letterSpacing: (-0.042).sp,
                                        color: colors.textPrimary,
                                      ),
                                ),
                                if (todayUnread > 0)
                                  Text(
                                    l10n.notificationsNewCount(todayUnread),
                                    style: AppTypography.regular(context)
                                        .copyWith(
                                          fontSize: 12.sp,
                                          letterSpacing: (-0.036).sp,
                                          color: colors.textMuted,
                                        ),
                                  ),
                              ],
                            ),
                            Gap(6.dp),
                            for (int i = 0; i < todayItems.length; i++) ...[
                              NotificationCard(
                                item: todayItems[i],
                                onTap: () => _markAsRead(todayItems[i].id),
                              ),
                              if (i < todayItems.length - 1) Gap(14.dp),
                            ],
                          ],
                          if (todayItems.isNotEmpty && previousItems.isNotEmpty)
                            Gap(20.dp),
                          if (previousItems.isNotEmpty) ...[
                            Text(
                              l10n.notificationsPrevious,
                              style: AppTypography.semiBold(context).copyWith(
                                fontSize: 14.sp,
                                height: 20 / 14,
                                letterSpacing: (-0.042).sp,
                                color: colors.textPrimary,
                              ),
                            ),
                            Gap(6.dp),
                            for (int i = 0; i < previousItems.length; i++) ...[
                              NotificationCard(
                                item: previousItems[i],
                                onTap: () => _markAsRead(previousItems[i].id),
                              ),
                              if (i < previousItems.length - 1) Gap(14.dp),
                            ],
                          ],
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
