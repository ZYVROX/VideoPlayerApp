// import 'package:flutter/material.dart';
// import 'package:video_player/video_player.dart';

// class VideoFeedPage extends StatefulWidget {
//   const VideoFeedPage({super.key});

//   @override
//   State<VideoFeedPage> createState() => _VideoFeedPageState();
// }

// class _VideoFeedPageState extends State<VideoFeedPage> {
//   late VideoPlayerController _controller;
//   bool _isInitialized = false;

//   @override
//   void initState() {
//     super.initState();
//     _controller = VideoPlayerController.networkUrl(
//       Uri.parse('https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4'),
//     )..initialize().then((_) {
//         setState(() {
//           _isInitialized = true;
//         });
//         _controller.play();
//         _controller.setLooping(true);
//       }).catchError((error) {
//         print("Video Error: $error");
//       });
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.black,
//       body: Stack(
//         children: [
//           // 1. FULL SCREEN VIDEO BACKGROUND
//           _isInitialized
//               ? SizedBox.expand(
//                   child: FittedBox(
//                     fit: BoxFit.cover,
//                     child: SizedBox(
//                       width: _controller.value.size.width,
//                       height: _controller.value.size.height,
//                       child: VideoPlayer(_controller),
//                     ),
//                   ),
//                 )
//               : const Center(child: CircularProgressIndicator(color: Colors.white)),

//           // 2. RIGHT SIDE ACTION BAR
//           Positioned(
//             right: 15,
//             bottom: 60, // Adjusted to match the screenshot height
//             child: Column(
//               children: [
//                 _buildCircularActionButton(Icons.favorite_border),
//                 _buildCircularActionButton(Icons.reply), // Share
//                 _buildCircularActionButton(Icons.volume_up_outlined),
//                 _buildCircularActionButton(Icons.fullscreen_exit), // Square-ish icon
//                 _buildCircularActionButton(Icons.more_horiz),
//               ],
//             ),
//           ),

//           // 3. PRODUCT CARD & USER INFO
//           Positioned(
//             bottom: 40,
//             left: 15,
//             right: 80, // Leave space for the side buttons
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 // Floating Product Card
//                 Container(
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.black.withOpacity(0.6), // Darker overlay
//                     borderRadius: BorderRadius.circular(25),
//                   ),
//                   child: Row(
//                     children: [
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(15),
//                         child: Image.network(
//                           'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
//                           width: 85, height: 85, fit: BoxFit.cover,
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             const Text("Sports Shoes", 
//                               style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
//                             const Text("These sports shoes feature a lightweight des...", 
//                               style: TextStyle(color: Colors.white70, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
//                             const SizedBox(height: 8),
//                             Row(
//                               children: [
//                                 const Text("\$ 4500.0", 
//                                   style: TextStyle(color: Color(0xFF00E676), fontWeight: FontWeight.bold, fontSize: 18)),
//                                 const Spacer(),
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
//                                   decoration: BoxDecoration(
//                                     color: Colors.white,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: const Text("View More", 
//                                     style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 const SizedBox(height: 20),
                
//                 // User Info Section
//                 Row(
//                   children: [
//                     Container(
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         border: Border.all(color: Colors.white, width: 1),
//                       ),
//                       child: const CircleAvatar(
//                         radius: 22, 
//                         backgroundImage: NetworkImage('https://via.placeholder.com/150')
//                       ),
//                     ),
//                     const SizedBox(width: 10),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             const Text("Thomas", 
//                               style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
//                             const SizedBox(width: 8),
//                             ElevatedButton.icon(
//                               onPressed: () {},
//                               icon: const Icon(Icons.person_add_alt_1, size: 16, color: Colors.white),
//                               label: const Text("Follow", style: TextStyle(color: Colors.white, fontSize: 12)),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: const Color(0xFF4285F4),
//                                 minimumSize: const Size(80, 30),
//                                 padding: const EdgeInsets.symmetric(horizontal: 10),
//                                 shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
//                               ),
//                             ),
//                           ],
//                         ),
//                         const Row(
//                           children: [
//                             Icon(Icons.location_on_outlined, color: Colors.white70, size: 14),
//                             SizedBox(width: 4),
//                             Text("Afghanistan", style: TextStyle(color: Colors.white, fontSize: 13)),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const SizedBox(height: 10),
//                 const Text("gdgj", style: TextStyle(color: Colors.white, fontSize: 14)),
//               ],
//             ),
//           ),
          
//           // Bottom Centered Add Button (Red)
      
//         ],
//       ),
//     );
//   }

//   Widget _buildCircularActionButton(IconData icon) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 8),
//       child: Container(
//         height: 45,
//         width: 45,
//         decoration: BoxDecoration(
//           color: Colors.black.withOpacity(0.3),
//           shape: BoxShape.circle,
//         ),
//         child: Icon(icon, color: Colors.white, size: 28),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

// --- DATA MODEL ---
class VideoModel {
  final String videoUrl;
  final String thumbUrl;
  final String productName;
  final String productDesc;
  final String price;
  final String userName;
  final String userImage;
  final String location;
  final String caption;

  VideoModel({
    required this.videoUrl,
    required this.thumbUrl,
    required this.productName,
    required this.productDesc,
    required this.price,
    required this.userName,
    required this.userImage,
    required this.location,
    required this.caption,
  });
}

class VideoFeedPage extends StatefulWidget {
  const VideoFeedPage({super.key});

  @override
  State<VideoFeedPage> createState() => _VideoFeedPageState();
}

class _VideoFeedPageState extends State<VideoFeedPage> {
  // --- MOCK DATA ARRAY ---
  final List<VideoModel> videoData = [
    VideoModel(
      videoUrl: 'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
      thumbUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
      productName: "Sports Shoes",
      productDesc: "These sports shoes feature a lightweight design...",
      price: "4500.0",
      userName: "Thomas",
      userImage: 'https://i.pravatar.cc/150?u=thomas',
      location: "Nigeria",
      caption: "New arrivals in stock! 👟",
    ),
    VideoModel(
      videoUrl: 'https://samplelib.com/lib/preview/mp4/sample-5s.mp4',
      thumbUrl: 'https://images.unsplash.com/photo-1523275335684-37898b6baf30',
      productName: "Smart Watch",
      productDesc: "Stay connected with the latest health tracking features...",
      price: "12000.0",
      userName: "Sarah",
      userImage: 'https://i.pravatar.cc/150?u=sarah',
      location: "Dubai",
      caption: "Check out this sleek design!",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        scrollDirection: Axis.vertical,
        itemCount: videoData.length,
        itemBuilder: (context, index) {
          return VideoItem(data: videoData[index]);
        },
      ),
    );
  }
}

