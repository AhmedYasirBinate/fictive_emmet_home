// ignore_for_file: prefer_interpolation_to_compose_strings

import 'package:dio/dio.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/add_member_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/create_group_detail_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/create_group_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/group_members_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/groups_post_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/joined_groups_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_clients_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/my_group_model.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/no_group_members_list.dart';
import 'package:emmet/Modules/Home%20Module/Groups/models/saved_videos_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/category_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/filter_list_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/property_detail_model.dart';
import 'package:emmet/Modules/Home%20Module/Home/model/property_list_model.dart';
import 'package:emmet/Modules/Subscription/model/subscription_model.dart';
import 'package:emmet/Modules/notifications/data/notification_model.dart';
import 'package:emmet/Modules/notifications/model/notifiation_model.dart';
import 'package:emmet/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart' as dio;
import '../../../../services/network/shared_preference.dart';
import '../../../../utils/enums.dart';
import '../../../auth/bloc/models/user_model.dart';

import '../repository/core_repo.dart';

class CoreProvider extends ChangeNotifier {
  final CoreRepo _coreRepo;
  CoreProvider(
    this._coreRepo,
  );

  String? propertyId;

  //--------------- INITIALIZATION OF STATES ------------(STEP 1) --------------------//
  // GET SUBSCRIPTIONS
  States _getSubscriptionStates = States.init;
  States get getSubscriptionsState => _getSubscriptionStates;

  // BUY SUBSCRIPTIONS
  States _buySubscriptionStates = States.init;
  States get buySubscriptionsState => _buySubscriptionStates;

  // CATEGORY LIST
  States _categoryListStates = States.init;
  States get categoryListState => _categoryListStates;

  // PROPERTY LIST
  States _propertyListStates = States.init;
  States get propertyListState => _propertyListStates;

  // FILTER LIST
  States _filterListStates = States.init;
  States get filterListState => _filterListStates;

  // CREATE GROUP
  States _createGroupStates = States.init;
  States get createGroupState => _createGroupStates;

  // EDIT GROUP
  States _editGroupStates = States.init;
  States get editGroupState => _editGroupStates;

  // DELETE GROUP
  States _deleteGroupStates = States.init;
  States get deleteGroupState => _deleteGroupStates;

  // LEAVE GROUP
  States _leaveGroupStates = States.init;
  States get leaveGroupState => _leaveGroupStates;

  // CLIENTS LIST
  States _myClientsListStates = States.init;
  States get clientListState => _myClientsListStates;

  // CREATE GROUP DETAILS
  States _createGroupDetailsState = States.init;
  States get groupDetailsState => _createGroupDetailsState;

  // ADD MEMBER
  States _addMemberState = States.init;
  States get addMemberState => _addMemberState;

  // MEMBER LIST
  States _membersListState = States.init;
  States get membersListState => _membersListState;

  // REMOVE MEMBER
  States _removeMemberState = States.init;
  States get removeMemberState => _removeMemberState;

  // My GROUPS
  States _myGroupsState = States.init;
  States get myGroupsState => _myGroupsState;

  // GROUPS POST
  States _groupPostsState = States.init;
  States get groupPoststate => _groupPostsState;

  // DELETE GROUPS POST
  States _deleteGroupPostsState = States.init;
  States get deleteGroupPoststate => _deleteGroupPostsState;

  // SHARE GROUPS POST
  States _shareVideoState = States.init;
  States get shareVideostate => _shareVideoState;

  // No Group Members List
  States _noGroupMembersListState = States.init;
  States get noGroupMembersListState => _noGroupMembersListState;

  // JOINED Group Members List
  States _joinedGroupMembersListState = States.init;
  States get joinedGroupMembersListState => _joinedGroupMembersListState;

  // SAVE UNSAVE VIDEO
  States _saveUnsaveVideoState = States.init;
  States get saveUnsaveVideoState => _saveUnsaveVideoState;

  // SAVE VIDEOS LIST
  States _savedVideoListState = States.init;
  States get savedVideosListState => _savedVideoListState;

  // REPORT USER
  States _reportUserState = States.init;
  States get reportUserState => _reportUserState;

  //ADD REFERRAL
  States _addReferralStates = States.init;
  States get addReferralState => _addReferralStates;

  //Notifications
  States _notificationStates = States.init;
  States get notificationState => _notificationStates;

