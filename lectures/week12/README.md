# Lecture 12 – Fullstack development with .NET and Flutter

The [slides](lecture.pdf) start with a boolean `isDone` and replace it with
a completion time. This directory contains the **final version**. Every task
has a `completedAt` field. Its value is `null` until the task is complete.

The demo is a small tasks app in two parts:

- [backend](backend): an ASP.NET Core minimal API on .NET 10. It publishes an
  OpenAPI document that describes its endpoints.
- [app](app): a Flutter app. Its API client in `lib/api/generated` is
  generated from that document with
  [swagger_dart_code_generator](https://pub.dev/packages/swagger_dart_code_generator)
  and [chopper](https://pub.dev/packages/chopper).

Run the commands below from `lectures/week12`. Use a separate terminal for
each part.

## Run the backend

You need the [.NET 10 SDK](https://dotnet.microsoft.com/download/dotnet/10.0).

```shell
cd backend
dotnet run
```

The API listens on http://localhost:5080. Swagger UI is at
http://localhost:5080/swagger. Restarting the server resets the task list.

## Run the app

Use Flutter 3.47.6 (see [the repo configuration](../../.fvmrc)). With the
backend running, start an iOS simulator or Android emulator.

```shell
cd app
flutter pub get
```

On the iOS simulator, `localhost` reaches the host computer.

```shell
flutter run
```

On the Android emulator, use `10.0.2.2` to reach the host computer.

```shell
flutter run --dart-define=API_URL=http://10.0.2.2:5080
```

## Change the API

1. In `backend/Contracts.cs`, rename `TaskDto.Title` to `Description`.
   Keep `CreateTaskRequest.Title` as it is.
2. Run `dotnet build` in `backend`. It writes the new OpenAPI document to
   `app/lib/api/tasks_api.json`.
3. Regenerate the client in `app`:

   ```shell
   rm -rf lib/api/generated
   dart run build_runner build
   ```

   With the versions in this repo, a cached build can miss changes to the
   JSON file and keep the old client. Delete only the generated directory.
4. Run `flutter analyze` in `app` and fix the reported uses of the old field
   in the app and its tests.
5. Run `flutter test`. The analyzer checks Dart names, but it cannot check
   the keys in the JSON fixtures. Update the response keys to `description`
   and run the tests again. Restart the backend and the app to try the change.

## Tests

```shell
cd app
flutter test
```
