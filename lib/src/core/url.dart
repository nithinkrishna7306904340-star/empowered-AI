class Url {
  static String baseUrl =
      // 'https://wallace-telephony-web-assignment.trycloudflare.com';
      'https://spend-export-aluminium-penguin.trycloudflare.com';
  // 'http://18.206.215.68';

  static String login = 'auth/login';

  //getCourses
  static String getNewcourses = 'courses/';
  static String getMyprofile = 'profile/me';

  //registration
  static String registeration = 'auth/register';
  static String verifyregistration = 'auth/verify-otp';

  //forgotpassword
  static String forgotpasswordreq = 'auth/forgot-password';
  static String resetpasswordreq = 'auth/reset-password';

  static String refresh = "auth/refresh";

  static String questions(String courseId) {
    return 'courses/$courseId/test/start';
  }

  static String submit = "courses/test/submit";

  static String dashboard = "analytics/dashboard";

  static String enrollCourse(String courseId) {
    return 'courses/$courseId/enroll';
  }

  static String requestPayment = "payment/create-order";
}
