import 'package:aarkaweb/core/contact/contact_form_widgets/supplied_materials.dart';
import 'package:aarkaweb/core/contact/contact_page_bloc.dart';
import 'package:aarkaweb/resources/app_constants.dart';
import 'package:aarkaweb/utils/size_helpers.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:list_selection_widget/list_selection_widget.dart';
import 'package:tab_container/tab_container.dart';

class ContactFormWidget extends StatefulWidget {
  const ContactFormWidget({
    super.key,
    this.isMobile = false,
    this.isTablet = false,
  });
  final bool isMobile;
  final bool isTablet;

  @override
  State<ContactFormWidget> createState() => _ContactFormWidgetState();
}

class _ContactFormWidgetState extends State<ContactFormWidget>
    with SingleTickerProviderStateMixin {
  late final TabController tabController;
  int selectedTabIndex = 0;
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);
    tabController.addListener(() {
      setState(() {
        selectedTabIndex = tabController.index;
      });
    });
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final containerHeight =
        widget.isMobile
            ? getHeight(context, percent: 60)
            : widget.isTablet
            ? getHeight(context, percent: 50)
            : getHeight(context, percent: 40);
    final containerWidth =
        widget.isMobile
            ? getWidth(context, percent: 90)
            : widget.isTablet
            ? getWidth(context, percent: 80)
            : getWidth(context, percent: 60);
    final isIndexZero = selectedTabIndex == 0;
    final Color selectedTabColor = Theme.of(context).colorScheme.inverseSurface;
    final Color unselectedTabColor =
        Theme.of(context).colorScheme.surfaceContainerHighest;
    final Color foregroundUnselectedColor =
        Theme.of(context).colorScheme.onSurfaceVariant;
    final Color foregroundSelectedColor =
        Theme.of(context).colorScheme.onInverseSurface;
    return TabContainer(
      controller: tabController,
      tabEdge: TabEdge.top,
      tabsStart: 0.25,
      tabsEnd: 0.75,
      // tabMaxLength: 100,
      borderRadius: BorderRadius.circular(AppConstants.radiusMD),
      tabBorderRadius: BorderRadius.circular(AppConstants.radiusMD),
      childPadding: EdgeInsets.all(AppConstants.spacingLG),

      selectedTextStyle: TextStyle(
        color: Theme.of(context).colorScheme.primary,
        fontSize: AppConstants.fontSizeTitleMedium,
      ),
      unselectedTextStyle: TextStyle(
        color: Theme.of(context).colorScheme.onSurface,
        fontSize: AppConstants.fontSizeTitleSmall,
      ),
      tabs: [
        Row(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(
                  horizontal:
                      widget.isMobile
                          ? 0
                          : widget.isTablet
                          ? 10
                          : 50,
                ),
                decoration: BoxDecoration(
                  color: isIndexZero ? selectedTabColor : unselectedTabColor,

                  borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                ),

                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      SelectableText(
                        'Enquiry',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color:
                              isIndexZero
                                  ? foregroundSelectedColor
                                  : foregroundUnselectedColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!widget.isMobile)
                        Text(
                          'We want to construct / design our Dream Home',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(
                            color:
                                isIndexZero
                                    ? foregroundSelectedColor
                                    : foregroundUnselectedColor,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: Container(
                margin: EdgeInsets.symmetric(
                  horizontal:
                      widget.isMobile
                          ? 0
                          : widget.isTablet
                          ? 20
                          : 50,
                ),
                decoration: BoxDecoration(
                  color: !isIndexZero ? selectedTabColor : unselectedTabColor,
                  borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                ),
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      Text(
                        'Suppliers / Vendors',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color:
                              !isIndexZero
                                  ? foregroundSelectedColor
                                  : foregroundUnselectedColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (!widget.isMobile)
                        Text(
                          'We want to your registered supplier',
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(
                            context,
                          ).textTheme.labelSmall?.copyWith(
                            color:
                                !isIndexZero
                                    ? foregroundSelectedColor
                                    : foregroundUnselectedColor,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
      children: [
        Center(
          child: Container(
            height: containerHeight,
            width: containerWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppConstants.radiusSM),
            ),
            child: CustomerContactForm(
              cardWidth: containerWidth,
              isMobile: widget.isMobile,
              isTablet: widget.isTablet,
            ),
          ),
        ),
        Center(
          child: Container(
            height: containerHeight,
            width: containerWidth,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(AppConstants.radiusSM),
            ),
            child: VendorContactForm(
              cardWidth: containerWidth,
              cardHeight: containerHeight,
              isMobile: widget.isMobile,
              isTablet: widget.isTablet,
            ),
          ),
        ),
      ],
    );
  }
}

Widget _buildTextFormField({
  required TextEditingController controller,
  required String labelText,
  required String hintText,
  int maxLines = 1,
  TextInputType keyboardType = TextInputType.text,
}) {
  return TextFormField(
    controller: controller,
    keyboardType: keyboardType,
    maxLines: maxLines,
    decoration: InputDecoration(
      labelText: labelText,
      hintText: hintText,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppConstants.radiusSM),
      ),
    ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'This field is required';
      }
      return null;
    },
  );
}

