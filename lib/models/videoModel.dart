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

final List<VideoModel> videoData = [
  VideoModel(
    videoUrl:
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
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
    videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerJoyrides.mp4',
    thumbUrl: 'https://picsum.photos/300/500?random=1',
    productName: "Sports Shoes",
    productDesc: "Lightweight sports shoes with breathable fabric...",
    price: "4500.0",
    userName: "Thomas",
    userImage: 'https://i.pravatar.cc/150?u=thomas',
    location: "Nigeria",
    caption: "New arrivals in stock! 👟",
  ),
  VideoModel(
    videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4',
    thumbUrl: 'https://picsum.photos/300/500?random=2',
    productName: "Smart Watch",
    productDesc: "Track fitness, heart rate, and notifications...",
    price: "12000.0",
    userName: "Sarah",
    userImage: 'https://i.pravatar.cc/150?u=sarah',
    location: "Dubai",
    caption: "Style meets performance ⌚",
  ),
  VideoModel(
    videoUrl:
        'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ElephantsDream.mp4',
    thumbUrl: 'https://picsum.photos/300/500?random=3',
    productName: "Wireless Headphones",
    productDesc: "Deep bass with noise cancellation technology...",
    price: "8500.0",
    userName: "Alex",
    userImage: 'https://i.pravatar.cc/150?u=alex',
    location: "USA",
    caption: "Pure sound, zero noise 🎧",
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

  VideoModel(
    videoUrl: 'https://samplelib.com/lib/preview/mp4/sample-10s.mp4',
    thumbUrl: 'https://images.unsplash.com/photo-1511707171634-5f897ff02aa9',
    productName: "Wireless Headphones",
    productDesc: "Experience crystal-clear sound with noise cancellation...",
    price: "8500.0",
    userName: "Alex",
    userImage: 'https://i.pravatar.cc/150?u=alex',
    location: "USA",
    caption: "Sound that moves with you 🎧",
  ),

  VideoModel(
    videoUrl:
        'https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4',
    thumbUrl: 'https://images.unsplash.com/photo-1542291026-7eec264c27ff',
    productName: "Sports Shoes",
    productDesc: "These sports shoes feature a lightweight design...",
    price: "4500.0",
    userName: "Thomas",
    userImage: 'https://i.pravatar.cc/150?u=thomas',
    location: "Nigeria",
    caption: "New arrivals in stock! 👟",
  ),
];
