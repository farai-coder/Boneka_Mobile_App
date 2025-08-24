import 'package:boneka/backend/api_requests/api_calls.dart';

import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart'; // Assuming this imports HomeWidget and SignupWidget
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'login_model.dart';
export 'login_model.dart';

// LoginWidget is a StatefulWidget because its state (like loading status) can change.
class LoginWidget extends StatefulWidget {
  const LoginWidget({super.key});

  static String routeName = 'login';
  static String routePath = '/login';

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}


class _LoginWidgetState extends State<LoginWidget> {
  // Model to manage state, text controllers, and focus nodes.
  late LoginModel _model;

  // State variable to control the loading indicator on the login button.
  bool isLoading = false;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    // Initialize the model and its controllers.
    _model = createModel(context, () => LoginModel());
    _model.emailTextController ??= TextEditingController();
    _model.emailFocusNode ??= FocusNode();

    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();

    // The post-frame callback is crucial for executing code after the widget has been built.
    // It's a common practice to handle auto-login logic here.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // Small delay to ensure the UI is fully rendered before checking the token.
      await Future.delayed(const Duration(milliseconds: 500));
      await checkTokenAndLogin();
      FFAppState().debugPrintState();
      //printHiveContents();
    });
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  /// Attempts to log in the user using a locally stored token.
  /// This prevents the user from having to re-enter their credentials on every app launch.
  Future<void> checkTokenAndLogin() async {
    final token = await FFAppState().getToken();
  
    if (token != null) {
      try {
        // Call the API to verify the token's validity.
        final response = await BonekaGroup.verifyTokenCall.call(token);

        if (response.succeeded && response.jsonBody != null) {
          final userData = response.jsonBody['user'];
          if (userData != null) {
            //printHiveContents(); // Check contents before deserialization
            try {
              // Deserialize the user data from the API response.
              //final userModel = UserModel.fromJson(userData);
              final userModel = await FFAppState().getUserFromHive();
              print('Loaded user model: $userModel');

              // Update the app state with the authenticated user.
              FFAppState().currentUser = userModel;
              FFAppState().initializePersistedState();

              // Navigate to the home screen, replacing the login screen in the navigation stack.
              context.pushReplacementNamed(HomeWidget.routeName);
            } catch (e) {
              print('Error deserializing user model: $e');
              // Clear the token if deserialization fails, forcing a re-login.
              await FFAppState().clearToken();
            }
          }
        } else {
          // If the API call fails or the response is not successful, the token is invalid.
          // Clear it to prevent future auto-login attempts with a bad token.
          await FFAppState().clearToken();
        }
      } catch (e) {
        print("Error verifying token: $e");
        // Handle any network or other errors during token verification.
        await FFAppState().clearToken();
      }
    }
  }

  /// Handles the user's manual login attempt.
  Future<void> handleLogin() async {
    // Validate the form fields first.
    if (_model.formKey.currentState == null ||
        !_model.formKey.currentState!.validate()) {
      return;
    }

    // Set loading state to true to show the progress indicator.
    setState(() => isLoading = true);

    try {
      // Make the API call with the user-provided email and password.
      final apiResponse = await BonekaGroup.loginCall.call(
        email: _model.emailTextController.text,
        password: _model.passwordTextController.text,
      );

      // Set loading state to false once the API call completes.
      setState(() => isLoading = false);

      if (apiResponse == null) {
        // Handle cases where there's no response from the server (e.g., network timeout).
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('No response from server')),
        );
        return;
      }

      if (apiResponse.succeeded) {
        try {
          final userData = apiResponse.jsonBody;
          if (userData != null) {
            final token = userData['token'];
            if (token != null) {
              await FFAppState().setToken(token);
            }

            final userModel = UserModel.fromJson(userData);
            FFAppState().currentUser = userModel;
            // print(
            //     'Logged in and saved user: $userModel. User ID: ${userModel.userId}');
            //printHiveContents(); // Verify data is saved correctly

            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Login successful!')),
            );

            // Navigate to the home screen on successful login.
            context.pushReplacementNamed(HomeWidget.routeName);
          }
        } catch (e) {
          print('Error processing user data: $e');
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Error processing user data')),
          );
        }
      } else {
        // Handle login failure, show a specific error message if available.
        String errorMessage = 'Login failed';
        try {
          final errorBody = apiResponse.jsonBody;
          if (errorBody is Map && errorBody.containsKey('detail')) {
            errorMessage = errorBody['detail'];
          } else if (apiResponse.statusCode != null) {
            errorMessage = 'Error: ${apiResponse.statusCode}';
          }
        } catch (e) {
          print('Error parsing error response: $e');
        }
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMessage)),
        );
      }
    } catch (e) {
      // Catch any network or other exceptions.
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Network error occurred')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Center(
            child: SingleChildScrollView(
              child: Container(
                constraints: const BoxConstraints(
                  maxWidth: 500,
                ),
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Logo and Title
                    Column(
                      children: [
                        Text(
                          'Boneka',
                          style: FlutterFlowTheme.of(context)
                              .displaySmall
                              .override(
                                fontFamily: 'Inter Tight',
                                color: FlutterFlowTheme.of(context).primary,
                                fontSize: 48,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Sign in to your account',
                          style: FlutterFlowTheme.of(context)
                              .titleMedium
                              .override(
                                fontFamily: 'Inter',
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                fontSize: 16,
                              ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    // Login Form
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Form(
                          key: _model.formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Email Field
                              TextFormField(
                                controller: _model.emailTextController,
                                focusNode: _model.emailFocusNode,
                                decoration: InputDecoration(
                                  labelText: 'Email',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  prefixIcon: const Icon(Icons.email_outlined),
                                ),
                                keyboardType: TextInputType.emailAddress,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your email';
                                  }
                                  if (!RegExp(
                                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                                      .hasMatch(value)) {
                                    return 'Please enter a valid email';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 20),

                              // Password Field
                              TextFormField(
                                controller: _model.passwordTextController,
                                focusNode: _model.passwordFocusNode,
                                obscureText: !_model.passwordVisibility,
                                decoration: InputDecoration(
                                  labelText: 'Password',
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: InkWell(
                                    onTap: () => setState(() =>
                                        _model.passwordVisibility =
                                            !_model.passwordVisibility),
                                    child: Icon(
                                      _model.passwordVisibility
                                          ? Icons.visibility
                                          : Icons.visibility_off,
                                    ),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter your password';
                                  }
                                  if (value.length < 6) {
                                    return 'Password must be at least 6 characters';
                                  }
                                  return null;
                                },
                              ),
                              const SizedBox(height: 8),

                              // Forgot Password
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton(
                                  onPressed: () {
                                    // TODO: Implement forgot password navigation.
                                  },
                                  child: Text(
                                    'Forgot Password?',
                                    style: TextStyle(
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),

                              // Login Button
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: ElevatedButton(
                                  onPressed: isLoading ? null : handleLogin,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        FlutterFlowTheme.of(context).primary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: isLoading
                                      ? const CircularProgressIndicator(
                                          valueColor: AlwaysStoppedAnimation(
                                              Colors.white),
                                        )
                                      : const Text(
                                          'Sign In',
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Sign Up Link
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Don\'t have an account? ',
                          style: TextStyle(
                            color: FlutterFlowTheme.of(context).secondaryText,
                          ),
                        ),
                        TextButton(
                          onPressed: () {
                            context.pushNamed(SignupWidget.routeName);
                          },
                          child: Text(
                            'Sign Up',
                            style: TextStyle(
                              color: FlutterFlowTheme.of(context).primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
