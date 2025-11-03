import 'package:dio/dio.dart';

import '../../../notifications/data/notification_model.dart';
import '../../../notifications/model/notifiation_model.dart';

abstract class ICoreModule {
  //------------------ SUBSCRIPTIONS --------------------------------//
  Future<Response?> subscriptions(Map<String, dynamic>? subscriptionModel);
  Future<Response?> buySubscriptions(
      Map<String, dynamic>? buySubscriptionModel);
  Future<Response?> filter(Map<String, dynamic>? filter);

  // ------------------ CATEGORY LIST -------------------------------//
  Future<Response?> categoryList(Map<String, dynamic>? categoryList);

  // ------------------ PROPERTY LIST -------------------------------//
  Future<Response?> propertyList(Map<String, dynamic>? propertyList);
  Future<Response?> getUserPropertyList(Map<String, dynamic>? propertyList);
  Future<Response?> propertyDetailList(Map<String, dynamic>? groupMemberList);
  // ------------------------- GROUPS -------------------------------//
  Future<Response?> createGroup(FormData? createGroup);
  Future<Response?> editGroup(FormData? editGroup);
  Future<Response?> deleteGroup(Map<String, dynamic>? deleteGroup);
  Future<Response?> leaveGroup(Map<String, dynamic>? leaveGroup);
  Future<Response?> myClients(Map<String, dynamic>? myClientsList);
  Future<Response?> addMember(Map<String, dynamic>? addMember);
  Future<Response?> myGroup(Map<String, dynamic>? myGroup);
  Future<Response?> groupMemberList(Map<String, dynamic>? groupMemberList);
  Future<Response?> removeMember(Map<String, dynamic>? removeMember);
  Future<Response?> groupPosts(Map<String, dynamic>? groupPosts);
  Future<Response?> deleteGroupPosts(Map<String, dynamic>? deleteGroupPosts);
  Future<Response?> shareVideo(Map<String, dynamic>? shareVideo);
  Future<Response?> noGroupMembersList(
      Map<String, dynamic>? groupNoMembersList);
  Future<Response?> saveUnsaveVideo(Map<String, dynamic>? saveUnsaveVideo);
  Future<Response?> savedVideosList(Map<String, dynamic>? savedVideosList);
  Future<Response?> joinedGroupsList(Map<String, dynamic>? joinedGroupsList);

  //--------------------------- REPORT ------------------------------//
  Future<Response?> reportUser(Map<String, dynamic>? reportUser);
  Future<Response?> notification(NotificationsModel? notification);
  Future<Response?> deleteNotification(
      Map<String, dynamic>? deleteNotificatiom);
  Future<Response?> addReferralAuthentication(
      Map<String, dynamic>? addReferralModel);
}
