import 'dart:convert';
import 'dart:typed_data';
import 'package:boneka/backend/api_requests/_/api_manager.dart';
import 'package:flutter/foundation.dart';
import 'package:boneka/backend/api_requests/_/api_manager.dart';

import '/flutter_flow/flutter_flow_util.dart';

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

/// Start Boneka Group Code

class BonekaGroup {
  static String getBaseUrl() => 'https://fastapi-app-0l6f.onrender.com';
  static Map<String, String> headers = {};
  static GetRequestsCall getRequestsCall = GetRequestsCall();
  static GetProfilePicCall getProfilePicCall = GetProfilePicCall();
  static GetProductsCall getProductsCall = GetProductsCall();
  static GetProductsBySupplierCall getProductsCallBySupplier = GetProductsBySupplierCall();
  static PostRequestCall postRequestCall = PostRequestCall();
  static PostProductCall postProductCall = PostProductCall();
  static GetUserCall getUserCall = GetUserCall();
  static SignUpCall signUpCall = SignUpCall();
  static AddPasswordCall addPasswordCall = AddPasswordCall();
  static PostProfilePicCall postProfilePicCall = PostProfilePicCall();
  static OfferPriceCall offerPriceCall = OfferPriceCall();
  static GetOrdersCall getOrdersCall = GetOrdersCall();
  static LoginCall loginCall = LoginCall();
  static UpdateSupplierBusinessCall updateSupplierBusinessCall =
      UpdateSupplierBusinessCall();
}

