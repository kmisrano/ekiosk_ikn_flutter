class MediaItem {
  final String mediaId;
  final String mediaType; //image, video, etc.
  final String mediaUrl;

  //constructor
  MediaItem({
    required this.mediaId,
    required this.mediaType,
    required this.mediaUrl,
  });

  //methods
  Map<String, dynamic> toMap() {
    return {
      'mediaId': mediaId,
      'mediaType': mediaType,
      'mediaUrl': mediaUrl,
    };
  }
}
