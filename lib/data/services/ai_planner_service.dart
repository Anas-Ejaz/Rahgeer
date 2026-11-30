import 'dart:math';
import 'package:flutter/material.dart';
import '../models/models.dart';

class AiPlannerService {
  // TODO: Replace with a real call to your backend (which calls the AI model).
  Future<TripPlan> generatePlan(TripRequest request) async {
    await Future.delayed(const Duration(seconds: 3));
    return TripPlan(
      request: request,
      days: _buildDays(request),
      budget: _buildBudget(request),
    );
  }

  static IconData modeIcon(String mode) => switch (mode) {
    'Bus' => Icons.directions_bus_rounded,
    'Airplane' => Icons.flight_rounded,
    _ => Icons.directions_car_rounded,
  };

  static const _morning = [
    'Sunrise viewpoint hike',
    'Old town & local bazaar',
    'Lakeside walk & boating',
    'Waterfall trail',
    'Museum & heritage sites',
    'Meadow picnic',
  ];
  static const _evening = [
    'Sunset point',
    'Local food street',
    'Bonfire & stargazing',
    'Handicraft market',
    'Riverside cafe',
    'Cultural evening',
  ];

  List<ItineraryDay> _buildDays(TripRequest r) {
    return List.generate(r.days, (i) {
      final city = r.destinations[i % r.destinations.length].split(',').first;
      final isFirst = i == 0;
      final isLast = i == r.days - 1 && r.days > 1;
      return ItineraryDay(
        day: i + 1,
        title: isFirst ? 'Arrive in $city' : isLast ? 'Last day in $city' : 'Explore $city',
        stops: [
          ItineraryStop(
            time: '08:00 AM',
            title: isFirst ? 'Travel to $city' : 'Breakfast',
            description: isFirst
                ? 'Depart by ${r.travelMode.toLowerCase()} and check in'
                : 'Try a local breakfast near your hotel',
            icon: isFirst ? modeIcon(r.travelMode) : Icons.free_breakfast_outlined,
          ),
          ItineraryStop(
            time: '11:00 AM',
            title: _morning[i % _morning.length],
            description: 'Best explored before the afternoon crowd',
            icon: Icons.landscape_outlined,
          ),
          ItineraryStop(
            time: '02:00 PM',
            title: 'Lunch & rest',
            description: 'Recommended local restaurant in $city',
            icon: Icons.restaurant_outlined,
          ),
          ItineraryStop(
            time: '05:30 PM',
            title: _evening[i % _evening.length],
            description: 'Great for photos and relaxing',
            icon: Icons.photo_camera_outlined,
          ),
          ItineraryStop(
            time: '09:00 PM',
            title: isLast ? 'Pack & rest' : 'Dinner & stay',
            description: isLast ? 'Get ready for your journey home' : 'Overnight stay in $city',
            icon: Icons.hotel_outlined,
          ),
        ],
      );
    });
  }

  List<BudgetItem> _buildBudget(TripRequest r) {
    final m = switch (r.budgetStyle) { 'Economy' => 0.7, 'Luxury' => 1.8, _ => 1.0 };
    final rooms = (r.persons / 2).ceil();
    final nights = max(1, r.days - 1);

    final transport = switch (r.travelMode) {
      'Bus' => 4000 * r.persons,
      'Airplane' => 30000 * r.persons,
      _ => 9000 * r.days,
    };
    final stay = (6000 * rooms * nights * m).round();
    final food = (2500 * r.persons * r.days * m).round();
    final activities = (1500 * r.persons * r.days * m).round();
    final misc = ((transport + stay + food + activities) * 0.1).round();

    return [
      BudgetItem(label: 'Transport (${r.travelMode})', amount: transport, icon: modeIcon(r.travelMode)),
      BudgetItem(label: 'Stay · $rooms room(s) × $nights night(s)', amount: stay, icon: Icons.hotel_outlined),
      BudgetItem(label: 'Food', amount: food, icon: Icons.restaurant_outlined),
      BudgetItem(label: 'Activities & tickets', amount: activities, icon: Icons.confirmation_number_outlined),
      BudgetItem(label: 'Miscellaneous (10%)', amount: misc, icon: Icons.more_horiz_rounded),
    ];
  }
}