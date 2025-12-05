class UserModel {
  String username;
  String password;

  String? nama;
  String? usia;
  String? gender;
  String? telp;
  String? email;
  String? alamat;


  UserModel({
    required this.username,
    required this.password,
    this.nama,
    this.usia,
    this.gender,
    this.telp,
    this.email,
    this.alamat,
  });
}
