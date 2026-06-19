# Environment Files

Copy `dev.json.example` to `dev.json` for local values:

```bash
cp env/dev.json.example env/dev.json
flutter run --dart-define-from-file=env/dev.json
```

Never commit real `env/*.json` files. Only `.json.example` templates belong in source.
