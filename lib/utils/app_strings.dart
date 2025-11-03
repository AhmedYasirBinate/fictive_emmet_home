// import 'package:receipt/utils/assets_paths.dart';

import 'package:emmet/utils/assets_paths.dart';
import 'package:flutter/material.dart';

class AppStrings {
  static GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
  static const String MM_DD_YYYY_FORMAT = 'MM/dd/yyyy';

  //Web View Url
  static const String WEB_VIEW_URL = "https://www.lipsum.com/";

  static const List<String> DRAWER_TITLE_LIST = [
    AppStrings.HOME,
    AppStrings.MY_CLIENTS,
    AppStrings.TERMS_AND_CONDITIONS,
    AppStrings.PRIVACY_POLICY,
  ];
  static const List<String> DRAWER_ICONS_LIST = [
    AssetPaths.HOME_DRAWER_ICON,
    AssetPaths.MY_CLIENT_DRAWER_ICON,
    AssetPaths.MY_CLIENT_DRAWER_ICON,
    AssetPaths.MY_CLIENT_DRAWER_ICON,
    // AssetPaths.GROUP_ICON,
  ];
  static const List<String> CLIENT_DRAWER_TITLE_LIST = [
    AppStrings.HOME,
    AppStrings.SAVED_VIDEO,

    AppStrings.GROUPS,
    // AppStrings.MY_PROFILE,
    // AppStrings.GROUPS,

    AppStrings.TERMS_AND_CONDITIONS,
    AppStrings.PRIVACY_POLICY,
  ];
  static const List<String> CLIENT_DRAWER_ICONS_LIST = [
    AssetPaths.HOME_DRAWER_ICON,
    AssetPaths.SAVED_VIDEO_ICON,

    AssetPaths.GROUP_ICON,

    AssetPaths.MY_CLIENT_DRAWER_ICON,
    AssetPaths.MY_CLIENT_DRAWER_ICON,
    // AssetPaths.USER_ICON,
  ];

  // static const List<String> USER_DRAWER_TITLE_LIST = [
  //   AppStrings.HOME,
  //   "TRANSACTION_LOG",
  //   "REMINDERS",
  // ];
  static List<String> userimageList = [
    AssetPaths.USER_IMAGE,
    AssetPaths.USER_IMAGE1,
    AssetPaths.USER_IMAGE2,
    AssetPaths.USER_IMAGE,
    AssetPaths.USER_IMAGE1,
    AssetPaths.USER_IMAGE2,
  ];
  static List<String> groupnameList = [
    "Bungalows",
    "Appartments",
    "Villa",
    "Bungalows",
    "Appartments",
    "Villa"
  ];
  static List<String> clientnameList = [
    JOHN_SMITH,
    SARA_SMITH,
    JAMES,
    MICHEAL,
    JASON_SMITH,
    ADAM
  ];

  // Dummy Data
  static const JOHN_SMITH = 'John Smith';
  static const SARA_SMITH = 'Sara Smith';
  static const JAMES = 'James';
  static const MICHEAL = 'Micheal';
  static const JASON_SMITH = 'Jason Smith';
  static const ADAM = 'Adam';
  static const JOHN = 'John';
  static const ROY = 'Roy';
  static const ANDROID = 'android';
  static const IOS = 'ios';
  static const ROBERT_FOX = 'Robert Fox';
  static const DUMMY_EMAIL = 'john.smith@email.com';
  static const DUMMY_DATE = '06 October 2023';
  static const DUMMY_TIME = '6:10 PM';
  static const ABC_COMPANY = 'ABC Company';
  static const LOREM_COMPANY = 'Lorem ipsum Company';
  static const LOREM_IPSUM = 'Lorem ipsum';
  static const LOREM_IPSUM_DOLOR = 'Lorem Ipsum Dolor';
  static const _$_50 = '\$50.00';
  static const _$_10 = '\$10.00';
  static const DUMMY_NUMBER = '+1(234) 567-8910';
  static const DUMMY_LINK = 'https://www.domain.com';
  static const LOREM_IPSUM_RECEIPT = 'Lorem Ipsum Receipt';
  static const LOREM_IPSUM_TEXT =
      'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.';
  static const LOREM_IPSUM__SHORT_TEXT = 'Lorem ipsum dolor sit amet';

  // static const ARE_YOUR_SURE_DELETE_POST =
  //     'Are you sure you want to\n delete this post?';

