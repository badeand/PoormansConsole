# vst3host~ — drop this folder into  max-sdk/source/audio/vst3host~,
# add `add_subdirectory(vst3host~)` to max-sdk/source/audio/CMakeLists.txt
# and configure max-sdk with -DVST3_SDK_ROOT=/path/to/vst3sdk  (macOS only)
#
# Uses the current max-sdk-base layout: project() creates the MODULE target
# `vst3host_tilde` (output vst3host~.mxo) and links Max::Max / Max::MSP.

if(NOT APPLE)
	message(STATUS "vst3host~: macOS only for now, skipping")
	return()
endif()

set_property(DIRECTORY PROPERTY max::external YES)
project(vst3host_tilde LANGUAGES C CXX OBJCXX)

#--- VST3 SDK ---------------------------------------------------------------
set(VST3_SDK_ROOT "" CACHE PATH "Path to a clone of github.com/steinbergmedia/vst3sdk (recursive)")
if(NOT EXISTS "${VST3_SDK_ROOT}/pluginterfaces/base/funknown.h")
	message(FATAL_ERROR "vst3host~: set -DVST3_SDK_ROOT=/path/to/vst3sdk (cloned with --recursive)")
endif()

#--- PreSonus extension header (public domain) -------------------------------
set(PSL_EXTENSIONS_DIR "${CMAKE_CURRENT_SOURCE_DIR}/third_party/pslextensions" CACHE PATH
	"Folder containing ipslgainreduction.h")
if(NOT EXISTS "${PSL_EXTENSIONS_DIR}/ipslgainreduction.h")
	set(_psl_url "https://raw.githubusercontent.com/juce-framework/JUCE/7.0.12/modules/juce_audio_processors/format_types/pslextensions/ipslgainreduction.h")
	message(STATUS "vst3host~: downloading ipslgainreduction.h")
	file(DOWNLOAD "${_psl_url}" "${PSL_EXTENSIONS_DIR}/ipslgainreduction.h" STATUS _st TLS_VERIFY ON)
	list(GET _st 0 _code)
	if(NOT _code EQUAL 0)
		file(REMOVE "${PSL_EXTENSIONS_DIR}/ipslgainreduction.h")
		message(FATAL_ERROR "vst3host~: could not download ipslgainreduction.h. Copy it from JUCE "
			"(modules/juce_audio_processors/format_types/pslextensions) or Ardour "
			"(libs/vst3/pslextensions) into ${PSL_EXTENSIONS_DIR}")
	endif()
endif()

set(SDK ${VST3_SDK_ROOT})
file(GLOB VST3_BASE_SRC
	"${SDK}/pluginterfaces/base/*.cpp"
	"${SDK}/base/source/*.cpp"
	"${SDK}/base/thread/source/*.cpp"
)
set(VST3_HOSTING_SRC
	"${SDK}/public.sdk/source/vst/hosting/module.cpp"
	"${SDK}/public.sdk/source/vst/hosting/module_mac.mm"
	"${SDK}/public.sdk/source/vst/hosting/plugprovider.cpp"
	"${SDK}/public.sdk/source/vst/hosting/connectionproxy.cpp"
	"${SDK}/public.sdk/source/vst/hosting/hostclasses.cpp"
	"${SDK}/public.sdk/source/vst/hosting/pluginterfacesupport.cpp"
	"${SDK}/public.sdk/source/vst/hosting/processdata.cpp"
	"${SDK}/public.sdk/source/vst/hosting/parameterchanges.cpp"
	"${SDK}/public.sdk/source/vst/hosting/eventlist.cpp"
	"${SDK}/public.sdk/source/vst/vstinitiids.cpp"
	"${SDK}/public.sdk/source/common/memorystream.cpp"
	"${SDK}/public.sdk/source/common/commoniids.cpp"       # IPlugView / IPlugFrame IIDs
	"${SDK}/public.sdk/source/common/threadchecker_mac.mm" # used by ConnectionProxy
)
# file names that moved between SDK versions
foreach(_f
		"${SDK}/public.sdk/source/vst/utility/stringconvert.cpp"
		"${SDK}/public.sdk/source/common/commonstringconvert.cpp")
	if(EXISTS "${_f}")
		list(APPEND VST3_HOSTING_SRC "${_f}")
	endif()
endforeach()

# module_mac.mm in the SDK requires ARC; so does our editor
set_source_files_properties(
	"${SDK}/public.sdk/source/vst/hosting/module_mac.mm"
	"${SDK}/public.sdk/source/common/threadchecker_mac.mm"
	"${CMAKE_CURRENT_SOURCE_DIR}/editor_mac.mm"
	PROPERTIES COMPILE_FLAGS "-fobjc-arc")

#--- Max external (target created by max-sdk-base on project()) --------------
target_sources(${PROJECT_NAME} PRIVATE
	"${CMAKE_CURRENT_SOURCE_DIR}/vst3host~.cpp"
	"${CMAKE_CURRENT_SOURCE_DIR}/editor_mac.mm"
	"${CMAKE_CURRENT_SOURCE_DIR}/editor_mac.h"
	${VST3_BASE_SRC}
	${VST3_HOSTING_SRC}
)

target_include_directories(${PROJECT_NAME} PRIVATE "${SDK}" "${PSL_EXTENSIONS_DIR}")
target_compile_features(${PROJECT_NAME} PRIVATE cxx_std_17)
target_compile_definitions(${PROJECT_NAME} PRIVATE
	$<$<CONFIG:Debug>:DEVELOPMENT=1>
	$<$<NOT:$<CONFIG:Debug>>:RELEASE=1>
)
target_link_libraries(${PROJECT_NAME} PRIVATE
	"-framework Cocoa"
	"-framework CoreFoundation"
)
