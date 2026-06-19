# Mocking guidelines

Align with `.cursor/rules/testing.mdc`.

## Use fakes (preferred) for code you own

Hand-written fakes/stubs for repositories injected into ViewModels:

```dart
class FakeAuthRepository implements AuthRepository {
  bool signedIn = false;

  @override
  Future<Result<User, Failure>> currentUser() async =>
      signedIn ? Success(User(id: 'u1')) : const Err(Failure.notFound());
}
```

## Use Mockito for external I/O only

Mock **dio**, **SupabaseClient**, or other third-party boundaries in repository/service tests — not your own ViewModels or repositories.

```dart
@GenerateNiceMocks([MockSpec<Dio>()])
import 'item_api_service_test.mocks.dart';

when(mockDio.get('/items')).thenAnswer(
  (_) async => Response(
    requestOptions: RequestOptions(path: '/items'),
    statusCode: 200,
    data: [{'id': '1'}],
  ),
);
```

Use the `generate-mocks` skill for `@GenerateNiceMocks` + `build_runner`.

## notifyListeners

Optional listener — verify the signal fired, not business rules:

```dart
var notified = false;
vm.addListener(() => notified = true);
await vm.load();
expect(notified, isTrue);
```

## Do not

- Mock internal collaborators to test implementation details
- Use `thenReturn` for async stubs — use `thenAnswer((_) async => ...)`
- Hit prod Supabase or real APIs in tests