  //DELETE Notifications
  States _deleteNotificationStates = States.init;
  States get deleteNotificationStates => _deleteNotificationStates;
  //PROPERTY DETAIL
  States _propertyDetailStates = States.init;
  States get propertyDetailStates => _propertyDetailStates;
  // -------------- INIT STATE OF PROVIDER -------------- (STEP 2)------------------//
  initState() {
    //-------- SUBSCRIPTIONS ------//
    _getSubscriptionStates = States.init;
    _buySubscriptionStates = States.init;
    _addReferralStates = States.init;
    // CATEGORY LIST
    _categoryListStates = States.init;

    // PROPERTY LIST
    _propertyListStates = States.init;
    _filterListStates = States.init;
    _propertyDetailStates=States.init;
    // CREATE GROUP
    _createGroupStates = States.init;
    _editGroupStates = States.init;
    _deleteGroupStates = States.init;
    _myClientsListStates = States.init;
    _createGroupDetailsState = States.init;
    _addMemberState = States.init;
    _myGroupsState = States.init;
    _membersListState = States.init;
    _removeMemberState = States.init;
    _groupPostsState = States.init;
    _deleteGroupPostsState = States.init;
    _shareVideoState = States.init;
    _noGroupMembersListState = States.init;
    _saveUnsaveVideoState = States.init;
    _savedVideoListState = States.init;
    _joinedGroupMembersListState = States.init;
    _leaveGroupStates = States.init;

    // REPORT
    _reportUserState = States.init;

    // NOTIFCATION
    _notificationStates = States.init;
    _deleteNotificationStates = States.init;
  }

  //------------------ MODEL VARIABLES AND GETTER SETTER --------------(STEP 3)------------------//
  // USER DATA
  UserModel? _userdata;
  UserModel? get userdata => _userdata!;
// SUBSCRIPTIONS DATA MODEL
  SubscriptionsModel? _subscriptiondata;
  SubscriptionsModel? get subscriptiondata => _subscriptiondata;

  // CATEGORY
  CategoryModel? _categorydata;
  CategoryModel? get categorydata => _categorydata;

  // PROPERTY
  PropertyListModel? _propertydata;
  PropertyListModel? get propertydata => _propertydata;

  // FILTER LIST
  FilterListModel? _filterListPropertydata;
  FilterListModel? get filterListPropertyData => _filterListPropertydata;

  // CLIENTS LIST
  MyClientsModel? _myClientsData;
  MyClientsModel? get myClientsData => _myClientsData;

  // NO GROUP MEMBERS LIST
  NoGroupMembersListModel? _noGroupMembersListData;
  NoGroupMembersListModel? get noGroupMembersListData =>
      _noGroupMembersListData;

  // Create Group Details Model
  CreateGroupDetailsModel? _createGroupDetailsModelData;
  CreateGroupDetailsModel? get creategroupdetailsmodel =>
      _createGroupDetailsModelData;

  // My Groups
  MyGroupModel? _myGroupsModelData;
  MyGroupModel? get myGroupsModelData => _myGroupsModelData;

  // GROUP MEMBER
  GroupMemberModel? _membersListModelData;
  GroupMemberModel? get membersListModelData => _membersListModelData;

  //JOINED GROUP
  JoinedGroupsListModel? _joinedGroupsListModelData;
  JoinedGroupsListModel? get joinedGroupListModelData =>
      _joinedGroupsListModelData;

  // GROUP POSTS
  GroupPostsModel? _groupPostListModelData;
  GroupPostsModel? get groupPostListModelData => _groupPostListModelData;

  // SAVED VIDEOS LIST
  SavedVideosModel? _savedVideosListModelData;
  SavedVideosModel? get savedVideosListModelData => _savedVideosListModelData;

  // SAVED VIDEOS LIST
  NotificationsModel? _notifcationModelData;
  NotificationsModel? get notificationsModelData => _notifcationModelData;

  // PROPERTY DETAIL MODEL
  PropertyDetailModel? _propertyDetailModelData;
  PropertyDetailModel? get propertyDetailModelData => _propertyDetailModelData;
// ----------------- API REQUESTS ------------------- (STEP 4)----------------//
// GET SUBSCRIPTIONS
  getSubscription(SubscriptionsModel? subscriptionsModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _getsubscriptionChangeState(States.loading); //--- (STEP 5) ---//
      Response? response =
          await _coreRepo.subscriptions(subscriptionsModel!.toJson());

      try {
        _subscriptiondata = SubscriptionsModel.fromJson(response?.data);
        print(_subscriptiondata!.toJson());
      } catch (e) {
        Utils.showToast(message: _subscriptiondata!.message.toString());
      }

      _getsubscriptionChangeState(States.success);
    } on DioException catch (_) {
      _getsubscriptionChangeState(States.failure);
    }
  }