class GetRequestsCall {
  Future<ApiCallResponse> call({String? userId}) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getRequests',
      apiUrl: '${baseUrl}/requests/matching_supplier_requests/${userId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // // Add these print statements here:
    // print('API raw response body: ${response.body}');
    //print('API decoded response jsonBody: ');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  String? title(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].title''',
      ));
  String? category(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].category''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].description''',
      ));
  double? offerPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].offer_price''',
      ));
  String? customerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].customer_id''',
      ));
  String? requestId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].id''',
      ));
  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].created_at''',
      ));
  String? image_path(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].image_path''',
      ));
  int? quantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].qauntity''',
      ));
}

class GetProfilePicCall {
  Future<ApiCallResponse> call({
    String? userId = '',
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getProfilePic',
      apiUrl: '${baseUrl}/users/${userId}/personal-image',
      callType: ApiCallType.GET,
      headers: {
        'accept': 'application/json',
      },
      params: {},
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetProductsCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getProducts',
      apiUrl: '${baseUrl}/products/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetProductsBySupplierCall {
  Future<ApiCallResponse> call({
    required String supplierId, // Make supplierId required
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getProductsBySupplier',
      apiUrl: '${baseUrl}/products/by-supplier/${supplierId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

// Inside your BonekaGroup class (or wherever postProductCall is defined)

class PostProductCall {
  Future<ApiCallResponse> call({
    String? name = '', // Corresponds to your itemNameTextController.text
    String? description =
        '', // Corresponds to your descriptionTextController.text
    double? price, // Corresponds to double.tryParse(priceTextController.text)
    String? category = '', // Corresponds to _model.categoryValue
    String? supplierId = '', // Corresponds to _model.categoryValue
    FFUploadedFile? imageFile, // <--- ADD THIS PARAMETER for the image
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();
    final String apiUrl =
        '${baseUrl}/products/product'; // Assuming a /products endpoint for product creation

    final Map<String, dynamic> bodyParams = {};

    // Add all textual fields to bodyParams.
    // Keys here MUST match your FastAPI @Form(...) parameter names for the product endpoint.
    bodyParams['name'] = name ?? '';
    bodyParams['description'] = description ?? '';
    bodyParams['price'] =
        price?.toString() ?? '0.0'; // Convert double to string for multipart
    bodyParams['category'] = category ?? '';
    bodyParams['supplier_id'] = supplierId ?? '';

    // Add the image file to bodyParams.
    // The key 'image' MUST exactly match 'image: UploadFile = File(...)' in your backend product endpoint.
    if (imageFile != null &&
        imageFile.bytes != null &&
        imageFile.name != null) {
      bodyParams['image'] =
          imageFile; // ApiManager handles FFUploadedFile directly for multipart
      print(
          "DEBUG (PostProductCall): Adding image to bodyParams with name: ${imageFile.name}, size: ${imageFile.bytes!.length} bytes");
    } else {
      print(
          "ERROR (PostProductCall): imageFile is null or missing bytes/name. The product backend likely requires an image.");
      // If the backend /products endpoint *requires* an image,
      // you might throw an exception here to prevent a failed API call.
      throw Exception("Product image is required but not provided.");
    }

    return ApiManager.instance.makeApiCall(
      callName: 'postProduct',
      apiUrl: apiUrl,
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        // 'Content-Type': 'multipart/form-data', // ApiManager sets this automatically
      },
      params: bodyParams, // Pass ALL the data (text + image) here
      bodyType: BodyType.MULTIPART, // Crucial for file uploads
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      encodeUtf8: false,
    );
  }
}

class GetUserCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getUser',
      apiUrl:
          '${baseUrl}/users/users/21598a01-cfb7-49f3-915f-2aeae8f51ce0/details',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class SignUpCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? dateOfBirth = '',
    String? name = '',
    String? lastName = '',
    String? gender = '',
    String? phoneNumber = '',
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "email": "${escapeStringForJson(email)}",
  "date_of_birth": "${escapeStringForJson(dateOfBirth)}",
  "name": "${escapeStringForJson(name)}",
  "surname": "${escapeStringForJson(lastName)}",
  "gender": "${escapeStringForJson(gender)}",
  "phone_number": "${escapeStringForJson(phoneNumber)}",
  "role": "customer"
}''';
    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'signUp',
      apiUrl: '${baseUrl}/users/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AddPasswordCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    String? password = '',
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "user_id": "${escapeStringForJson(userId)}",
  "password": "${escapeStringForJson(password)}"
}''';

    return ApiManager.instance.makeApiCall(
      callName: 'addPassword',
      apiUrl: '${baseUrl}/auth/set-password',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      encodeUtf8: false,
    );
  }
}

class LoginCall {
  Future<ApiCallResponse> call({
    String? email = '',
    String? password = '',
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "email": "${escapeStringForJson(email)}",
  "password": "${escapeStringForJson(password)}"
}''';

    return ApiManager.instance.makeApiCall(
      callName: 'login',
      apiUrl: '${baseUrl}/auth/login', // Fixed URL to use baseUrl
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      encodeUtf8: false,
    );
  }

  // Add this method to easily print the user object
  static void printUserObject(dynamic response) {
    if (response is Map<String, dynamic>) {
      print('Full User Object:');
      response.forEach((key, value) {
        print('$key: $value');
      });
    } else {
      print('Response is not in expected format: $response');
    }
  }
}