  // static const ARE_YOUR_SURE_DELETE_RECEIPT =
  //     'Are you sure you want to\n delete this Receipt?';
  // static const ARE_YOUR_SURE_DELETE_EMPLOYEE =
  //     'Are you sure you want to\n remove this Employee?';

  //Role
  static const PLEASE_SELECT_YOUR_ROLE = "Please Select your Role";
  static const CONTINUE_AS_AGENT = "Continue as Agent";
  static const CONTINUE_AS_CLIENT = "Continue as Client";

  //PreLogin
  static const PRE_LOGIN = 'Pre-Login';
  static const SIGN_IN_WITH_PHONE_NUMBER = 'Sign-in with Phone Number';
  static const SIGN_IN_WITH_EMAIL_ADDRESS = 'Sign-in with Email Address';
  // static const SIGN_IN = 'Sign In';
  static const SIGN_IN_WITH_GOOGLE = 'Sign-in with Google';
  static const SIGN_IN_WITH_APPLE = 'Sign-in with Apple';
  // static const SIGN_IN_AS_EMPLOYEE = 'Sign-In as an Employee';
  // static const OR = 'OR';
  // static const DELETE = 'Delete';

  //Agreement

  static const BY_SIGNING = "By sign-in, you agree to our \n";
  static const AND = " and ";
  static const TERMS_AND_CONDITIONS = 'Terms & Conditions';
  static const PRIVACY_POLICY = "Privacy Policy";

  //login

  // static const WELCOME_BACK = 'Welcome Back!';
  static const SIGN_IN_WITH_EMAIL = 'Sign In with Email';
  static const SIGN_IN_WITH_NUMBER = 'Sign In with Phone';
  // static const PLEASE_SIGN_IN = 'Please Sign-in to your account';
  // static const PHONE_NUMBER = 'Phone Number';
  // static const WELCOME = 'Welcome Back!';
  static const EMAIL_FIELD = 'Email';
  static const PHONE_FIELD = 'Phone';
  static const EMAIL_BUTTON = 'Continue';
  // static const PASSWORD = 'Password';
  // static const INVALID_PHONE = 'Phone number is Invalid';

  //OTP Verification

  static const CONTINUE_BUTTON = 'Continue';
  static const VERIFICATION = 'Verification';
  // static const PLEASE_VERIFY_YOUR_AC = 'Please Verify Your Account';
  static const WE_SEND_A_SIX_DIGIT =
      'We send you a six-digit verification code to verify your account ';
  static const RESEND = 'Resend';
  static const DONT_RECEIVE_THE_CODE = "Don't Received the code? ";

  //Complete Profile
  static const CREATEG_PROFILE = 'Create Profile';
  static const UPLOAD_YOUR_IMAGE = 'Upload Your Image';

  //Complete Profile
  static const EDIT_PROFILE = 'Edit Profile';
  static const REMOVE = 'Remove';
  static const CANCEL = 'Cancel';
  static const ADD_NEW_MEMBER = 'Add new member';
  static const ADD_MEMBER = 'Add Members';
  static const ADD_CLIENT = 'Add Clients';

  // static const CREATEG_PROJECT = 'Create Project';
  // static const EDIT_PROJECT = 'Edit Project';
  // static const DELETE_PROJECT = 'Delete Project';
  // static const ADD_ASSIGNEE = 'Add Assignee';
  static const FIRST_NAME = 'First Name';
  static const FULL_NAME = 'Full Name';
  static const LAST_NAME = 'Last Name';
  static const PHONE_NUMBER = 'Phone Number';
  static const BIO = 'Bio';
  static const APARTMENT = 'Apartment';
  static const LOCATION = 'Location';
  static const CONTINUE = 'Continue';
  static const CREATE = 'Create';
  // static const COMPANY_NAME = 'Company Name';
  // static const WEBSITE_LINK = 'Website Link';
  // static const UPLOAD_DOCUMNET = 'Upload Document';
  // static const EDIT_EMPLOYEE_PROFILE = 'Edit Employee Profile';
  // static const CHNAGE_EMPLOYEE_IMAGE = 'Change Employee Image';
  // static const CREATE_EMPLOYEE_PROFILE = 'Create Employee Profile';

  //Subscription
  static const SUBSCRPTION = 'Subscription';
  static const BASIC_PLAN = 'Basic Plan';
  static const BUY_NOW = 'Buy Now';
  static const START_7_DAYS_TRAIL = 'Start 7 Days Trail';
  static const TAX = 'Tax';
  static const TOTAL = 'Total';
  static const PROCEED_PAYMENT = 'Proceed Payment';

