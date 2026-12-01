#pragma once

namespace vsp::grenades {

struct settings {
    bool enabled = false;
    bool tracers = true;
    float trail_seconds = 3.0f;
};

settings& cfg();

void render();

}
