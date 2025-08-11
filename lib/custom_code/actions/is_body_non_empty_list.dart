// Automatic FlutterFlow imports
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<bool?> isBodyNonEmptyList(List? apiResponseBody) async {
  // Add your function code here!
  print('Debugging: apiResponseBody received: $apiResponseBody');

  // If the list itself is null, it's considered empty.
  if (apiResponseBody == null) {
    print('API Response Body is null. Returning false.');
    return false;
  }

  // At this point, apiResponseBody is guaranteed to be a List<String> (not null).
  // No need for json.decode or type checking with 'dynamic decodedBody' if input is already List<String>.

  // Print the list for debugging
  print('Debugging: List content: $apiResponseBody');

  // Check if the list is empty
  if (apiResponseBody.isEmpty) {
    print('List is empty []. Returning false.');
    return false;
  } else {
    print('List is not empty. Returning true.');
    return true;
  }
}
