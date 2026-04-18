import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'design_system/learnsphere_theme.dart';
import 'screens/login_screen.dart';
import 'screens/onboarding_screen.dart';
import 'screens/onboarding_slide2_screen.dart';
import 'screens/onboarding_slide3_screen.dart';
import 'screens/onboarding_slide4_screen.dart';
import 'screens/register_screen.dart';
import 'screens/verify_email_screen.dart';
import 'screens/register_success_screen.dart';
import 'screens/setup_profile_screen.dart';
import 'screens/choose_goal_screen.dart';
import 'screens/home_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/add_log_screen.dart';
import 'screens/challenge_detail_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/forgot_password_screen.dart';
import 'screens/article_detail_screen.dart';
import 'screens/carbon_calculator_screen.dart';
import 'screens/friend_profile_screen.dart';
import 'screens/search_screen.dart';
import 'screens/weekly_report_screen.dart';
import 'screens/event_detail_screen.dart';
import 'screens/reset_password_screen.dart';
import 'screens/leaderboard_screen.dart';
import 'screens/tips_list_screen.dart';
import 'screens/add_post_screen.dart';
import 'screens/eco_shop_screen.dart';
import 'screens/goal_progress_screen.dart';
import 'screens/streak_screen.dart';
import 'screens/green_map_screen.dart';
import 'screens/post_detail_screen.dart';
import 'screens/privacy_policy_screen.dart';
import 'screens/help_support_screen.dart';
import 'screens/badge_detail_screen.dart';
import 'screens/log_history_screen.dart';
import 'screens/log_detail_screen.dart';
import 'screens/invite_friends_screen.dart';
import 'screens/qr_checkin_screen.dart';
import 'screens/change_language_screen.dart';
import 'screens/onboarding_survey_screen.dart';
import 'screens/data_export_screen.dart';
import 'screens/linked_accounts_screen.dart';
import 'screens/eco_tip_screen.dart';
// ── New Screens 51-70 ────────────────────────────────────────
import 'screens/challenge_list_screen.dart';
import 'screens/daily_challenge_screen.dart';
import 'screens/carbon_history_screen.dart';
import 'screens/energy_tracker_screen.dart';
import 'screens/water_tracker_screen.dart';
import 'screens/carbon_offset_screen.dart';
import 'screens/events_list_screen.dart';
import 'screens/notification_settings_screen.dart';
import 'screens/about_app_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/subscription_screen.dart';
import 'screens/following_feed_screen.dart';
import 'screens/achievement_screen.dart';
import 'screens/team_challenge_screen.dart';
import 'screens/monthly_report_screen.dart';
import 'screens/product_scanner_screen.dart';
import 'screens/eco_recipe_screen.dart';
import 'screens/transport_calculator_screen.dart';
import 'screens/my_challenges_screen.dart';
import 'screens/eco_impact_screen.dart';
import 'screens/social_share_screen.dart';
import 'screens/post_published_screen.dart';
import 'screens/edit_post_screen.dart';
import 'screens/report_post_screen.dart';
import 'screens/saved_posts_screen.dart';
import 'screens/mentions_screen.dart';
import 'screens/share_to_story_screen.dart';

void main() {
  // Suppress mouse_tracker assertion bug on Flutter web 3.41.x
  // Prevents Chrome from disconnecting due to assertion error flooding
  if (kIsWeb) {
    FlutterError.onError = (FlutterErrorDetails details) {
      final msg = details.exceptionAsString();
      if (msg.contains('mouse_tracker') ||
          msg.contains('MouseTracker') ||
          msg.contains('_activeMouseRegions')) {
        return; // suppress silently
      }
      FlutterError.presentError(details);
    };
  }
  runApp(const EcoTrackApp());
}

