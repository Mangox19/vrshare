import 'package:flutter/material.dart';

import '../pages/login_page.dart';
import '../pages/home_page.dart';
import '../pages/devices_page.dart';
import '../pages/reservation_page.dart';
import '../pages/checklist_page.dart';
import '../pages/tickets_page.dart';
import '../pages/admin_inventory_page.dart';
import '../pages/history_page.dart';
import '../pages/calendar_reservation_page.dart';
import '../pages/report_page.dart';
import '../pages/apps_page.dart';
import '../pages/register_page.dart';
import '../pages/profile_page.dart';
import '../pages/splash_page.dart';


class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    "/login": (context) => const LoginPage(),
    "/home": (context) => const HomePage(),
    "/devices": (context) => const DevicesPage(),
    "/reserve": (context) => const ReservationPage(),
    "/checklist": (context) => const ChecklistPage(),
    "/tickets": (context) => const TicketsPage(),
    "/inventory": (context) => const AdminInventoryPage(),
    "/history": (context) => const HistoryPage(),
    "/calendar": (context) => const CalendarReservationPage(),
    "/report": (context) => const ReportFaultPage(),
    "/apps": (context) => const AppsPage(),
    "/register": (context) => const RegisterPage(),
"/profile": (context) => const ProfilePage(),
"/splash": (context) => const SplashPage(),

  };
}
