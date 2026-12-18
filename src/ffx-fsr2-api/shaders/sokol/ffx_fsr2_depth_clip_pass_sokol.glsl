@cs cs_fsr2_depth_clip
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_RECONSTRUCTED_PREV_NEAREST_DEPTH      0
#define FSR2_BIND_SRV_DILATED_MOTION_VECTORS                1
#define FSR2_BIND_SRV_DILATED_DEPTH                         2
#define FSR2_BIND_SRV_REACTIVE_MASK                         3
#define FSR2_BIND_SRV_TRANSPARENCY_AND_COMPOSITION_MASK     4
#define FSR2_BIND_SRV_PREVIOUS_DILATED_MOTION_VECTORS       5
#define FSR2_BIND_SRV_INPUT_MOTION_VECTORS                  6
#define FSR2_BIND_SRV_INPUT_COLOR                           7
#define FSR2_BIND_SRV_INPUT_DEPTH                           8
#define FSR2_BIND_SRV_INPUT_EXPOSURE                        9
#define FSR2_BIND_UAV_DILATED_REACTIVE_MASKS                10
#define FSR2_BIND_UAV_PREPARED_INPUT_COLOR                  11
@include ffx_fsr2_callbacks_sokol.h
@include ../ffx_fsr2_common.h
@include ../ffx_fsr2_sample.h
@include ../ffx_fsr2_depth_clip.h
layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;
void main()
{
    DepthClip(ivec2(gl_GlobalInvocationID.xy));
}
@end
@program fsr2_depth_clip cs_fsr2_depth_clip
