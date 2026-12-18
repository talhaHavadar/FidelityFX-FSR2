@cs cs_fsr2_reconstruct
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_INPUT_MOTION_VECTORS                  0
#define FSR2_BIND_SRV_INPUT_DEPTH                           1
#define FSR2_BIND_SRV_INPUT_COLOR                           2
#define FSR2_BIND_SRV_INPUT_EXPOSURE                        3
#define FSR2_BIND_UAV_RECONSTRUCTED_PREV_NEAREST_DEPTH      4
#define FSR2_BIND_UAV_DILATED_MOTION_VECTORS                5
#define FSR2_BIND_UAV_DILATED_DEPTH                         6
#define FSR2_BIND_UAV_LOCK_INPUT_LUMA                       7
@include ffx_fsr2_callbacks_sokol.h
@include ../ffx_fsr2_common.h
@include ../ffx_fsr2_sample.h
@include ../ffx_fsr2_reconstruct_dilated_velocity_and_previous_depth.h
layout(local_size_x = 8, local_size_y = 8, local_size_z = 1) in;
void main()
{
    ReconstructAndDilate(FFX_MIN16_I2(gl_GlobalInvocationID.xy));
}
@end
@program fsr2_reconstruct cs_fsr2_reconstruct