// BUY SUBSCRIPTIONS
  buySubscription(Map<String, dynamic>? buySubscriptionModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _buySubscriptionChangeState(States.loading); //--- (STEP 5) ---//
      Response? response =
          await _coreRepo.buySubscriptions(buySubscriptionModel!);

      SharedPreference()
          .setBearerToken(token: response!.data["data"]["user_authentication"]);
      SharedPreference().setUser(user: response.toString());
      _userdata = UserModel.fromJson(response.data);

      Utils.showToast(message: response!.statusMessage.toString());

      _buySubscriptionChangeState(States.success);
    } on DioException catch (_) {
      _buySubscriptionChangeState(States.failure);
    }
  }

// CATEGORY LIST
  getCategoryList(CategoryModel? categoryList) async {
    try {
      print(SharedPreference().getBearerToken());
      _categoryListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.categoryList(categoryList!.toJson());

      try {
        _categorydata = CategoryModel.fromJson(response?.data);
        print(_categorydata!.toJson());
      } catch (e) {
        Utils.showToast(message: _categorydata!.message.toString());
      }

      _categoryListChangeState(States.success);
    } on DioException catch (_) {
      _categoryListChangeState(States.failure);
    }
  }

// PROPERTY LIST
  getPropertyList(PropertyListModel? propertyList) async {
    try {
      print(SharedPreference().getBearerToken());
      _propertyListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.propertyList(propertyList!.toJson());

      try {
        _propertydata = PropertyListModel.fromJson(response?.data);
        print(_propertydata!.toJson());
      } catch (e) {
        Utils.showToast(message: _propertydata!.message.toString());
      }

      _propertyListChangeState(States.success);
    } on DioException catch (_) {
      _propertyListChangeState(States.failure);
    }
  }

// PROPERTY USER LIST
  getUserPropertyList(PropertyListModel? propertyList) async {
    try {
      print(SharedPreference().getBearerToken());
      _propertyListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response =
          await _coreRepo.getUserPropertyList(propertyList!.toJson());

      try {
        _propertydata = PropertyListModel.fromJson(response?.data);
        print(_propertydata!.toJson());
      } catch (e) {
        Utils.showToast(message: _propertydata!.message.toString());
      }

      _propertyListChangeState(States.success);
    } on DioException catch (_) {
      _propertyListChangeState(States.failure);
    }
  }

