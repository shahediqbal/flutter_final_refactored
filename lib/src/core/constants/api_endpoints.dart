/// API endpoint constants
class ApiEndpoints {
  // Auth endpoints
  static const String login = 'Auth/Login';
  static const String logout = 'Auth/Logout';
  static const String getOtp = 'Auth/GetOtp';
  static const String verifyOtp = 'Auth/VerifyOtp';
  static const String updateProfile = 'Auth/UpdateProfile';
  static const String refreshToken = 'Auth/RefreshToken';
  static const String updatePassword = 'User/ChangePassword';

  // Task endpoints
  static const String getTasks = 'Task/GetTasks/{page}/{pageSize}';
  static const String getTaskDetails = 'Task/GetTaskDetails/';
  static const String declareTaskStart = 'Task/DeclareTaskStart/';
  static const String declareTaskCompletion = 'Task/DeclareTaskCompletion/';
  static const String declareTaskCancelled = 'Task/DeclareTaskCancelledAsync';

  // Transportation endpoints
  static const String addTransportation = 'Task/AddTaskTransportation/';
  static const String updateTransportation = 'Task/UpdateTaskTransportation/';
  static const String deleteTransportation = 'Task/DeleteTaskTransportation/';
  static const String reachLocation = 'Task/AddTransportationEndLocation/';

  // Location endpoints
  static const String getLocations = 'Location/GetLocations';

  // Vehicle endpoints
  static const String getVehicles = 'Task/GetVehicles';

  // Checklist endpoints
  static const String declareChecklistCompletion =
      'Task/DeclareChecklistCompletion';
}
