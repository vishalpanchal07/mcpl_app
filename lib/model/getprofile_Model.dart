class GetProfileModel {
  List<Data>? data;
  String? message;
  int? status;

  GetProfileModel({this.data, this.message, this.status});

  GetProfileModel.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(new Data.fromJson(v));
      });
    }
    message = json['message'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    data['message'] = this.message;
    data['status'] = this.status;
    return data;
  }
}

class Data {
  String? designation;
  String? email;
  String? firstName;
  String? image;
  String? lastName;
  String? mobileNo;
  String? userID;
  String? userImage;

  Data(
      {this.designation,
        this.email,
        this.firstName,
        this.image,
        this.lastName,
        this.mobileNo,
        this.userID,
        this.userImage});

  Data.fromJson(Map<String, dynamic> json) {
    designation = json['Designation'];
    email = json['Email'];
    firstName = json['FirstName'];
    image = json['Image'];
    lastName = json['LastName'];
    mobileNo = json['MobileNo'];
    userID = json['UserID'];
    userImage = json['UserImage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Designation'] = this.designation;
    data['Email'] = this.email;
    data['FirstName'] = this.firstName;
    data['Image'] = this.image;
    data['LastName'] = this.lastName;
    data['MobileNo'] = this.mobileNo;
    data['UserID'] = this.userID;
    data['UserImage'] = this.userImage;
    return data;
  }
}