class UpdateSupplierBusinessCall {
  Future<ApiCallResponse> call({
    required String supplierId,
    String? businessName = '',
    String? businessPhoneNumber = '',
    double? latitude,
    double? longitude,
    String? businessCategory = '',
    String? businessDescription = '',
    String? businessType = '',
    String? businessEmail = '',
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    // Validate required fields (keep this for frontend-side checks)
    if (businessName == null || businessName.isEmpty) {
      throw Exception('Business name is required');
    }
    if (businessType == null || businessType.isEmpty) {
      throw Exception('Business type is required');
    }

    // --- Recommended: Construct body using a Map and jsonEncode ---
    // This is safer and less prone to JSON formatting errors.
    final Map<String, dynamic> requestBodyMap = {
      "business_name": businessName,
      "business_category": businessCategory,
      "business_description": businessDescription,
      "business_type": businessType,
      "business_email": businessEmail,
      "business_phone_number": businessPhoneNumber,
      "latitude": latitude ?? 0.0, // Still send 0.0 if null, or change to latitude if null is desired
      "longitude": longitude ?? 0.0, // Still send 0.0 if null, or change to longitude if null is desired
    };

    // Optional: Remove fields with empty strings or nulls if your backend
    // prefers them to be entirely absent for optional fields in a POST.
    // However, for FastAPI with Optional[str] = None, empty strings are usually fine.
    // If you explicitly want to send 'null' for Optional fields, just set the value to null.
    // For example:
    // "latitude": latitude, // this would send null if latitude is null,
    //                        // otherwise it sends the double value

    final ffApiRequestBody = jsonEncode(requestBodyMap);
    // -----------------------------------------------------------------

    // Print the request body before sending (for debugging the outgoing request)
    print('Sending Request Body: $ffApiRequestBody');

    try {
      final ApiCallResponse response = await ApiManager.instance.makeApiCall(
        callName: 'updateSupplierBusiness',
        apiUrl: '$baseUrl/suppliers/register-business/$supplierId',
        callType: ApiCallType.POST, // Still POST for initial registration as per original
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        params: {},
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
        encodeUtf8: false,
      );

      // --- Print the response details ---
      // print('API Call Response - Status Code: ${response.statusCode}');
      // print('API Call Response - Is Success: ${response.succeeded}');
      // print('API Call Response - Body Text: ${response.bodyText}'); // The raw response body
      // print('API Call Response - JSON Body: ${response.jsonBody}'); // Parsed JSON body (if successful and JSON)

      if (!response.succeeded) {
        // If the call was not successful, re-throw with more specific info
        throw Exception('API call failed with status ${response.statusCode}: ${response.bodyText}');
      }

      return response;
    } catch (e) {
      // Catch any exceptions during the API call itself (e.g., network errors)
      print('Error during API call: $e');
      rethrow; // Re-throw the error so it can be handled further up the call stack
    }
  }

  // Assuming escapeStringForJson is defined somewhere, e.g., as a helper function
  String escapeStringForJson(String? input) {
    if (input == null) return ''; // Return empty string if null, adjust if 'null' literal is needed
    return jsonEncode(input).replaceAll('"', ''); // Basic escaping, but jsonEncode is better
  }
}

class PostRequestCall {
  Future<ApiCallResponse> call({
    String? category = '',
    double? offerPrice,
    String? title = '',
    String? customerId = '', // Now explicitly String based on your FastAPI
    FFUploadedFile? imageFile, // This is the image to send
    String? description = '', // Matches description: str = Form(None)
    int? quantity = 0,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    // The backend expects ALL data (text fields + image) in the multipart/form-data body.
    // So, we do NOT use query parameters for the textual data here.
    final String apiUrl =
        '${baseUrl}/requests/'; // Simple base URL, no query parameters in the URL itself.

    // Prepare ALL parameters for the multipart BODY
    // Keys MUST exactly match the @Form(...) and @File(...) parameters in FastAPI
    final Map<String, dynamic> bodyParams = {};

    // Add all textual fields to bodyParams.
    // The keys here MUST exactly match the parameter names in your FastAPI endpoint.
    bodyParams['title'] = title ?? '';
    bodyParams['category'] = category ?? '';
    // FastAPI will handle conversion from string to int/float for Form data
    bodyParams['quantity'] = quantity?.toString() ?? '0';

    // For optional fields like 'description', ensure you send null if it's truly optional
    // or an empty string if FastAPI expects a string.
    // Since your FastAPI is `description: str = Form(None)`, sending `null` should map to `None` in FastAPI.
    // If you send an empty string `''`, FastAPI will also accept it as a valid string.
    bodyParams['description'] =
        description; // No `?? ''` for optional string to allow null

    bodyParams['offer_price'] = offerPrice?.toString() ?? '0';
    // IMPORTANT: customer_id is now explicitly `str` in your backend
    bodyParams['customer_id'] =
        customerId ?? customerId; // Example default matching curl

    // Add the image file to the bodyParams.
    // The key 'image' MUST exactly match 'image: UploadFile = File(...)' in your backend.
    if (imageFile != null &&
        imageFile.bytes != null &&
        imageFile.name != null) {
      bodyParams['image'] =
          imageFile; // ApiManager handles FFUploadedFile directly for multipart
      print(
          "DEBUG: Adding image to bodyParams with name: ${imageFile.name}, size: ${imageFile.bytes!.length} bytes");
    } else {
      // This is a critical check because your backend endpoint has `image: UploadFile = File(...)`
      // meaning it's required. If it's null, the request will fail with a 422.
      print(
          "ERROR: imageFile is null or missing bytes/name. The backend requires an image.");
      // Throwing an exception is good practice if a mandatory field is missing,
      // as the API call will surely fail on the backend.
      throw Exception("Image file is required but not provided.");
    }

    return ApiManager.instance.makeApiCall(
      callName: 'postRequest',
      apiUrl:
          apiUrl, // Use the simple URL without query parameters, as all data is in the body
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        // 'Content-Type': 'multipart/form-data', // ApiManager sets this automatically for BodyType.MULTIPART
      },
      params: bodyParams, // <--- Pass ALL the data (text + image) here
      bodyType: BodyType.MULTIPART, // Crucial for file uploads
      returnBody: true,
      encodeBodyUtf8: false, // Generally leave these as false for file uploads
      decodeUtf8: false, // Let ApiManager handle binary data
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
      encodeUtf8:
          false, // This is a duplicate parameter, remove it if it causes issues
    );
  }
}

class PostProfilePicCall {
  Future<ApiCallResponse> call({
    String? userId = '',
    FFUploadedFile? image,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'postProfilePic',
      apiUrl: 'http://localhost:8000/users/${userId}/upload-personal-image',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
      },
      params: {},
      bodyType: BodyType.MULTIPART,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class OfferPriceCall {
  Future<ApiCallResponse> call({
    String? requestId = '',
    String? supplierId = '',
    double? proposedPrice = 0.0, // New parameter for proposed price,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "request_id": "${escapeStringForJson(requestId)}",
  "supplier_id": "${escapeStringForJson(supplierId)}",
  "action": "counter_offer",
  "proposed_price": $proposedPrice
}''';
    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'offerPrice',
      apiUrl: '${baseUrl}/requests/${requestId}/supplier-action',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class AcceptRequestCall {
  Future<ApiCallResponse> call({
    String? requestId = '',
    String? supplierId = '',
    double? proposedPrice = 0.0, // New parameter for proposed price
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "request_id": "${escapeStringForJson(requestId)}",
  "supplier_id": "${escapeStringForJson(supplierId)}",
  "action": "accept_request",
  "proposed_price": $proposedPrice
}''';

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'acceptOfferRequest',
      apiUrl: '${baseUrl}/requests/${requestId}/supplier-action',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class RejectOfferRequestCall {
  Future<ApiCallResponse> call({
    String? requestId = '',
    String? supplierId = '',
    double? proposedPrice = 0.0, // New parameter for proposed price
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "request_id": "${escapeStringForJson(requestId)}",
  "supplier_id": "${escapeStringForJson(supplierId)}",
  "action": "accept_request",
  "proposed_price": $proposedPrice
}''';

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'rejectOfferRequest',
      apiUrl: '$baseUrl/offers/reject_request/',
      callType: ApiCallType.POST,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetCustomerRequestsCall {
  Future<ApiCallResponse> call({
    int? skip,
    int? limit,
    String? userId,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    // Prepare query parameters
    final params = {
      // if (skip != null) 'skip': skip.toString(),
      // if (limit != null) 'limit': limit.toString(),
      // if (statusFilter != null) 'status': statusFilter,
      // if (category != null) 'category': category,
      if (userId != null) 'user_id': userId,
    };

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getRequests',
      apiUrl: '${baseUrl}/requests/?skip=0&limit=100&customer_id=${userId}',
      callType: ApiCallType.GET,
      headers: {},
      params: params,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // Debug prints
    // print('API raw response body: ${response.body}');
    // print('API decoded response jsonBody: ${response.jsonBody}');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  String? title(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].title''',
      ));
  String? category(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].category''',
      ));
  String? description(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].description''',
      ));
  double? offerPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].offer_price''',
      ));
  String? customerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].customer_id''',
      ));
  String? requestId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].id''',
      ));
  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].created_at''',
      ));
  String? image_path(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].image_path''',
      ));
  int? quantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].qauntity''',
      ));
}

