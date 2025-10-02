class UploadResponse {
  final String fileUrl;

  const UploadResponse({
    required this.fileUrl,
  });

  factory UploadResponse.fromJson(Map<String, dynamic> json) => UploadResponse(
    fileUrl: json['fileUrl'] ?? "",
  );
}
