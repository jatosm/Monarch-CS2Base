#pragma once

#include <cstdint>
#include <string>
#include <vector>

namespace vsp::skins::vpk {

bool init();
bool ready();

std::vector<std::string> list(const std::string& prefix);

bool read(const std::string& path, std::vector<std::uint8_t>& data);

bool preview(const std::string& path, std::vector<std::uint8_t>& rgba, int& width, int& height);

}
