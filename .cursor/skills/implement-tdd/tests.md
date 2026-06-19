# TDD examples (Flutter/Dart)

## ViewModel unit test (fake repository)

```dart
class FakeItemRepository implements ItemRepository {
  Result<List<Item>, Failure>? nextResult;

  @override
  Future<Result<List<Item>, Failure>> fetchItems() async =>
      nextResult ?? const Success([]);
}

test('exposes items when repository succeeds', () async {
  final repo = FakeItemRepository()
    ..nextResult = Success([Item(id: '1', name: 'A')]);
  final vm = ItemListViewModel(repository: repo);

  await vm.load();

  expect(vm.items, hasLength(1));
  expect(vm.errorMessage, isNull);
});
```

## Widget test (screen happy path)

```dart
testWidgets('shows items when ViewModel has data', (tester) async {
  final vm = ItemListViewModel(repository: FakeItemRepository())
    ..items = [Item(id: '1', name: 'A')];

  await tester.pumpWidget(
    ChangeNotifierProvider.value(
      value: vm,
      child: const MaterialApp(home: ItemListScreen()),
    ),
  );

  expect(find.text('A'), findsOneWidget);
});
```

## Repository unit test (Mockito at boundary)

See `mocking.md` and the `generate-mocks` skill for dio/Supabase client mocks.

## Naming

`<unit> <does what> when <state>` — e.g. `ItemListViewModel shows error when repository fails`.
