step 1 - add provider package from pub.dev
step 2 - create controller class with change notifier
step 3 - configure your controller classes in main.dart
step 4 - create state variables inside controller class
step 5 - create a provider object using context.watch to watch the state changes
step 6 - create function to update the state of a state variabe and call notifyListeners() to update the state
step 7 - create a provider object using context.read to invoke the function to update ui