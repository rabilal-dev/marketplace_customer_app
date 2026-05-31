import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../presentation/widgets/main_scaffold.dart';

// Auth Screens
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/onboarding_screen.dart';
import '../../features/auth/presentation/welcome_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/signup_screen.dart';
import '../../features/auth/presentation/otp_screen.dart';

// Home Screens
import '../../features/home/presentation/home_screen.dart';
import '../../features/home/presentation/search_screen.dart';
import '../../features/home/presentation/notifications_screen.dart';

// Services Screens
import '../../features/services/presentation/services_screen.dart';
import '../../features/services/presentation/service_details_screen.dart';
import '../../features/services/presentation/favorites_screen.dart';

// Booking Screens
import '../../features/booking/presentation/scheduling_screen.dart';
import '../../features/booking/presentation/booking_summary_screen.dart';
import '../../features/booking/presentation/payment_gateways_screen.dart';
import '../../features/booking/presentation/booking_success_screen.dart';
import '../../features/booking/presentation/my_bookings_screen.dart';
import '../../features/booking/presentation/booking_details_screen.dart';

// Tracking
import '../../features/tracking/presentation/live_tracking_screen.dart';

// Chat
import '../../features/chat/presentation/chat_inbox_screen.dart';
import '../../features/chat/presentation/chat_room_screen.dart';
import '../../features/chat/presentation/rating_review_screen.dart';

// Profile
import '../../features/profile/presentation/profile_hub_screen.dart';
import '../../features/profile/presentation/edit_credentials_screen.dart';
import '../../features/profile/presentation/wallet_history_screen.dart';
import '../../features/profile/presentation/app_preferences_screen.dart';
import '../../features/profile/presentation/help_desk_screen.dart';

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/welcome',
        builder: (context, state) => const WelcomeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupScreen(),
      ),
      GoRoute(
        path: '/otp',
        builder: (context, state) => const OtpScreen(),
      ),
      
      ShellRoute(
        builder: (context, state, child) => MainScaffold(child: child),
        routes: [
          GoRoute(
            path: '/home',
            builder: (context, state) => const HomeScreen(),
          ),
          GoRoute(
            path: '/bookings',
            builder: (context, state) => const MyBookingsScreen(),
          ),
          GoRoute(
            path: '/chat',
            builder: (context, state) => const ChatInboxScreen(),
          ),
          GoRoute(
            path: '/profile',
            builder: (context, state) => const ProfileHubScreen(),
          ),
        ],
      ),
      
      // Secondary Screens
      GoRoute(
        path: '/services',
        builder: (context, state) => const ServicesScreen(),
      ),
      GoRoute(
        path: '/service-details',
        builder: (context, state) => const ServiceDetailsScreen(),
      ),
      GoRoute(
        path: '/search',
        builder: (context, state) => const SearchScreen(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: '/favorites',
        builder: (context, state) => const FavoritesScreen(),
      ),
      GoRoute(
        path: '/scheduling',
        builder: (context, state) => const SchedulingScreen(),
      ),
      GoRoute(
        path: '/summary',
        builder: (context, state) => const BookingSummaryScreen(),
      ),
      GoRoute(
        path: '/payment',
        builder: (context, state) => const PaymentGatewaysScreen(),
      ),
      GoRoute(
        path: '/success',
        builder: (context, state) => const BookingSuccessScreen(),
      ),
      GoRoute(
        path: '/booking-details',
        builder: (context, state) => const BookingDetailsScreen(),
      ),
      GoRoute(
        path: '/tracking',
        builder: (context, state) => const LiveTrackingScreen(),
      ),
      GoRoute(
        path: '/chat-room',
        builder: (context, state) => const ChatRoomScreen(),
      ),
      GoRoute(
        path: '/review',
        builder: (context, state) => const RatingReviewScreen(),
      ),
      GoRoute(
        path: '/edit-profile',
        builder: (context, state) => const EditCredentialsScreen(),
      ),
      GoRoute(
        path: '/wallet',
        builder: (context, state) => const WalletHistoryScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const AppPreferencesScreen(),
      ),
      GoRoute(
        path: '/help',
        builder: (context, state) => const HelpDeskScreen(),
      ),
    ],
  );
});
