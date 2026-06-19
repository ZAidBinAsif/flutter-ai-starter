import 'package:ai_first_developer_workspace/core/errors/result.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Result returns success branch when value is Success', () {
    const result = Success<int, String>(3);

    final message = result.when(
      success: (value) => 'value $value',
      err: (failure) => failure,
    );

    expect(message, 'value 3');
  });

  test('Result returns error branch when value is Err', () {
    const result = Err<int, String>('network');

    final message = result.when(
      success: (value) => 'value $value',
      err: (failure) => failure,
    );

    expect(message, 'network');
  });
}
