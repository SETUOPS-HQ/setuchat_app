import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import '../../../../gen/colors.gen.dart';
import '../../../../helpers/di.dart';
import '../../../../helpers/ui_helpers.dart';
import '../view_models/ai_agent_view_model.dart';

class SimulatorChatMessage {
  final String id;
  final String text;
  final bool isUser;
  final DateTime timestamp;
  final bool isHandoverEscalation;

  const SimulatorChatMessage({
    required this.id,
    required this.text,
    required this.isUser,
    required this.timestamp,
    this.isHandoverEscalation = false,
  });
}

class TestSimulatorScreen extends StatelessWidget {
  final AiAgentViewModel? viewModel;

  const TestSimulatorScreen({super.key, this.viewModel});

  @override
  Widget build(BuildContext context) {
    if (viewModel != null) {
      return ChangeNotifierProvider<AiAgentViewModel>.value(
        value: viewModel!,
        child: const _TestSimulatorContent(),
      );
    }
    return ChangeNotifierProvider<AiAgentViewModel>.value(
      value: locator.isRegistered<AiAgentViewModel>()
          ? locator<AiAgentViewModel>()
          : AiAgentViewModel(),
      child: const _TestSimulatorContent(),
    );
  }
}

class _TestSimulatorContent extends StatefulWidget {
  const _TestSimulatorContent();

  @override
  State<_TestSimulatorContent> createState() => _TestSimulatorContentState();
}

