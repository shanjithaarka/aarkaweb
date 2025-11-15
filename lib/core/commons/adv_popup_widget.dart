import 'package:aarkaweb/core/app_bloc.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';

class AdvPopup extends StatefulWidget {
  const AdvPopup({super.key});

  @override
  State<AdvPopup> createState() => _AdvPopupState();
}

class _AdvPopupState extends State<AdvPopup> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _mobileNumberController = TextEditingController();
  PhoneNumber number = PhoneNumber(isoCode: 'IN');

  @override
  Widget build(BuildContext context) {
    final cardHeight = getHeight(
      context,
      percent:
          (isMobileView(context)
              ? 75
              : isTabletView(context)
              ? 65
              : 70),
    );
    final cardWidth = getWidth(
      context,
      percent:
          isMobileView(context)
              ? 90
              : isTabletView(context)
              ? 85
              : 70,
    );

    return Stack(
      children: [
        Container(
          height: cardHeight,
          width: cardWidth,
          padding: EdgeInsets.symmetric(
            horizontal:
                (isMobileView(context) || isTabletView(context))
                    ? 8.0
                    : cardWidth * 0.1,
            vertical:
                (isMobileView(context) || isTabletView(context))
                    ? 8.0
                    : cardHeight * 0.1,
          ),
          child: Flex(
            direction:
                (!isMobileView(context) && !isTabletView(context))
                    ? Axis.horizontal
                    : Axis.vertical,
            children: [
              _buildFormSideNew(
                isMobileView(context),
                isTabletView(context),
                cardHeight,
                cardWidth,
              ),

              if (!isMobileView(context) && !isTabletView(context))
                SizedBox(width: 50.0),
              _buildInfoSideNew(
                isMobileView(context),
                isTabletView(context),
                cardHeight,
                cardWidth,
              ),
            ],
          ),
        ),

        Positioned(
          top: 12,
          right: 12,
          child: IconButton.filled(
            style: IconButton.styleFrom(
              backgroundColor: Colors.black,
              foregroundColor: Color(0xFFF9C43B),
              padding: EdgeInsets.all(4.0),
              minimumSize: Size(32, 32),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.0),
              ),
            ),
            icon: Icon(
              Icons.close_outlined,
              color: Color(0xFFF9C43B),
              weight: 10.0,
              fill: 1.0,
            ),
            onPressed: () {
              context.read<AppBloc>().adManager.adDismissed();
              Navigator.of(context).pop();
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFormSideNew(
    bool isMobile,
    bool isTablet,
    double cardHeight,
    double cardWidth,
  ) {
    // Process data

    return Expanded(
      flex: 3,
      child: Container(
        margin: EdgeInsets.all(8.0),
        padding: EdgeInsets.symmetric(horizontal: isMobile ? 16.0 : 32.0),
        decoration: BoxDecoration(
          color: const Color(0xFFFDEECB),
          borderRadius: BorderRadius.all(Radius.circular(8.0)),
        ),
        child: Center(
          child: BlocBuilder<AppBloc, AppState>(
            buildWhen:
                (previous, current) =>
                    previous.isAdvPopupRequestInProgress !=
                    current.isAdvPopupRequestInProgress,
            builder: (context, state) {
              return state.isAdvPopupRequestInProgress
                  ? CircularProgressIndicator()
                  : Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        if (!isMobile) Expanded(flex: 1, child: Container()),
                        Expanded(
                          flex: 1,
                          child: const SelectableText(
                            'GET FREE ESTIMATION',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: _buildTextFormField(
                            controller: _nameController,
                            labelText: 'Name *',
                            hintText: 'Enter your Name',
                          ),
                        ),

                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              Expanded(
                                flex: 1,
                                child: Text(
                                  "+91",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 4,
                                child: _buildTextFormField(
                                  controller: _mobileNumberController,
                                  labelText: "Mobile Number",
                                  hintText: "MobileNumber",
                                ),
                              ),
                            ],
                          ),
                        ),

                        Expanded(
                          flex: 1,
                          child: _buildTextFormField(
                            controller: _emailController,
                            labelText: 'Email ID *',
                            hintText: 'Enter your Email ID',
                            keyboardType: TextInputType.emailAddress,
                          ),
                        ),

                        Expanded(
                          flex: 1,
                          child: Row(
                            children: [
                              Spacer(),
                              ElevatedButton(
                                onPressed: () async {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<AppBloc>().add(
                                      SubmitAdPopupRequestEvent({
                                        'name': _nameController.text,
                                        'email': _emailController.text,
                                        'mobile': _mobileNumberController.text,
                                        "message": "Requesting for free quote",
                                      }),
                                    );
                                  }
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFF9C43B),
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.0),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: const SelectableText(
                                    'GET FREE QUOTE',
                                    style: TextStyle(color: Colors.black),
                                  ),
                                ),
                              ),
                              Spacer(),
                            ],
                          ),
                        ),

                        if (!isMobile) Expanded(flex: 1, child: Container()),
                      ],
                    ),
                  );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildInfoSideNew(
    bool isMobile,
    bool isTablet,
    double cardHeight,
    double cardWidth,
  ) {
    final double spacing = isMobile ? 12.0 : 20.0;
    final double titleFontSize = isMobile ? 20.0 : 28.0;
    final double subtitleFontSize = isMobile ? 16.0 : 24.0;
    final double highlightFontSize = isMobile ? 18.0 : 28.0;

    return Expanded(
      flex: 2,
      child: Center(
        child: Container(
          color: Colors.transparent,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SelectableText(
                'AARKA CARE',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: subtitleFontSize,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: spacing),
              SelectableText(
                'HOME CONSTRUCTION EXPERTS IN',
                style: TextStyle(fontSize: highlightFontSize, height: 1.2),
                textAlign: TextAlign.center,
              ),
              SelectableText(
                'TAMILNADU',
                style: TextStyle(
                  fontSize: titleFontSize,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFFF9C43B),
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextFormField({
    required TextEditingController controller,
    required String labelText,
    required String hintText,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: labelText,
        hintText: hintText,

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'This field is required';
        }
        return null;
      },
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }
}
