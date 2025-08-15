import 'package:get/get.dart';

class SubscriptionController extends GetxController {
  // Currently selected plan
  var selectedPlan = "Annually".obs;

  // Subscription status
  var isSubscribed = false.obs;

  // Change selected plan
  void selectPlan(String plan) {
    selectedPlan.value = plan;
  }

  // Activate subscription
  void subscribe() {
    isSubscribed.value = true;
  }

  // Cancel subscription
  void unsubscribe() {
    isSubscribed.value = false;
  }
}
