/// Fixed UI labels and validation messages for authentication screens.
abstract final class AuthStrings {
  static const String appTitle = 'Taskly';

  // Login
  static const String loginTitle = 'Welcome Back';
  static const String loginSubtitle = 'Sign in to stay on top of your tasks.';
  static const String emailLabel = 'Email Address';
  static const String emailShortLabel = 'Email';
  static const String emailHint = 'Enter your email';
  static const String passwordLabel = 'Password';
  static const String passwordHint = 'Enter your password';
  static const String forgotPassword = 'Forgot Password?';
  static const String loginButton = 'Login';
  static const String noAccount = "Don't have an account? ";
  static const String signUp = 'Sign up';

  // Register
  static const String registerTitle = 'Create Account';
  static const String registerSubtitle =
      'Start organizing your tasks and make every day count.';
  static const String fullNameLabel = 'Full Name';
  static const String fullNameHint = 'Enter your name';
  static const String createPasswordHint = 'Create a password';
  static const String passwordRequirement =
      'Password must contain at least 6 characters.';
  static const String alreadyHaveAccount = 'Already have an account?';

  // Forgot password
  static const String forgotPasswordTitle = 'Forgot Password';
  static const String forgotPasswordSubtitle =
      'Enter your email address and we will send you a link to reset your password.';
  static const String sendResetLink = 'Send Reset Link';
  static const String resetEmailSent =
      'Password reset email sent successfully.';

  // Profile
  static const String profileTitle = 'My Profile';
  static const String noAuthenticatedUser = 'No authenticated user';
  static const String defaultUserName = 'Taskly User';
  static const String fallbackUserName = 'User';
  static const String fallbackInitial = 'U';
  static const String memberBadge = 'Taskly Member';
  static const String accountInformation = 'Account Information';
  static const String displayName = 'Display Name';
  static const String notSet = 'Not set';
  static const String notAvailable = 'Not available';
  static const String emailVerification = 'Email Verification';
  static const String verified = 'Verified';
  static const String notVerified = 'Not verified';
  static const String logout = 'Logout';
  static const String signingOut = 'Signing out...';
  static const String profileTooltip = 'Profile';
  static const String logoutTooltip = 'Logout';
  static const String profileLoadErrorPrefix = 'Failed to load profile: ';
  static const String genericErrorPrefix = 'حدث خطأ: ';

  // Validation
  static const String emptyNameError = 'Please enter your name.';
  static const String shortNameError = 'Name must be at least 2 characters.';
  static const String emptyEmailLogin = 'Please enter your email';
  static const String invalidEmailLogin = 'Please enter a valid email';
  static const String emptyEmail = 'Please enter your email.';
  static const String invalidEmail = 'Please enter a valid email.';
  static const String emptyPasswordLogin = 'Please enter your password';
  static const String emptyPassword = 'Please enter a password.';
  static const String shortPasswordError =
      'Password must be at least 6 characters.';
}
