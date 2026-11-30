import '../../core/constants/app_constants.dart';
import '../models/models.dart';

class MockData {
  static const places = [
    Place(name: 'Malam Jabba', location: 'Swat, Pakistan', imageUrl: AppImages.mountains, rating: 4.8, category: 'Mountains'),
    Place(name: 'Attabad Lake', location: 'Hunza, Pakistan', imageUrl: AppImages.lake, rating: 4.9, category: 'Lakes'),
    Place(name: 'Fairy Meadows', location: 'Gilgit, Pakistan', imageUrl: AppImages.peak, rating: 4.9, category: 'Mountains'),
    Place(name: 'Kalam Forest', location: 'Swat, Pakistan', imageUrl: AppImages.forest, rating: 4.7, category: 'Forest'),
    Place(name: 'Naran Valley', location: 'KPK, Pakistan', imageUrl: AppImages.valley, rating: 4.6, category: 'Valleys'),
    Place(name: 'Nathia Gali', location: 'Abbottabad, Pakistan', imageUrl: AppImages.foggy, rating: 4.5, category: 'Forest'),
  ];

  static const guides = [
    Guide(name: 'Hamza Khan', area: 'Swat', rating: 4.9, reviews: 128, pricePerDay: 6000, languages: ['Urdu', 'English', 'Pashto'], isOnline: true, toursDone: 210, bio: 'Born and raised in Mingora. I know every hidden trail of Kalam and Malam Jabba.'),
    Guide(name: 'Zainab Ali', area: 'Hunza', rating: 4.8, reviews: 96, pricePerDay: 7000, languages: ['Urdu', 'English', 'Burushaski'], isOnline: true, toursDone: 154, bio: 'Hunza local and photographer. Best sunrise spots guaranteed.'),
    Guide(name: 'Ahmed Raza', area: 'Skardu', rating: 4.7, reviews: 74, pricePerDay: 6500, languages: ['Urdu', 'English', 'Balti'], isOnline: false, toursDone: 98, bio: 'Trekking guide for Deosai, Shangrila and Katpana desert.'),
    Guide(name: 'Fatima Sheikh', area: 'Lahore', rating: 4.9, reviews: 152, pricePerDay: 4500, languages: ['Urdu', 'English', 'Punjabi'], isOnline: true, toursDone: 260, bio: 'Heritage and food walks through the Walled City.'),
    Guide(name: 'Imran Shah', area: 'Naran', rating: 4.6, reviews: 58, pricePerDay: 5500, languages: ['Urdu', 'Pashto'], isOnline: false, toursDone: 77, bio: 'Jeep tours to Saif-ul-Malook and Babusar Top.'),
  ];

  static const packages = [
    TourPackage(title: 'Romantic Swat Getaway', area: 'Swat', imageUrl: AppImages.forest, days: 3, price: 55000, rating: 4.9, category: 'Couple', guideName: 'Hamza Khan', description: 'A peaceful 3-day escape for couples through Kalam forests, Ushu valley and Mahodand lake.', inclusions: ['Hotel stay', 'Breakfast & dinner', 'Private car', 'Guide']),
    TourPackage(title: 'Hunza Family Adventure', area: 'Hunza', imageUrl: AppImages.lake, days: 5, price: 140000, rating: 4.8, category: 'Family', guideName: 'Zainab Ali', description: 'Attabad lake boating, Eagle\'s Nest sunrise and Baltit fort — perfect for families.', inclusions: ['Family rooms', 'All meals', 'Coaster', 'Guide']),
    TourPackage(title: 'Skardu Solo Explorer', area: 'Skardu', imageUrl: AppImages.peak, days: 4, price: 45000, rating: 4.7, category: 'Solo', guideName: 'Ahmed Raza', description: 'Deosai plains, Shangrila and the cold desert on a solo-friendly budget.', inclusions: ['Shared stay', 'Breakfast', 'Jeep', 'Guide']),
    TourPackage(title: 'Naran Group Road Trip', area: 'Naran', imageUrl: AppImages.valley, days: 3, price: 90000, rating: 4.6, category: 'Group', guideName: 'Imran Shah', description: 'Friends trip to Saif-ul-Malook, Lulusar lake and Babusar Top.', inclusions: ['Camping', 'Bonfire dinner', 'Hiace', 'Guide']),
    TourPackage(title: 'Murree Weekend for Two', area: 'Murree', imageUrl: AppImages.foggy, days: 2, price: 32000, rating: 4.5, category: 'Couple', guideName: 'Hamza Khan', description: 'Misty hills, Mall Road and Nathia Gali in one relaxing weekend.', inclusions: ['Hotel stay', 'Breakfast', 'Car', 'Guide']),
  ];

  static const guideBookings = [
    GuideBooking(touristName: 'Sara Ahmed', title: 'Couple trip to Kalam', date: '12 Dec', persons: 2, amount: 24000, status: 'Confirmed'),
    GuideBooking(touristName: 'Usman Ali', title: 'Family tour Malam Jabba', date: '18 Dec', persons: 5, amount: 45000, status: 'Pending'),
    GuideBooking(touristName: 'Ayesha Noor', title: 'Swat valley 3 days', date: '02 Nov', persons: 3, amount: 36000, status: 'Completed'),
    GuideBooking(touristName: 'Bilal Raza', title: 'Mingora city tour', date: '25 Nov', persons: 2, amount: 12000, status: 'Completed'),
    GuideBooking(touristName: 'Hina Malik', title: 'Kalam & Ushu forest', date: '20 Nov', persons: 4, amount: 40000, status: 'Completed'),
  ];
}