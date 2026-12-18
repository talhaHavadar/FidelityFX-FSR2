@cs cs_fsr2_rcas
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_INPUT_EXPOSURE        0
#define FSR2_BIND_SRV_RCAS_INPUT            1
#define FSR2_BIND_UAV_UPSCALED_OUTPUT       2
@include ffx_fsr2_callbacks_sokol.h

layout(binding = FSR2_BIND_CB_RCAS, std140) uniform cbRCAS_t
{
    ivec4 rcasConfig;
} cbRCAS;

uvec4 RCASConfig()
{
    return uvec4(cbRCAS.rcasConfig);
}

vec4 LoadRCAS_Input(FfxInt32x2 iPxPos)
{
    return texelFetch(sampler2D(r_rcas_input, s_PointClamp), iPxPos, 0);
}

@include ../ffx_fsr2_common.h

void FsrRcasF(out FfxFloat32 pixR, out FfxFloat32 pixG, out FfxFloat32 pixB, FfxUInt32x2 ip, FfxUInt32x4 con);
@include ../ffx_fsr2_rcas.h
@include ../ffx_fsr1.h
layout(local_size_x = 64, local_size_y = 1, local_size_z = 1) in;
void main()
{
    RCAS(gl_LocalInvocationID.xyz, gl_WorkGroupID.xyz, gl_GlobalInvocationID.xyz);
}
@end
@program fsr2_rcas cs_fsr2_rcas
