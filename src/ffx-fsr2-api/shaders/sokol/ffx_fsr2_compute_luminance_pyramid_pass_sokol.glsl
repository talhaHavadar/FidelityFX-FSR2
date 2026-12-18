@cs cs_fsr2_luminance
@include ffx_fsr2_sokol_prelude.h
#define FSR2_BIND_SRV_INPUT_COLOR                     0
#define FSR2_BIND_UAV_SPD_GLOBAL_ATOMIC               1
#define FSR2_BIND_UAV_EXPOSURE_MIP_LUMA_CHANGE        2
#define FSR2_BIND_UAV_EXPOSURE_MIP_5                  3
#define FSR2_BIND_UAV_AUTO_EXPOSURE                   4
@include ffx_fsr2_callbacks_sokol.h
@include ../ffx_fsr2_common.h

layout(binding = FSR2_BIND_CB_SPD, std140) uniform cbSPD_t
{
    int mips;
    int numWorkGroups;
    ivec2 workGroupOffset;
    ivec2 renderSize;
} cbSPD;

uint MipCount()
{
    return uint(cbSPD.mips);
}

uint NumWorkGroups()
{
    return uint(cbSPD.numWorkGroups);
}

uvec2 WorkGroupOffset()
{
    return uvec2(cbSPD.workGroupOffset);
}

uvec2 SPD_RenderSize()
{
    return uvec2(cbSPD.renderSize);
}

struct Fsr2SpdCounter { uint v; };
struct Fsr2SpdMip { float v; };
layout(std430, binding = FSR2_BIND_UAV_SPD_GLOBAL_ATOMIC) coherent buffer rw_spd_global_atomic_t { Fsr2SpdCounter rw_spd_global_atomic[]; };
layout(std430, binding = FSR2_BIND_UAV_EXPOSURE_MIP_5) coherent buffer rw_img_mip_5_t { Fsr2SpdMip rw_img_mip_5[]; };

uint Mip5Index(ivec2 iPxPos)
{
    return uint(iPxPos.y) * ((SPD_RenderSize().x + 31u) >> 5u) + uint(iPxPos.x);
}

vec2 SPD_LoadExposureBuffer()
{
    return imageLoad(rw_auto_exposure, ivec2(0,0)).xy;
}

void SPD_SetExposureBuffer(vec2 value)
{
    imageStore(rw_auto_exposure, ivec2(0,0), vec4(value, 0.0f, 0.0f));
}

vec4 SPD_LoadMipmap5(ivec2 iPxPos)
{
    return vec4(rw_img_mip_5[Mip5Index(iPxPos)].v, 0.0f, 0.0f, 0.0f);
}

void SPD_SetMipmap(ivec2 iPxPos, uint slice, float value)
{
    if (slice == FFX_FSR2_SHADING_CHANGE_MIP_LEVEL)
    {
        imageStore(rw_img_mip_shading_change, iPxPos, vec4(value, 0.0f, 0.0f, 0.0f));
    }
    else if (slice == 5)
    {
        rw_img_mip_5[Mip5Index(iPxPos)].v = value;
    }
}

void SPD_IncreaseAtomicCounter(inout uint spdCounter)
{
    spdCounter = atomicAdd(rw_spd_global_atomic[0].v, 1);
}

void SPD_ResetAtomicCounter()
{
    rw_spd_global_atomic[0].v = 0;
}

void SpdDownsample(FfxUInt32x2 workGroupID, FfxUInt32 localInvocationIndex, FfxUInt32 mips, FfxUInt32 numWorkGroups, FfxUInt32 slice, FfxUInt32x2 workGroupOffset);
@include ../ffx_fsr2_compute_luminance_pyramid.h
#define barrier() { memoryBarrierBuffer(); barrier(); }
@include ../ffx_spd.h

layout(local_size_x = 256, local_size_y = 1, local_size_z = 1) in;
void main()
{
    ComputeAutoExposure(gl_WorkGroupID.xyz, gl_LocalInvocationIndex);
}
@end
@program fsr2_luminance cs_fsr2_luminance