class EcoTrackApp extends StatelessWidget {
  const EcoTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoTrack',
      debugShowCheckedModeBanner: false,
      theme: LSTheme.light,
      initialRoute: '/splash',
      routes: {
        // ── Onboarding Flow ──────────────────────────────────
        '/':             (context) => const OnboardingScreen(),       // Slide 1
        '/onboarding2':  (context) => const OnboardingSlide2Screen(), // Slide 2
        '/onboarding3':  (context) => const OnboardingSlide3Screen(), // Slide 3
        '/onboarding4':  (context) => const OnboardingSlide4Screen(), // Slide 4

        // ── Auth Flow ────────────────────────────────────────
        '/register':     (context) => const RegisterScreen(),         // Tạo tài khoản
        '/verify-email':     (context) => const VerifyEmailScreen(),         // Xác nhận email
        '/login':            (context) => const LoginScreen(),                 // Đăng nhập

        // ── Post-Auth Setup ──────────────────────────────────
        '/register-success': (context) => const RegisterSuccessScreen(),       // Đăng ký thành công
        '/setup-profile':    (context) => const SetupProfileScreen(),          // Thiết lập hồ sơ
        '/choose-goal':      (context) => const ChooseGoalScreen(),            // Chọn mục tiêu

        // ── Main App ─────────────────────────────────────────
        '/home':               (context) => const HomeScreen(),

        // ── Sub-screens ──────────────────────────────────
        '/notifications':      (context) => const NotificationScreen(),
        '/add-log':            (context) => const AddLogScreen(),
        '/challenge-detail':   (context) => const ChallengeDetailScreen(),
        '/edit-profile':       (context) => const EditProfileScreen(),
        '/settings':           (context) => const SettingsScreen(),

        // ── Screens 21-25 ───────────────────────────────
        '/splash':             (context) => const SplashScreen(),
        '/forgot-password':    (context) => const ForgotPasswordScreen(),
        '/article-detail':     (context) => const ArticleDetailScreen(),
        '/carbon-calculator':  (context) => const CarbonCalculatorScreen(),
        '/friend-profile':     (context) => const FriendProfileScreen(),

        // ── Screens 26-30 ───────────────────────────────
        '/search':             (context) => const SearchScreen(),
        '/weekly-report':      (context) => const WeeklyReportScreen(),
        '/event-detail':       (context) => const EventDetailScreen(),
        '/reset-password':     (context) => const ResetPasswordScreen(),
        '/leaderboard':        (context) => const LeaderboardScreen(),

        // ── Screens 31-40 ───────────────────────────────
        '/tips-list':          (context) => const TipsListScreen(),
        '/add-post':           (context) => const AddPostScreen(),
        '/eco-shop':           (context) => const EcoShopScreen(),
        '/goal-progress':      (context) => const GoalProgressScreen(),
        '/streak':             (context) => const StreakScreen(),
        '/green-map':          (context) => const GreenMapScreen(),
        '/post-detail':        (context) => const PostDetailScreen(),
        '/privacy-policy':     (context) => const PrivacyPolicyScreen(),
        '/help-support':       (context) => const HelpSupportScreen(),

        // ── Screens 41-50 ───────────────────────────────
        '/badge-detail':       (context) => const BadgeDetailScreen(),
        '/log-history':        (context) => const LogHistoryScreen(),
        '/log-detail':         (context) => const LogDetailScreen(),
        '/invite-friends':     (context) => const InviteFriendsScreen(),
        '/qr-checkin':         (context) => const QrCheckinScreen(),
        '/change-language':    (context) => const ChangeLanguageScreen(),
        '/survey':             (context) => const OnboardingSurveyScreen(),
        '/data-export':        (context) => const DataExportScreen(),
        '/linked-accounts':    (context) => const LinkedAccountsScreen(),
        '/eco-tip':            (context) => const EcoTipOfDayScreen(),

        // ── Screens 51-70 (New) ──────────────────────────────
        '/challenge-list':          (context) => const ChallengeListScreen(),
        '/daily-challenge':         (context) => const DailyChallengeScreen(),
        '/carbon-history':          (context) => const CarbonHistoryScreen(),
        '/energy-tracker':          (context) => const EnergyTrackerScreen(),
        '/water-tracker':           (context) => const WaterTrackerScreen(),
        '/carbon-offset':           (context) => const CarbonOffsetScreen(),
        '/events-list':             (context) => const EventsListScreen(),
        '/notification-settings':   (context) => const NotificationSettingsScreen(),
        '/about-app':               (context) => const AboutAppScreen(),
        '/feedback':                (context) => const FeedbackScreen(),
        '/subscription':            (context) => const SubscriptionScreen(),
        '/following-feed':          (context) => const FollowingFeedScreen(),
        '/achievements':            (context) => const AchievementScreen(),
        '/team-challenge':          (context) => const TeamChallengeScreen(),
        '/monthly-report':          (context) => const MonthlyReportScreen(),
        '/product-scanner':         (context) => const ProductScannerScreen(),
        '/eco-recipe':              (context) => const EcoRecipeScreen(),
        '/transport-calculator':    (context) => const TransportCalculatorScreen(),
        '/my-challenges':           (context) => const MyChallengesScreen(),
        '/eco-impact':              (context) => const EcoImpactScreen(),
        '/social-share':            (context) {
          final args = ModalRoute.of(context)!.settings.arguments as String? ?? 'facebook';
          return SocialShareScreen(platform: args);
        },
        // ── Screens 71-76 (Post Flow) ────────────────────────
        '/post-published':     (context) => const PostPublishedScreen(),
        '/edit-post':          (context) => const EditPostScreen(),
        '/report-post':        (context) => const ReportPostScreen(),
        '/saved-posts':        (context) => const SavedPostsScreen(),
        '/mentions':           (context) => const MentionsScreen(),
        '/share-to-story':     (context) => const ShareToStoryScreen(),
      },
    );
  }
}
