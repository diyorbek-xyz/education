import 'package:education/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';

Future<void> initializeDependencies() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
}
