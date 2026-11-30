import 'package:flutter/foundation.dart';
import 'mock/mock_data.dart';
import 'models/models.dart';

class AppStore {
  AppStore._();

  static final savedTrips = ValueNotifier<List<TripPlan>>([]);
  static final myBookings = ValueNotifier<List<TouristBooking>>([]);
  static final guidePackages = ValueNotifier<List<TourPackage>>(
    MockData.packages.where((p) => p.guideName == 'Hamza Khan').toList(),
  );

  static void saveTrip(TripPlan plan) {
    if (savedTrips.value.contains(plan)) return;
    savedTrips.value = [plan, ...savedTrips.value];
  }

  static void addBooking(TouristBooking booking) {
    myBookings.value = [booking, ...myBookings.value];
  }

  static void addPackage(TourPackage pkg) {
    guidePackages.value = [pkg, ...guidePackages.value];
  }
}