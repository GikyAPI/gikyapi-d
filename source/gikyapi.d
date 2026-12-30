module gikyapi;

import std.net.curl;
import std.json;

enum defaultBaseUrl = "https://gikyapi.com";

JSONValue listModels(string baseUrl = defaultBaseUrl) {
    auto body = get(baseUrl ~ "/api/catalog");
    return parseJSON(body);
}
