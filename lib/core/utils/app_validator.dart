class AppValidator {
  AppValidator._();

  /// Validate email format
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email tidak boleh kosong';
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return 'Format email tidak valid';
    }

    return null;
  }

  /// Validate password strength
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password tidak boleh kosong';
    }

    if (value.length < 8) {
      return 'Password minimal 8 karakter';
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return 'Password harus mengandung huruf besar';
    }

    if (!value.contains(RegExp(r'[a-z]'))) {
      return 'Password harus mengandung huruf kecil';
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Password harus mengandung angka';
    }

    return null;
  }

  /// Validate name
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama tidak boleh kosong';
    }

    if (value.length < 2) {
      return 'Nama minimal 2 karakter';
    }

    if (value.length > 50) {
      return 'Nama maksimal 50 karakter';
    }

    return null;
  }

  /// Validate username
  static String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username tidak boleh kosong';
    }

    if (value.length < 3) {
      return 'Username minimal 3 karakter';
    }

    if (value.length > 20) {
      return 'Username maksimal 20 karakter';
    }

    if (!RegExp(r'^[a-zA-Z0-9_-]+$').hasMatch(value)) {
      return 'Username hanya boleh mengandung huruf, angka, underscore, dan hyphen';
    }

    return null;
  }

  /// Validate bio
  static String? validateBio(String? value) {
    if (value != null && value.length > 500) {
      return 'Bio maksimal 500 karakter';
    }
    return null;
  }

  /// Validate recipe title
  static String? validateRecipeTitle(String? value) {
    if (value == null || value.isEmpty) {
      return 'Judul resep tidak boleh kosong';
    }

    if (value.length < 3) {
      return 'Judul resep minimal 3 karakter';
    }

    if (value.length > 100) {
      return 'Judul resep maksimal 100 karakter';
    }

    return null;
  }

  /// Validate post caption
  static String? validatePostCaption(String? value) {
    if (value == null || value.isEmpty) {
      return 'Caption tidak boleh kosong';
    }

    if (value.length > 2000) {
      return 'Caption maksimal 2000 karakter';
    }

    return null;
  }

  /// Validate comment
  static String? validateComment(String? value) {
    if (value == null || value.isEmpty) {
      return 'Komentar tidak boleh kosong';
    }

    if (value.length > 500) {
      return 'Komentar maksimal 500 karakter';
    }

    return null;
  }

  /// Validate flour weight
  static String? validateFlourWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'Berat tepung tidak boleh kosong';
    }

    final weight = double.tryParse(value);
    if (weight == null || weight <= 0) {
      return 'Berat tepung harus angka positif';
    }

    return null;
  }

  /// Validate hydration percentage
  static String? validateHydration(String? value) {
    if (value == null || value.isEmpty) {
      return 'Hidration tidak boleh kosong';
    }

    final hydration = double.tryParse(value);
    if (hydration == null || hydration < 0 || hydration > 200) {
      return 'Hidration harus antara 0-200%';
    }

    return null;
  }

  /// Validate percentage
  static String? validatePercentage(String? value) {
    if (value == null || value.isEmpty) {
      return 'Persentase tidak boleh kosong';
    }

    final percentage = double.tryParse(value);
    if (percentage == null || percentage < 0 || percentage > 100) {
      return 'Persentase harus antara 0-100%';
    }

    return null;
  }

  /// Validate number
  static String? validateNumber(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Nilai'} tidak boleh kosong';
    }

    final number = double.tryParse(value);
    if (number == null) {
      return '${fieldName ?? 'Nilai'} harus berupa angka';
    }

    return null;
  }

  /// Validate starter name
  static String? validateStarterName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Nama starter tidak boleh kosong';
    }

    if (value.length < 2) {
      return 'Nama starter minimal 2 karakter';
    }

    if (value.length > 50) {
      return 'Nama starter maksimal 50 karakter';
    }

    return null;
  }

  /// Validate not empty
  static String? validateNotEmpty(String? value, {String? fieldName}) {
    if (value == null || value.isEmpty) {
      return '${fieldName ?? 'Field'} tidak boleh kosong';
    }
    return null;
  }
}