  //Payment
  static const SELECT_PAYMENT = 'Select Payment';
  static const ADD_NEW_CARD = 'Add New Card';
  static const PAY_NOW = 'Pay Now';

  // Add Card
  // static const ADD_NEW_CARD = 'Add New Card';
  static const CARD_HOLDER_NAME = 'Card Holder Name';
  static const SAVE_CARD_DETAILS = 'Save Card Details';
  static const CARD_NUMBER = 'Card Number';
  static const EXP_DATE = 'Exp Date';
  static const CVV = 'CVV';

  // static const START_7_DAYS_TRAIL = 'Start 7 Days Trail';
  // static const TAX = 'Tax';
  // static const TOTAL = 'Total';
  // static const PROCEED_PAYMENT = 'Proceed Payment';

  //Drawer Screen
  static const HOME = 'Home';
  static const MY_CLIENTS = 'My Clients';
  static const MY_PROFILE = 'My Profile';
  static const PROFILE = 'Profile';
  static const GROUPS = 'Groups';
  static const SETTINGS = 'Settings';
  static const SETTING = 'Setting';
  static const LOGOUT = 'Logout';
  // static const EDIT_RECEIPT = 'Edit Receipt';
  // static const EDIT_THREAD = 'Edit Thread';
  // static const CHANGE_PROFILE_IMAGE = 'Change Profile Image';
  // static const CHANGE_BUSINESS_PROFILE = 'Change Business Profile';
  // static const TRANSACTION_LOG = 'Transaction Log';
  // static const NOTIFICATION = 'Notification';
  // static const REMINDERS = 'Reminders';
  // static const BUY_NOW = 'Buy Now';
  // static const SKIP = 'Skip';
  // static const MONTHLY = 'Monthly';

  // Search Results
  static const SEE_MORE = 'See More';
  static const CATEGORY = 'Category';
  // static const PROJECT = 'Project';
  // static const CONSTRUCTION = 'Construction';
  // static const START_DATE = 'Start Date';
  // static const ASSIGNEE = 'Assignee';

  // Filter SCREEN
  static const SEARCH_BY_FILTER = 'Search by Filter';
  static const DATE = 'Date';
  static const STATE = 'State';
  static const CITY = 'City';
  static const REGION = 'Region';
  static const SHOW_RESULT = 'Show Result';
  // static const ASSIGNEE = 'Assignee';

  // HOME SCREEN
  static const SEARCH = 'Search';
  static const SHARE = 'Share';
  static const SHARE_TO_GROUP = 'Share to Groups';
  static const SHARE_TO_CLIENT = 'Share to Client';
  // static const PROJECT = 'Project';
  // static const CONSTRUCTION = 'Construction';
  // static const START_DATE = 'Start Date';
  // static const ASSIGNEE = 'Assignee';

  // Share to Groups
  static const BUNGALOWS = 'Bungalows';
  static const APARTMENTS = 'Apartments';
  static const VILLA = 'Villa';
  static const SHARE_NOW = 'Share Now';
  static const EDIT_GROUP = 'Edit Group';
  static const DELETE_GROUP = 'Delete Group';
  static const ADD = 'Add';

  static const ARE_YOUR_SURE_DELETE_REMINDER =
      'Are you sure you want to\n delete this reminder?';
  static const ARE_YOUR_SURE_REMOVE_MEMBER =
      'Are you sure you want to\n remove this member?';
  static const ARE_YOUR_SURE_DELETE_GROUP =
      'Are you sure you want to\n delete this Group?';
  static const DO_YOU_WANT_TO_EXIT_AN_APP = 'Do you want to exit an app?';
  static const DO_YOU_WANT_TO_LOGOUT = 'Do you want to Logout?';

  // Add Clients
  static const SEARCH_MEMBER = 'Search Member';
  static const CREATE_GROUP = 'Create Group';
  static const GROUP_MEMBER = 'Group Members';
  static const LEAVE_GROUP = 'Leave Group';
  static const DELETE_VIDEO = 'Delete Video';
  static const SAVE_VIDEO = 'Save Video';
  static const UNSAVE_VIDEO = 'Unsave Video';
  static const SAVED_VIDEO = 'Saved Videos';
  static const ARE_YOUR_SURE_DELETE_VIDEO =
      'Are you sure you want to\n delete this Video?';
  static const SAVE = 'Save';
  // static const COMPANY_LINK = 'Company Name';
  // static const DOCUMENT = 'Document';
  // static const MESSAGE = 'Message';

