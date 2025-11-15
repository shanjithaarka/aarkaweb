import 'package:aarkaweb/core/home/presentation/home/home_bloc.dart';
import 'package:aarkaweb/core/home/presentation/widgets/chat/simple_typing_indicator.dart';
import 'package:aarkaweb/utils/size_helpers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:glow_container/glow_container.dart';

class SimpleChatWidget extends StatefulWidget {
  const SimpleChatWidget({super.key});

  @override
  State<SimpleChatWidget> createState() => _SimpleChatWidgetState();
}

class _SimpleChatWidgetState extends State<SimpleChatWidget> {
  final TextEditingController _controller = TextEditingController();

  void _sendMessage() {
    if (_controller.text.trim().isEmpty) return;
    setState(() {
      context.read<HomeBloc>().add(
        AddUserMessageEvent(_controller.text.trim()),
      );
    });
    _controller.clear();
  }

  late double fontSize;

  @override
  void initState() {
    super.initState();
    fontSize = 12; // Default font size
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        if (isMobileView(context)) {
          fontSize = 9;
        } else if (isTabletView(context)) {
          fontSize = 10;
        } else {
          fontSize = 12;
        }
        _scrollToBottom();
      });
    });
  }

  final chatAreaScrollController = ScrollController();
  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (chatAreaScrollController.hasClients) {
        chatAreaScrollController.animateTo(
          chatAreaScrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final double heightFlex = isMobileView(context) ? 50 : 60;
    final contentHeight = getHeight(context, percent: heightFlex);
    final contentWidth = getWidth(
      context,
      percent:
          isMobileView(context)
              ? 90
              : isTabletView(context)
              ? 70
              : 60,
    );

    return Center(
      child: Container(
        height: contentHeight,
        width: contentWidth,
        decoration: BoxDecoration(
          gradient: RadialGradient(
            colors: [
              Theme.of(context).colorScheme.surfaceContainer,
              Theme.of(context).colorScheme.surfaceContainerHighest,
              Theme.of(context).colorScheme.surfaceContainer,
            ],
            radius: 2.0,
          ),
          borderRadius: BorderRadius.circular(16),
        ),
        child: BlocBuilder<HomeBloc, HomeState>(
          bloc: context.read<HomeBloc>(),
          buildWhen:
              (previous, current) =>
                  previous.chatMessages != current.chatMessages ||
                  previous.isChatTyping != current.isChatTyping ||
                  previous.aiServiceOnError != current.aiServiceOnError,
          builder: (context, state) {
            return state.aiServiceOnError
                ? Center(
                  child: SelectableText(
                    "Sorry, I am having trouble responding right now.",
                    style: TextStyle(fontSize: fontSize),
                  ),
                )
                : GlowContainer(
                  glowRadius: 8,
                  gradientColors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                    Theme.of(context).colorScheme.tertiary,
                  ],
                  rotationDuration: Duration(seconds: 3),
                  glowLocation: GlowLocation.both,
                  transitionDuration: Duration(milliseconds: 300),
                  showAnimatedBorder: true,
                  containerOptions: ContainerOptions(
                    borderRadius: 15,
                    borderSide: BorderSide(width: 1.0),
                  ),

                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        // Chat area
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.all(12),
                            controller: chatAreaScrollController,
                            itemCount:
                                state.chatMessages.length +
                                (state.isChatTyping
                                    ? 1
                                    : 0), // Add space for typing indicator
                            itemBuilder: (context, index) {
                              // Show typing indicator at the end
                              if (index == state.chatMessages.length &&
                                  state.isChatTyping) {
                                return SimpleTypingIndicator(
                                  fontSize: fontSize,
                                );
                              }

                              final msg = state.chatMessages[index];
                              final isUser =
                                  msg.keys.first == MessageSender.user;
                              return Align(
                                alignment:
                                    isUser
                                        ? Alignment.centerRight
                                        : Alignment.centerLeft,
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 14,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16),
                                    color:
                                        Theme.of(
                                          context,
                                        ).colorScheme.surfaceBright,
                                  ),
                                  child: SelectableText(msg.values.first),
                                ),
                              );
                            },
                          ),
                        ),

                        // Input field
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(16),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _controller,
                                  enabled:
                                      !state.isChatTyping, //Disable when typing

                                  decoration: InputDecoration(
                                    hintText:
                                        state.isChatTyping
                                            ? "Please wait..."
                                            : "Type your message...",
                                    border: InputBorder.none,
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        color:
                                            Theme.of(
                                              context,
                                            ).colorScheme.outlineVariant,
                                      ),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    // focusedBorder: InputBorder.none,
                                    // disabledBorder: InputBorder.none,
                                  ),
                                  onSubmitted: (_) => _sendMessage(),
                                ),
                              ),
                              IconButton(
                                icon:
                                    state.isChatTyping
                                        ? const SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                          ),
                                        )
                                        : Icon(
                                          Icons.send,
                                          color: Theme.of(context).primaryColor,
                                        ),
                                onPressed:
                                    state.isChatTyping ? null : _sendMessage,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
          },
        ),
      ),
    );
  }
}
