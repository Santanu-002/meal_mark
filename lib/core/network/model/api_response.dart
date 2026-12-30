typedef Json = Map<String, dynamic>;

/// The `{"data": ...}` envelope around every successful API response.
class ApiResponse<T> {
  const ApiResponse(this.data);

  factory ApiResponse.fromJson(Json json, T Function(Json data) fromData) =>
      ApiResponse(fromData(json['data'] as Json));

  final T data;
}
