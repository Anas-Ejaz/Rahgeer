import 'package:flutter/material.dart';

enum UserRole { tourist, guide }

class Place {
  final String name;
  final String location;
  final String imageUrl;
  final double rating;
  final String category;
  const Place({
    required this.name,
    required this.location,
    required this.imageUrl,
    required this.rating,
    required this.category,
  });
}

class Guide {
  final String name;
  final String area;
  final double rating;
  final int reviews;
  final int pricePerDay;
  final List<String> languages;
  final bool isOnline;
  final String bio;
  final int toursDone;
  const Guide({
    required this.name,
    required this.area,
    required this.rating,
    required this.reviews,
    required this.pricePerDay,
    required this.languages,
    required this.isOnline,
    required this.bio,
    required this.toursDone,
  });
}

class TourPackage {
  final String title;
  final String area;
  final String imageUrl;
  final int days;
  final int price;
  final double rating;
  final String category; // Couple, Family, Solo, Group
  final String guideName;
  final String description;
  final List<String> inclusions;
  const TourPackage({
    required this.title,
    required this.area,
    required this.imageUrl,
    required this.days,
    required this.price,
    required this.rating,
    required this.category,
    required this.guideName,
    required this.description,
    required this.inclusions,
  });
}

class TripRequest {
  final int persons;
  final String travelMode; // Car, Bus, Airplane
  final int days;
  final List<String> destinations;
  final String budgetStyle; // Economy, Standard, Luxury
  const TripRequest({
    required this.persons,
    required this.travelMode,
    required this.days,
    required this.destinations,
    required this.budgetStyle,
  });
}

class ItineraryStop {
  final String time;
  final String title;
  final String description;
  final IconData icon;
  const ItineraryStop({
    required this.time,
    required this.title,
    required this.description,
    required this.icon,
  });
}

class ItineraryDay {
  final int day;
  final String title;
  final List<ItineraryStop> stops;
  const ItineraryDay({required this.day, required this.title, required this.stops});
}

class BudgetItem {
  final String label;
  final int amount;
  final IconData icon;
  const BudgetItem({required this.label, required this.amount, required this.icon});
}

class TripPlan {
  final TripRequest request;
  final List<ItineraryDay> days;
  final List<BudgetItem> budget;
  const TripPlan({required this.request, required this.days, required this.budget});

  int get total => budget.fold(0, (sum, b) => sum + b.amount);
}

class GuideBooking {
  final String touristName;
  final String title;
  final String date; // e.g. "12 Dec"
  final int persons;
  final int amount;
  final String status; // Pending, Confirmed, Completed
  const GuideBooking({
    required this.touristName,
    required this.title,
    required this.date,
    required this.persons,
    required this.amount,
    required this.status,
  });
}

class TouristBooking {
  final String title;
  final String subtitle;
  final String imageUrl;
  final int amount;
  final String date;
  final String status;
  const TouristBooking({
    required this.title,
    required this.subtitle,
    required this.imageUrl,
    required this.amount,
    required this.date,
    required this.status,
  });
}

class ChatMessage {
  final String text;
  final bool isMe;
  final DateTime time;
  const ChatMessage({required this.text, required this.isMe, required this.time});
}