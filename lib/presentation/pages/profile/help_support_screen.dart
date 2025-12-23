import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../l10n/generated/app_localizations.dart';

class FAQScreen extends StatefulWidget {
  const FAQScreen({super.key});

  @override
  State<FAQScreen> createState() => _FAQScreenState();
}

class _FAQScreenState extends State<FAQScreen> {
  final List<int> _expandedIndices = [];

  void _toggleFaq(int index) {
    setState(() {
      if (_expandedIndices.contains(index)) {
        _expandedIndices.remove(index);
      } else {
        _expandedIndices.add(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    final faqItems = [
      {'question': l10n.faqQuestion1, 'answer': l10n.faqAnswer1},
      {'question': l10n.faqQuestion2, 'answer': l10n.faqAnswer2},
      {'question': l10n.faqQuestion3, 'answer': l10n.faqAnswer3},
      {'question': l10n.faqQuestion4, 'answer': l10n.faqAnswer4},
      {'question': l10n.faqQuestion5, 'answer': l10n.faqAnswer5},
      {
        'question': l10n.faqSecurity,
        'answer':
            'Oui, nous utilisons un chiffrement de niveau bancaire et des protocoles de sécurité avancés pour protéger vos données et transactions.',
      },
      {
        'question': l10n.faqSupport,
        'answer':
            'Vous pouvez nous contacter via le chat dans l\'application, par email à support@rubitransfer.com ou par téléphone au +33 1 23 45 67 89.',
      },
    ];

    return Scaffold(
      //   backgroundColor: isDark ? Colors.black : Colors.white,
      appBar: AppBar(
        title: Text(
          l10n.faq,
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.w600,
            color: isDark ? Colors.white : Colors.black,
          ),
        ),
        // backgroundColor: isDark ? Colors.black : Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: isDark ? Colors.white : Colors.black,
          ),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Column(
        children: [
          // Liste des questions
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              itemCount: faqItems.length,
              separatorBuilder: (context, index) => Divider(
                height: 1,
                color: isDark ? Colors.grey.shade800 : Colors.grey.shade200,
              ),
              itemBuilder: (context, index) {
                final item = faqItems[index];
                final isExpanded = _expandedIndices.contains(index);

                return Container(
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: isDark
                            ? Colors.grey.shade800
                            : Colors.grey.shade200,
                      ),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Question
                      GestureDetector(
                        onTap: () => _toggleFaq(index),
                        child: Container(
                          padding: EdgeInsets.symmetric(vertical: 16.h),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item['question']!,
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeight.w500,
                                    color: isDark ? Colors.white : Colors.black,
                                  ),
                                ),
                              ),
                              SizedBox(width: 16.w),
                              Icon(
                                isExpanded ? Icons.remove : Icons.add,
                                color: isDark ? Colors.white : Colors.black,
                                size: 20.sp,
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Réponse (animée)
                      if (isExpanded) ...[
                        Divider(
                          height: 1,
                          color: isDark
                              ? Colors.grey.shade800
                              : Colors.grey.shade200,
                        ),
                        Padding(
                          padding: EdgeInsets.only(bottom: 16.h, top: 8.h),
                          child: Text(
                            item['answer']!,
                            style: TextStyle(
                              fontSize: 15.sp,
                              color: isDark
                                  ? Colors.grey.shade300
                                  : Colors.grey.shade700,
                              height: 1.5,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
