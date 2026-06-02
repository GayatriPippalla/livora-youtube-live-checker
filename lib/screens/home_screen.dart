import 'package:flutter/material.dart';

import '../models/live_stream_model.dart';
import '../services/youtube_service.dart';
import '../widgets/live_info_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final YoutubeService service = YoutubeService();

  final TextEditingController channelController =
      TextEditingController();

  LiveStreamModel? stream;

  bool loading = false;

  String? message;

  Future<void> checkLive() async {
    if (channelController.text.trim().isEmpty) {
      setState(() {
        message = "⚠ Please enter a channel name";
        stream = null;
      });
      return;
    }

    if (channelController.text.trim().length < 2) {
      setState(() {
        message = "❌ Enter a valid channel name";
        stream = null;
      });
      return;
    }

    setState(() {
      loading = true;
      message = null;
      stream = null;
    });

    final channelId = await service.getChannelId(
      channelController.text.trim(),
    );

    if (channelId == null) {
      setState(() {
        loading = false;
        message = "❌ Channel not found";
      });
      return;
    }

    final result =
        await service.checkIfLive(channelId);

    setState(() {
      loading = false;

      if (result == null) {
        message =
            "⚪ Channel is currently offline";
      } else {
        stream = result;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final width =
        MediaQuery.of(context).size.width;

    final isMobile =
        width < 600;

    final maxWidth =
        isMobile ? width : 1100.0;

    return Scaffold(
      backgroundColor:
          const Color(0xFFF3F2EF),

      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: maxWidth,
          ),
          child: Padding(
            padding:
                const EdgeInsets.all(20),
            child: Column(
              children: [

                // HEADER
                const Row(
                  children: [
                    Icon(
                      Icons.live_tv,
                      color: Color(0xFF0A66C2),
                      size: 40,
                    ),

                    SizedBox(width: 12),

                    Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "LivOra",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        Text(
                          "YouTube Live Status Checker",
                          style: TextStyle(
                            color:
                                Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // SEARCH FIELD
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color:
                            Colors.black12,
                        blurRadius: 12,
                        offset:
                            Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    controller:
                        channelController,
                    decoration:
                        InputDecoration(
                      hintText:
                          "Search YouTube Channel",

                      prefixIcon:
                          const Icon(
                        Icons.search,
                      ),

                      filled: true,

                      fillColor:
                          Colors.white,

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          16,
                        ),
                        borderSide:
                            BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // BUTTON
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child:
                      ElevatedButton.icon(
                    onPressed: loading
                        ? null
                        : checkLive,

                    icon: const Icon(
                      Icons.live_tv,
                    ),

                    label: const Text(
                      "Check Live Status",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          const Color(
                        0xFF0A66C2,
                      ),
                      foregroundColor:
                          Colors.white,
                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius
                                .circular(
                          16,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // LOADING
                if (loading)
                  const Column(
                    children: [
                      CircularProgressIndicator(),
                      SizedBox(height: 16),
                      Text(
                        "Checking live status...",
                      ),
                    ],
                  ),

                // MESSAGE CARDS
                if (!loading &&
                    message != null)

                  if (message!
                      .contains("❌"))
                    Card(
                      color:
                          Colors.red.shade50,
                      child:
                          const ListTile(
                        leading: Icon(
                          Icons.error,
                          color:
                              Colors.red,
                        ),
                        title: Text(
                          "Channel not found",
                        ),
                        subtitle: Text(
                          "Please verify the channel name and try again.",
                        ),
                      ),
                    )
                  else
                    const Card(
                      child: ListTile(
                        leading: Icon(
                          Icons.wifi_off,
                          color:
                              Colors.orange,
                        ),
                        title: Text(
                          "Channel is currently offline",
                        ),
                        subtitle: Text(
                          "No active live stream was detected.",
                        ),
                      ),
                    ),

                const SizedBox(height: 20),

// LIVE CARD WITH ANIMATION
Expanded(
  child: AnimatedSwitcher(
    duration: const Duration(
      milliseconds: 400,
    ),

    child: stream != null
        ? SingleChildScrollView(
            key: ValueKey(
              stream!.videoId,
            ),
            child: Center(
              child: SizedBox(
                width: 500,
                child: Padding(
                  padding:
                      const EdgeInsets.only(
                    bottom: 30,
                  ),
                  child: LiveInfoCard(
                    stream: stream!,
                  ),
                ),
              ),
            ),
          )
        : const SizedBox.shrink(),
  ),
),
                  
              ],
            ),
          ),
        ),
      ),
    );
  }
}