@cs cs_fsr2_accumulate
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_INPUT_EXPOSURE                         0
#define FSR2_BIND_SRV_DILATED_REACTIVE_MASKS                 1
#define FSR2_BIND_SRV_DILATED_MOTION_VECTORS                 2
#define FSR2_BIND_SRV_INTERNAL_UPSCALED                      3
#define FSR2_BIND_SRV_LOCK_STATUS                            4
#define FSR2_BIND_SRV_PREPARED_INPUT_COLOR                   5
#define FSR2_BIND_SRV_LANCZOS_LUT                            6
#define FSR2_BIND_SRV_UPSCALE_MAXIMUM_BIAS_LUT               7
#define FSR2_BIND_SRV_SCENE_LUMINANCE_MIPS                   8
#define FSR2_BIND_SRV_AUTO_EXPOSURE                          9
#define FSR2_BIND_SRV_LUMA_HISTORY                           10
#define FSR2_BIND_UAV_INTERNAL_UPSCALED                      11
#define FSR2_BIND_UAV_LOCK_STATUS                            12
#define FSR2_BIND_UAV_UPSCALED_OUTPUT                        13
#define FSR2_BIND_UAV_NEW_LOCKS                              14
#define FSR2_BIND_UAV_LUMA_HISTORY                           15
@include ffx_fsr2_callbacks_sokol.h
@include ../ffx_fsr2_common.h
@include ../ffx_fsr2_sample.h
@include ../ffx_fsr2_upsample.h
@include ../ffx_fsr2_postprocess_lock_status.h
@include ../ffx_fsr2_reproject.h
@include ../ffx_fsr2_accumulate.h
layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;
void main()
{
    uvec2 uGroupId = gl_WorkGroupID.xy;
    const uint GroupRows = (uint(DisplaySize().y) + 8 - 1) / 8;
    uGroupId.y = GroupRows - uGroupId.y - 1;
    uvec2 uDispatchThreadId = uGroupId * uvec2(8, 8) + gl_LocalInvocationID.xy;
    Accumulate(ivec2(uDispatchThreadId));
}
@end
@program fsr2_accumulate cs_fsr2_accumulate
