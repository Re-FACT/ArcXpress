#include "tool_config_rewriter.h"

#include <fstream>
#include "vtr_log.h"

ToolConfigRewriter::ToolConfigRewriter(const std::string& in_path) {
    if (!read(in_path)) {
        VTR_LOG_ERROR(error_.c_str());
    }
}

bool ToolConfigRewriter::read(const std::string& in_path) {
    try {
        root_ = YAML::LoadFile(in_path);
    } catch (const YAML::Exception& e) {
        error_ = std::string("read failed: ") + e.what();
        return false;
    }
    if (!root_.IsMap()) {
        error_ = "read failed: top-level YAML node is not a map";
        return false;
    }
    return true;
}

bool ToolConfigRewriter::set_bin(const std::string& tool, const std::string& new_bin) {
    YAML::Node section = root_[tool];
    if (!section || !section.IsMap()) {
        error_ = "section '" + tool + "' not found";
        return false;
    }
    section["bin"] = new_bin;
    return true;
}

bool ToolConfigRewriter::write(const std::string& out_path) const {
    std::ofstream ofs(out_path);
    if (!ofs) {
        error_ = "write failed: cannot open " + out_path;
        return false;
    }
    YAML::Emitter out;
    out.SetIndent(2);
    out << root_;
    if (!out.good()) {
        error_ = std::string("write failed: ") + out.GetLastError();
        return false;
    }
    ofs << out.c_str() << "\n";
    return true;
}
