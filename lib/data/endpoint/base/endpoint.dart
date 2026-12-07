enum HttpMethod { get, post, put, delete }

abstract class Endpoint<T> {
  String get route;

  HttpMethod get method => HttpMethod.get;

  Map<String, dynamic>? get body => null;

  Map<String, dynamic>? get queryParameters => null;

  bool get requiresAuth => true;

  T parse(dynamic json);
}
