#pragma once

#include <string>
#include <vector>

namespace vsp::config {

const std::wstring& directory();

std::vector<std::string> list();

bool save(const std::string& name);
bool load(const std::string& name);
bool erase(const std::string& name);
bool rename(const std::string& from, const std::string& to);

std::string autoload();
bool set_autoload(const std::string& name);

void load_autoload();

}