// FILTER PROPERTY LIST
  getFilterPropertyList(Map<String, dynamic>? getFilterPropertyList) async {
    try {
      print(SharedPreference().getBearerToken());
      _filterListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.filter(getFilterPropertyList!);

      try {
        _filterListPropertydata = FilterListModel.fromJson(response?.data);
        print(_filterListPropertydata!.toJson());
      } catch (e) {
        // _membersListModelData = GroupMemberModel.fromJson(response?.data);
        _filterListChangeState(States.failure);
        Utils.showToast(message: _filterListPropertydata!.message.toString());
      }

      _filterListChangeState(States.success);
    } on DioException catch (_) {
      _filterListChangeState(States.failure);
    }
  }

  // CREATE GROUP
  createGroup(CreateGroupModel createGroupModel) async {
    try {
      _createGroupChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = createGroupModel.toJson();

        if (createGroupModel.groupImage != null) {
          map["group_image"] =
              await dio.MultipartFile.fromFile(map["group_image"]);
        }

        print("sending response" + map.toString());

        Response? response =
            await _coreRepo.createGroup(dio.FormData.fromMap(map));

        _createGroupDetailsModelData =
            CreateGroupDetailsModel.fromJson(response?.data);
        print(_createGroupDetailsModelData!.toJson());
        print(response?.statusMessage);
        _createGroupChangeState(States.success);
      } catch (e) {
        _createGroupChangeState(States.failure);
        _createGroupChangeState(States.init);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _createGroupChangeState(States.failure);
      _createGroupChangeState(States.init);
      Utils.showToast(message: e.message.toString());
    }
  }

  // EDIT GROUP
  editGroup(CreateGroupModel editGroup) async {
    try {
      _editGroupChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = editGroup.toJson();

        if (editGroup.groupImage != null) {
          map["group_image"] =
              await dio.MultipartFile.fromFile(map["group_image"]);
        }

        print("sending response" + map.toString());

        Response? response =
            await _coreRepo.editGroup(dio.FormData.fromMap(map));

        _createGroupDetailsModelData =
            CreateGroupDetailsModel.fromJson(response?.data);
        print(_createGroupDetailsModelData!.toJson());
        _editGroupChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _editGroupChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _editGroupChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // DELETE GROUP
  deleteGroup(Map<String, dynamic>? deletegroup) async {
    try {
      _deleteGroupChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());

        Response? response = await _coreRepo.deleteGroup(deletegroup!);

        _deleteGroupChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _deleteGroupChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _deleteGroupChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // LEAVE GROUP
  leaveGroup(Map<String, dynamic>? leaveGroup) async {
    try {
      _leaveGroupChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());

        Response? response = await _coreRepo.leaveGroup(leaveGroup!);

        _leaveGroupChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _leaveGroupChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _leaveGroupChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

// My Clients LIST
  myClientList(MyClientsModel? myClientsModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _myClientsChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.myClients(myClientsModel!.toJson());

      try {
        _myClientsData = MyClientsModel.fromJson(response?.data);
        print(_myClientsData!.toJson());
      } catch (e) {
        _myClientsChangeState(States.failure);
        Utils.showToast(message: _myClientsData!.message.toString());
      }

      _myClientsChangeState(States.success);
    } on DioException catch (_) {
      _myClientsChangeState(States.failure);
    }
  }

  // ADD MEMBER
  addMember(AddMembermodel? addMember) async {
    try {
      _addMemberChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = addMember;

        print("sending response" + map.toString());

        Response? response = await _coreRepo.addMember(map!.toJson());

        _addMemberChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _addMemberChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _addMemberChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

// MEMBERS LIST
  getMembersList(Map<String, dynamic>? groupMemberModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _membersListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.groupMemberList(groupMemberModel!);

      try {
        _membersListModelData = GroupMemberModel.fromJson(response!.data);
        print(_membersListModelData!.toJson());
      } catch (e) {
        _membersListChangeState(States.failure);
        Utils.showToast(message: _membersListModelData!.message.toString());
      }

      _membersListChangeState(States.success);
    } on DioException catch (_) {
      _membersListChangeState(States.failure);
    }
  }

  // REMOVE MEMBER
  removeMember(Map<String, dynamic>? removeMemberModel) async {
    try {
      _removeMemberChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = removeMemberModel!;

        Response? response = await _coreRepo.removeMember(map);

        _removeMemberChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _removeMemberChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _removeMemberChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

// My Clients LIST
  myGroupList(MyGroupModel? myGroupModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _myGroupsChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.myGroup(myGroupModel!.toJson());

      try {
        _myGroupsModelData = MyGroupModel.fromJson(response?.data);
        print(_myGroupsModelData!.toJson());
      } catch (e) {
        _myGroupsChangeState(States.failure);
        Utils.showToast(message: _myGroupsModelData!.message.toString());
      }

      _myGroupsChangeState(States.success);
    } on DioException catch (_) {
      _myGroupsChangeState(States.failure);
    }
  }

// GROUP POST LIST
  groupPostsList(Map<String, dynamic>? groupPostModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _groupPostsListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.groupPosts(groupPostModel!);

      try {
        _groupPostListModelData = GroupPostsModel.fromJson(response?.data);
        print(_groupPostListModelData!.toJson());
      } catch (e) {
        _groupPostsListChangeState(States.failure);
        Utils.showToast(message: _groupPostListModelData!.message.toString());
      }

      _groupPostsListChangeState(States.success);
    } on DioException catch (_) {
      _groupPostsListChangeState(States.failure);
    }
  }

//JOINT GROUPS LIST
  joinedGroupList(Map<String, dynamic>? joinedGroupsListModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _joinedGroupsListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response =
          await _coreRepo.joinedGroupsList(joinedGroupsListModel!);

      try {
        _joinedGroupsListModelData =
            JoinedGroupsListModel.fromJson(response?.data);
        print(_joinedGroupsListModelData!.toJson());
      } catch (e) {
        _joinedGroupsListChangeState(States.failure);
        Utils.showToast(
            message: _joinedGroupsListModelData!.message.toString());
      }

      _joinedGroupsListChangeState(States.success);
    } on DioException catch (_) {
      _joinedGroupsListChangeState(States.failure);
    }
  }

  // DELETE GROUP POST
  deleteGroupPost(Map<String, dynamic>? deleteGroupPost) async {
    try {
      _deleteGroupPostChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = deleteGroupPost!;

        Response? response = await _coreRepo.deleteGroupPosts(map);

        _deleteGroupPostChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _deleteGroupPostChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _deleteGroupPostChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // ADD REFERRAL
  addReferrral(Map<String, dynamic>? addReferral) async {
    try {
      _addReferralChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = addReferral!;

        Response? response = await _coreRepo.addReferralAuthentication(map);

        _addReferralChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _addReferralChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _addReferralChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // SHARE VIDEO
  shareVideo(Map<String, dynamic>? shareVideo) async {
    try {
      _shareVideoChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = shareVideo!;

        Response? response = await _coreRepo.shareVideo(map);

        _shareVideoChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _shareVideoChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _shareVideoChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

// No Group Members List
  noGroupMembersList(Map<String, dynamic>? myClientsModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _noGourpMembersListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.noGroupMembersList(myClientsModel!);

      try {
        _noGroupMembersListData =
            NoGroupMembersListModel.fromJson(response?.data);
        print(_noGroupMembersListData!.toJson());
      } catch (e) {
        _noGourpMembersListChangeState(States.failure);
        Utils.showToast(message: _noGroupMembersListData!.message.toString());
      }

      _noGourpMembersListChangeState(States.success);
    } on DioException catch (_) {
      _noGourpMembersListChangeState(States.failure);
    }
  }

  // REPORT USER
  reportUser(Map<String, dynamic>? reportUser) async {
    try {
      _reportUserChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = reportUser;

        print("sending response" + map.toString());

        Response? response = await _coreRepo.reportUser(map!);

        _reportUserChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _reportUserChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _reportUserChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // SAVE UNSAVE VIDEO
  saveUnsaveVideo(Map<String, dynamic>? saveUnsaveVideo) async {
    try {
      _saveUnsaveVideoChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());
        var map = saveUnsaveVideo;

        print("sending response" + map.toString());

        Response? response = await _coreRepo.saveUnsaveVideo(map!);

        _saveUnsaveVideoChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _saveUnsaveVideoChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _saveUnsaveVideoChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

// SAVED VIDEOS LIST
  savedVideoLists(Map<String, dynamic>? savedVideosList) async {
    try {
      print(SharedPreference().getBearerToken());
      _saveVideoListChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.savedVideosList(savedVideosList!);

      try {
        _savedVideosListModelData = SavedVideosModel.fromJson(response?.data);
        print(_savedVideosListModelData!.toJson());
      } catch (e) {
        _saveVideoListChangeState(States.failure);
        Utils.showToast(message: _savedVideosListModelData!.message.toString());
      }

      _saveVideoListChangeState(States.success);
    } on DioException catch (_) {
      _saveVideoListChangeState(States.failure);
    }
  }

// NOTIFICATION
  notificationList(NotificationsModel? notification) async {
    try {
      print(SharedPreference().getBearerToken());
      _notifiactionChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.notification(notification);

      try {
        _notifcationModelData = NotificationsModel.fromJson(response?.data);
        print(_notifcationModelData!.toJson());
      } catch (e) {
        _notifiactionChangeState(States.failure);
        Utils.showToast(message: _notifcationModelData!.message.toString());
      }

      _notifiactionChangeState(States.success);
    } on DioException catch (_) {
      _notifiactionChangeState(States.failure);
    }
  }

  // DELETE NOTIFCATION
  deleteNotification(Map<String, dynamic>? deleteNotification) async {
    try {
      _deletenotifiactionChangeState(States.loading); //--- (STEP 5) ---//

      try {
        print(SharedPreference().getBearerToken());

        Response? response =
            await _coreRepo.deleteNotification(deleteNotification!);

        _deletenotifiactionChangeState(States.success);
        print(response?.statusMessage);
      } catch (e) {
        _deletenotifiactionChangeState(States.failure);
        // AppDialogs.showToast(message: _conditionsData!.message.toString());
        print(e);
      }
    } on DioException catch (e) {
      _deletenotifiactionChangeState(States.failure);
      Utils.showToast(message: e.message.toString());
    }
  }

  // MEMBERS LIST
  propertyDetail(Map<String, dynamic>? prpertyDetailModel) async {
    try {
      print(SharedPreference().getBearerToken());
      _propertyDetailChangeState(States.loading); //--- (STEP 5) ---//
      Response? response = await _coreRepo.propertyDetailList(prpertyDetailModel!);

      try {
        _propertyDetailModelData = PropertyDetailModel.fromJson(response!.data);
        print(_propertyDetailModelData!.toJson());
        _propertyDetailChangeState(States.success);
      } catch (e) {
        _propertyDetailChangeState(States.failure);
        Utils.showToast(message: _propertyDetailModelData!.message.toString());
      }

      // _propertyDetailChangeState(States.success);
    } on DioException catch (_) {
      _propertyDetailChangeState(States.failure);
    }
  }

  // -------------------------------- CHANGES NOTIFIER FOR ANY STATE MANAGEMENT--------------------------------//

  //------- GET SUBSCRIPTIONS ---------------//
  _getsubscriptionChangeState(States state) {
    _getSubscriptionStates = state;
    notifyListeners();
  }

  //------- BUY SUBSCRIPTIONS ---------------//
  _buySubscriptionChangeState(States state) {
    _buySubscriptionStates = state;
    notifyListeners();
  }

  //------- CATEGORY LIST ------------------//
  _categoryListChangeState(States state) {
    _categoryListStates = state;
    notifyListeners();
  }

  //------- PROPERTY LIST ------------------//
  _propertyListChangeState(States state) {
    _propertyListStates = state;
    notifyListeners();
  }

  //------- CREATE GROUP ------------------//
  _createGroupChangeState(States state) {
    _createGroupStates = state;
    notifyListeners();
  }

  //------- EDIT GROUP --------------------//
  _editGroupChangeState(States state) {
    _editGroupStates = state;
    notifyListeners();
  }

  //------- DELETE GROUP --------------------//
  _deleteGroupChangeState(States state) {
    _deleteGroupStates = state;
    notifyListeners();
  }

  //------- MY CLIENTS ------------------//
  _myClientsChangeState(States state) {
    _myClientsListStates = state;
    notifyListeners();
  }

  //------- Add Member ------------------//
  _addMemberChangeState(States state) {
    _addMemberState = state;
    notifyListeners();
  }

  //------- Member List ------------------//
  _membersListChangeState(States state) {
    _membersListState = state;
    notifyListeners();
  }

  //------- REMOVE MEMBER ------------------//
  _removeMemberChangeState(States state) {
    _removeMemberState = state;
    notifyListeners();
  }

  //------- MY GROUPS ------------------//
  _myGroupsChangeState(States state) {
    _myGroupsState = state;
    notifyListeners();
  }

  //------- GROUP POSTS ------------------//
  _groupPostsListChangeState(States state) {
    _groupPostsState = state;
    notifyListeners();
  }

  //-------DELETE GROUP POSTS ------------------//
  _deleteGroupPostChangeState(States state) {
    _deleteGroupPostsState = state;
    notifyListeners();
  }

  //------- SHARE VIDEO ------------------//
  _shareVideoChangeState(States state) {
    _shareVideoState = state;
    notifyListeners();
  }

  //------- JOINED GROUPS LIST ------------------//
  _joinedGroupsListChangeState(States state) {
    _joinedGroupMembersListState = state;
    notifyListeners();
  }

  //------- NO GROUP MEMBERS LIST ------------------//
  _noGourpMembersListChangeState(States state) {
    _noGroupMembersListState = state;
    notifyListeners();
  }

  //------- REPORT USER ------------------//
  _reportUserChangeState(States state) {
    _reportUserState = state;
    notifyListeners();
  }

  //------- SAVE UNSAVE VIDEO USER ------------------//
  _saveUnsaveVideoChangeState(States state) {
    _saveUnsaveVideoState = state;
    notifyListeners();
  }

  //------- SAVE VIDEO LIST USER ------------------//
  _saveVideoListChangeState(States state) {
    _savedVideoListState = state;
    notifyListeners();
  }

  _addReferralChangeState(States state) {
    _addReferralStates = state;
    notifyListeners();
  }

  _filterListChangeState(States state) {
    _filterListStates = state;
    notifyListeners();
  }

  _notifiactionChangeState(States state) {
    _notificationStates = state;
    notifyListeners();
  }

  _deletenotifiactionChangeState(States state) {
    _deleteNotificationStates = state;
    notifyListeners();
  }
  _propertyDetailChangeState(States state) {
    _propertyDetailStates = state;
    notifyListeners();
  }

  _leaveGroupChangeState(States state) {
    _leaveGroupStates = state;
    notifyListeners();
  }
}
