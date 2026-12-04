
class Torrent {
  String? url;
  String? hash;
  String? quality;
  String? type;
  String? isRepack;
  String? videoCodec;
  String? bitDepth;
  String? audioChannels;
  int? seeds;
  int? peers;
  String? size;
  int? sizeBytes;
  String? dateUploaded;
  int? dateUploadedUnix;

  Torrent({
    this.url,
    this.hash,
    this.quality,
    this.type,
    this.isRepack,
    this.videoCodec,
    this.bitDepth,
    this.audioChannels,
    this.seeds,
    this.peers,
    this.size,
    this.sizeBytes,
    this.dateUploaded,
    this.dateUploadedUnix,
  });

  factory Torrent.fromJson(Map<String, dynamic> data) {
    return Torrent(
      url: data['url'] as String?,
      hash: data['hash'] as String?,
      quality: data['quality'] as String?,
      type: data['type'] as String?,
      isRepack: data['is_repack'] as String?,
      videoCodec: data['video_codec'] as String?,
      bitDepth: data['bit_depth'] as String?,
      audioChannels: data['audio_channels'] as String?,
      seeds: data['seeds'] as int?,
      peers: data['peers'] as int?,
      size: data['size'] as String?,
      sizeBytes: data['size_bytes'] as int?,
      dateUploaded: data['date_uploaded'] as String?,
      dateUploadedUnix: data['date_uploaded_unix'] as int?,
    );
  }
}
