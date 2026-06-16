import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:vitala_app/core/routing/app_routes.dart';
import 'package:vitala_app/features/auth/presentation/view/PrivacyPolicy Screen.dart';
import 'package:vitala_app/features/doctor/home/presentation/view/home_doctor_ui.dart';
import 'package:vitala_app/features/doctor/patientappointment/presentation/patient_appointment_flow.dart';
import 'package:vitala_app/features/doctor/profiledoctor/presentation/profile_ui.dart';
import 'package:vitala_app/features/doctor/timeavailability/presentation/Availability_time_screen.dart';
import 'package:vitala_app/features/doctor/waitinglist/presentation/waiting_list_ui.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment2.dart';
import 'package:vitala_app/features/patient/Appointment/view/appointment3.dart';
import 'package:vitala_app/features/patient/Appointment/view/home_appointment.dart';
import 'package:vitala_app/features/patient/Appointment/view/search.dart';
import 'package:vitala_app/features/patient/Appointment/view/wating_list.dart';
import 'package:vitala_app/features/auth/presentation/view/createpassword.dart';
import 'package:vitala_app/features/auth/presentation/view/login_screen.dart';
import 'package:vitala_app/features/auth/presentation/view/register_screen.dart';
import 'package:vitala_app/features/auth/presentation/view/role_selection_screen.dart';
import 'package:vitala_app/features/auth/presentation/view/verifyotp_screen.dart';
import 'package:vitala_app/features/patient/chatbot/presentation/chat_screen.dart';
import 'package:vitala_app/features/patient/e-consultation/view/eConsultation.dart';
import 'package:vitala_app/features/patient/home/presentation/view/homeScreen.dart';
import 'package:vitala_app/features/patient/labs/view/addresspage.dart';
import 'package:vitala_app/features/patient/labs/view/book_lab.dart';
import 'package:vitala_app/features/patient/labs/view/home_labs.dart';
import 'package:vitala_app/features/patient/labs/view/resultpage.dart';
import 'package:vitala_app/features/patient/labs/view/test_details.dart';
import 'package:vitala_app/features/patient/payment/controller/payment_controller.dart';
import 'package:vitala_app/features/patient/payment/view/payment_view.dart';
import 'package:vitala_app/features/patient/pharmacy/confirm.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/pharmacyhome.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/Shipping_address.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/category_products_screen.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/popular_categories.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/product_details_screen.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/product_section.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/request_medicine.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/search_screen.dart';
import 'package:vitala_app/features/patient/medicalhistory/view/medical_history_home.dart';
import 'package:vitala_app/features/patient/onboarding/presentation/view/onboarding_screens.dart';
import 'package:vitala_app/features/patient/pharmacy/presentation/view/widgets/card_view.dart';
import 'package:vitala_app/features/patient/prescriptions/view/prescriptions_view.dart';
import 'package:vitala_app/features/patient/profile/presentation/view/profile.dart';
import 'package:vitala_app/features/auth/presentation/view/forgetpassword.dart';
import 'package:vitala_app/features/patient/rewards/view/rewards_screen.dart';
import 'package:vitala_app/features/patient/splash/presentation/view/splash_screen.dart';
import 'package:vitala_app/features/patient/wallet/view/Wallet%20screen.dart';
import 'dart:io';
import 'package:vitala_app/features/pharmacist/view/pharmacist_home_view.dart';
import 'package:vitala_app/features/pharmacist/view/pharmacist_profile_view.dart';
import 'package:vitala_app/features/pharmacist/view/pharmacy_manager_view.dart';
class RouterGenerator {
  static final GoRouter mainRoutingInOurApp = GoRouter(
    initialLocation: AppRoutes.splash, 
    debugLogDiagnostics: true,


    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splash,
        builder: (context, state) => const Splash(),
      ),

      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.onboarding,
        builder: (context, state) => const OnboardingScreen(),
      ),

      GoRoute(
        path: AppRoutes.register,
        name: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),

      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),

      GoRoute(
        path: AppRoutes.selectionscreen,
        name: AppRoutes.selectionscreen,
        builder: (context, state) => RoleSelectionScreen(),
      ),

      GoRoute(
        path: AppRoutes.verify, 
        name: AppRoutes.verify,
        builder: (context, state) => const VerifyScreen(),
      ),

      GoRoute(
        path: AppRoutes.forgetpassword,
        name: AppRoutes.forgetpassword,
        builder: (context, state) => const Forgetpassword(),
      ),

      GoRoute(
        path: AppRoutes.home,
        name: AppRoutes.home,
        builder: (context, state) => const HomeScreen(),
      ),

      GoRoute(
        path: AppRoutes.labs,
        name: AppRoutes.labs,
        builder: (context, state) => const HomeLab(),
      ),

      GoRoute(
        path: AppRoutes.testDetails,
        name: AppRoutes.testDetails,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return TestDetailsPage(
            title: extra['title'] ?? 'Test',
            sub: extra['sub'] ?? '',
            price: extra['price'] ?? '',
          );
        },
      ),

      GoRoute(
        path: AppRoutes.booklab,
        name: AppRoutes.booklab,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;
          return BookingPage(price: extra?['price'] ?? "0 EGP");
        },
      ),

      GoRoute(
        path: AppRoutes.pharmacy,
        name: AppRoutes.pharmacy,
        builder: (context, state) => const Pharmacyhome(),
      ),

      GoRoute(
        path: AppRoutes.categories,
        name: AppRoutes.categories,
        builder: (context, state) => PopularCategories(),
      ),

      GoRoute(
        path: AppRoutes.productsection,
        name: AppRoutes.productsection,
        builder: (context, state) => const ProductSection(),
      ),

      GoRoute(
        path: AppRoutes.profile,
        name: AppRoutes.profile,
        builder: (context, state) {
          final image = state.extra as File?;
          return ProfileView(initialImage: image);
        },
      ),

      GoRoute(
        path: AppRoutes.chatbot,
        name: AppRoutes.chatbot,
        builder: (context, state) => const ChatScreen(),
      ),

      GoRoute(
        path: AppRoutes.eConsultation,
        name: AppRoutes.eConsultation,
        builder: (context, state) => const EConsultation(),
      ),

      GoRoute(
        path: AppRoutes.appointment,
        name: AppRoutes.appointment,
        builder: (context, state) => const HomeAppointment(),
      ),

      GoRoute(
  path: AppRoutes.appointment2,
  name: AppRoutes.appointment2,
  builder: (context, state) => const AppointmentScreen2(
    doctorName: "sara",
    specialty: "Neurosurgeon",
    initials: "",
    avatarColor: Colors.black54,
    imageUrl: "https://i.pravatar.cc/300?img=44",
  ),
),

      GoRoute(
        path: AppRoutes.appointment3,
        name: AppRoutes.appointment3,
        builder: (context, state) => const AppointmentScreen3(),
      ),

      GoRoute(
        path: AppRoutes.watinglist,
        name: AppRoutes.watinglist,
        builder: (context, state) => const WaitingListScreenpatient(
          doctorName: "r",
          specialty: "gg",
        ),
      ),

      GoRoute(
        path: AppRoutes.search,
        name: AppRoutes.search,
        builder: (context, state) => const DoctorListScreen(),
      ),

      GoRoute(
        path: AppRoutes.createpassword,
        name: AppRoutes.createpassword,
        builder: (context, state) => const Createpassword(),
      ),

      GoRoute(
        path: AppRoutes.address,
        name: AppRoutes.address,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>? ?? {};
          return AddressPage(
            selectedDate: extra['selectedDate'] ?? DateTime.now(),
            selectedTime: extra['selectedTime'] ?? "11:00 AM",
            price: extra['price'] ?? "0 EGP",
          );
        },
      ),

      GoRoute(
        path: AppRoutes.resultlab,
        name: AppRoutes.resultlab,
        builder: (context, state) => const ResultsPage(),
      ),

      GoRoute(
        path: AppRoutes.presciptions,
        name: AppRoutes.presciptions,
        builder: (context, state) => const PrescriptionsView(),
      ),

      GoRoute(
        path: AppRoutes.medicalHistory,
        name: AppRoutes.medicalHistory,
        builder: (context, state) => const MedicalHistoryHomeView(),
      ),

      GoRoute(
        path: AppRoutes.privacyPolicy,
        name: AppRoutes.privacyPolicy,
        builder: (context, state) => const PrivacyPolicyScreen(),
      ),

      GoRoute(
        path: AppRoutes.requestmedicine,
        name: AppRoutes.requestmedicine,
        builder: (context, state) => const RequestMedicineScreen(),
      ),

     GoRoute(
    path: '/product-details',
    name: AppRoutes.productDetails,
    builder: (_, state) {
      final extra = state.extra as Map<String, dynamic>;
      return ProductDetailsScreen(
        imageUrl:            extra['imageUrl']            as String,
        productName:         extra['productName']         as String,
        productSubtitle:     extra['productSubtitle']     as String,
        price:               extra['price']               as String,
        rating:              (extra['rating'] as num).toDouble(),
        dosageInstructions:  extra['dosageInstructions']  as String,
        isInStock:           extra['isInStock']           as bool,
      );
    },
  ),

      

      GoRoute(
        path: AppRoutes.cardview,
        name: AppRoutes.cardview,
        builder: (context, state) => CartView(),
      ),

      GoRoute(
        path: AppRoutes.shippigaddress,
        name: AppRoutes.shippigaddress,
        builder: (context, state) => ShippingAddressView(),
      ),

      GoRoute(
        path: AppRoutes.payment,
        name: AppRoutes.payment,
        builder: (context, state) {
          final extra = state.extra as Map<String, dynamic>?;

          return PaymentPage(
            selectedDate: extra?['date'],
            selectedTime: extra?['time'],
            selectedAddress: extra?['address'],
            type: extra?['type'] ?? OrderType.lab,
            amount: (extra?['amount'] as num?)?.toDouble() ?? 0.0,
          );
        },
      ),

      GoRoute(
        path: AppRoutes.WalletScreen,
        name: AppRoutes.WalletScreen,
        builder: (context, state) => WalletScreen(),
      ),

