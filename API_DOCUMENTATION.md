# AARKA Web - API Documentation

This document describes the API endpoints, services, and backend integration for the AARKA web application.

## 📋 Table of Contents

1. [API Overview](#api-overview)
2. [Base Configuration](#base-configuration)
3. [Endpoints](#endpoints)
4. [API Service](#api-service)
5. [Request/Response Formats](#requestresponse-formats)
6. [Error Handling](#error-handling)
7. [Integration Guide](#integration-guide)

## API Overview

The AARKA web application communicates with a **Firebase Cloud Functions** backend for form submissions and chat functionality.

### Backend Technology

- **Platform**: Firebase Cloud Functions
- **Runtime**: Node.js
- **Project**: aarka-projects
- **Region**: us-central1

### Base URL

```
https://us-central1-aarka-projects.cloudfunctions.net/
```

## Base Configuration

### HTTP Client

The application uses **Dio** for HTTP requests with the following configuration:

```dart
BaseOptions(
  baseUrl: "https://us-central1-aarka-projects.cloudfunctions.net/",
  headers: {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  },
  connectTimeout: Duration(milliseconds: 30000),
  receiveTimeout: Duration(milliseconds: 30000),
  validateStatus: (status) => status != null && status < 500,
)
```

### Timeout Configuration

- **Connect Timeout**: 30 seconds
- **Receive Timeout**: 30 seconds
- **Max Retries**: 3

### CORS Handling

CORS is handled on the server side (Firebase Cloud Functions). The client does not need to include CORS headers.

## Endpoints

### 1. Submit Contact Form

Submit a contact form inquiry.

**Endpoint**: `contactFormHandler`  
**Method**: `POST`  
**Full URL**: `https://us-central1-aarka-projects.cloudfunctions.net/contactFormHandler`

#### Request Body

```json
{
  "name": "string (required)",
  "email": "string (required, email format)",
  "phone": "string (optional)",
  "subject": "string (optional)",
  "message": "string (required)"
}
```

#### Example Request

```dart
final data = {
  "name": "John Doe",
  "email": "john@example.com",
  "phone": "+1234567890",
  "subject": "Project Inquiry",
  "message": "I would like to discuss a project..."
};

final result = await apiService.submitContactForm(data);
```

#### Response (Success)

**Status Code**: 200

```json
{
  "success": true,
  "message": "Contact form submitted successfully"
}
```

#### Response (Error)

**Status Code**: 400

```json
{
  "error": "Error message here"
}
```

#### Response Handling

```dart
// Returns Tuple2<bool, String?>
// Tuple2.value1 = success (true/false)
// Tuple2.value2 = error message (null if success)

final result = await apiService.submitContactForm(data);
if (result.value1) {
  // Success
  print("Form submitted successfully");
} else {
  // Error
  print("Error: ${result.value2}");
}
```

---

### 2. Submit Generic Form

Submit any type of form data.

**Endpoint**: `contactFormHandler`  
**Method**: `POST`  
**Full URL**: `https://us-central1-aarka-projects.cloudfunctions.net/contactFormHandler`

#### Request Body

```json
{
  "field1": "value1",
  "field2": "value2",
  ...
}
```

#### Example Request

```dart
final data = {
  "formType": "feedback",
  "rating": 5,
  "comments": "Great service!"
};

final result = await apiService.submitAnyForm(data);
```

#### Response

Same format as Submit Contact Form endpoint.

---

### 3. Chat Handler

Send a message to the AI chat service.

**Endpoint**: `chatHandler`  
**Method**: `POST`  
**Full URL**: `https://us-central1-aarka-projects.cloudfunctions.net/chatHandler`

#### Request Body

```json
{
  "sessionId": "string (required)",
  "message": "string (required)"
}
```

#### Example Request

```dart
final sessionId = "session-123";
final message = "Hello, I need help with...";

final result = await apiService.postUserMessage(message, sessionId);
```

#### Response (Success)

**Status Code**: 200

```json
{
  "message": "AI response message here"
}
```

#### Response Handling

```dart
// Returns Tuple2<bool, String?>
// Tuple2.value1 = success (true/false)
// Tuple2.value2 = AI message or error message

final result = await apiService.postUserMessage(message, sessionId);
if (result.value1) {
  // Success - value2 contains AI response
  print("AI says: ${result.value2}");
} else {
  // Error - value2 contains error message
  print("Error: ${result.value2}");
}
```

## API Service

### Service Class

The `ApiService` class handles all API communications:

```dart
@injectable
class ApiService {
  final Map<String, String> endPoints = {
    'submitContactForm': 'contactFormHandler'
  };
  
  // Methods:
  // - submitContactForm(Map<String, dynamic> data)
  // - submitAnyForm(Map<String, dynamic> data)
  // - postUserMessage(String message, String chatSessionId)
}
```

### Dependency Injection

The service is registered via Injectable:

```dart
// In your BLoC or widget
final apiService = getIt<ApiService>();
```

### Interceptors

The API service includes logging interceptors:

```dart
InterceptorsWrapper(
  onRequest: (options, handler) {
    // Log request
    handler.next(options);
  },
  onResponse: (response, handler) {
    // Log response
    handler.next(response);
  },
  onError: (error, handler) {
    // Log error
    debugPrint('Error: ${error.message}');
    debugPrint('Response: ${error.response?.data}');
    handler.next(error);
  },
)
```

## Request/Response Formats

### Standard Request Format

All requests use JSON format with appropriate headers:

```http
POST /contactFormHandler HTTP/1.1
Host: us-central1-aarka-projects.cloudfunctions.net
Content-Type: application/json
Accept: application/json

{
  "key": "value"
}
```

### Standard Response Format

#### Success Response

```json
{
  "success": true,
  "message": "Operation completed successfully",
  "data": { ... }
}
```

#### Error Response

```json
{
  "error": "Error description",
  "code": "ERROR_CODE",
  "details": { ... }
}
```

## Error Handling

### HTTP Status Codes

| Code | Meaning | Handling |
|------|---------|----------|
| 200 | Success | Return success result |
| 400 | Bad Request | Return error message from response |
| 404 | Not Found | Endpoint doesn't exist |
| 500 | Server Error | Return generic error message |

### Error Types

#### 1. Network Errors

```dart
on DioException catch (e) {
  // Connection timeout, no internet, etc.
  return Tuple2(false, e.message);
}
```

#### 2. Server Errors

```dart
if (response.statusCode == 400) {
  // Bad request - validation failed
  return Tuple2(false, response.data['error']);
}
```

#### 3. Unexpected Errors

```dart
catch (e) {
  // Unknown error
  return Tuple2(false, e.toString());
}
```

### Client-Side Error Handling

```dart
try {
  final result = await apiService.submitContactForm(data);
  
  if (result.value1) {
    // Handle success
    showSuccessMessage();
  } else {
    // Handle error
    showErrorMessage(result.value2 ?? "Unknown error");
  }
} catch (e) {
  // Handle unexpected errors
  showErrorMessage("An unexpected error occurred");
}
```

## Integration Guide

### Step 1: Import the Service

```dart
import 'package:aarkaweb/services/api_service.dart';
import 'package:aarkaweb/di/injection.dart';
```

### Step 2: Get Service Instance

```dart
// In a BLoC
class ContactPageBloc extends Bloc<ContactEvent, ContactState> {
  final ApiService apiService;
  
  ContactPageBloc(this.apiService) : super(ContactInitial());
}

// Or directly
final apiService = getIt<ApiService>();
```

### Step 3: Make API Call

```dart
Future<void> submitForm(Map<String, dynamic> formData) async {
  // Show loading
  emit(ContactLoading());
  
  // Make API call
  final result = await apiService.submitContactForm(formData);
  
  // Handle result
  if (result.value1) {
    emit(ContactSuccess());
  } else {
    emit(ContactError(result.value2 ?? "Unknown error"));
  }
}
```

### Complete Example

```dart
// In ContactPageBloc
@injectable
class ContactPageBloc extends Bloc<ContactEvent, ContactState> {
  final ApiService apiService;

  ContactPageBloc(this.apiService) : super(const ContactState()) {
    on<SubmitContactForm>(_onSubmitContactForm);
  }

  Future<void> _onSubmitContactForm(
    SubmitContactForm event,
    Emitter<ContactState> emit,
  ) async {
    // Update state to loading
    emit(state.copyWith(isSubmitting: true));
    
    // Prepare data
    final data = {
      'name': event.name,
      'email': event.email,
      'phone': event.phone,
      'subject': event.subject,
      'message': event.message,
    };
    
    // Make API call
    final result = await apiService.submitContactForm(data);
    
    // Handle response
    if (result.value1) {
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: true,
        errorMessage: null,
      ));
    } else {
      emit(state.copyWith(
        isSubmitting: false,
        submitSuccess: false,
        errorMessage: result.value2,
      ));
    }
  }
}
```

## Testing

### Mock API Service

For testing, create a mock service:

```dart
class MockApiService extends Mock implements ApiService {
  @override
  Future<Tuple2<bool, String?>> submitContactForm(
    Map<String, dynamic> data,
  ) async {
    return Tuple2(true, null);
  }
}
```

### Test Example

```dart
void main() {
  late MockApiService mockApiService;
  late ContactPageBloc bloc;

  setUp(() {
    mockApiService = MockApiService();
    bloc = ContactPageBloc(mockApiService);
  });

  test('submitContactForm success', () async {
    when(mockApiService.submitContactForm(any))
        .thenAnswer((_) async => Tuple2(true, null));

    bloc.add(SubmitContactForm(...));
    
    await expectLater(
      bloc.stream,
      emitsInOrder([
        isA<ContactLoading>(),
        isA<ContactSuccess>(),
      ]),
    );
  });
}
```

## Security Considerations

### 1. Data Validation

- Client-side validation before API call
- Server-side validation in Firebase Functions

### 2. Rate Limiting

Consider implementing rate limiting on Firebase Functions to prevent abuse.

### 3. API Keys

No API keys are exposed in the client code. All authentication is handled server-side.

### 4. HTTPS

All communications use HTTPS (enforced by Firebase).

### 5. Input Sanitization

Sanitize user input before sending to API:

```dart
String sanitizeInput(String input) {
  return input.trim().replaceAll(RegExp(r'[<>]'), '');
}
```

## Performance Optimization

### 1. Retry Logic

Implement retry for failed requests:

```dart
Future<T> retryRequest<T>(Future<T> Function() request) async {
  int retries = 0;
  while (retries < maxRetries) {
    try {
      return await request();
    } catch (e) {
      retries++;
      if (retries == maxRetries) rethrow;
      await Future.delayed(Duration(seconds: retries));
    }
  }
  throw Exception('Max retries exceeded');
}
```

### 2. Caching

For frequently accessed data, implement caching:

```dart
final Map<String, CachedResponse> _cache = {};
```

### 3. Request Debouncing

Debounce rapid requests:

```dart
Timer? _debounceTimer;

void debounceRequest(VoidCallback callback) {
  _debounceTimer?.cancel();
  _debounceTimer = Timer(Duration(milliseconds: 500), callback);
}
```

## Monitoring

### Logging

All API calls are logged for debugging:

```dart
debugPrint('Request: ${options.uri}');
debugPrint('Response: ${response.statusCode}');
debugPrint('Error: ${error.message}');
```

### Analytics

Consider adding analytics to track API usage:

- Successful submissions
- Failed requests
- Error rates
- Response times

---

**API Documentation Version**: 1.0  
**Last Updated**: December 2025  
**Base URL**: https://us-central1-aarka-projects.cloudfunctions.net/
