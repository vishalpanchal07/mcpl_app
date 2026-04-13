import 'dart:io';

class UserProfileDetailsModel {
  String? FirstName;
  String? LastName;
  String? UserName;
  String? Email;
  String? MobileNo;
  String? Designation;
  String? UserInitiate;
  File? SelectFile;

  UserProfileDetailsModel(this.FirstName, this.LastName, this.UserName,
      this.Email, this.MobileNo,
      this.Designation,
      this.UserInitiate,
      this.SelectFile);
}
