#pragma once

/* Constants required by XML parser */

namespace arcxpress {  // Begin namespace arcxpress

constexpr const char* XML_SYNTHSTRATEGY_ROOT_NODE_NAME = "synth_strategies";

constexpr const char* XML_SYNTHSTRATEGY_NODE_STRATEGY = "strategy";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_ATTR_NAME = "name";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_ATTR_DEFAULT = "default";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_DESIGNS = "designs";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_DESIGNS_NODE_PATTERN = "pattern";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_TARGETLIB = "target_lib";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_TARGETLIB_NODE_LIB = "lib";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_COMPILE_TOOLS = "compile_tools";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_TOOL = "tool";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_TOOL_ATTR_NAME = "name";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_COMPILE = "compile";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_COMPILE_ATTR_FLATTEN = "flatten";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_COMPILE_ATTR_OPTIMIZATION_RECIPE =
  "optimization_recipe";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_NODE_SDC = "sdc";
constexpr const char* XML_SYNTHSTRATEGY_STRATEGY_SDC_NODE_FILE = "file";

}  // End of namespace arcxpress
