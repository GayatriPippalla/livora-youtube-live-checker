import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/live_stream_model.dart';
import '../core/constants.dart';
import 'package:flutter/foundation.dart';
class YoutubeService {
  static const String apiKey =
    AppConstants.youtubeApiKey; // Replace with your new API key

  // Get channel ID from channel name
 Future<String?> getChannelId(
    String channelName) async {

  try {

    final url =
        "https://www.googleapis.com/youtube/v3/search"
        "?part=snippet"
        "&q=${Uri.encodeQueryComponent(channelName)}"
        "&type=channel"
        "&maxResults=1"
        "&key=$apiKey";

    final response =
        await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      return null;
    }

    final data =
        jsonDecode(response.body);

    if (data["items"].isEmpty) {
      return null;
    }

    return data["items"][0]["id"]["channelId"];

  } catch (e) {

    debugPrint(
      "getChannelId Error: $e",
    );

    return null;
  }
}
  // Get live video ID from channel ID
 Future<String?> getLiveVideoId(
    String channelId) async {

  try {

    final url =
        "https://www.googleapis.com/youtube/v3/search"
        "?part=snippet"
        "&channelId=$channelId"
        "&eventType=live"
        "&type=video"
        "&key=$apiKey";

    final response =
        await http.get(Uri.parse(url));

    if (response.statusCode == 200) {

      final data =
          jsonDecode(response.body);

      if (data["items"].isNotEmpty) {

        return data["items"][0]["id"]
            ["videoId"];
      }
    }

    return null;

  } catch (e) {

    debugPrint(
      "getLiveVideoId Error: $e",
    );

    return null;
  }
}
  // Get live stream details
 Future<LiveStreamModel?> getLiveDetails(
    String videoId) async {

  try {

    final url =
        "https://www.googleapis.com/youtube/v3/videos"
        "?part=snippet,liveStreamingDetails"
        "&id=$videoId"
        "&key=$apiKey";

    final response =
        await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      return null;
    }

    final data =
        jsonDecode(response.body);

    if (data["items"].isEmpty) {
      return null;
    }

    final item =
        data["items"][0];

    debugPrint(
      "THUMBNAIL URL => ${item["snippet"]["thumbnails"]}",
    );

    debugPrint(
      "HIGH URL => ${item["snippet"]["thumbnails"]["high"]?["url"]}",
    );

    String thumbnailUrl =
        item["snippet"]["thumbnails"]["high"]?["url"] ??
        item["snippet"]["thumbnails"]["medium"]?["url"] ??
        item["snippet"]["thumbnails"]["default"]?["url"] ??
        "";

    thumbnailUrl =
        thumbnailUrl.replaceAll(
      "_live",
      "",
    );

    debugPrint(
      "FINAL URL => $thumbnailUrl",
    );

    return LiveStreamModel(
      title:
          item["snippet"]["title"] ?? "",

      thumbnail:
          thumbnailUrl,

      videoId:
          videoId,

      startTime:
          item["liveStreamingDetails"]
                  ?["actualStartTime"] ??
              "N/A",

      viewers:
          item["liveStreamingDetails"]
                  ?["concurrentViewers"]
                  ?.toString() ??
              "N/A",
    );

  } catch (e) {

    debugPrint(
      "getLiveDetails Error: $e",
    );

    return null;
  }
}
Future<LiveStreamModel?> checkIfLive(
    String channelId) async {

  final videoId =
      await getLiveVideoId(channelId);

  if (videoId == null) {
    return null;
  }

  return await getLiveDetails(
      videoId);
}
  // Check if a channel name is live
  Future<LiveStreamModel?> checkChannelLiveByName(
      String channelName) async {

    final channelId =
        await getChannelId(channelName);

    if (channelId == null) {
      return null;
    }

    return await checkIfLive(
        channelId);
  }
}
