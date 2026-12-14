import 'package:flutter_test/flutter_test.dart';
import 'package:search_lift/controllers/search_lift_controller.dart';


class User {
  final String name;
  final String email;

  User(this.name, this.email);
}

void main() {
  test('searches across multiple fields', () {
    final users = [
      User('Sakshi', 'sakshi@gmail.com'),
      User('John', 'john@gmail.com'),
    ];

    final controller = SearchLiftController<User>(
      items: users,
      searchableFields: [(u) => u.name, (u) => u.email],
    );

    final result = controller.search('sak');

    expect(result.length, 1);
    expect(result.first.name, 'Sakshi');
  });
}