// --- REUSABLE VIDEO ITEM COMPONENT ---
class VideoItem extends StatefulWidget {
  final VideoModel data;
  const VideoItem({super.key, required this.data});

  @override
  State<VideoItem> createState() => _VideoItemState();
}

class _VideoItemState extends State<VideoItem> {
  late VideoPlayerController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.data.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _isInitialized = true;
        });
        _controller.play();
        _controller.setLooping(true);
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. FULL SCREEN VIDEO BACKGROUND
        _isInitialized
            ? SizedBox.expand(
                child: FittedBox(
                  fit: BoxFit.cover,
                  child: SizedBox(
                    width: _controller.value.size.width,
                    height: _controller.value.size.height,
                    child: VideoPlayer(_controller),
                  ),
                ),
              )
            : const Center(child: CircularProgressIndicator(color: Colors.white)),

        // 2. RIGHT SIDE ACTION BAR
        Positioned(
          right: 15,
          bottom: 60,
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

        // 3. PRODUCT CARD & USER INFO
        Positioned(
          bottom: 40,
          left: 15,
          right: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Floating Product Card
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
                        widget.data.thumbUrl,
                        width: 85, height: 85, fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.data.productName, 
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                          Text(widget.data.productDesc, 
                            style: const TextStyle(color: Colors.white70, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text("\$ ${widget.data.price}", 
                                style: const TextStyle(color: Color(0xFF00E676), fontWeight: FontWeight.bold, fontSize: 18)),
                              const Spacer(),
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text("View More", 
                                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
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
              
              // User Info Section
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white, width: 1),
                    ),
                    child: CircleAvatar(
                      radius: 22, 
                      backgroundImage: NetworkImage(widget.data.userImage)
                    ),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(widget.data.userName, 
                            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
                          const SizedBox(width: 8),
                          ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.person_add_alt_1, size: 16, color: Colors.white),
                            label: const Text("Follow", style: TextStyle(color: Colors.white, fontSize: 12)),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF4285F4),
                              minimumSize: const Size(80, 30),
                              padding: const EdgeInsets.symmetric(horizontal: 10),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined, color: Colors.white70, size: 14),
                        
                          Text(widget.data.location, style: const TextStyle(color: Colors.white, fontSize: 13)),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(widget.data.caption, style: const TextStyle(color: Colors.white, fontSize: 14)),
            ],
          ),
        ),
      ],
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