class ImageModel {
  String? imageName;
  String? message;
  int? status;

  ImageModel({this.imageName, this.message, this.status});

  ImageModel.fromJson(Map<String, dynamic> json) {
    imageName = json['imageName'];
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();

    data['imageName'] = this.imageName;
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}
