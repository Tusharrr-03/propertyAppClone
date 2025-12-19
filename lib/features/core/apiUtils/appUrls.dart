class AppUrls{
  static const String baseUrl = "http://124.123.40.6/api/";
  static const String loginUrl = baseUrl + "Auth/request-otp";
  static const String verifyOtpUrl = baseUrl + "Auth/verify-otp";
  static const String createUserUrl = baseUrl + "Account/SaveUser";
  static const String createBranchUrl = baseUrl + "Property/SaveBranchProperty";
  static const String getCityUrl = baseUrl + "Shared/GetAppConfiguration?configurationType=city";
  static const String getPgHostelUrl = baseUrl + "Shared/GetAppConfiguration?configurationType=pg_hostel_type";
  static const String getPropertyTypeUrl = baseUrl + "Shared/GetAppConfiguration?configurationType=property_type";
  static const String getDashBoardUrl = baseUrl + "Property/GetBranchProperty";
  static const String getFloorUrl = baseUrl + 'Property/GetFloorNo';
  static const String getRoomStatusUrl = baseUrl + 'Shared/GetAppConfiguration?configurationType=room_status';
  static const String getBuildingOverViewUrl = baseUrl + 'Property/GetBuildingOverview';
}