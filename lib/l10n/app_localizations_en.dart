// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get settingsTitle => 'Settings';

  @override
  String get appearance => 'Appearance';

  @override
  String get changeLang => 'Language';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeSub => 'Change app theme';

  @override
  String get account => 'Account';

  @override
  String get changePass => 'Change Password';

  @override
  String get info => 'Information';

  @override
  String get about => 'About App';

  @override
  String get dangerZone => 'Danger Zone';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get deleteAccountSub => 'Permanently delete data';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get delete => 'Delete';

  @override
  String get successDelete => 'Account deleted successfully.';

  @override
  String get successPass => 'Password changed successfully.';

  @override
  String get errorOldPass => 'Incorrect old password.';

  @override
  String get passOld => 'Old Password';

  @override
  String get passNew => 'New Password';

  @override
  String get passConfirm => 'Confirm New Password';

  @override
  String get required => 'Required';

  @override
  String get minChar => 'Min 6 characters';

  @override
  String get passMismatch => 'Passwords do not match';

  @override
  String get dashboard => 'Dashboard';

  @override
  String get totalBalance => 'Your Total Balance';

  @override
  String get income => 'Income';

  @override
  String get expense => 'Expense';

  @override
  String get transactionHistory => 'Transaction History';

  @override
  String get noTransactions => 'No transactions yet.\nClick + button to add.';

  @override
  String get transactionDeleted => 'Transaction deleted successfully';

  @override
  String get logoutConfirmTitle => 'Confirm Logout';

  @override
  String get logoutConfirmMsg => 'Are you sure you want to logout?';

  @override
  String get yesLogout => 'Yes, Logout';

  @override
  String get deleteConfirmTitle => 'Confirm Delete';

  @override
  String deleteConfirmMsg(String label) {
    return 'Are you sure you want to delete transaction \"$label\"?';
  }

  @override
  String get addTransaction => 'Add New Transaction';

  @override
  String get editTransaction => 'Edit Transaction';

  @override
  String get typeTrans => 'Transaction Type';

  @override
  String get category => 'Category';

  @override
  String get categoryEmpty => 'Category cannot be empty';

  @override
  String get amount => 'Amount';

  @override
  String get amountEmpty => 'Amount cannot be empty';

  @override
  String get invalidNumber => 'Enter a valid number';

  @override
  String get descOptional => 'Description (Optional)';

  @override
  String get date => 'Date';

  @override
  String get saveTrans => 'Save Transaction';

  @override
  String get saving => 'Saving...';

  @override
  String get typeIncome => 'Income';

  @override
  String get typeExpense => 'Expense';

  @override
  String get editProfile => 'Edit Profile';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailNotFound => 'Email not found';

  @override
  String get fullNameLabel => 'Full Name';

  @override
  String get fullNameHint => 'Enter your full name';

  @override
  String get fullNameEmpty => 'Name cannot be empty';

  @override
  String get phoneLabel => 'Phone Number';

  @override
  String get phoneHint => 'e.g. 08123456789';

  @override
  String get phoneEmpty => 'Phone cannot be empty';

  @override
  String get saveChanges => 'Save Changes';

  @override
  String get profileUpdated => 'Profile updated successfully!';

  @override
  String get profileUpdateFail => 'Failed to update profile. Try again.';

  @override
  String get errorUserId => 'Error: User ID not found.';

  @override
  String get loginTitle => 'Welcome Back';

  @override
  String get loginSubtitle => 'Please sign in to continue';

  @override
  String get emailHint => 'Enter your email address';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordHint => 'Enter your password';

  @override
  String get loginButton => 'Sign In';

  @override
  String get noAccount => 'Don\'t have an account?';

  @override
  String get registerHere => 'Register Now';

  @override
  String get invalidEmailFormat => 'Invalid email format!';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters!';

  @override
  String get invalidCredentials => 'Invalid email or password!';

  @override
  String get accountInactive => 'Your account is not active.';

  @override
  String get loginError => 'An error occurred during login.';

  @override
  String get registerTitle => 'Create Account';

  @override
  String get registerSubtitle => 'Sign up to get started';

  @override
  String get confirmPasswordLabel => 'Confirm Password';

  @override
  String get confirmPasswordHint => 'Repeat your password';

  @override
  String get registerButton => 'Sign Up';

  @override
  String get haveAccount => 'Already have an account?';

  @override
  String get loginHere => 'Sign In';

  @override
  String get fillAllFields => 'All fields are required!';

  @override
  String get registerSuccess => 'Registration successful! Please login.';

  @override
  String get registerFailed => 'Registration failed. Try again.';

  @override
  String get menuHome => 'Home';

  @override
  String get menuProfile => 'Profile';

  @override
  String get menuSettings => 'Settings';

  @override
  String get menuLogout => 'Logout';
}
