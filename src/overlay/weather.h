#pragma once

namespace vsp::weather {

enum kind : int {
    rain = 0,
    snow,
    storm,
    ash,
    kind_count,
};

struct settings {
    bool enabled = false;
    int type = rain;
    float intensity = 0.65f;
    float wind = 0.25f;
    float speed = 1.0f;
    float opacity = 0.85f;
    bool lightning = true;
};

settings& cfg();

const char* const* names();

void render();

}
