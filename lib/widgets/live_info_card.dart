import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../models/live_stream_model.dart';

class LiveInfoCard extends StatelessWidget {
  final LiveStreamModel stream;

  const LiveInfoCard({
    super.key,
    required this.stream,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 12,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // LIVE BADGE
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius:
                    BorderRadius.circular(30),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.circle,
                    color: Colors.white,
                    size: 12,
                  ),
                  SizedBox(width: 8),
                  Text(
                    "LIVE NOW",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // THUMBNAIL
            AspectRatio(
              aspectRatio: 16 / 9,
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(16),
                child: Image.network(
                  stream.thumbnail,
                  fit: BoxFit.cover,

                  loadingBuilder: (
                    context,
                    child,
                    loadingProgress,
                  ) {
                    if (loadingProgress ==
                        null) {
                      return child;
                    }

                    return const Center(
                      child:
                          CircularProgressIndicator(),
                    );
                  },

                  errorBuilder: (
                    context,
                    error,
                    stackTrace,
                  ) {
                    return Container(
                      color:
                          Colors.grey.shade200,
                      child: const Column(
                        mainAxisAlignment:
                            MainAxisAlignment
                                .center,
                        children: [
                          Icon(
                            Icons.live_tv,
                            size: 80,
                            color: Colors.red,
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Thumbnail Not Available",
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 20),

            // TITLE
            Text(
              stream.title,
              maxLines: 2,
              overflow:
                  TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // STATS ROW
            Row(
              children: [

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(
                            16),
                    decoration:
                        BoxDecoration(
                      color:
                          Colors.blue.shade50,
                      borderRadius:
                          BorderRadius
                              .circular(
                        16,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.people,
                          color:
                              Colors.blue,
                        ),
                        const SizedBox(
                            height: 8),
                        const Text(
                          "Viewers",
                          style:
                              TextStyle(
                            color: Colors
                                .black54,
                          ),
                        ),
                        const SizedBox(
                            height: 4),
                        Text(
                          stream.viewers,
                          style:
                              const TextStyle(
                            fontSize: 18,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Container(
                    padding:
                        const EdgeInsets.all(
                            16),
                    decoration:
                        BoxDecoration(
                      color:
                          Colors.green.shade50,
                      borderRadius:
                          BorderRadius
                              .circular(
                        16,
                      ),
                    ),
                    child: Column(
                      children: [
                        const Icon(
                          Icons.access_time,
                          color:
                              Colors.green,
                        ),
                        const SizedBox(
                            height: 8),
                        const Text(
                          "Started",
                          style:
                              TextStyle(
                            color: Colors
                                .black54,
                          ),
                        ),
                        const SizedBox(
                            height: 4),
                        Text(
                          stream.startTime
                              .split("T")
                              .first,
                          textAlign:
                              TextAlign
                                  .center,
                          style:
                              const TextStyle(
                            fontSize: 12,
                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            Container(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius:
                    BorderRadius.circular(
                        20),
              ),
              child: const Text(
                "🔴 LIVE STREAM",
                style: TextStyle(
                  color: Colors.red,
                  fontSize: 18,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            // WATCH BUTTON
            SizedBox(
              width: double.infinity,
              height: 50,
              child:
                  ElevatedButton.icon(
                onPressed: () async {
                  final url =
                      "https://youtube.com/watch?v=${stream.videoId}";

                  await launchUrl(
                    Uri.parse(url),
                  );
                },
                icon: const Icon(
                  Icons.play_arrow,
                ),
                label: const Text(
                  "Watch Live",
                ),
                style:
                    ElevatedButton.styleFrom(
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
                      12,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}