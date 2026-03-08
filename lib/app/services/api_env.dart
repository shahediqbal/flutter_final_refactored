class ApiUrl {
  static const String _env =
      String.fromEnvironment('ENV', defaultValue: 'staging');

  final String baseUrl = _env == 'production'
      ? 'https://api.tradezentrum.com/api/'
      : 'https://octopi.algologix.com.bd/api/';

  // Uncomment for local development:
  // final String baseUrl = "http://localhost:5000/api/";

  final String signInUrl = "Auth/Login";
  final String updatePasswordUrl = "User/ChangePassword";
  final String getTasks = "Task/GetTasks/${0}/${-1}";
  final String declearTaskStart = "Task/DeclareTaskStart/";
  final String getTaskDetails = "Task/GetTaskDetails/";
  final String addTransportation = "Task/AddTaskTransportation/";
  final String updateTransportation = "Task/UpdateTaskTransportation/";
  final String deleteTransportation = "Task/DeleteTaskTransportation/";
  final String reachLocation = "Task/AddTransportationEndLocation/";
  final String getLocations = "Location/GetLocations";
  final String getVehiclesList = 'Task/GetVehicles';
  final String declearCheckListCompletion = "Task/DeclareChecklistCompletion";
  final String getOtp = "Task/InsertTaskOTPRequestInfo";
  final String verityOtp = "Task/VerifyDeliveryOtp";
  final String returnTask = "Task/DeclareTaskCancelledAsync";
  final String taskAccomplish = 'Task/DeclareTaskCompletion/';
}
