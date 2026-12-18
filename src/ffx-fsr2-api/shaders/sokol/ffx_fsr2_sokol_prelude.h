// Shared start of the FSR2 passes for sokol-shdc. Include inside a compute shader block.
#define FFX_GLSL 1
#define FFX_GPU 1
#define FFX_SKIP_EXT 1
#define FFX_HALF 0
#define SPD_NO_WAVE_OPERATIONS 1
#define FFX_FSR2_NESTED_INCLUDES_DONE 1
#ifndef FFX_FSR2_OPTION_HDR_COLOR_INPUT
#define FFX_FSR2_OPTION_HDR_COLOR_INPUT 1
#endif
#ifndef FFX_FSR2_OPTION_LOW_RESOLUTION_MOTION_VECTORS
#define FFX_FSR2_OPTION_LOW_RESOLUTION_MOTION_VECTORS 1
#endif
#ifndef FFX_FSR2_OPTION_JITTERED_MOTION_VECTORS
#define FFX_FSR2_OPTION_JITTERED_MOTION_VECTORS 0
#endif
#ifndef FFX_FSR2_OPTION_INVERTED_DEPTH
#define FFX_FSR2_OPTION_INVERTED_DEPTH 0
#endif
#ifndef FFX_FSR2_OPTION_APPLY_SHARPENING
#define FFX_FSR2_OPTION_APPLY_SHARPENING 1
#endif
#define FSR2_BIND_CB_FSR2 0
#define FSR2_BIND_CB_SPD 1
#define FSR2_BIND_CB_RCAS 1
@include ../ffx_common_types.h
@include ../ffx_core_glsl.h
@include ../ffx_core_gpu_common.h
@include ../ffx_core_gpu_common_half.h
@include ../ffx_core_portability.h
@include ../ffx_fsr2_resources.h