GoRoute(
    path: '/pharmacy-search',
    name: AppRoutes.pharmacySearch,
    builder: (context, state) => const PharmacySearchScreen(),
  ),


 GoRoute(
    path: '/category-products',
    name: AppRoutes.categoryProducts,
    builder: (_, state) => CategoryProductsScreen(
      categoryName: state.extra as String,
    ),
  ),

   GoRoute(
    path: '/order-confirmation',
    name: AppRoutes.orderConfirmation,                              
    builder: (_, __) => const OrderConfirmationView(),
  ),
 

GoRoute(
        path: AppRoutes.docotrhome,
        name: AppRoutes.docotrhome,
        builder: (context, state) => const HomeDoctorScreen(),
      ),

      GoRoute(
        path: AppRoutes.profiledoctor,
        name: AppRoutes.profiledoctor,
        builder: (context, state) => const ProfiledoctorScreen(),
      ),

      GoRoute(
        path: AppRoutes.WaitingListApp,
        name: AppRoutes.WaitingListApp,
        builder: (context, state) => const WaitingListApp(),
      ),

      GoRoute(
        path: AppRoutes.Patientappointment,
        name: AppRoutes.Patientappointment,
        builder: (context, state) => const PatientAppointmentFlow(),
      ),
      
       GoRoute(
        path: AppRoutes.AvailabilityTimeScreen,
        name: AppRoutes.AvailabilityTimeScreen,
        builder: (context, state) => const AvailabilityTimeScreen(),
      ),


GoRoute(
   path: '/pharmacist',
   name: AppRoutes.pharmacistHome,
   builder: (context, state) => const PharmacistHomeView(),
   routes: [
     GoRoute(
       path: 'profile',
       name: AppRoutes.pharmacistProfile,
       builder: (context, state) => const PharmacistProfileView(),
       routes: [
         GoRoute(
           path: 'manager',
           name: AppRoutes.pharmacyManager,
           builder: (context, state) => const PharmacyManagerView(),
         ),

       ],
     ),
      GoRoute(
        path: AppRoutes.rewards,
        name: AppRoutes.rewards,
        builder: (context, state) => const RewardsScreen(),
      ),
   ],
 ),


    ],
  );
}
