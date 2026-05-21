import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../app_theme.dart';

final fontSizeProvider =
StateProvider<double>(
      (ref) => 18,
);

class SettingsScreen
    extends ConsumerWidget {
  const SettingsScreen({
    super.key,
  });

  @override
  Widget build(
      BuildContext context,
      WidgetRef ref,
      ) {
    final darkMode =
    ref.watch(themeProvider);

    final fontSize =
    ref.watch(fontSizeProvider);

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    const primaryColor =
    Color(0xff6C63FF);

    final cardColor = isDark
        ? const Color(0xff1E1E1E)
        : Colors.white;

    final bgColor = isDark
        ? const Color(0xff121212)
        : const Color(0xffF7F8FC);

    final textColor = isDark
        ? Colors.white
        : Colors.black;

    final subtitleColor = isDark
        ? Colors.white70
        : Colors.grey;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: bgColor,
        title: Text(
          'Settings',
          style: TextStyle(
            fontSize: 32,
            fontWeight:
            FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              padding:
              const EdgeInsets.all(
                  20),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius:
                BorderRadius
                    .circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(
                        0.05),
                    blurRadius: 20,
                    offset:
                    const Offset(
                        0, 10),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding:
                    const EdgeInsets
                        .all(14),
                    decoration:
                    BoxDecoration(
                      color:
                      primaryColor
                          .withOpacity(
                          0.1),
                      borderRadius:
                      BorderRadius
                          .circular(
                          18),
                    ),
                    child: const Icon(
                      Icons.dark_mode,
                      color:
                      primaryColor,
                    ),
                  ),
                  const SizedBox(
                      width: 18),
                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [
                        Text(
                          'Dark Mode',
                          style:
                          TextStyle(
                            fontSize:
                            fontSize,
                            fontWeight:
                            FontWeight
                                .bold,
                            color:
                            textColor,
                          ),
                        ),
                        const SizedBox(
                            height: 4),
                        Text(
                          'Enable dark appearance',
                          style:
                          TextStyle(
                            color:
                            subtitleColor,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: darkMode,
                    activeColor:
                    primaryColor,
                    onChanged: (
                        value,
                        ) {
                      ref
                          .read(
                        themeProvider
                            .notifier,
                      )
                          .state = value;
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(
                height: 24),
            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(
                  22),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius:
                BorderRadius
                    .circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(
                        0.05),
                    blurRadius: 20,
                    offset:
                    const Offset(
                        0, 10),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding:
                        const EdgeInsets
                            .all(14),
                        decoration:
                        BoxDecoration(
                          color:
                          primaryColor
                              .withOpacity(
                              0.1),
                          borderRadius:
                          BorderRadius
                              .circular(
                              18),
                        ),
                        child:
                        const Icon(
                          Icons.text_fields,
                          color:
                          primaryColor,
                        ),
                      ),
                      const SizedBox(
                          width: 18),
                      Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            'Font Size',
                            style:
                            TextStyle(
                              fontSize:
                              fontSize,
                              fontWeight:
                              FontWeight
                                  .bold,
                              color:
                              textColor,
                            ),
                          ),
                          const SizedBox(
                              height: 4),
                          Text(
                            'Adjust reading size',
                            style:
                            TextStyle(
                              color:
                              subtitleColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(
                      height: 25),
                  SliderTheme(
                    data:
                    SliderTheme.of(
                        context)
                        .copyWith(
                      activeTrackColor:
                      primaryColor,
                      thumbColor:
                      primaryColor,
                    ),
                    child: Slider(
                      value: fontSize,
                      min: 14,
                      max: 30,
                      onChanged:
                          (value) {
                        ref
                            .read(
                          fontSizeProvider
                              .notifier,
                        )
                            .state = value;
                      },
                    ),
                  ),
                  Center(
                    child: Text(
                      '${fontSize.toInt()} px',
                      style:
                      TextStyle(
                        fontSize: 16,
                        color:
                        textColor,
                        fontWeight:
                        FontWeight
                            .w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(
                height: 24),
            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(
                  22),
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius:
                BorderRadius
                    .circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(
                        0.05),
                    blurRadius: 20,
                    offset:
                    const Offset(
                        0, 10),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    padding:
                    const EdgeInsets
                        .all(14),
                    decoration:
                    BoxDecoration(
                      color: Colors.red
                          .withOpacity(
                          0.1),
                      borderRadius:
                      BorderRadius
                          .circular(
                          18),
                    ),
                    child: const Icon(
                      Icons.delete,
                      color:
                      Colors.red,
                    ),
                  ),
                  const SizedBox(
                      height: 18),
                  Text(
                    'Clear Cache',
                    style: TextStyle(
                      fontSize:
                      fontSize + 2,
                      fontWeight:
                      FontWeight.bold,
                      color: textColor,
                    ),
                  ),
                  const SizedBox(
                      height: 10),
                  Text(
                    'Remove temporary saved news and refresh app storage',
                    textAlign:
                    TextAlign.center,
                    style: TextStyle(
                      color:
                      subtitleColor,
                      height: 1.6,
                      fontSize:
                      fontSize - 2,
                    ),
                  ),
                  const SizedBox(
                      height: 22),
                  SizedBox(
                    width:
                    double.infinity,
                    height: 58,
                    child:
                    ElevatedButton(
                      style:
                      ElevatedButton
                          .styleFrom(
                        backgroundColor:
                        Colors.red,
                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(
                              18),
                        ),
                      ),
                      onPressed: () {},
                      child: Text(
                        'Clear Cache',
                        style:
                        TextStyle(
                          color: Colors
                              .white,
                          fontSize:
                          fontSize,
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}