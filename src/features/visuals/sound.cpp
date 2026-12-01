#include "features/visuals/visuals.h"

#include <windows.h>

namespace vsp::visuals {

void sound_tick(const player& p) {
    static bool seen[1024]{};
    static DWORD last_beep = 0;

    if (p.index <= 0 || p.index >= 1024) return;

    if (p.onscreen && !seen[p.index]) {
        const DWORD now = GetTickCount();
        if (now - last_beep > 300) {
            Beep(1250, 25);
            last_beep = now;
        }
    }
    seen[p.index] = p.onscreen;
}

}
