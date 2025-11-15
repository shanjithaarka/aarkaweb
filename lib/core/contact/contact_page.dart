import 'package:aarkaweb/core/commons/app_bar.dart';
import 'package:aarkaweb/core/commons/drawer.dart';
import 'package:aarkaweb/core/commons/footer/footer.dart';
import 'package:aarkaweb/core/contact/address_widget.dart';
import 'package:aarkaweb/core/contact/contact_form_widgets/contact_form_widget.dart';
import 'package:aarkaweb/core/contact/contact_info_widget.dart';
import 'package:aarkaweb/core/contact/contact_page_bloc.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

SizedBox _spacer({bool isMobile = false, bool isTablet = false}) => SizedBox(
  height:
      isMobile
          ? 16
          : isTablet
          ? 24
          : 32,
);

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: false,
      appBar: buildAppBar(context),
      endDrawer: endDrawer(context),
      body:
          isMobileView(context)
              ? ContactPageMobile()
              : isTabletView(context)
              ? ContactPageTablet()
              : ContactPageDesktop(),
    );
  }
}

class ContactPageDesktop extends StatefulWidget {
  const ContactPageDesktop({super.key});

  @override
  State<ContactPageDesktop> createState() => _ContactPageDesktopState();
}

class _ContactPageDesktopState extends State<ContactPageDesktop> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {});
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContactPageBloc, ContactPageState>(
      listenWhen:
          (previous, current) =>
              previous.showErrorDialog != current.showErrorDialog ||
              previous.showSuccessDialog != current.showSuccessDialog,
      listener: (context, state) {
        final parentContext = context;
        if (state.showErrorDialog) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder:
                (context) => AlertDialog(
                  title: Text('Error'),
                  content: Text(state.errorMessage),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        parentContext.read<ContactPageBloc>().add(
                          const ResetAlertsEvent(),
                        );
                      },
                      child: Text('OK'),
                    ),
                  ],
                ),
          );
        } else if (state.showSuccessDialog) {
          showDialog(
            barrierDismissible: false,
            context: context,
            builder:
                (context) => AlertDialog(
                  title: Text('Success'),
                  content: Text(state.successMessage),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                        parentContext.read<ContactPageBloc>().add(
                          const ResetAlertsEvent(),
                        );
                      },
                      child: Text('OK'),
                    ),
                  ],
                ),
          );
        }
      },
      child: ListView(
        children: [
          _spacer(),
          _titleWidget(context),
          SizedBox(height: 20),
          ContactFormWidget(),
          SizedBox(height: 20),
          AddressWidget(),
          SizedBox(height: 20),
          ContactInfoWidget(),
          SizedBox(height: 20),
          Footer(),
        ],
      ),
    );
  }
}

Widget _titleWidget(BuildContext context) => SelectableText(
  "Contact Us",
  style: Theme.of(context).textTheme.headlineMedium,
  textAlign: TextAlign.center,
);

class ContactPageTablet extends StatelessWidget {
  const ContactPageTablet({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _spacer(),
        _titleWidget(context),
        ContactFormWidget(isTablet: true),
        _spacer(),
        AddressWidget(isTablet: true),
        _spacer(),
        ContactInfoWidget(isMobile: true),
        _spacer(),
        Footer(),
      ],
    );
  }
}

class ContactPageMobile extends StatelessWidget {
  const ContactPageMobile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        _spacer(),
        _titleWidget(context),
        ContactFormWidget(isMobile: true),
        _spacer(),
        AddressWidget(isMobile: true),
        _spacer(),
        ContactInfoWidget(isMobile: true),
        _spacer(),
        Footer(),
      ],
    );
  }
}
