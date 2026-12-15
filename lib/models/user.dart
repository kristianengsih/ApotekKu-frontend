import 'json_helpers.dart';

class User {
  final int idUser;
  final String nama;
  final String email;
  final String? noHp;

  const User({
    required this.idUser,
    required this.nama,
    required this.email,
    this.noHp,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      idUser: asInt(json['id_user']),
      nama: asString(json['nama']),
      email: asString(json['email']),
      noHp: asNullableString(json['no_hp']),
    );
  }

  Map<String, dynamic> toJson() => {
    'id_user': idUser,
    'nama': nama,
    'email': email,
    'no_hp': noHp,
  };
}