  //My Profile
  static const INVITE_CLIENTS = 'Invite Clients';
  static const VIEW_PROFILE = 'View Profile';
  static const CLIENTS_PROFILE = "Client's Profile";
  static const AGENT_PROFILE = 'Agent Profile';
  static const REPORT_JOHNS = "Report John's";
  static const WHY_DO_YOU_WANT_TO_REPORT = 'Why do you want to report?';
  static const SUBMIT = 'Submit';

  //Settings
  static const NOTIFICATIONS = 'Notifications';
  static const CARD_DETAILS = 'Card Details';
  // static const FAQS = "FAQ's";
  static const DELETE_ACCOUNT = 'Delete Account';
  static const DELETE = 'Delete';
  static const EXIT = 'Exit';
  static const ARE_YOUR_SURE_DELETE =
      'Are you sure you want to\n delete your account?';

  // Account Details
  static const APPLE_PAY = 'Apple Pay';
  static const GOOGLE_APY = 'Google Pay';
  static const DUMMY_CARD_NUMBER = '**** **** **** 4582';

// Notifications
  static const TODAT = 'Today';
  static const MARKED_ALL = 'Marked all as Read';
  static const YESTERDAY = 'Yesterday';
  static const MIN_AGO = 'min ago';

  // // Employee Profile
  // static const EMPLOYEE_PROFILE = 'Employee Profile';
  // static const FULL_NAME = 'Full Name';
  static const EMAIL_ADDRESS = 'Email Address';
  // static const DESIGNATION = 'Designation';
  // static const PLUMBER = 'Plumber';

  // // Receipt Details
  // static const RECEIPT_DETAILS = 'Receipt Details';
  // static const PROPERTY_MANAGER = 'Property Manager';
  // static const STORE_NAME = 'Store Name';
  // static const PRODUCT = 'Product';
  // static const QUANTITY = 'Quantity';
  // static const COST = 'Cost';
  // static const TAX = 'Tax';
  // static const EXTRA_ITEM = 'Extra Items';
  // static const TOTAL_COST = 'Total Cost';

  // //Transaction Logs
  // static const DAY = 'Day';
  // static const WEEK = 'Week';
  // static const MONTH = 'Month';
  // static const TRANSACTION_LOGS = 'Transaction Logs';
  // static const CASH = 'Cash';

  // // Chat Screen
  // static const TYPE_MESSAGE = 'Type Message';
  // static const TYPES_RECEIPT = 'Types of Receipt';

  // // Pop Up
  // static const SHARE = 'Share';
  // static const DOWNLOAD = 'Download';
  // static const ADD_NEW_REMINDER = 'Add New Reminder';
  // static const ADD_NEW_CARD = 'Add New Card';
  // static const ADD_REMINDER = 'Add Reminder';
  // static const ADD = 'Add';
  // static const SAVE_REMINDER = 'Save Reminder';

  // //Reminder Details
  // static const REMINDER_DETAIL = 'Reminder Details';
  // static const DESCRIPTION = 'Description';
  // static const EDIT_REMINDER = 'Edit Reminder';
  // static const DELETE_REMINDER = 'Delete Reminder';
  // static const DELETE_THREAD = 'Delete Thread';
  // static const SEARCH_REMINDER = 'Search reminder...';

  // //Add Reminder
  // static const DATE = 'Date';
  // static const TIME = 'Time';
  // static const TITLE = 'Title';
  // static const CANCEL = 'Cancel';

  // // Search by Filter
  // static const SEARCH_BY_FILTER = 'Search by Filter';
  // static const PAID = 'Paid';
  // static const UNPAID = 'Unpaid';
  // static const CASH_PAYMENT = 'Cash Payments';
  // static const SEARCH = 'Search';

  // //Create thread
  // static const CREATE_THREAD = 'Create Thread';
  // static const CREATE_RECEIPT = 'Create Receipt';
  // static const REPAIR = 'Repair';
  // static const REPLACE = 'Replace';

  // static const HEY_LOREM = 'Hey Lorem';
  // static const WELCOMEHOME = 'Welcome to the App!';
  // static const EMPLOYEE = 'Employee';
  // static const VIEW_ALL = 'View All';
  // static const LEAH_HORTON = 'Leah Horton';
}
