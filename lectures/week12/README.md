# Lecture 12 – Fullstack development with .NET and Flutter

Lecture slides can be found in [lecture.pdf](lecture.pdf)

The demo is a small tasks app in two parts:

- [backend](backend): an ASP.NET Core minimal API on .NET 10. It publishes an
  OpenAPI document that describes its endpoints.
- [app](app): a Flutter app. Its API client in `lib/api/generated` is
  generated from that document with
  [swagger_dart_code_generator](https://pub.dev/packages/swagger_dart_code_generator)
  and [chopper](https://pub.dev/packages/chopper).

## Run the backend

You need the [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0).

```shell
cd backend
dotnet run
```

The API listens on http://localhost:5080. Swagger UI is at
http://localhost:5080/swagger.

## Run the app

Start the backend first, then:

```shell
cd app
flutter run
```

The app calls http://localhost:5080, which works on the iOS simulator. The
Android emulator reaches your computer at `10.0.2.2`:

```shell
flutter run --dart-define=API_URL=http://10.0.2.2:5080
```

## Change the API

1. Change the backend, for example rename `IsDone` in `backend/Contracts.cs`
   and in `backend/TaskStore.cs`.
2. Run `dotnet build` in `backend`. It writes the new OpenAPI document to
   `app/lib/api/tasks_api.json`. A build with no backend changes skips this;
   `dotnet build --no-incremental` writes the document anyway.
3. Regenerate the client in `app`:

   ```shell
   rm -rf lib/api/generated
   dart run build_runner build
   ```

   Delete the old client first: when only the JSON file has changed,
   `build_runner build` skips swagger_dart_code_generator and keeps the old
   client.
4. Run `flutter analyze`. It points to the code that still uses the old names.
5. Run `flutter test`.

## Tests

```shell
cd app
flutter test
```