class GetOrdersCall {
  Future<ApiCallResponse> call() async {
    final baseUrl = BonekaGroup.getBaseUrl();

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getOrders',
      apiUrl: '${baseUrl}/requests/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class GetSupplierOrdersCall {
  Future<ApiCallResponse> call({
    required String userId,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getSupplierOrders',
      apiUrl: '${baseUrl}/orders/supplier-orders/$userId',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // Debug prints
    // print('API raw response body: ${response.body}');
    // print('API decoded response jsonBody: ${response.jsonBody}');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  String? orderId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].order_id''',
      ));
  String? orderNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].order_number''',
      ));
  String? requestDescription(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].request_description''',
      ));
  double? agreedPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].agreed_price''',
      ));
  int? quantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].quantity''',
      ));
  String? dateOrdered(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].date_ordered''',
      ));
  String? imagePath(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].image_path''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].status''',
      ));
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].customer_name''',
      ));
  String? deliveryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_date''',
      ));
  String? deliveryAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_address''',
      ));
}

class GetCustomerOrdersCall {
  Future<ApiCallResponse> call({
    required String userId,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getCustomerOrders',
      apiUrl: '${baseUrl}/orders/customer-orders/$userId',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // Debug prints
    // print('API raw response body: ${response.body}');
    // print('API decoded response jsonBody: ${response.jsonBody}');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  String? orderId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].order_id''',
      ));
  String? orderNumber(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].order_number''',
      ));
  String? requestDescription(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].request_description''',
      ));
  double? agreedPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].agreed_price''',
      ));
  int? quantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].quantity''',
      ));
  String? dateOrdered(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].date_ordered''',
      ));
  String? imagePath(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].image_path''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].status''',
      ));
  String? supplierName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].customer_name''', // Note: Using customer_name field for supplier name
      ));
  String? deliveryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_date''',
      ));
  String? deliveryAddress(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_address''',
      ));
}

class UpdateOrderStatusCall {
  Future<ApiCallResponse> call({
    String? orderId,
    required String userId,
    required String role,
    required String action,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl(); // Assuming BonekaGroup for base URL

    // Construct the request body map correctly
    final Map<String, dynamic> requestBodyMap = {
      'order_id': orderId,
      'user_id': userId,
      'action': action, // Corresponds to 'action' in backend Pydantic model
      'role': role,
    };

    // Serialize the map to a JSON string
    final ffApiRequestBody = jsonEncode(requestBodyMap);

    // Print the body being sent for verification
    print('UpdateOrderStatusCall - Sending Body: $ffApiRequestBody');

    try {
      final ApiCallResponse response = await ApiManager.instance.makeApiCall(
        callName: 'updateOrderStatus', // A descriptive name for the call
        apiUrl: '$baseUrl/orders/$orderId/status', // Use orderId in URL path
        callType: ApiCallType.PATCH, // Correct HTTP method
        headers: {
          'accept': 'application/json',
          'Content-Type': 'application/json',
        },
        params: {}, // No URL parameters needed here as data is in body
        body: ffApiRequestBody,
        bodyType: BodyType.JSON,
        returnBody: true,
        encodeBodyUtf8: false,
        decodeUtf8: false,
        cache: false,
        isStreamingApi: false,
        alwaysAllowBody: false,
        encodeUtf8: false,
      );

      // Print response for debugging
      // print('UpdateOrderStatusCall - API Response Status: ${response.statusCode}');
      // print('UpdateOrderStatusCall - API Response Body: ${response.bodyText}');
      // print('UpdateOrderStatusCall - API Response JSON: ${response.jsonBody}');


      if (!response.succeeded) {
        // Provide more context if the call fails
        throw Exception('Failed to update order status: ${response.statusCode} - ${response.bodyText}');
      }

      return response;
    } catch (e) {
      print('Error updating order status: $e');
      rethrow; // Re-throw to propagate the error
    }
  }
}


class GetSupplierOffersCall {
  Future<ApiCallResponse> call({
    required String supplierId,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getSupplierOffers',
      apiUrl: '${baseUrl}/offers/by-supplier/$supplierId',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // Debug prints
    // print('API raw response body: ${response.body}');
    // print('API decoded response jsonBody: ${response.jsonBody}');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  // Offer fields
  String? offerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].id''',
      ));

  double? proposedPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].proposed_price''',
      ));

  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].message''',
      ));

  String? deliveryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_date''',
      ));

  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].status''',
      ));

  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].created_at''',
      ));

  // Request fields
  String? requestTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].request_title''',
      ));

  String? requestDescription(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].request_description''',
      ));

  String? requestCategory(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].request_category''',
      ));

  double? requestInitialPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$[:].request_initial_price''',
      ));

  int? requestQuantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].request_quantity''',
      ));

  // Supplier fields
  String? supplierName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].supplier_name''',
      ));

  String? supplierBusinessName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].supplier_business_name''',
      ));

  String? supplierProfilePic(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].supplier_profile_pic''',
      ));

  // Customer fields
  String? customerName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].customer_name''',
      ));

  String? customerProfilePic(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].customer_profile_pic''',
      ));
}

class GetOffersByRequestCall {
  Future<ApiCallResponse> call({
    required String requestId,
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final response = await ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'getOffersByRequest',
      apiUrl: '${baseUrl}/offers/by-request/$requestId',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );

    // Debug prints
    // print('API raw response body: ${response.body}');
    // print('API decoded response jsonBody: ${response.jsonBody}');
    // print('jsonBody runtime type: ${response.jsonBody.runtimeType}');

    return response;
  }

  String? offerId(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].id''',
      ));
  String? supplierName(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].supplier_name''',
      ));
  String? supplierBusinessName(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].supplier_business_name''',
      ));
  double? proposedPrice(dynamic response) => castToType<double>(getJsonField(
        response,
        r'''$[:].proposed_price''',
      ));
  String? message(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].message''',
      ));
  String? deliveryDate(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].delivery_date''',
      ));
  String? status(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].status''',
      ));
  String? createdAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].created_at''',
      ));
  String? updatedAt(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].updated_at''',
      ));
  String? requestTitle(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].request_title''',
      ));
  String? requestDescription(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$[:].request_description''',
      ));
  double? requestInitialPrice(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$[:].request_initial_price''',
      ));
  int? requestQuantity(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$[:].request_quantity''',
      ));
  String? requestCategory(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$[:].request_category''',
      ));
}

class OfferActionCall {
  Future<ApiCallResponse> call({
    String? offerId = '',
    String? action = '',
    String? role = 'customer', // Default to customer as per your requirement
  }) async {
    final baseUrl = BonekaGroup.getBaseUrl();

    final ffApiRequestBody = '''
{
  "offer_id": "${escapeStringForJson(offerId)}",
  "action": "${escapeStringForJson(action)}",
  "role": "${escapeStringForJson(role)}"
}''';

    return ApiManager.instance.makeApiCall(
      encodeUtf8: false,
      callName: 'offerAction',
      apiUrl: '${baseUrl}/offers/${offerId}/action',
      callType: ApiCallType.PATCH,
      headers: {
        'accept': 'application/json',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

/// End Boneka Group Code

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  return input
      .replaceAll('\\', '\\\\')
      .replaceAll('"', '\\"')
      .replaceAll('\n', '\\n')
      .replaceAll('\t', '\\t');
}