class CustomerContactForm extends StatelessWidget {
  const CustomerContactForm({
    super.key,
    required this.cardWidth,
    required this.isMobile,
    required this.isTablet,
  });
  final double cardWidth;
  final bool isMobile;
  final bool isTablet;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactPageBloc, ContactPageState>(
      bloc: context.read<ContactPageBloc>(),
      buildWhen:
          (previous, current) =>
              previous.isUserFormSubmitting != current.isUserFormSubmitting,
      builder: (context, state) {
        final Map<String, TextEditingController> formControllers = {
          'name': TextEditingController(),
          'email': TextEditingController(),
          'phone': TextEditingController(),
          'siteLocation': TextEditingController(),
          'message': TextEditingController(),
        };
        return Center(
          child:
              state.isUserFormSubmitting
                  ? CircularProgressIndicator()
                  : Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: cardWidth * 0.05,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTextFormField(
                                controller: formControllers['name']!,
                                labelText: 'Name',
                                hintText: 'Enter your name',
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              _buildTextFormField(
                                controller: formControllers['email']!,
                                labelText: 'Email',
                                hintText: 'Enter your email',
                                keyboardType: TextInputType.emailAddress,
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "+91",
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: _buildTextFormField(
                                      controller: formControllers['phone']!,
                                      labelText: "Mobile Number",
                                      hintText: "MobileNumber",
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              _buildTextFormField(
                                controller: formControllers['siteLocation']!,
                                labelText: 'Site Location',
                                hintText: 'Enter your site location',
                              ),
                            ],
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: cardWidth * 0.05,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SizedBox(height: AppConstants.spacingMD),
                              _buildTextFormField(
                                maxLines: 6,
                                controller: formControllers['message']!,
                                labelText: 'Message',
                                hintText: 'Enter your message',
                              ),

                              SizedBox(height: AppConstants.spacingMD),
                              ElevatedButton(
                                onPressed: () {
                                  context.read<ContactPageBloc>().add(
                                    SubmitUserFormEvent({
                                      'name': formControllers['name']!.text,
                                      'email': formControllers['email']!.text,
                                      'phone': formControllers['phone']!.text,
                                      'siteLocation':
                                          formControllers['siteLocation']!.text,
                                      'message':
                                          formControllers['message']!.text,
                                    }),
                                  );

                                  formControllers.forEach((key, controller) {
                                    controller.clear();
                                  });
                                },

                                child: Text('Submit'),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
        );
      },
    );
  }
}

class VendorContactForm extends StatelessWidget {
  const VendorContactForm({
    super.key,
    required this.cardWidth,
    required this.cardHeight,
    required this.isMobile,
    required this.isTablet,
  });
  final double cardWidth;
  final double cardHeight;
  final bool isMobile;
  final bool isTablet;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ContactPageBloc, ContactPageState>(
      builder: (context, state) {
        final Map<String, TextEditingController> vendorFormControllers = {
          'name': TextEditingController(),
          'email': TextEditingController(),
          'phone': TextEditingController(),
          'company': TextEditingController(),
          'message': TextEditingController(),
        };

        return Center(
          child:
              state.isVendorFormSubmitting
                  ? CircularProgressIndicator()
                  : Row(
                    children: [
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: cardWidth * 0.05,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _buildTextFormField(
                                controller: vendorFormControllers['name']!,
                                labelText: 'Name',
                                hintText: 'Enter your name',
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              _buildTextFormField(
                                controller: vendorFormControllers['email']!,
                                labelText: 'Email',
                                hintText: 'Enter your email',
                                keyboardType: TextInputType.emailAddress,
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 1,
                                    child: Text(
                                      "+91",
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                  Expanded(
                                    flex: 4,
                                    child: _buildTextFormField(
                                      controller:
                                          vendorFormControllers['phone']!,
                                      labelText: "Mobile Number",
                                      hintText: "MobileNumber",
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: AppConstants.spacingMD),
                              _buildTextFormField(
                                controller: vendorFormControllers['company']!,
                                labelText: 'Company Name',
                                hintText: 'Enter your Company Name',
                              ),
                            ],
                          ),
                        ),
                      ),

                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: cardWidth * 0.05,
                          ),
                          child: LayoutBuilder(
                            builder: (context, constraints) {
                              final maxHeight = constraints.maxHeight;
                              return SingleChildScrollView(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    SizedBox(height: AppConstants.spacingMD),
                                    ListSelectionWidget<String>.multi(
                                      maxHeight: maxHeight * 0.5,

                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onSurfaceVariant
                                              .withAlpha(125),
                                        ),
                                        borderRadius: BorderRadius.circular(
                                          AppConstants.radiusSM,
                                        ),
                                        color:
                                            Theme.of(context)
                                                .colorScheme
                                                .surfaceContainerHighest,
                                      ),

                                      iconStyle: IconStyleData(
                                        expandedIconColor:
                                            Theme.of(
                                              context,
                                            ).colorScheme.primary,
                                        collapsedIconColor:
                                            Theme.of(
                                              context,
                                            ).colorScheme.onPrimary,
                                        tailingIcon: Icon(
                                          Icons.arrow_circle_down_outlined,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                        ),
                                        selectionCustomIcon: Icon(
                                          Icons.check,
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primary,
                                        ),
                                        backgroundSelectedIconColor:
                                            Theme.of(context).primaryColorDark,

                                        selectedIconColor:
                                            Theme.of(
                                              context,
                                            ).colorScheme.surface,
                                        unselectedIconColor: Colors.transparent,
                                      ),
                                      textStyle: TextStyleData(
                                        itemTextStyle: Theme.of(
                                          context,
                                        ).textTheme.bodySmall?.copyWith(
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.primaryContainer,
                                        ),
                                        selectedItemTextStyle: Theme.of(
                                          context,
                                        ).textTheme.bodySmall?.copyWith(
                                          color:
                                              Theme.of(
                                                context,
                                              ).primaryColorDark,
                                        ),
                                        titleStyle: Theme.of(
                                          context,
                                        ).textTheme.bodySmall?.copyWith(
                                          color:
                                              Theme.of(
                                                context,
                                              ).colorScheme.onSurfaceVariant,
                                        ),
                                      ),

                                      hintText: 'Select Materials Supplied',
                                      listItems:
                                          materialOptions.entries
                                              .map(
                                                (entry) => SelectionItem(
                                                  value: entry.key,
                                                  label: entry.value,
                                                ),
                                              )
                                              .toList(),
                                      multiSelectValues: [],
                                      onMultiItemsSelected: (items) {
                                        debugPrint(
                                          'Selected: ${items.map((item) => item.label).join(', ')}',
                                        );
                                        context.read<ContactPageBloc>().add(
                                          SetSelectedServicesEvent(
                                            items
                                                .map((item) => item.value)
                                                .join(', '),
                                          ),
                                        );
                                      },
                                    ),
                                    SizedBox(height: AppConstants.spacingMD),
                                    _buildTextFormField(
                                      maxLines: 2,
                                      controller:
                                          vendorFormControllers['message']!,
                                      labelText: 'Message',
                                      hintText: 'Enter your message',
                                    ),

                                    SizedBox(height: AppConstants.spacingMD),
                                    ElevatedButton(
                                      onPressed: () {
                                        context.read<ContactPageBloc>().add(
                                          SubmitVendorFormEvent({
                                            'name':
                                                vendorFormControllers['name']!
                                                    .text,
                                            'email':
                                                vendorFormControllers['email']!
                                                    .text,
                                            'phone':
                                                vendorFormControllers['phone']!
                                                    .text,
                                            'company':
                                                vendorFormControllers['company']!
                                                    .text,
                                            'message':
                                                vendorFormControllers['message']!
                                                    .text,
                                            'selectedServices':
                                                state.selectedServices,
                                          }),
                                        );
                                        vendorFormControllers.forEach((
                                          key,
                                          controller,
                                        ) {
                                          controller.clear();
                                        });
                                      },

                                      child: Text('Submit'),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
        );
      },
    );
  }
}
