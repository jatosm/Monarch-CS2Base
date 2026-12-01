#pragma once

#include <imgui.h>

namespace ui
{

    namespace text_fonts
    {
        enum : int
        {
            inter_500_10 = 0,
            inter_500_22,
            actay_wide_700_15,
            minecraft_16,
            count,
        };
    }

    void load_fonts( );
    bool fonts_ready( );

    ImFont* slot_font( int slot );
    float slot_font_size( int slot );
    float slot_font_ascent( int slot );

    void draw_text_line( ImDrawList* draw, int slot, ImVec2 position, int align, ImU32 color, const char* value );
}
