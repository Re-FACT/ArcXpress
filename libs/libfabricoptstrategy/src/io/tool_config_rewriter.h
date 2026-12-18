#pragma once

#include <string>
#include <yaml-cpp/yaml.h>

// Reads a tool configuration YAML file, replaces the `bin` value of a given
// tool section (e.g. "yosys"), and writes the result back out.
class ToolConfigRewriter {
public:
    // The only constructor: loads in_path via read().
    // Throws std::runtime_error if the file cannot be read.
    explicit ToolConfigRewriter(const std::string& in_path);

    ToolConfigRewriter() = delete;

    // (Re)load the original YAML file. Returns true on success.
    bool read(const std::string& in_path);

    // Replace <tool>.bin with new_bin. Returns true if the tool section exists.
    bool set_bin(const std::string& tool, const std::string& new_bin);

    // Write the (modified) YAML to out_path. Returns true on success.
    bool write(const std::string& out_path) const;

    const std::string& last_error() const { return error_; }

private:
    YAML::Node root_;
    mutable std::string error_;
};
