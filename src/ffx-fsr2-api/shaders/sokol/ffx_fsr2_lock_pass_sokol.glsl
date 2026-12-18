@cs cs_fsr2_lock
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_LOCK_INPUT_LUMA                       0
#define FSR2_BIND_UAV_NEW_LOCKS                             1
#define FSR2_BIND_UAV_RECONSTRUCTED_PREV_NEAREST_DEPTH      2
@include ffx_fsr2_callbacks_sokol.h
@include ../ffx_fsr2_common.h
@include ../ffx_fsr2_sample.h
@include ../ffx_fsr2_lock.h
layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;
void main()
{
    uvec2 uDispatchThreadId = gl_WorkGroupID.xy * uvec2(8, 8) + gl_LocalInvocationID.xy;
    ComputeLock(ivec2(uDispatchThreadId));
}
@end
@program fsr2_lock cs_fsr2_lock
