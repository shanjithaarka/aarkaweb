import 'package:aarkaweb/di/injection.dart';
import 'package:aarkaweb/resources/app_constants.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

@injectable
class ApiService {
  final Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    // Add CORS headers
    // 'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
    'Access-Control-Allow-Headers': 'Content-Type, Authorization',
  };
  final Duration timeoutDuration = const Duration(seconds: 30);
  final int maxRetries = 3;
  final endPoints = {'submitContactForm': 'contactFormHandler'};
  ApiService() {
    final baseOptions = BaseOptions(
      baseUrl: AppConstants.baseUrl,
      headers: headers,
      connectTimeout: Duration(milliseconds: timeoutDuration.inMilliseconds),
      receiveTimeout: Duration(milliseconds: timeoutDuration.inMilliseconds),
      // Allow all status codes to avoid throwing exceptions
      validateStatus: (status) => status != null && status < 500,
    );
    getIt<Dio>().options = baseOptions;

    getIt<Dio>().interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          handler.next(options);
        },
        onResponse: (response, handler) {
          handler.next(response);
        },
        onError: (error, handler) {
          debugPrint('Error: ${error.message}');
          debugPrint('Response: ${error.response?.data}');
          handler.next(error);
        },
      ),
    );
  }

  Future<Tuple2<bool, String?>> submitContactForm(
    Map<String, dynamic> data,
  ) async {
    int attempt = 0;

    while (attempt < maxRetries) {
      try {
        final response = await getIt<Dio>().post(
          endPoints['submitContactForm']!,
          data: data,
        );

        if (response.statusCode == 200) {
          return Tuple2(true, null);
        } else if (response.statusCode == 400) {
          return Tuple2(false, response.data['error'] ?? 'Bad Request');
        } else {
          debugPrint('Unexpected status code: ${response.statusCode}');
          return Tuple2(
            false,
            'Unexpected status code: ${response.statusCode}',
          );
        }
      } on DioException catch (e) {
        attempt++;

        debugPrint('Attempt $attempt failed: ${e.type}');
        if (e.type == DioExceptionType.connectionError) {
          debugPrint('Connection error - possible CORS issue');
        }

        if (attempt >= maxRetries) {
          debugPrint(
            'Request failed after $maxRetries attempts: ${e.toString()}',
          );

          return Tuple2(false, e.message);
        }
        await Future.delayed(const Duration(seconds: 2));
      } catch (e) {
        attempt++;
        if (attempt >= maxRetries) {
          debugPrint(
            'Request failed after $maxRetries attempts: ${e.toString()}',
          );

          return Tuple2(false, e.toString());
        }
        await Future.delayed(const Duration(seconds: 2));
      }
    }

    return Tuple2(false, 'Unknown error');
  }

  Future<Tuple2<bool, String?>> submitAnyForm(Map<String, dynamic> data) async {
    int attempt = 0;

    while (attempt < maxRetries) {
      try {
        final response = await getIt<Dio>().post(
          endPoints['submitContactForm']!,
          data: data,
        );

        if (response.statusCode == 200) {
          return Tuple2(true, null);
        } else if (response.statusCode == 400) {
          return Tuple2(false, response.data['error'] ?? 'Bad Request');
        } else {
          debugPrint('Unexpected status code: ${response.statusCode}');
          return Tuple2(
            false,
            'Unexpected status code: ${response.statusCode}',
          );
        }
      } on DioException catch (e) {
        attempt++;
        debugPrint('Attempt $attempt failed: ${e.type}');

        if (e.type == DioExceptionType.connectionError) {
          debugPrint('Connection error - possible CORS issue');
        }

        if (attempt >= maxRetries) {
          debugPrint(
            'Request failed after $maxRetries attempts: ${e.toString()}',
          );
          return Tuple2(false, e.toString());
        }
        await Future.delayed(const Duration(seconds: 2));
      } catch (e) {
        attempt++;
        if (attempt >= maxRetries) {
          debugPrint(
            'Request failed after $maxRetries attempts: ${e.toString()}',
          );

          return Tuple2(false, e.toString());
        }
        await Future.delayed(const Duration(seconds: 2));
      }
    }
    return Tuple2(false, 'Unknown error');
  }

  Future<Tuple2<bool, String?>> postUserMessage(
    String message,
    String chatSessionId,
  ) async {
    try {
      final response = await getIt<Dio>().post(
        "chatHandler",
        data: {'sessionId': chatSessionId, 'message': message},
      );
      if (response.statusCode == 200) {
        final aiResponse = response.data['message'];
        // messages.add({MessageSender.aarkaAI: aiResponse});
        // _scrollToBottom();
        return Tuple2(true, aiResponse);
      } else {
        return Tuple2(false, "Failed to get response from AI service.");
        // aiServiceOnError.value = true;
        // showErrorDialog("Failed to get response from AI service.");
      }
    } catch (e) {
      // aiServiceOnError.value = true;
      debugPrint("Error posting user message: $e");
      // showErrorDialog(
      //   "An error occurred while communicating with the AI service.",
      // );
      return Tuple2(
        false,
        "An error occurred while communicating with the AI service. $e",
      );
    }
  }
}
