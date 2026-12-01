#pragma once

#include <imgui.h>

namespace ui::menu
{

    void load_fonts( );

    void draw( ImVec2 position, ImVec2 size );
    void draw( );
    void request_focus( );

    int tab_count( );
    int subtab_count( int tab );
    void set_preview( int tab, int sub );

    ImVec2 size( );
}
