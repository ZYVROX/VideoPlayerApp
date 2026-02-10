import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_player/video_player.dart';
import 'package:videoplayer/models/videoModel.dart';

class VideoFeedPage extends StatefulWidget {
  const VideoFeedPage({super.key});

  @override
  State<VideoFeedPage> createState() => _VideoFeedPageState();
}

class _VideoFeedPageState extends State<VideoFeedPage> {
  final Map<int, VideoPlayerController> _controllers = {};
  int _focusedIndex = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();

    _initController(0);
    _initController(1);
    _initController(2);
  }

  void _initController(int index) {
    if (index < 0 ||
        index >= videoData.length ||
        _controllers.containsKey(index))
      return;

    final controller = VideoPlayerController.networkUrl(
      Uri.parse(videoData[index].videoUrl),

      videoPlayerOptions: VideoPlayerOptions(mixWithOthers: true),
    );

    _controllers[index] = controller;

    controller.initialize().then((_) {
      if (index == _focusedIndex) {
        controller.play();
        controller.setLooping(true);
      }
      if (mounted) setState(() {});
    });
  }

  void _onPageChanged(int index) {
    setState(() {
      _focusedIndex = index;
    });

    // 1. Play the current video
    _controllers[index]?.play();
    _controllers[index]?.setLooping(true);

    // 2. Pre-initialize the next AND previous videos
    _initController(index + 1); // Video below
    _initController(index - 1); // Video above (This fixes your issue)

    List<int> keysToRemove = [];
    _controllers.forEach((key, controller) {
      // 3. Pause all videos except the focused one
      if (key != index) {
        controller.pause();
      }

      // 4. Dispose controllers that are too far away (Buffer of 2)
      // This keeps controllers at index-2, index-1, index, index+1, index+2

      if ((key - index).abs() > 2) {
        keysToRemove.add(key);
      }
    });

    for (var key in keysToRemove) {
      _controllers[key]?.dispose();
      _controllers.remove(key);
    }
  }

  @override
  void dispose() {
    _pageController.dispose();
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemStatusBarContrastEnforced: false,
      ),
    );

    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        scrollDirection: Axis.vertical,
        itemCount: videoData.length,
        onPageChanged: _onPageChanged,
        itemBuilder: (context, index) {
          return VideoItem(
            data: videoData[index],
            controller: _controllers[index],
            isFocused: index == _focusedIndex,
          );
        },
      ),
    );
  }
}

class VideoItem extends StatelessWidget {
  final VideoModel data;
  final VideoPlayerController? controller;
  final bool isFocused;

  const VideoItem({
    super.key,
    required this.data,
    this.controller,
    required this.isFocused,
  });




  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemStatusBarContrastEnforced: false,
      ),
    );

    return Stack(
      children: [
        Center(
          child: (controller != null && controller!.value.isInitialized)
              ? SizedBox.expand(
                  child: FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: controller!.value.size.width,
                      height: controller!.value.size.height,
                      child: VideoPlayer(controller!),
                    ),
                  ),
                )
              : const Center(
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ),
        ),

        _buildUIOverlay(),
      ],
    );
  }

  Widget _buildUIOverlay() {
    return Stack(
      children: [
        Positioned(
          right: 15,
          bottom: 100,
          child: Column(
            children: [
              _buildCircularActionButton(Icons.favorite_border),
              _buildCircularActionButton(Icons.reply),
              _buildCircularActionButton(Icons.volume_up_outlined),
              _buildCircularActionButton(Icons.fullscreen_exit),
              _buildCircularActionButton(Icons.more_horiz),
            ],
          ),
        ),

        Positioned(
          bottom: 40,
          left: 15,
          right: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(15),
                      child: Image.network(
                        data.thumbUrl,
                        width: 85,
                        height: 85,
                        fit: BoxFit.cover,

                        cacheWidth: 250,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: Colors.grey,
                          width: 85,
                          height: 85,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.productName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          Text(
                            data.productDesc,

                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                "\$ ${data.price}",
                                style: const TextStyle(
                                  color: Color(0xFF00E676),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 8,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  "View More",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(data.userImage),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            data.userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(width: 8),
                          _buildFollowButton(),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            color: Colors.white70,
                            size: 14,
                          ),
                          Text(
                            data.location,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                data.caption,
                style: const TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildFollowButton() {
    return ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.person_add_alt_1, size: 16, color: Colors.white),
      label: const Text(
        "Follow",
        style: TextStyle(color: Colors.white, fontSize: 12),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF4285F4),
        minimumSize: const Size(80, 30),
        padding: const EdgeInsets.symmetric(horizontal: 10),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }

  Widget _buildCircularActionButton(IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Container(
        height: 45,
        width: 45,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 28),
      ),
    );
  }
}
