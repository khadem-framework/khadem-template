import '../models/user.dart';
import 'package:khadem/database/orm.dart';

class UserObserver extends ModelObserver<User> {
  @override
  void creating(User model) {
    print('A new user is being created: ${model.email}');
  }

  @override
  void saving(User model) {
    print('A user is being saved: ${model.email}');
  }
}
