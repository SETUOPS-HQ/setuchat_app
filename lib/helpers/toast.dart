import '../common/custom_toast.dart';

final class ToastUtil {
  ToastUtil._();

  static void showErrorMessage({required String message, String? title}) {
    customToastMessage(title ?? "Warning", message);
  }

  static void showSuccessMessage(String message) {
    customToastMessage("Successful", message);
  }
}

