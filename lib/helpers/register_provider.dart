import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';

import '../features/splash/view_models/splash_view_model.dart';
import 'di.dart';

List<SingleChildWidget> providers = [
  ChangeNotifierProvider<SplashViewModel>(create: (_) => locator<SplashViewModel>()),
];