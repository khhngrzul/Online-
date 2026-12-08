String? validateNewPassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Нууц үгээ оруулна уу';
  }

  if (value.length < 8 || value.length > 20) {
    return 'Нууц үг 8-20 тэмдэгт байх ёстой';
  }

  if (!RegExp(r'(?=.*[A-Z])(?=.*[a-z])(?=.*[0-9])').hasMatch(value)) {
    return 'Том, жижиг англи үсэг болон тоо агуулсан байх ёстой';
  }

  return null;
}
