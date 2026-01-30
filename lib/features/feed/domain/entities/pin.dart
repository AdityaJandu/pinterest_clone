class Pin {
  final String id;
  final String imageUrl;
  final String title;
  final int height; // Important for Masonry layout!
  final int width;

  Pin({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.height,
    required this.width,
  });

  // Factory to create from Pexels JSON
  factory Pin.fromMap(Map<String, dynamic> map) {
    return Pin(
      id: map['id'].toString(),
      // Pexels gives different sizes. 'large' is good for mobile.
      imageUrl: map['src']['large'],
      title: map['alt'] ?? 'Untitled Pin',
      height: map['height'],
      width: map['width'],
    );
  }
}