class _TestSimulatorContentState extends State<_TestSimulatorContent> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _focusNode = FocusNode();

  final List<SimulatorChatMessage> _messages = [];
  bool _isTyping = false;

  final List<String> _quickPrompts = const [
    'What are your delivery fees?',
    'How do I return an item?',
    'I want to speak with a human',
    'কুরিয়ার চার্জ কত?',
    'What are your business hours?',
    'Do you offer bulk discounts?',
  ];

  @override
  void initState() {
    super.initState();
    _resetChat();
  }

  @override
  void dispose() {
    _textController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _resetChat() {
    setState(() {
      _messages.clear();
      _messages.add(
        SimulatorChatMessage(
          id: 'msg_init',
          text:
              'Hello! I am your AI Assistant. Ask me a question to test how I answer based on your business knowledge.',
          isUser: false,
          timestamp: DateTime.now(),
        ),
      );
      _isTyping = false;
    });
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 280),
          curve: Curves.easeOutQuad,
        );
      }
    });
  }

  void _sendMessage([String? presetText]) {
    final text = (presetText ?? _textController.text).trim();
    if (text.isEmpty || _isTyping) return;

    if (presetText == null) {
      _textController.clear();
    }

    final userMsg = SimulatorChatMessage(
      id: 'usr_${DateTime.now().millisecondsSinceEpoch}',
      text: text,
      isUser: true,
      timestamp: DateTime.now(),
    );

    setState(() {
      _messages.add(userMsg);
      _isTyping = true;
    });
    _scrollToBottom();

    final vm = context.read<AiAgentViewModel>();

    // Simulate intelligent response delay
    Timer(const Duration(milliseconds: 900), () {
      if (!mounted) return;

      final result = _generateAiResponse(text, vm);

      setState(() {
        _isTyping = false;
        _messages.add(
          SimulatorChatMessage(
            id: 'ai_${DateTime.now().millisecondsSinceEpoch}',
            text: result.text,
            isUser: false,
            timestamp: DateTime.now(),
            isHandoverEscalation: result.isHandover,
          ),
        );
      });
      _scrollToBottom();
    });
  }

  _AiResponseResult _generateAiResponse(String query, AiAgentViewModel vm) {
    final lower = query.toLowerCase();

    // 1. Check Human Handover Triggers
    final isHandoverAsk = vm.askHumanSupportEnabled &&
        (lower.contains('human') ||
            lower.contains('agent') ||
            lower.contains('person') ||
            lower.contains('operator') ||
            lower.contains('manush') ||
            lower.contains('মানুষ') ||
            lower.contains('কথা বলতে চাই'));

    final isRefundComplaint = vm.complaintRefundEnabled &&
        (lower.contains('refund') ||
            lower.contains('return') ||
            lower.contains('complaint') ||
            lower.contains('complain') ||
            lower.contains('broken') ||
            lower.contains('damaged') ||
            lower.contains('নষ্ট') ||
            lower.contains('ভাঙা') ||
            lower.contains('টাকা ফেরত') ||
            lower.contains('ফেরত'));

    final isAdditionalCondition = vm.additionalConditions.trim().isNotEmpty &&
        lower.contains('bulk') ||
        lower.contains('wholesale') ||
        lower.contains('পাইকারি');

    if (isHandoverAsk || (isRefundComplaint && !lower.contains('policy'))) {
      final escalationNote = isHandoverAsk
          ? '⚡ Handover Triggered: Request to speak with human'
          : '⚡ Handover Triggered: Refund or complaint issue';

      return _AiResponseResult(
        text: '${vm.handoverMessage}\n\n[$escalationNote]',
        isHandover: true,
      );
    }

    if (isAdditionalCondition) {
      return _AiResponseResult(
        text:
            '${vm.handoverMessage}\n\n[⚡ Handover Triggered: Additional Condition (${vm.additionalConditions})]',
        isHandover: true,
      );
    }

    // 2. Check Delivery / Shipping Questions
    if (lower.contains('delivery') ||
        lower.contains('shipping') ||
        lower.contains('fee') ||
        lower.contains('charge') ||
        lower.contains('cost') ||
        lower.contains('ডেলিভারি') ||
        lower.contains('খরচ') ||
        lower.contains('চার্জ')) {
      if (vm.primaryLanguage.contains('বাংলা') ||
          query.contains('ডেলিভারি') ||
          query.contains('চার্জ')) {
        return _formatByTone(
          friendly:
              'আমাদের ডেলিভারি চার্জ: ঢাকা সিটির ভেতরে ৳৭০ এবং ঢাকার বাইরে ৳১৩০। সাধারণত ২-৩ কার্যদিবসের মধ্যে ডেলিভারি সম্পন্ন হয়! 😊',
          professional:
              'আমাদের ডেলিভারি ফি ঢাকা মেট্রোপলিটন এলাকায় ৳৭০ এবং ঢাকার বাইরে ৳১৩০। ঢাকা সিটিতে ২৪-৪৮ ঘণ্টা এবং ঢাকার বাইরে ২-৩ কার্যদিবসে ডেলিভারি সম্পন্ন করা হয়।',
          casual:
              'ঢাকার ভেতরে ডেলিভারি চার্জ মাত্র ৳৭০ আর ঢাকার বাইরে ৳১৩০! ২-৩ দিনে পেয়ে যাবেন। 👍',
          neutral:
              'ডেলিভারি ফি: ঢাকার ভেতরে ৳৭০, ঢাকার বাইরে ৳১৩০। সময়সীমা: ২-৩ কার্যদিবস।',
          tone: vm.toneOfVoice,
        );
      } else {
        return _formatByTone(
          friendly:
              'Our delivery fee is ৳70 inside Dhaka and ৳130 outside Dhaka. Orders are usually delivered within 2-3 business days! 😊',
          professional:
              'Standard delivery is ৳70 within Dhaka city and ৳130 nationwide. Typical delivery timeline is 24 to 72 hours.',
          casual:
              'Delivery is ৳70 inside Dhaka and ৳130 for outside Dhaka. Super fast delivery! 🚀',
          neutral:
              'Delivery fee: Inside Dhaka ৳70, Outside Dhaka ৳130. Estimated time: 2-3 business days.',
          tone: vm.toneOfVoice,
        );
      }
    }

    // 3. Return Policy / Exchange Details
    if (lower.contains('return') ||
        lower.contains('exchange') ||
        lower.contains('ফেরত')) {
      final docMention = vm.sources.isNotEmpty
          ? ' (from synced knowledge: ${vm.sources.first.title})'
          : '';
      return _formatByTone(
        friendly:
            'We offer a 7-day hassle-free return policy$docMention! Items must be undamaged with original packaging intact. Just let us know and we will guide you through! 😊',
        professional:
            'Per our store return guidelines$docMention, products can be returned within 7 days of delivery provided they remain in original condition with unboxing proof.',
        casual:
            'Got an issue with your order? You can return it within 7 days without hassle$docMention! 👍',
        neutral:
            'Return window: 7 days from delivery. Requirements: Original condition and receipt$docMention.',
        tone: vm.toneOfVoice,
      );
    }

    // 4. Business Hours Question
    if (lower.contains('hour') ||
        lower.contains('time') ||
        lower.contains('open') ||
        lower.contains('close') ||
        lower.contains('সময়') ||
        lower.contains('খোলা')) {
      return _formatByTone(
        friendly:
            'Our customer support is actively available from ${vm.businessHoursStart} to ${vm.businessHoursEnd} every day! Outside these hours, our AI assistant remains here to help. 😊',
        professional:
            'Our official operating hours are ${vm.businessHoursStart} – ${vm.businessHoursEnd}. Automated assistance remains active 24/7.',
        casual:
            'We are online from ${vm.businessHoursStart} till ${vm.businessHoursEnd}! Drop a message anytime. 🕒',
        neutral:
            'Business hours: ${vm.businessHoursStart} to ${vm.businessHoursEnd}.',
        tone: vm.toneOfVoice,
      );
    }

    // 5. Greeting or Identity
    if (lower.contains('hello') ||
        lower.contains('hi') ||
        lower.contains('hey') ||
        lower.contains('হাই') ||
        lower.contains('কেমন আছেন')) {
      return _formatByTone(
        friendly:
            'Hello! I am ${vm.agentName}, your AI shopping & support assistant. How can I help you today? 😊',
        professional:
            'Greetings. I am ${vm.agentName}, automated support representative. How may I assist your business inquiry today?',
        casual:
            'Hey there! I am ${vm.agentName}. What can I do for you today? 🙌',
        neutral:
            'Hello. I am ${vm.agentName}. Please state your question or request.',
        tone: vm.toneOfVoice,
      );
    }

    // 6. Default Fallback based on knowledge base & persona
    final sourceCount = vm.sources.length;
    final sourceContext = sourceCount > 0
        ? ' Checked against $sourceCount business knowledge source(s).'
        : '';

    return _formatByTone(
      friendly:
          'Thank you for asking! Based on our store guidelines and knowledge base,$sourceContext I am here to help you with products, orders, and inquiries. Could you please specify a bit more? 😊',
      professional:
          'Understood. Based on configured store rules and knowledge base,$sourceContext please provide additional details so I may assist accurately.',
      casual:
          'Got it! Looking through our knowledge base,$sourceContext can you give me a few more details so I can help you out? 👍',
      neutral:
          'Query received. Verified with connected store knowledge.$sourceContext Please provide further context if needed.',
      tone: vm.toneOfVoice,
    );
  }

  _AiResponseResult _formatByTone({
    required String friendly,
    required String professional,
    required String casual,
    required String neutral,
    required String tone,
  }) {
    switch (tone.toLowerCase()) {
      case 'friendly':
        return _AiResponseResult(text: friendly);
      case 'casual':
        return _AiResponseResult(text: casual);
      case 'neutral':
        return _AiResponseResult(text: neutral);
      case 'professional':
      default:
        return _AiResponseResult(text: professional);
    }
  }

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<AiAgentViewModel>();

    return Scaffold(
      backgroundColor: AppColors.scaffoldColor,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Top App Bar
            _buildAppBar(context, viewModel),

            // Chat Messages List
            Expanded(
              child: ListView.builder(
                controller: _scrollController,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                itemCount: _messages.length + (_isTyping ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == _messages.length && _isTyping) {
                    return _buildTypingIndicator(viewModel);
                  }
                  final msg = _messages[index];
                  return _buildMessageBubble(msg, viewModel);
                },
              ),
            ),

            // Quick Suggestion Chips (Horizontal Scroll)
            _buildQuickPromptsStrip(),

            // Chat Input Bar
            _buildChatInputBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AiAgentViewModel viewModel) {
    return Container(
      padding: EdgeInsets.fromLTRB(8.w, 10.h, 16.w, 12.h),
      decoration: const BoxDecoration(
        color: Color(0xFF071421),
        border: Border(
          bottom: BorderSide(
            color: Color(0xFF0F263C),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          // Back Button
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Colors.white,
              size: 20.sp,
            ),
            splashRadius: 22.r,
            tooltip: 'Back',
          ),

          // Assistant Avatar Badge [A]
          Container(
            width: 36.r,
            height: 36.r,
            decoration: const BoxDecoration(
              color: AppColors.c0C8DF8,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              viewModel.assistantInitial,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 16.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),

          UIHelper.horizontalSpace(10.w),

          // Title & Subtitle Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Test Simulator',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                UIHelper.verticalSpace(2.h),
                Row(
                  children: [
                    Container(
                      width: 7.r,
                      height: 7.r,
                      decoration: const BoxDecoration(
                        color: Color(0xFF00E676),
                        shape: BoxShape.circle,
                      ),
                    ),
                    UIHelper.horizontalSpace(5.w),
                    Expanded(
                      child: Text(
                        '${viewModel.toneOfVoice} • ${viewModel.primaryLanguage.split(" ").first}',
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white.withValues(alpha: 0.55),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Reset Chat Button
          GestureDetector(
            onTap: _resetChat,
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(8.r),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.refresh_rounded,
                    color: Colors.white.withValues(alpha: 0.8),
                    size: 15.sp,
                  ),
                  UIHelper.horizontalSpace(4.w),
                  Text(
                    'Reset',
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 11.5.sp,
                      fontWeight: FontWeight.w500,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(
    SimulatorChatMessage message,
    AiAgentViewModel viewModel,
  ) {
    final isUser = message.isUser;
    final formattedTime = DateFormat('hh:mm a').format(message.timestamp);

    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Column(
        crossAxisAlignment:
            isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment:
                isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isUser) ...[
                Container(
                  width: 28.r,
                  height: 28.r,
                  decoration: const BoxDecoration(
                    color: AppColors.c0C8DF8,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    viewModel.assistantInitial,
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                UIHelper.horizontalSpace(8.w),
              ],
              Flexible(
                child: Container(
                  constraints: BoxConstraints(maxWidth: 0.76.sw),
                  padding: EdgeInsets.symmetric(
                    horizontal: 14.w,
                    vertical: 11.h,
                  ),
                  decoration: BoxDecoration(
                    color: isUser
                        ? AppColors.c0C8DF8
                        : const Color(0xFF132232),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(16.r),
                      topRight: Radius.circular(16.r),
                      bottomLeft:
                          isUser ? Radius.circular(16.r) : Radius.circular(4.r),
                      bottomRight:
                          isUser ? Radius.circular(4.r) : Radius.circular(16.r),
                    ),
                    border: Border.all(
                      color: message.isHandoverEscalation
                          ? const Color(0xFFFF9800)
                          : isUser
                              ? Colors.transparent
                              : Colors.white.withValues(alpha: 0.08),
                      width: message.isHandoverEscalation ? 1.4 : 1.0,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (message.isHandoverEscalation) ...[
                        Container(
                          margin: EdgeInsets.only(bottom: 6.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 6.w,
                            vertical: 2.h,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF9800)
                                .withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(4.r),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.bolt_rounded,
                                size: 12.sp,
                                color: const Color(0xFFFF9800),
                              ),
                              UIHelper.horizontalSpace(3.w),
                              Text(
                                'Handover Escalated',
                                style: TextStyle(
                                  fontFamily: 'Poppins',
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFFFF9800),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      Text(
                        message.text,
                        style: TextStyle(
                          fontFamily: 'Poppins',
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: Colors.white,
                          height: 1.4,
                        ),
                      ),
                      UIHelper.verticalSpace(4.h),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          formattedTime,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontSize: 10.sp,
                            color: Colors.white.withValues(alpha: 0.5),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTypingIndicator(AiAgentViewModel viewModel) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 28.r,
            height: 28.r,
            decoration: const BoxDecoration(
              color: AppColors.c0C8DF8,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Text(
              viewModel.assistantInitial,
              style: TextStyle(
                fontFamily: 'Poppins',
                fontSize: 12.sp,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
          UIHelper.horizontalSpace(8.w),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: const Color(0xFF132232),
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildDot(0),
                UIHelper.horizontalSpace(4.w),
                _buildDot(1),
                UIHelper.horizontalSpace(4.w),
                _buildDot(2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDot(int index) {
    return Container(
      width: 6.r,
      height: 6.r,
      decoration: BoxDecoration(
        color: AppColors.c0C8DF8.withValues(alpha: 0.7),
        shape: BoxShape.circle,
      ),
    );
  }

  Widget _buildQuickPromptsStrip() {
    return Container(
      height: 42.h,
      margin: EdgeInsets.only(bottom: 4.h),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        itemCount: _quickPrompts.length,
        separatorBuilder: (context, index) => UIHelper.horizontalSpace(8.w),
        itemBuilder: (context, index) {
          final prompt = _quickPrompts[index];
          return GestureDetector(
            onTap: () => _sendMessage(prompt),
            behavior: HitTestBehavior.opaque,
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              decoration: BoxDecoration(
                color: const Color(0xFF0D1E30),
                borderRadius: BorderRadius.circular(20.r),
                border: Border.all(
                  color: const Color(0xFF173859),
                ),
              ),
              child: Text(
                prompt,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 11.5.sp,
                  fontWeight: FontWeight.w500,
                  color: Colors.white.withValues(alpha: 0.85),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildChatInputBar() {
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final keyboardHeight = MediaQuery.of(context).viewInsets.bottom;
    final double extraBottom = keyboardHeight > 0
        ? 12.h
        : (bottomPadding > 0 ? bottomPadding + 8.h : 22.h);

    return Container(
      padding: EdgeInsets.fromLTRB(14.w, 10.h, 14.w, extraBottom),
      decoration: const BoxDecoration(
        color: Color(0xFF071421),
        border: Border(
          top: BorderSide(
            color: Color(0xFF0F263C),
            width: 1,
          ),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Text Input Box
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: const Color(0xFF0A1E30),
                borderRadius: BorderRadius.circular(24.r),
                border: Border.all(
                  color: const Color(0xFF14385A),
                  width: 1,
                ),
              ),
              child: TextField(
                controller: _textController,
                focusNode: _focusNode,
                maxLines: 4,
                minLines: 1,
                style: TextStyle(
                  fontFamily: 'Poppins',
                  fontSize: 13.sp,
                  color: Colors.white,
                ),
                decoration: InputDecoration(
                  hintText: 'Ask a test question...',
                  hintStyle: TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13.sp,
                    color: Colors.white.withValues(alpha: 0.35),
                  ),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 12.h),
                  isDense: true,
                ),
                onSubmitted: (_) => _sendMessage(),
              ),
            ),
          ),

          UIHelper.horizontalSpace(10.w),

          // Send Button
          GestureDetector(
            onTap: () => _sendMessage(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 44.r,
              height: 44.r,
              decoration: const BoxDecoration(
                color: AppColors.c0C8DF8,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Icon(
                Icons.send_rounded,
                color: Colors.white,
                size: 20.sp,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AiResponseResult {
  final String text;
  final bool isHandover;

  const _AiResponseResult({
    required this.text,
    this.isHandover = false,
  });
}
