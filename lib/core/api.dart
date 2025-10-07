class ApiConfig {
  static const baseUrl =
      "http://localhost:8000/api/v1"; // ganti dengan URL Laravel kamu

  static const login = "$baseUrl/login";
  static const logout = "$baseUrl/logout";
  static const customers = "$baseUrl/customers";
  static const records = "$baseUrl/records";
}
