#include <iostream>
#include <stdexcept>
#include "tool_config_rewriter.h"

// Usage: yaml_rewrite <in.yaml> <out.yaml> <new_yosys_bin>
int main(int argc, char** argv) {
    if (argc != 4) {
        std::cerr << "Usage: " << argv[0]
                  << " <in.yaml> <out.yaml> <new_yosys_bin>\n";
        return 1;
    }

    try {
        ToolConfigRewriter rw(argv[1]);  // constructor calls read()
        if (!rw.set_bin("yosys", argv[3])) { std::cerr << rw.last_error() << "\n"; return 1; }
        if (!rw.write(argv[2]))            { std::cerr << rw.last_error() << "\n"; return 1; }
    } catch (const std::runtime_error& e) {
        std::cerr << e.what() << "\n";
        return 1;
    }

    std::cout << "Wrote " << argv[2] << "\n";
    return 0;
}
