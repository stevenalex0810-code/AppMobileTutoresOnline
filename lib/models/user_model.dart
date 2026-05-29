class UserModel {
  final int id;

  final String nombre;

  final String correo;

  final String rol;

  final String? fotoPerfil;

  UserModel({
    required this.id,

    required this.nombre,

    required this.correo,

    required this.rol,

    this.fotoPerfil,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json["id"],

      nombre: json["nombre"],

      correo: json["correo"],

      rol: json["rol"],

      fotoPerfil: json["foto_perfil"],
    );
  }
}
