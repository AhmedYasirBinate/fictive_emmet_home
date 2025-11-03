import 'package:dio/dio.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../../../main.dart';
import '../../../../services/network/dio_client.dart';
import '../../../notifications/data/notification_model.dart';
import '../../../notifications/model/notifiation_model.dart';
import '../implementation/i_core_module.dart';

class CoreRepo implements ICoreModule {
  @override
  Future<Response?> subscriptions(
          Map<String, dynamic>? subscriptionPackages) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        queryParameters: subscriptionPackages!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('SUBSCRIPTION_PACKAGES'),
      );
  @override
  Future<Response?> buySubscriptions(
          Map<String, dynamic>? subscriptionPackages) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: subscriptionPackages,
        queryParameters: subscriptionPackages!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('BUY_SUBSCRIPTION_PACKAGE'),
      );
  @override
  Future<Response?> addReferralAuthentication(
          Map<String, dynamic>? addReferral) async =>
      await DioClient().getRequest(
        context: AppNavigatorKey.key.currentContext,
        isHeaderRequire: true,
        // queryParameters: addReferral,
        // data: addReferral!,
        endPoint: dotenv.get('ADD_REFERRAL') + addReferral!['invitation_code'],
      );
  @override
  Future<Response?> filter(Map<String, dynamic>? filter) async =>
      await DioClient().getRequest(
        context: AppNavigatorKey.key.currentContext,
        isHeaderRequire: true,
        queryParameters: filter,
        // data: filter!,
        endPoint: dotenv.get('FILTER'),
      );
  @override
  Future<Response?> categoryList(Map<String, dynamic>? categoryList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: categoryList,
        queryParameters: categoryList!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('CATEGORY_LIST'),
      );
  @override
  Future<Response?> propertyList(Map<String, dynamic>? propertyList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: propertyList,
        queryParameters: propertyList!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('PROPERTY_LIST'),
      );
  @override
  Future<Response?> propertyDetailList(
      Map<String, dynamic>? propertyDetail) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('PROPERTY_DETAIL_LIST') +
            propertyDetail!['id'].toString(),
      );
  @override
  Future<Response?> getUserPropertyList(

          Map<String, dynamic>? propertyList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: propertyList,
        queryParameters: propertyList!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('USER_PROPERTY_LIST'),
      );
  @override
  Future<Response?> createGroup(FormData? createGroup) async =>
      await DioClient().postRequest(
        isHeaderRequire: true,
        data: createGroup,
        // queryParameters: createGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('CREATE_GROUP'),
      );
  @override
  Future<Response?> editGroup(FormData? editGroup) async =>
      await DioClient().postRequest(
        isHeaderRequire: true,
        data: editGroup,
        // queryParameters: createGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('UPDATE_GROUP'),
      );
  @override
  Future<Response?> deleteGroup(Map<String, dynamic>? deleteGroup) async =>
      await DioClient().deleteRequest(
        isHeaderRequire: true,
        deleteId: deleteGroup!['group_id'],
        // queryParameters: deleteGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('DELETE_GROUP'),
      );
  @override
  Future<Response?> leaveGroup(Map<String, dynamic>? leaveGroup) async =>
      await DioClient().postRequest(
        isHeaderRequire: true,
        data: leaveGroup,
        // queryParameters: deleteGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('LEAVE_GROUP'),
      );
  @override
  Future<Response?> myClients(Map<String, dynamic>? myClients) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: myClients,
        queryParameters: myClients!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('MY_CLIENTS'),
      );
  @override
  Future<Response?> addMember(Map<String, dynamic>? addMember) async =>
      await DioClient().postRequest(
        isHeaderRequire: true,
        data: addMember,
        // queryParameters: createGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('ADD_MEMBER'),
      );
  @override
  Future<Response?> myGroup(Map<String, dynamic>? myGroup) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        data: myGroup,
        queryParameters: myGroup!,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('MY_GROUP'),
      );
  @override
  Future<Response?> groupMemberList(
          Map<String, dynamic>? groupMemberList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint:
            dotenv.get('GROUP_MEMBER_LIST') + groupMemberList!['group_id'],
      );
  @override
  Future<Response?> removeMember(Map<String, dynamic>? groupMemberList) async =>
      await DioClient().postRequest(
          isHeaderRequire: true,
          queryParameters: groupMemberList!,
          data: groupMemberList,
          context: AppNavigatorKey.key.currentContext,
          endPoint: dotenv.get('REMOVE_MEMBER'));
  @override
  Future<Response?> groupPosts(Map<String, dynamic>? groupPosts) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('GROUP_POST_LIST') + groupPosts!['group_id'],
      );
  @override
  Future<Response?> deleteGroupPosts(
          Map<String, dynamic>? deleteGroupPosts) async =>
      await DioClient().postRequest(
          isHeaderRequire: true,
          queryParameters: deleteGroupPosts!,
          data: deleteGroupPosts,
          context: AppNavigatorKey.key.currentContext,
          endPoint: dotenv.get('DELETE_GROUP_POST'));
  @override
  Future<Response?> shareVideo(Map<String, dynamic>? deleteGroupPosts) async =>
      await DioClient().postRequest(
          isHeaderRequire: true,
          queryParameters: deleteGroupPosts!,
          data: deleteGroupPosts,
          context: AppNavigatorKey.key.currentContext,
          endPoint: dotenv.get('SHARE_VIDEO'));
  @override
  Future<Response?> noGroupMembersList(
          Map<String, dynamic>? noGroupMembersList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('NO_GROUP_MEMBER_LIST') +
            noGroupMembersList!['group_id'],
      );
  @override
  Future<Response?> saveUnsaveVideo(
          Map<String, dynamic>? saveUnsaveVideo) async =>
      await DioClient().postRequest(
          isHeaderRequire: true,
          queryParameters: saveUnsaveVideo!,
          data: saveUnsaveVideo,
          context: AppNavigatorKey.key.currentContext,
          endPoint: dotenv.get('SAVE_UNSAVE_VIDEO'));
  @override
  Future<Response?> savedVideosList(Map<String, dynamic>? groupPosts) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('SAVED_VIDEOS_LIST'),
      );
  @override
  Future<Response?> joinedGroupsList(
          Map<String, dynamic>? joinedGroupsList) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        // queryParameters: !,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('JOINED_GROUPS'),
      );
  @override
  Future<Response?> reportUser(Map<String, dynamic>? reportUser) async =>
      await DioClient().postRequest(
        isHeaderRequire: true,
        data: reportUser,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('REPORT_USER'),
      );
  @override
  Future<Response?> notification(NotificationsModel? notification) async =>
      await DioClient().getRequest(
        isHeaderRequire: true,
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('NOTIFICATIONS'),
      );
  @override
  Future<Response?> deleteNotification(
          Map<String, dynamic>? delete_notification) async =>
      await DioClient().deleteRequest(
        isHeaderRequire: true,
        deleteId: delete_notification!['id'],
        context: AppNavigatorKey.key.currentContext,
        endPoint: dotenv.get('DELETE_NOTIFICATIONS'),
      );
}
