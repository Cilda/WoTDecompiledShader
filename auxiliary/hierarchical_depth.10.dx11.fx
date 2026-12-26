// Decompiled by fxopack.

struct fxo_shared_75_0_element { uint words[48]; };
groupshared fxo_shared_75_0_element fxo_shared_75_0[16];
struct fxo_shared_76_0_element { uint words[48]; };
groupshared fxo_shared_76_0_element fxo_shared_76_0[16];
struct fxo_shared_77_0_element { uint words[48]; };
groupshared fxo_shared_77_0_element fxo_shared_77_0[16];
struct fxo_shared_78_0_element { uint words[48]; };
groupshared fxo_shared_78_0_element fxo_shared_78_0[16];
struct fxo_shared_79_0_element { uint words[48]; };
groupshared fxo_shared_79_0_element fxo_shared_79_0[16];
struct fxo_shared_80_0_element { uint words[48]; };
groupshared fxo_shared_80_0_element fxo_shared_80_0[16];
struct fxo_shared_81_0_element { uint words[48]; };
groupshared fxo_shared_81_0_element fxo_shared_81_0[16];
struct fxo_shared_82_0_element { uint words[48]; };
groupshared fxo_shared_82_0_element fxo_shared_82_0[16];
struct fxo_shared_83_0_element { uint words[48]; };
groupshared fxo_shared_83_0_element fxo_shared_83_0[16];
struct fxo_shared_84_0_element { uint words[48]; };
groupshared fxo_shared_84_0_element fxo_shared_84_0[16];
struct fxo_shared_85_0_element { uint words[48]; };
groupshared fxo_shared_85_0_element fxo_shared_85_0[16];
struct fxo_shared_86_0_element { uint words[48]; };
groupshared fxo_shared_86_0_element fxo_shared_86_0[16];
struct fxo_shared_87_0_element { uint words[48]; };
groupshared fxo_shared_87_0_element fxo_shared_87_0[16];
struct fxo_shared_88_0_element { uint words[48]; };
groupshared fxo_shared_88_0_element fxo_shared_88_0[16];
struct fxo_shared_89_0_element { uint words[48]; };
groupshared fxo_shared_89_0_element fxo_shared_89_0[16];
struct fxo_shared_90_0_element { uint words[48]; };
groupshared fxo_shared_90_0_element fxo_shared_90_0[16];
struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
};

struct VFogParams
{
    float fogStart;
    float fogDistance;
    uint fogTextureDepth;
    uint fogEnabled;
    float curveCConst;
    float curvePConst;
};

struct WindParamsPack
{
    float4 p0;
    float4 p1;
};

struct SunLight
{
    float4 m_color;
    float4 m_ambient;
    float4 m_ambientTint;
    float3 m_dir;
};

struct VisibilityTunnelParams
{
    float workingDistance;
    float screenSpaceFactor;
    float nearConeRadius;
    float farConeRadius;
    float opacityPower;
    float maxAspectRatio;
    float minimumFade;
    int enabled;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct SimplifiedDeferredParams
{
    float terrainBakedShadowFactor;
    float bakedAOToShadowsMult;
    float bakedAOPower;
    float vegetationMetallicMult;
    float transmissionMult;
    float simplifiedRenderer;
    float waterReflectionAttenuation;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 lightmaskParams;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
    float4 lightmaskParams;
};

shared ubuffer PerFrame
{
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    bool g_decalsBufferEnable : DecalsBufferEnable;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    float4 g_localFogForwardParams : LocalFogForwardParams;
    float4 g_localFogForwardEnable : LocalFogForwardEnable;
    FogParams g_fogParams : FogParams;
    VFogParams g_volumetricFogParams : VolumetricFogParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_envLumMultipliers : EnvLumMultipliers = float4(1.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMMipsNumber : PMREMMipsNumber;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    float4 g_particlesParams : ParticlesParams;
    float g_maxDetailDistance : MaxDetailDistance;
    VisibilityTunnelParams g_visTunnelParticlesParams : VisibilityTunnelParticlesParams;
    VisibilityTunnelParams g_visTunnelObjectsParams : VisibilityTunnelObjectsParams;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterShadingParams : ClusterShadingParams;
    SimplifiedDeferredParams g_simplifiedDeferredParams : SimplifiedDeferredParams;
    float4 g_TAAParams2 : TAAParams2;
};

shared ubuffer PerScreen
{
    float4 g_screen : Screen;
};

shared ubuffer PerView
{
    float4x4 g_viewMat : View;
    float4x4 g_invViewMat : InvView;
    float4x4 g_projMat : Projection;
    float4x4 g_viewProjMat : ViewProjection;
    float4x4 g_invViewProjMat : InvViewProjection;
    float4x4 g_lastViewProjMat : LastViewProjection;
    float4x4 g_jitteredViewProjMat : JitteredViewProjection;
    float4x4 g_jitteredProjMat : JitteredProjection;
    float4x4 g_environmentMat : EnvironmentTransform;
    float4x4 g_cameraDirsWS : CameraDirsWS;
    float4x4 g_cameraDirsVS : CameraDirsVS;
    float4x4 g_asmDistantIndexTexMat : AsmDistantIndexTexMat;
    float4x4 g_asmIndexTexMat : AsmIndexTexMat;
    float4x4 g_asmInvDistantIndexTexMat : AsmInvDistantIndexTexMat;
    float4x4 g_asmInvIndexTexMat : AsmInvIndexTexMat;
    float4x4 g_worldReconstructionMat : WorldReconstructionMat;
    float4 g_fogParamsView : FogParamsView;
    float4 g_cameraPos : CameraPos;
    float4 g_lastCameraPos : LastCameraPos;
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

ubuffer HierarchicalDepth
{
    uint g_groupsCountX;
    uint g_groupsCountY;
    uint g_curMipWidth;
    uint g_curMipHeight;
    uint g_prevMipWidth;
    uint g_prevMipHeight;
};

ubuffer Debug
{
    uint g_debugMip;
    float g_debugRemapRangeStart;
    float g_debugRemapRangeEnd;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float3 groupDepth16[256];

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < bool exposed = true; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < bool exposed = true; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 5 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int destBlend < bool exposed = true; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
('ONE', 2);
('SRCCOLOR', 3);
('INVSRCCOLOR', 4);
('SRCALPHA', 5);
('INVSRCALPHA', 6);
('DESTALPHA', 7);
('INVDESTALPHA', 8);
('DESTCOLOR', 9);
('INVDESTCOLOR', 10);
('SRCALPHASAT', 11);"; > = 6 : [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11];
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_swizzleThreads = true : [true, false];
selection bool g_buildHiZMip = true : [true, false];
selection bool g_buildWaterHiZMip = true : [true, false];
selection bool g_considerHyperbolicWater = false : [true, false];
selection bool g_includeExtraColumn = false : [true, false];
selection bool g_includeExtraRow = false : [true, false];
selection bool g_considerWater = false : [true, false];
selection uint g_waterMipsCount = 2 : [2, 3, 4, 5, 6];
selection bool g_debugLinearDepth = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_decalsBuffer0 : DecalsBuffer0;
shared Texture2D g_decalsBuffer1 : DecalsBuffer1;
shared Texture2D g_decalsBuffer2 : DecalsBuffer2;
shared Texture2D g_decalsBuffer3 : DecalsBuffer3;
shared Texture2D g_decalsBufferDepth : DecalsBufferDepth;
shared Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
shared Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
shared Texture2D g_ditherTexture : DitherTexture;
shared Texture2D g_moments : OITMoments;
shared Texture2D g_opticalDepth : OITOpticalDepth;
shared Texture3D g_volumetricFogTexture : VolumetricFogTexture;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D g_deviceDepthSRV;
Texture2D g_prevMipSRV;
Texture2D g_prevWaterMipSRV;
Texture2D g_mip0SRV;
Texture2D g_waterMip0SRV;
Texture2D g_mip1SRV;
Texture2D g_waterMip1SRV;
Texture2D g_curWaterMipSRV;
Texture2D g_debugSRV;
RWTexture2D g_mip0UAV;
RWTexture2D g_waterMip0UAV;
RWTexture2D g_curMipUAV;
RWTexture2D g_curWaterMipUAV;
RWTexture2D g_mip1UAV;
RWTexture2D g_waterMip1UAV;
RWTexture2D g_waterMip2UAV;
RWTexture2D g_waterMip3UAV;
RWTexture2D g_waterMip4UAV;
RWTexture2D g_waterMip5UAV;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_debugSRVSampler = sampler_state
{
    Texture = g_debugSRV;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float sv_depth0 : SV_Depth0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_2
{
    float sv_target0 : SV_Target0;
    float sv_target1 : SV_Target1;
    float sv_depth0 : SV_Depth0;
};

struct PS_OUTPUT_3
{
    float sv_target0 : SV_Target0;
    float sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool ConsiderHyperbolicWater, uniform bool ConsiderWater)
{
    PS_OUTPUT output;
    int2 value = int2(input.sv_position0.xy);
    float4 waterMip1SRVSample;
    if (ConsiderWater)
    {
        waterMip1SRVSample = g_waterMip1SRV.Load(int3(value, 0));
    }
    if (!ConsiderHyperbolicWater || !ConsiderWater)
    {
        float2 ratio = g_farNearPlane.xz / (g_farNearPlane.xz - g_farNearPlane.zx);
        float mip1SRVX;
        if (ConsiderWater)
        {
            mip1SRVX = abs(waterMip1SRVSample.x);
        }
        else
        {
            mip1SRVX = g_mip1SRV.Load(int3(value, 0)).x;
        }
        output.sv_depth0 = 1.0 - (ratio.x + ratio.y / mip1SRVX);
    }
    else
    {
        output.sv_depth0 = abs(waterMip1SRVSample.y);
    }
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool SwizzleThreads)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (SwizzleThreads == true) {
        uint4 r3 = 0u;
        uint4 r4 = 0u;

        r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
        r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
        uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
        uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
        const uint4 fxo_dividend_64 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
        const uint4 fxo_divisor_64 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
        const uint4 fxo_safe_divisor_64 = max(fxo_divisor_64, 1u);
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
        const uint4 fxo_dividend_87 = asuint(asfloat(uint4((fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x)));
        const uint4 fxo_divisor_87 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
        const uint4 fxo_safe_divisor_87 = max(fxo_divisor_87, 1u);
        r0.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 / fxo_safe_divisor_64).x;
        r0.y = fxo_tmp_ssa_s3.y;
        r0.z = fxo_tmp_ssa_s4.z;
        r0.w = fxo_tmp_ssa_s2.w;
        r1.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x;
        r2.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 / fxo_safe_divisor_87).x;
        r3.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 % fxo_safe_divisor_87).x;
        r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
        r4.y = ((r1.xxxx & (31u).xxxx)).y;
        r2.y = r3.xxxx.y;
        uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
        r0.yz = fxo_tmp_ssa_s5.yz;
        r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
        uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
        const uint4 fxo_dividend_148 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
        const uint4 fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
        const uint4 fxo_safe_divisor_148 = max(fxo_divisor_148, 1u);
        r0.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
        r1.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
        r1.y = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
        r1.z = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
        r1.w = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
        r0.xyzw = (r1 << (uint4(5u, 5u, 5u, 5u) & 31u)).xyzw;
        uint4 fxo_tmp_ssa_s7 = ((uint4(groupThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + r0);
        r0.xyzw = asuint(fxo_tmp_ssa_s7).xyzw;
        r0.xyzw = (asint((r0 + uint4(1u, 1u, 1u, 1u)))).xyzw;
        uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint(r0.zwzz) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
        r1.x = (asuint(uint4(fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y)) | asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x))).x;
        r1.y = fxo_tmp_ssa_s8.y;
    }
    else {

        uint4 fxo_tmp_ssa_s13 = asuint((asfloat(((asuint(((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(1u, 1u, 1u, 1u)).zwzz) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
        r0.xyzw = asuint(((uint4(dispatchThreadID, 0u).xyxy * uint4(2u, 2u, 2u, 2u)) + uint4(1u, 1u, 1u, 1u))).xyzw;
        r1.x = (asuint(uint4(fxo_tmp_ssa_s13.y, fxo_tmp_ssa_s13.y, fxo_tmp_ssa_s13.y, fxo_tmp_ssa_s13.y)) | asuint(uint4(fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.x))).x;
        r1.y = fxo_tmp_ssa_s13.y;
    }
    if (asuint((r1.xxxx).x) == 0u) {
        r0.xyzw = asuint((float4(r0))).xyzw;
        r1.xy = asuint((float4(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))).xy;
        if (SwizzleThreads == true) {
            precise float4 fxo_tmp_precise_s9 = (asfloat(r0.zwzz) / asfloat(r1.xyxx));
            uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
            r1.xy = fxo_tmp_ssa_s10.xy;
        }
        else {
            precise float4 fxo_tmp_precise_s14 = (asfloat(r0.zwzz) / asfloat(r1.xyxx));
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            r1.xy = fxo_tmp_ssa_s15.xy;
        }
        r1.xyzw = asuint((g_curWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
        if (SwizzleThreads == true) {
            precise float4 fxo_tmp_precise_s11 = (asfloat(r0.zwzw) + float4(-0.5f, -0.5f, 0.5f, -0.5f));
            r2.xyzw = asuint((fxo_tmp_precise_s11)).xyzw;
        }
        else {
            precise float4 fxo_tmp_precise_s16 = (asfloat(r0.zwzw) + float4(-0.5f, -0.5f, 0.5f, -0.5f));
            r2.xyzw = asuint((fxo_tmp_precise_s16)).xyzw;
        }
        r2.xyzw = asuint((asfloat(int4(asfloat(r2))))).xyzw;
        g_curMipUAV[asuint(r2.xyyy).xy] = asfloat(r1.wwww);
        g_curMipUAV[asuint(r2.zwww).xy] = asfloat(r1.zzzz);
        if (SwizzleThreads == true) {
            precise float4 fxo_tmp_precise_s12 = (asfloat(r0) + float4(-0.5f, 0.5f, 0.5f, 0.5f));
            r0.xyzw = asuint((fxo_tmp_precise_s12)).xyzw;
        }
        else {
            precise float4 fxo_tmp_precise_s17 = (asfloat(r0) + float4(-0.5f, 0.5f, 0.5f, 0.5f));
            r0.xyzw = asuint((fxo_tmp_precise_s17)).xyzw;
        }
        r0.xyzw = asuint((asfloat(int4(asfloat(r0))))).xyzw;
        g_curMipUAV[asuint(r0.xyyy).xy] = asfloat(r1.xxxx);
        g_curMipUAV[asuint(r0.zwww).xy] = asfloat(r1.yyyy);
    }
    return;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;
    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool DebugLinearDepth)
{
    PS_OUTPUT_1 output;
    float4 debugSRVSample = tex2Dlod(g_debugSRVSampler, float4(input.texcoord1, 0.0, float(g_debugMip)));
    float debugSRVX;
    if (DebugLinearDepth)
    {
        debugSRVX = debugSRVSample.x;
    }
    else
    {
        debugSRVX = debugSRVSample.y;
    }
    output.sv_target0 = (min(abs(debugSRVX), g_debugRemapRangeEnd) - g_debugRemapRangeStart) / g_debugRemapRangeEnd;
    return output;
}

PS_OUTPUT_2 fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    float2 value = float2(uint2(input.sv_position0.xy * 2.0));
    float ratio = value.x / float(g_prevMipWidth);
    float ratio1 = value.y / float(g_prevMipHeight);
    float4 prevMipSRVSample = g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(ratio, ratio1));
    float4 prevWaterMipSRVSample = g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        float2(ratio, ratio1));
    float value1 = abs(prevMipSRVSample.w) < abs(prevMipSRVSample.z) ? prevMipSRVSample.z : prevMipSRVSample.w;
    float value2 = abs(value1) < abs(prevMipSRVSample.y) ? prevMipSRVSample.y : value1;
    float value3 = abs(value2) < abs(prevMipSRVSample.x) ? prevMipSRVSample.x : value2;
    if (0.9999 - value3 < 0.0)
    {
        discard;
    }
    float2 ratio2 = g_farNearPlane.xz / (g_farNearPlane.xz - g_farNearPlane.zx);
    float value4 = abs(prevWaterMipSRVSample.w) < abs(prevWaterMipSRVSample.z) ? prevWaterMipSRVSample.z
        : prevWaterMipSRVSample.w;
    float value5 = abs(value4) < abs(prevWaterMipSRVSample.y) ? prevWaterMipSRVSample.y : value4;
    output.sv_target0 = value3;
    output.sv_target1 = abs(value5) < abs(prevWaterMipSRVSample.x) ? prevWaterMipSRVSample.x : value5;
    output.sv_depth0 = 1.0 - (ratio2.x + ratio2.y / abs(value3));
    return output;
}

PS_OUTPUT_3 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_3 output;
    float4 deviceDepthSRVSample = g_deviceDepthSRV.Load(int3(int2(input.sv_position0.xy), 0));
    if (deviceDepthSRVSample.x - 0.0001 < 0.0)
    {
        discard;
    }
    float ratio = g_farNearPlane.z / lerp(g_farNearPlane.x, g_farNearPlane.z, 1.0 - deviceDepthSRVSample.x);
    output.sv_target0 = ratio;
    output.sv_target1 = ratio;
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry7(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool BuildHiZMip, uniform bool BuildWaterHiZMip, uniform bool ConsiderHyperbolicWater, uniform bool IncludeExtraColumn, uniform bool IncludeExtraRow, uniform bool SwizzleThreads)
{
    if (SwizzleThreads == true) {
        if (ConsiderHyperbolicWater == true) {
            if (BuildWaterHiZMip == true) {
                uint4 r0 = 0u;
                uint4 r1 = 0u;
                uint4 r2 = 0u;
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
                uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
                uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
                if (BuildHiZMip == true) {
                    const uint4 fxo_dividend_72 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_72 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_72 = max(fxo_divisor_72, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_95 = asuint(asfloat(uint4((fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x)));
                    const uint4 fxo_divisor_95 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_95 = max(fxo_divisor_95, 1u);
                    r0.x = (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 / fxo_safe_divisor_72).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x;
                    r2.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 / fxo_safe_divisor_95).x;
                    r3.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
                }
                else {
                    const uint4 fxo_dividend_64 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_64 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_64 = max(fxo_divisor_64, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_87 = asuint(asfloat(uint4((fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x)));
                    const uint4 fxo_divisor_87 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_87 = max(fxo_divisor_87, 1u);
                    r0.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 / fxo_safe_divisor_64).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x;
                    r2.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 / fxo_safe_divisor_87).x;
                    r3.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 % fxo_safe_divisor_87).x;
                }
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = ((r1.xxxx & (31u).xxxx)).y;
                r2.y = r3.xxxx.y;
                uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
                r0.yz = fxo_tmp_ssa_s5.yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
                if (BuildHiZMip == true) {
                    const uint4 fxo_dividend_156 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_156 = max(fxo_divisor_156, 1u);
                    uint4 fxo_ssa_171_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_187_0 = asuint((asfloat(((asuint(fxo_ssa_171_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_171_0.xyzw;
                    r1.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x;
                    r1.y = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
                    r1.z = (asuint(uint4(fxo_ssa_187_0.w, fxo_ssa_187_0.w, fxo_ssa_187_0.w, fxo_ssa_187_0.w)) | asuint(uint4(fxo_ssa_187_0.z, fxo_ssa_187_0.z, fxo_ssa_187_0.z, fxo_ssa_187_0.z))).z;
                    r1.w = fxo_ssa_187_0.w;
                }
                else {
                    const uint4 fxo_dividend_148 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_148 = max(fxo_divisor_148, 1u);
                    uint4 fxo_ssa_163_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_179_0 = asuint((asfloat(((asuint(fxo_ssa_163_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_163_0.xyzw;
                    r1.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
                    r1.y = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
                    r1.z = (asuint(uint4(fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w)) | asuint(uint4(fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z))).z;
                    r1.w = fxo_ssa_179_0.w;
                }
                if (asuint((r1.zzzz).x) == 0u) {
                    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                    r1.xy = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))))).xy;
                    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
                    r1.xy = asuint((float4(r1.xyxx))).xy;
                    r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                    precise float4 fxo_tmp_precise_s7 = (asfloat(r1.xyxx) / asfloat(r1.zwzz));
                    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
                    r1.xy = fxo_tmp_ssa_s8.xy;
                    if (BuildHiZMip == true) {
                        r2.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.z = asuint((asfloat(((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).z;
                        r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.zzzz))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.zzzz))).z;
                        g_curMipUAV[asuint(r0.xwww).xy] = asfloat(r1.zzzz);
                    }
                    else {
                    }
                    r2.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r1.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r3.x = asuint((asfloat(((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                    r2.w = asuint((asfloat(((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                    r2.z = asuint((asfloat(((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r2.xzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).xzw;
                    r3.x = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                    r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                    r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r2.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).y;
                    g_curWaterMipUAV[asuint(r0.xyzw).xy] = asfloat(r2.xyzw);
                }
                return;
            }
            else {
                if (BuildHiZMip == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
                    uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
                    uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
                    const uint4 fxo_dividend_64 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_64 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_64 = max(fxo_divisor_64, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_87 = asuint(asfloat(uint4((fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x)));
                    const uint4 fxo_divisor_87 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_87 = max(fxo_divisor_87, 1u);
                    r0.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 / fxo_safe_divisor_64).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x;
                    r2.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 / fxo_safe_divisor_87).x;
                    r3.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 % fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = ((r1.xxxx & (31u).xxxx)).y;
                    r2.y = r3.xxxx.y;
                    uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
                    r0.yz = fxo_tmp_ssa_s5.yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
                    const uint4 fxo_dividend_148 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_148 = max(fxo_divisor_148, 1u);
                    uint4 fxo_ssa_163_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_179_0 = asuint((asfloat(((asuint(fxo_ssa_163_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_163_0.xyzw;
                    r1.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
                    r1.y = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
                    r1.z = (asuint(uint4(fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w)) | asuint(uint4(fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z))).z;
                    r1.w = fxo_ssa_179_0.w;
                    if (asuint((r1.zzzz).x) == 0u) {
                        r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))))).xy;
                        r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_tmp_precise_s7 = (asfloat(r1.xyxx) / asfloat(r1.zwzz));
                        uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
                        r1.xy = fxo_tmp_ssa_s8.xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curMipUAV[asuint(r0.xyzw).xy] = asfloat(r1.xxxx);
                    }
                    return;
                }
                else {

                    return;
                }
            }
        }
        else {
            if (BuildWaterHiZMip == true) {
                uint4 r0 = 0u;
                uint4 r1 = 0u;
                uint4 r2 = 0u;
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
                uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
                uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
                if (BuildHiZMip == true) {
                    const uint4 fxo_dividend_72 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_72 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_72 = max(fxo_divisor_72, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_95 = asuint(asfloat(uint4((fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x, (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x)));
                    const uint4 fxo_divisor_95 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_95 = max(fxo_divisor_95, 1u);
                    r0.x = (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 / fxo_safe_divisor_72).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_72 == 0u ? 0xffffffffu : fxo_dividend_72 % fxo_safe_divisor_72).x;
                    r2.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 / fxo_safe_divisor_95).x;
                    r3.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
                }
                else {
                    const uint4 fxo_dividend_64 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_64 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_64 = max(fxo_divisor_64, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_87 = asuint(asfloat(uint4((fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x)));
                    const uint4 fxo_divisor_87 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_87 = max(fxo_divisor_87, 1u);
                    r0.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 / fxo_safe_divisor_64).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x;
                    r2.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 / fxo_safe_divisor_87).x;
                    r3.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 % fxo_safe_divisor_87).x;
                }
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = ((r1.xxxx & (31u).xxxx)).y;
                r2.y = r3.xxxx.y;
                uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
                r0.yz = fxo_tmp_ssa_s5.yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
                if (BuildHiZMip == true) {
                    const uint4 fxo_dividend_156 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_156 = max(fxo_divisor_156, 1u);
                    uint4 fxo_ssa_171_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x, (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_187_0 = asuint((asfloat(((asuint(fxo_ssa_171_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_171_0.xyzw;
                    r1.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x;
                    r1.y = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
                    r1.z = (asuint(uint4(fxo_ssa_187_0.w, fxo_ssa_187_0.w, fxo_ssa_187_0.w, fxo_ssa_187_0.w)) | asuint(uint4(fxo_ssa_187_0.z, fxo_ssa_187_0.z, fxo_ssa_187_0.z, fxo_ssa_187_0.z))).z;
                    r1.w = fxo_ssa_187_0.w;
                }
                else {
                    const uint4 fxo_dividend_148 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_148 = max(fxo_divisor_148, 1u);
                    uint4 fxo_ssa_163_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_179_0 = asuint((asfloat(((asuint(fxo_ssa_163_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_163_0.xyzw;
                    r1.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
                    r1.y = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
                    r1.z = (asuint(uint4(fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w)) | asuint(uint4(fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z))).z;
                    r1.w = fxo_ssa_179_0.w;
                }
                if (asuint((r1.zzzz).x) == 0u) {
                    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                    r1.xy = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))))).xy;
                    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
                    r1.xy = asuint((float4(r1.xyxx))).xy;
                    r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                    precise float4 fxo_tmp_precise_s7 = (asfloat(r1.xyxx) / asfloat(r1.zwzz));
                    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
                    r1.xy = fxo_tmp_ssa_s8.xy;
                    if (BuildHiZMip == true) {
                        r2.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.z = asuint((asfloat(((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).z;
                        r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.zzzz))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.zzzz))).z;
                        g_curMipUAV[asuint(r0.xwww).xy] = asfloat(r1.zzzz);
                    }
                    else {
                    }
                    r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                    r2.x = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                    r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                    r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                    g_curWaterMipUAV[asuint(r0.xyzw).xy] = asfloat(r1.xxxx);
                }
                return;
            }
            else {
                if (BuildHiZMip == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
                    uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
                    uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
                    const uint4 fxo_dividend_64 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
                    const uint4 fxo_divisor_64 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
                    const uint4 fxo_safe_divisor_64 = max(fxo_divisor_64, 1u);
                    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
                    uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
                    const uint4 fxo_dividend_87 = asuint(asfloat(uint4((fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x, (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x)));
                    const uint4 fxo_divisor_87 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
                    const uint4 fxo_safe_divisor_87 = max(fxo_divisor_87, 1u);
                    r0.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 / fxo_safe_divisor_64).x;
                    r0.y = fxo_tmp_ssa_s3.y;
                    r0.z = fxo_tmp_ssa_s4.z;
                    r0.w = fxo_tmp_ssa_s2.w;
                    r1.x = (fxo_divisor_64 == 0u ? 0xffffffffu : fxo_dividend_64 % fxo_safe_divisor_64).x;
                    r2.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 / fxo_safe_divisor_87).x;
                    r3.x = (fxo_divisor_87 == 0u ? 0xffffffffu : fxo_dividend_87 % fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = ((r1.xxxx & (31u).xxxx)).y;
                    r2.y = r3.xxxx.y;
                    uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
                    r0.yz = fxo_tmp_ssa_s5.yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
                    const uint4 fxo_dividend_148 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
                    const uint4 fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_safe_divisor_148 = max(fxo_divisor_148, 1u);
                    uint4 fxo_ssa_163_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x, (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
                    uint4 fxo_ssa_179_0 = asuint((asfloat(((asuint(fxo_ssa_163_0.xxxw) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)))) ? 0xffffffffu : 0u)));
                    r0.xyzw = fxo_ssa_163_0.xyzw;
                    r1.x = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 % fxo_safe_divisor_148).x;
                    r1.y = (fxo_divisor_148 == 0u ? 0xffffffffu : fxo_dividend_148 / fxo_safe_divisor_148).x;
                    r1.z = (asuint(uint4(fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w, fxo_ssa_179_0.w)) | asuint(uint4(fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z, fxo_ssa_179_0.z))).z;
                    r1.w = fxo_ssa_179_0.w;
                    if (asuint((r1.zzzz).x) == 0u) {
                        r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))))).xy;
                        r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_tmp_precise_s7 = (asfloat(r1.xyxx) / asfloat(r1.zwzz));
                        uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
                        r1.xy = fxo_tmp_ssa_s8.xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curMipUAV[asuint(r0.xyzw).xy] = asfloat(r1.xxxx);
                    }
                    return;
                }
                else {

                    return;
                }
            }
        }
    }
    else {
        if (ConsiderHyperbolicWater == true) {
            if (BuildWaterHiZMip == true) {
                uint4 r0 = 0u;
                uint4 r1 = 0u;
                uint4 r2 = 0u;

                uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
                r0.x = (asuint(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)) | asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x))).x;
                r0.y = fxo_tmp_ssa_s9.y;
                if (asuint((r0.xxxx).x) == 0u) {
                    r0.xy = (((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u))).xy;
                    r0.xy = asuint((float4(r0.xyxx))).xy;
                    r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                    precise float4 fxo_tmp_precise_s10 = (asfloat(r0.xyxx) / asfloat(r0.zwzz));
                    uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
                    r0.xy = fxo_tmp_ssa_s11.xy;
                    if (BuildHiZMip == true) {
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.z = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).z;
                        r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.zzzz))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.zzzz);
                    }
                    else {
                    }
                    r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r0.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r2.x = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                    r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                    r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r1.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).xzw;
                    r2.x = asuint((asfloat(((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                    r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                    r0.z = asuint((asfloat(((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r1.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).y;
                    g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r1.xyzw);
                }
                return;
            }
            else {
                if (BuildHiZMip == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
                    r0.x = (asuint(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)) | asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x))).x;
                    r0.y = fxo_tmp_ssa_s9.y;
                    if (asuint((r0.xxxx).x) == 0u) {
                        r0.xy = (((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u))).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_tmp_precise_s12 = (asfloat(r0.xyxx) / asfloat(r0.zwzz));
                        uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
                        r0.xy = fxo_tmp_ssa_s13.xy;
                        r0.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat(((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz)))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat(((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                    return;
                }
                else {

                    return;
                }
            }
        }
        else {
            if (BuildWaterHiZMip == true) {
                uint4 r0 = 0u;
                uint4 r1 = 0u;

                uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
                r0.x = (asuint(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)) | asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x))).x;
                r0.y = fxo_tmp_ssa_s9.y;
                if (asuint((r0.xxxx).x) == 0u) {
                    r0.xy = (((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u))).xy;
                    r0.xy = asuint((float4(r0.xyxx))).xy;
                    r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                    precise float4 fxo_tmp_precise_s12 = (asfloat(r0.xyxx) / asfloat(r0.zwzz));
                    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
                    r0.xy = fxo_tmp_ssa_s13.xy;
                    if (BuildHiZMip == true) {
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.z = asuint((asfloat(((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz)))) ? 0xffffffffu : 0u))).z;
                        r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.zzzz))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.zzzz);
                    }
                    else {
                    }
                    r0.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                    r1.x = asuint((asfloat(((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz)))) ? 0xffffffffu : 0u))).x;
                    r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                    r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy)))) ? 0xffffffffu : 0u))).w;
                    r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                    r0.z = asuint((asfloat(((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).z;
                    r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                    g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                }
                return;
            }
            else {
                if (BuildHiZMip == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
                    r0.x = (asuint(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)) | asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x))).x;
                    r0.y = fxo_tmp_ssa_s9.y;
                    if (asuint((r0.xxxx).x) == 0u) {
                        r0.xy = (((uint4(dispatchThreadID, 0u).xyxx * uint4(2u, 2u, 0u, 0u)) + uint4(1u, 1u, 0u, 0u))).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_tmp_precise_s12 = (asfloat(r0.xyxx) / asfloat(r0.zwzz));
                        uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
                        r0.xy = fxo_tmp_ssa_s13.xy;
                        r0.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat(((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz)))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat(((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy)))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat(((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                    return;
                }
                else {

                    return;
                }
            }
        }
    }
}

[numthreads(16, 16, 1)]
void fxo_entry9(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool ConsiderHyperbolicWater, uniform bool SwizzleThreads)
{
    uint4 r0 = 0u;
    if (SwizzleThreads == true) {
        uint4 r1 = 0u;
        uint4 r2 = 0u;
        uint4 r3 = 0u;
        uint4 r4 = 0u;

        r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
        r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
        uint4 fxo_tmp_ssa_s1 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
        uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
        const uint4 fxo_dividend_69 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
        const uint4 fxo_divisor_69 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
        const uint4 fxo_safe_divisor_69 = max(fxo_divisor_69, 1u);
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
        const uint4 fxo_dividend_92 = asuint(asfloat(uint4((fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 % fxo_safe_divisor_69).x, (fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 % fxo_safe_divisor_69).x, (fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 % fxo_safe_divisor_69).x, (fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 % fxo_safe_divisor_69).x)));
        const uint4 fxo_divisor_92 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
        const uint4 fxo_safe_divisor_92 = max(fxo_divisor_92, 1u);
        r0.x = (fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 / fxo_safe_divisor_69).x;
        r0.y = fxo_tmp_ssa_s3.y;
        r0.z = fxo_tmp_ssa_s4.z;
        r0.w = fxo_tmp_ssa_s2.w;
        r1.x = (fxo_divisor_69 == 0u ? 0xffffffffu : fxo_dividend_69 % fxo_safe_divisor_69).x;
        r2.x = (fxo_divisor_92 == 0u ? 0xffffffffu : fxo_dividend_92 / fxo_safe_divisor_92).x;
        r3.x = (fxo_divisor_92 == 0u ? 0xffffffffu : fxo_dividend_92 % fxo_safe_divisor_92).x;
        r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
        r4.y = ((r1.xxxx & (31u).xxxx)).y;
        r2.y = r3.xxxx.y;
        uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
        r0.yz = fxo_tmp_ssa_s5.yz;
        r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
        uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
        const uint4 fxo_dividend_153 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
        const uint4 fxo_divisor_153 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
        const uint4 fxo_safe_divisor_153 = max(fxo_divisor_153, 1u);
        uint4 fxo_ssa_168_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u))) | ((asuint(uint4((fxo_divisor_153 == 0u ? 0xffffffffu : fxo_dividend_153 % fxo_safe_divisor_153).x, (fxo_divisor_153 == 0u ? 0xffffffffu : fxo_dividend_153 / fxo_safe_divisor_153).x, (fxo_divisor_153 == 0u ? 0xffffffffu : fxo_dividend_153 % fxo_safe_divisor_153).x, (fxo_divisor_153 == 0u ? 0xffffffffu : fxo_dividend_153 % fxo_safe_divisor_153).x)) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u)))));
        uint4 fxo_ssa_184_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_168_0.x, fxo_ssa_168_0.y, fxo_ssa_168_0.x, fxo_ssa_168_0.x)) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
        r0.xy = fxo_ssa_168_0.xy;
        r1.x = (asuint(uint4(fxo_ssa_184_0.y, fxo_ssa_184_0.y, fxo_ssa_184_0.y, fxo_ssa_184_0.y)) | asuint(uint4(fxo_ssa_184_0.x, fxo_ssa_184_0.x, fxo_ssa_184_0.x, fxo_ssa_184_0.x))).x;
        r1.y = fxo_ssa_184_0.y;
        if (asuint((r1.xxxx).x) == 0u) {
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            if (ConsiderHyperbolicWater == true) {
                r1.y = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).yxzw)).y;
                precise float4 fxo_tmp_precise_s7 = ((-asfloat(r1.yyyy)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
                r0.z = fxo_tmp_ssa_s8.z;
            }
            else {
                r0.z = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).yzxw)).z;
                precise float4 fxo_tmp_precise_s16 = ((-asfloat(r0.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
                r0.z = fxo_tmp_ssa_s17.z;
            }
            precise float4 fxo_tmp_expr_s9 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s10 = ((-fxo_tmp_expr_s9.xxxx) + fxo_tmp_expr_s9.zzzz);
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            r0.w = fxo_tmp_ssa_s11.w;
            precise float4 fxo_tmp_precise_s12 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
            r0.z = fxo_tmp_ssa_s13.z;
            precise float4 fxo_tmp_precise_s14 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz));
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            if (ConsiderHyperbolicWater == true) {
                r1.xzw = fxo_tmp_ssa_s15.xzw;
                g_mip0UAV[asuint(r0.xyyy).xy] = asfloat(r1.wwww);
                g_waterMip0UAV[asuint(r0.xyyy).xy] = asfloat(r1.xyzw);
            }
            else {
                r0.z = fxo_tmp_ssa_s15.z;
                g_mip0UAV[asuint(r0.xyyy).xy] = asfloat(r0.zzzz);
                g_waterMip0UAV[asuint(r0.xyyy).xy] = asfloat(r0.zzzz);
            }
        }
    }
    else {
        if (ConsiderHyperbolicWater == true) {
            uint4 r1 = 0u;

            uint4 fxo_tmp_ssa_s18 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
            r0.x = (asuint(uint4(fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y)) | asuint(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x))).x;
            r0.y = fxo_tmp_ssa_s18.y;
            if (asuint((r0.xxxx).x) == 0u) {
                r0.xy = uint4(dispatchThreadID, 0u).xyxx.xy;
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r0.y = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).yxzw)).y;
                precise float4 fxo_tmp_precise_s19 = ((-asfloat(r0.yyyy)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
                r1.x = fxo_tmp_ssa_s20.x;
                precise float4 fxo_tmp_expr_s21 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_tmp_precise_s22 = ((-fxo_tmp_expr_s21.xxxx) + fxo_tmp_expr_s21.zzzz);
                uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
                r1.y = fxo_tmp_ssa_s23.y;
                precise float4 fxo_tmp_precise_s24 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
                r1.x = fxo_tmp_ssa_s25.x;
                precise float4 fxo_tmp_precise_s26 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
                r0.xzw = fxo_tmp_ssa_s27.xzw;
                g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.wwww);
                g_waterMip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xyzw);
            }
        }
        else {
        }
        if (ConsiderHyperbolicWater == false) {

            uint4 fxo_tmp_ssa_s18 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
            r0.x = (asuint(uint4(fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s18.y)) | asuint(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s18.x))).x;
            r0.y = fxo_tmp_ssa_s18.y;
            if (asuint((r0.xxxx).x) == 0u) {
                r0.xy = uint4(dispatchThreadID, 0u).xyxx.xy;
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r0.x = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).xyzw)).x;
                precise float4 fxo_tmp_precise_s28 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
                r0.x = fxo_tmp_ssa_s29.x;
                precise float4 fxo_tmp_expr_s30 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_tmp_precise_s31 = ((-fxo_tmp_expr_s30.xxxx) + fxo_tmp_expr_s30.zzzz);
                uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
                r0.y = fxo_tmp_ssa_s32.y;
                precise float4 fxo_tmp_precise_s33 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));
                r0.x = fxo_tmp_ssa_s34.x;
                precise float4 fxo_tmp_precise_s35 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx));
                uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
                r0.x = fxo_tmp_ssa_s36.x;
                g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                g_waterMip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
            }
        }
    }
    return;
}

// shader #71 -> fxo_shader_group0()
[numthreads(16, 16, 1)]
void fxo_shader_group0(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.xy = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(4294967264u, 31u, 0u, 0u))).xy;
    uint4 fxo_ssa_47_0 = ((r0.xxxx * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_56_0 = ((uint4)(max(asuint(uint4(r0.y, r0.y, r0.y, r0.y)), asuint((1u).xxxx))));
    uint4 fxo_ssa_63_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    uint4 fxo_ssa_71_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_63_0.z, fxo_ssa_63_0.z, fxo_ssa_63_0.z, fxo_ssa_63_0.z)) >= asuint(uint4(fxo_ssa_47_0.x, fxo_ssa_47_0.x, fxo_ssa_47_0.x, fxo_ssa_47_0.x)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_ssa_71_0.x;
    r0.y = fxo_ssa_56_0.y;
    r0.z = fxo_ssa_63_0.z;
    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).w;
    const uint4 fxo_dividend_86 = asuint(asfloat(r0.zzzz));
    const uint4 fxo_divisor_86 = asuint(asfloat(r0.wwww));
    const uint4 fxo_safe_divisor_86 = max(fxo_divisor_86, 1u);
    const uint4 fxo_dividend_95 = asuint(asfloat(uint4((fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x)));
    const uint4 fxo_divisor_95 = asuint(asfloat(r0.yyyy));
    const uint4 fxo_safe_divisor_95 = max(fxo_divisor_95, 1u);
    r1.x = (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 / fxo_safe_divisor_86).x;
    r2.x = (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x;
    r3.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 / fxo_safe_divisor_95).x;
    r3.y = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
    r4.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
    r4.x = (r2.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r2.xxxx & (31u).xxxx)).y;
    r0.y = (r1.xxxx << ((5u).xxxx & 31u)).y;
    float4 fxo_expr_0 = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx));
    uint4 fxo_ssa_139_0 = (((uint4(asuint(fxo_expr_0).x, asuint(fxo_expr_0).x, asuint(fxo_expr_0).x, asuint(fxo_expr_0).x) * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + uint4(r0.y, r0.y, r0.y, r0.y)));
    float4 fxo_expr_1 = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx));
    const uint4 fxo_dividend_156 = asuint(asfloat(uint4(asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x)));
    const uint4 fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_156 = max(fxo_divisor_156, 1u);
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx)));
    r0.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
    r0.z = fxo_ssa_0.z;
    r1.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x;
    r1.y = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
    r0.xy = (uint4(groupThreadID, 0u).xyxx << (uint4(1u, 1u, 0u, 0u) & 31u)).xy;
    uint4 fxo_ssa_180_0 = ((uint4)((asuint(r0.xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    uint4 fxo_ssa_197_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(r1.xyyy) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    r0.xy = fxo_ssa_180_0.xy;
    r1.xyzw = fxo_ssa_197_0.xyzw;
    r0.xy = (asint((r0.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_223_0 = asuint((float4(r0.xyxx)));
    uint4 fxo_ssa_228_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_234 = (asfloat(uint4(fxo_ssa_223_0.x, fxo_ssa_223_0.y, fxo_ssa_223_0.x, fxo_ssa_223_0.x)) / asfloat(uint4(fxo_ssa_228_0.z, fxo_ssa_228_0.w, fxo_ssa_228_0.z, fxo_ssa_228_0.z)));
    uint4 fxo_ssa_234_0 = asuint((fxo_precise_234));
    uint4 fxo_ssa_241_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).y, asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).x)).xy).xyzw));
    float4 fxo_expr_2 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_3 = asfloat(fxo_ssa_241_0.zzzz);
    bool4 fxo_expr_4 = (abs(fxo_expr_2) < abs(fxo_expr_3));
    float4 fxo_expr_5 = asfloat((fxo_expr_4) ? 0xffffffffu : 0u);
    uint4 fxo_expr_6 = asuint(fxo_expr_5);
    uint4 fxo_expr_7 = uint4(fxo_expr_6.z, fxo_expr_6.z, fxo_expr_6.z, fxo_expr_6.z);
    float4 fxo_expr_8 = asfloat(fxo_ssa_241_0.zzzz);
    float4 fxo_expr_9 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_10 = (asuint(asfloat(fxo_expr_7)) != 0u ? fxo_expr_8 : fxo_expr_9);
    uint4 fxo_expr_11 = asuint(fxo_expr_10);
    uint4 fxo_expr_12 = uint4(fxo_expr_11.z, fxo_expr_11.z, fxo_expr_11.z, fxo_expr_11.z);
    float4 fxo_expr_13 = abs(asfloat(fxo_expr_12));
    float4 fxo_expr_14 = asfloat(fxo_ssa_241_0.yyyy);
    bool4 fxo_expr_15 = (fxo_expr_13 < abs(fxo_expr_14));
    float4 fxo_expr_16 = asfloat((fxo_expr_15) ? 0xffffffffu : 0u);
    uint4 fxo_expr_17 = asuint(fxo_expr_5);
    uint4 fxo_expr_18 = uint4(fxo_expr_17.z, fxo_expr_17.z, fxo_expr_17.z, fxo_expr_17.z);
    float4 fxo_expr_19 = asfloat(fxo_ssa_241_0.zzzz);
    float4 fxo_expr_20 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_21 = (asuint(asfloat(fxo_expr_18)) != 0u ? fxo_expr_19 : fxo_expr_20);
    uint4 fxo_ssa_279_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w))) != 0u ? asfloat(fxo_ssa_241_0.yyyy) : asfloat(uint4(asuint(fxo_expr_21).z, asuint(fxo_expr_21).z, asuint(fxo_expr_21).z, asuint(fxo_expr_21).z))));
    uint fxo_expr_22 = fxo_ssa_279_0.z;
    uint4 fxo_expr_23 = uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22);
    float4 fxo_expr_24 = abs(asfloat(fxo_expr_23));
    float4 fxo_expr_25 = asfloat(fxo_ssa_241_0.xxxx);
    bool4 fxo_expr_26 = (fxo_expr_24 < abs(fxo_expr_25));
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_297_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_27).w, asuint(fxo_expr_27).w, asuint(fxo_expr_27).w, asuint(fxo_expr_27).w))) != 0u ? asfloat(fxo_ssa_241_0.xxxx) : asfloat(uint4(fxo_ssa_279_0.z, fxo_ssa_279_0.z, fxo_ssa_279_0.z, fxo_ssa_279_0.z))));
    uint4 fxo_ssa_306_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_317_0 = ((uint4)(min(asuint(r1), asuint(fxo_ssa_306_0))));
    g_mip1UAV[asuint(fxo_ssa_317_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_297_0.z, fxo_ssa_297_0.z, fxo_ssa_297_0.z, fxo_ssa_297_0.z));
    uint4 fxo_ssa_331_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).y, asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).x)).xy).xyzw));
    uint4 fxo_ssa_342_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).y, asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).x)).xy).xyzw));
    float4 fxo_expr_28 = asfloat(fxo_ssa_331_0.wwww);
    float4 fxo_expr_29 = asfloat(fxo_ssa_331_0.zzzz);
    bool4 fxo_expr_30 = (abs(fxo_expr_28) < abs(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_expr_32 = asuint(fxo_expr_31);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
    float4 fxo_expr_34 = asfloat(fxo_ssa_331_0.zzzz);
    float4 fxo_expr_35 = asfloat(fxo_ssa_331_0.wwww);
    float4 fxo_expr_36 = (asuint(asfloat(fxo_expr_33)) != 0u ? fxo_expr_34 : fxo_expr_35);
    uint4 fxo_ssa_371_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z))) < abs(asfloat(uint4(fxo_ssa_331_0.y, fxo_ssa_331_0.y, fxo_ssa_331_0.y, fxo_ssa_331_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_37 = asuint(fxo_expr_31);
    uint4 fxo_expr_38 = uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x);
    float4 fxo_expr_39 = asfloat(fxo_ssa_331_0.zzzz);
    float4 fxo_expr_40 = asfloat(fxo_ssa_331_0.wwww);
    float4 fxo_expr_41 = (asuint(asfloat(fxo_expr_38)) != 0u ? fxo_expr_39 : fxo_expr_40);
    uint4 fxo_ssa_380_0 = asuint((asuint(asfloat(uint4(fxo_ssa_371_0.w, fxo_ssa_371_0.w, fxo_ssa_371_0.w, fxo_ssa_371_0.w))) != 0u ? asfloat(uint4(fxo_ssa_331_0.y, fxo_ssa_331_0.y, fxo_ssa_331_0.y, fxo_ssa_331_0.y)) : asfloat(uint4(asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z))));
    uint4 fxo_ssa_389_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_380_0.y, fxo_ssa_380_0.y, fxo_ssa_380_0.y, fxo_ssa_380_0.y))) < abs(asfloat(uint4(fxo_ssa_331_0.x, fxo_ssa_331_0.x, fxo_ssa_331_0.x, fxo_ssa_331_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_398_0 = asuint((asuint(asfloat(uint4(fxo_ssa_389_0.z, fxo_ssa_389_0.z, fxo_ssa_389_0.z, fxo_ssa_389_0.z))) != 0u ? asfloat(uint4(fxo_ssa_331_0.x, fxo_ssa_331_0.x, fxo_ssa_331_0.x, fxo_ssa_331_0.x)) : asfloat(uint4(fxo_ssa_380_0.y, fxo_ssa_380_0.y, fxo_ssa_380_0.y, fxo_ssa_380_0.y))));
    float4 fxo_expr_42 = asfloat(fxo_ssa_342_0.wwww);
    float4 fxo_expr_43 = asfloat(fxo_ssa_342_0.zzzz);
    bool4 fxo_expr_44 = (abs(fxo_expr_42) < abs(fxo_expr_43));
    float4 fxo_expr_45 = asfloat((fxo_expr_44) ? 0xffffffffu : 0u);
    uint4 fxo_expr_46 = asuint(fxo_expr_45);
    uint4 fxo_expr_47 = uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x);
    float4 fxo_expr_48 = asfloat(fxo_ssa_342_0.zzzz);
    float4 fxo_expr_49 = asfloat(fxo_ssa_342_0.wwww);
    float4 fxo_expr_50 = (asuint(asfloat(fxo_expr_47)) != 0u ? fxo_expr_48 : fxo_expr_49);
    uint4 fxo_ssa_425_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_50).z, asuint(fxo_expr_50).z, asuint(fxo_expr_50).z, asuint(fxo_expr_50).z))) < abs(asfloat(uint4(fxo_ssa_342_0.y, fxo_ssa_342_0.y, fxo_ssa_342_0.y, fxo_ssa_342_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_51 = asuint(fxo_expr_45);
    uint4 fxo_expr_52 = uint4(fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x);
    float4 fxo_expr_53 = asfloat(fxo_ssa_342_0.zzzz);
    float4 fxo_expr_54 = asfloat(fxo_ssa_342_0.wwww);
    float4 fxo_expr_55 = (asuint(asfloat(fxo_expr_52)) != 0u ? fxo_expr_53 : fxo_expr_54);
    uint4 fxo_ssa_434_0 = asuint((asuint(asfloat(uint4(fxo_ssa_425_0.w, fxo_ssa_425_0.w, fxo_ssa_425_0.w, fxo_ssa_425_0.w))) != 0u ? asfloat(uint4(fxo_ssa_342_0.y, fxo_ssa_342_0.y, fxo_ssa_342_0.y, fxo_ssa_342_0.y)) : asfloat(uint4(asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z, asuint(fxo_expr_55).z))));
    uint4 fxo_ssa_443_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_434_0.y, fxo_ssa_434_0.y, fxo_ssa_434_0.y, fxo_ssa_434_0.y))) < abs(asfloat(uint4(fxo_ssa_342_0.x, fxo_ssa_342_0.x, fxo_ssa_342_0.x, fxo_ssa_342_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_452_0 = asuint((asuint(asfloat(uint4(fxo_ssa_443_0.z, fxo_ssa_443_0.z, fxo_ssa_443_0.z, fxo_ssa_443_0.z))) != 0u ? asfloat(uint4(fxo_ssa_342_0.x, fxo_ssa_342_0.x, fxo_ssa_342_0.x, fxo_ssa_342_0.x)) : asfloat(uint4(fxo_ssa_434_0.y, fxo_ssa_434_0.y, fxo_ssa_434_0.y, fxo_ssa_434_0.y))));
    g_waterMip1UAV[asuint(fxo_ssa_317_0.xyzw.xyzw).xy] = asfloat(uint4(fxo_ssa_398_0.x, fxo_ssa_452_0.y, fxo_ssa_398_0.z, fxo_ssa_398_0.w));
    r0.x = fxo_ssa_342_0.x;
    r0.y = fxo_ssa_434_0.y;
    r0.z = fxo_ssa_443_0.z;
    r0.w = fxo_ssa_425_0.w;
    r1.xyzw = fxo_ssa_317_0.xyzw;
    r2.x = fxo_ssa_398_0.x;
    r2.y = fxo_ssa_452_0.y;
    r2.zw = fxo_ssa_398_0.zw;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_342_0.wwww)) < abs(asfloat(fxo_ssa_342_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    return;

}

// Shader permutation values:
// shader #71

// shader #72 -> fxo_shader_group1()
[numthreads(16, 16, 1)]
void fxo_shader_group1(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.xy = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(4294967264u, 31u, 0u, 0u))).xy;
    uint4 fxo_ssa_47_0 = ((r0.xxxx * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_56_0 = ((uint4)(max(asuint(uint4(r0.y, r0.y, r0.y, r0.y)), asuint((1u).xxxx))));
    uint4 fxo_ssa_63_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    uint4 fxo_ssa_71_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_63_0.z, fxo_ssa_63_0.z, fxo_ssa_63_0.z, fxo_ssa_63_0.z)) >= asuint(uint4(fxo_ssa_47_0.x, fxo_ssa_47_0.x, fxo_ssa_47_0.x, fxo_ssa_47_0.x)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_ssa_71_0.x;
    r0.y = fxo_ssa_56_0.y;
    r0.z = fxo_ssa_63_0.z;
    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).w;
    const uint4 fxo_dividend_86 = asuint(asfloat(r0.zzzz));
    const uint4 fxo_divisor_86 = asuint(asfloat(r0.wwww));
    const uint4 fxo_safe_divisor_86 = max(fxo_divisor_86, 1u);
    const uint4 fxo_dividend_95 = asuint(asfloat(uint4((fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x, (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x)));
    const uint4 fxo_divisor_95 = asuint(asfloat(r0.yyyy));
    const uint4 fxo_safe_divisor_95 = max(fxo_divisor_95, 1u);
    r1.x = (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 / fxo_safe_divisor_86).x;
    r2.x = (fxo_divisor_86 == 0u ? 0xffffffffu : fxo_dividend_86 % fxo_safe_divisor_86).x;
    r3.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 / fxo_safe_divisor_95).x;
    r3.y = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
    r4.x = (fxo_divisor_95 == 0u ? 0xffffffffu : fxo_dividend_95 % fxo_safe_divisor_95).x;
    r4.x = (r2.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r2.xxxx & (31u).xxxx)).y;
    r0.y = (r1.xxxx << ((5u).xxxx & 31u)).y;
    float4 fxo_expr_0 = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx));
    uint4 fxo_ssa_139_0 = (((uint4(asuint(fxo_expr_0).x, asuint(fxo_expr_0).x, asuint(fxo_expr_0).x, asuint(fxo_expr_0).x) * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + uint4(r0.y, r0.y, r0.y, r0.y)));
    float4 fxo_expr_1 = (asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx));
    const uint4 fxo_dividend_156 = asuint(asfloat(uint4(asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x, asint((uint4(asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z, asuint(fxo_expr_1).z) + uint4(fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x, fxo_ssa_139_0.x))).x)));
    const uint4 fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_156 = max(fxo_divisor_156, 1u);
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx)));
    r0.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
    r0.z = fxo_ssa_0.z;
    r1.x = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 % fxo_safe_divisor_156).x;
    r1.y = (fxo_divisor_156 == 0u ? 0xffffffffu : fxo_dividend_156 / fxo_safe_divisor_156).x;
    r0.xy = (uint4(groupThreadID, 0u).xyxx << (uint4(1u, 1u, 0u, 0u) & 31u)).xy;
    uint4 fxo_ssa_180_0 = ((uint4)((asuint(r0.xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    uint4 fxo_ssa_197_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(r1.xyyy) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    r0.xy = fxo_ssa_180_0.xy;
    r1.xyzw = fxo_ssa_197_0.xyzw;
    r0.xy = (asint((r0.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_223_0 = asuint((float4(r0.xyxx)));
    uint4 fxo_ssa_228_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_234 = (asfloat(uint4(fxo_ssa_223_0.x, fxo_ssa_223_0.y, fxo_ssa_223_0.x, fxo_ssa_223_0.x)) / asfloat(uint4(fxo_ssa_228_0.z, fxo_ssa_228_0.w, fxo_ssa_228_0.z, fxo_ssa_228_0.z)));
    uint4 fxo_ssa_234_0 = asuint((fxo_precise_234));
    uint4 fxo_ssa_241_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).y, asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).x)).xy).xyzw));
    uint4 fxo_ssa_252_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).y, asuint(fxo_ssa_234_0).x, asuint(fxo_ssa_234_0).x)).xy).xyzw));
    float4 fxo_expr_2 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_3 = asfloat(fxo_ssa_241_0.zzzz);
    bool4 fxo_expr_4 = (abs(fxo_expr_2) < abs(fxo_expr_3));
    float4 fxo_expr_5 = asfloat((fxo_expr_4) ? 0xffffffffu : 0u);
    uint4 fxo_expr_6 = asuint(fxo_expr_5);
    uint4 fxo_expr_7 = uint4(fxo_expr_6.x, fxo_expr_6.x, fxo_expr_6.x, fxo_expr_6.x);
    float4 fxo_expr_8 = asfloat(fxo_ssa_241_0.zzzz);
    float4 fxo_expr_9 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_10 = (asuint(asfloat(fxo_expr_7)) != 0u ? fxo_expr_8 : fxo_expr_9);
    uint4 fxo_ssa_281_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_10).z, asuint(fxo_expr_10).z, asuint(fxo_expr_10).z, asuint(fxo_expr_10).z))) < abs(asfloat(uint4(fxo_ssa_241_0.y, fxo_ssa_241_0.y, fxo_ssa_241_0.y, fxo_ssa_241_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_11 = asuint(fxo_expr_5);
    uint4 fxo_expr_12 = uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x);
    float4 fxo_expr_13 = asfloat(fxo_ssa_241_0.zzzz);
    float4 fxo_expr_14 = asfloat(fxo_ssa_241_0.wwww);
    float4 fxo_expr_15 = (asuint(asfloat(fxo_expr_12)) != 0u ? fxo_expr_13 : fxo_expr_14);
    uint4 fxo_ssa_290_0 = asuint((asuint(asfloat(uint4(fxo_ssa_281_0.w, fxo_ssa_281_0.w, fxo_ssa_281_0.w, fxo_ssa_281_0.w))) != 0u ? asfloat(uint4(fxo_ssa_241_0.y, fxo_ssa_241_0.y, fxo_ssa_241_0.y, fxo_ssa_241_0.y)) : asfloat(uint4(asuint(fxo_expr_15).z, asuint(fxo_expr_15).z, asuint(fxo_expr_15).z, asuint(fxo_expr_15).z))));
    uint4 fxo_ssa_299_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y))) < abs(asfloat(uint4(fxo_ssa_241_0.x, fxo_ssa_241_0.x, fxo_ssa_241_0.x, fxo_ssa_241_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_308_0 = asuint((asuint(asfloat(uint4(fxo_ssa_299_0.z, fxo_ssa_299_0.z, fxo_ssa_299_0.z, fxo_ssa_299_0.z))) != 0u ? asfloat(uint4(fxo_ssa_241_0.x, fxo_ssa_241_0.x, fxo_ssa_241_0.x, fxo_ssa_241_0.x)) : asfloat(uint4(fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y))));
    uint4 fxo_ssa_317_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_328_0 = ((uint4)(min(asuint(r1), asuint(fxo_ssa_317_0))));
    g_mip1UAV[asuint(fxo_ssa_328_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_308_0.x, fxo_ssa_308_0.x, fxo_ssa_308_0.x, fxo_ssa_308_0.x));
    float4 fxo_expr_16 = asfloat(fxo_ssa_252_0.wwww);
    float4 fxo_expr_17 = asfloat(fxo_ssa_252_0.zzzz);
    bool4 fxo_expr_18 = (abs(fxo_expr_16) < abs(fxo_expr_17));
    float4 fxo_expr_19 = asfloat((fxo_expr_18) ? 0xffffffffu : 0u);
    uint4 fxo_expr_20 = asuint(fxo_expr_19);
    uint4 fxo_expr_21 = uint4(fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x);
    float4 fxo_expr_22 = asfloat(fxo_ssa_252_0.zzzz);
    float4 fxo_expr_23 = asfloat(fxo_ssa_252_0.wwww);
    float4 fxo_expr_24 = (asuint(asfloat(fxo_expr_21)) != 0u ? fxo_expr_22 : fxo_expr_23);
    uint4 fxo_ssa_360_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_24).z, asuint(fxo_expr_24).z, asuint(fxo_expr_24).z, asuint(fxo_expr_24).z))) < abs(asfloat(uint4(fxo_ssa_252_0.y, fxo_ssa_252_0.y, fxo_ssa_252_0.y, fxo_ssa_252_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_25 = asuint(fxo_expr_19);
    uint4 fxo_expr_26 = uint4(fxo_expr_25.x, fxo_expr_25.x, fxo_expr_25.x, fxo_expr_25.x);
    float4 fxo_expr_27 = asfloat(fxo_ssa_252_0.zzzz);
    float4 fxo_expr_28 = asfloat(fxo_ssa_252_0.wwww);
    float4 fxo_expr_29 = (asuint(asfloat(fxo_expr_26)) != 0u ? fxo_expr_27 : fxo_expr_28);
    uint4 fxo_ssa_369_0 = asuint((asuint(asfloat(uint4(fxo_ssa_360_0.w, fxo_ssa_360_0.w, fxo_ssa_360_0.w, fxo_ssa_360_0.w))) != 0u ? asfloat(uint4(fxo_ssa_252_0.y, fxo_ssa_252_0.y, fxo_ssa_252_0.y, fxo_ssa_252_0.y)) : asfloat(uint4(asuint(fxo_expr_29).z, asuint(fxo_expr_29).z, asuint(fxo_expr_29).z, asuint(fxo_expr_29).z))));
    uint4 fxo_ssa_378_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_369_0.y, fxo_ssa_369_0.y, fxo_ssa_369_0.y, fxo_ssa_369_0.y))) < abs(asfloat(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_387_0 = asuint((asuint(asfloat(uint4(fxo_ssa_378_0.z, fxo_ssa_378_0.z, fxo_ssa_378_0.z, fxo_ssa_378_0.z))) != 0u ? asfloat(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x)) : asfloat(uint4(fxo_ssa_369_0.y, fxo_ssa_369_0.y, fxo_ssa_369_0.y, fxo_ssa_369_0.y))));
    uint4 fxo_ssa_396_0 = asuint(((0.0f).xxxx));
    g_waterMip1UAV[asuint(fxo_ssa_328_0.xyzw.xyzw).xy] = asfloat(uint4(fxo_ssa_387_0.x, fxo_ssa_396_0.y, fxo_ssa_387_0.z, fxo_ssa_387_0.w));
    r0.x = fxo_ssa_387_0.x;
    r0.y = fxo_ssa_396_0.y;
    r0.zw = fxo_ssa_387_0.zw;
    r1.xyzw = fxo_ssa_328_0.xyzw;
    r2.x = asuint(asfloat(((abs(asfloat(fxo_ssa_252_0.wwww)) < abs(asfloat(fxo_ssa_252_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r2.y = fxo_ssa_290_0.y;
    r2.z = fxo_ssa_299_0.z;
    r2.w = fxo_ssa_281_0.w;
    r3.xyzw = fxo_ssa_317_0.xyzw;
    return;

}

// Shader permutation values:
// shader #72

// shader #73 -> fxo_shader_group2()
[numthreads(16, 16, 1)]
void fxo_shader_group2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_48_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_53_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_59 = (asfloat(uint4(fxo_ssa_48_0.x, fxo_ssa_48_0.y, fxo_ssa_48_0.x, fxo_ssa_48_0.x)) / asfloat(uint4(fxo_ssa_53_0.z, fxo_ssa_53_0.w, fxo_ssa_53_0.z, fxo_ssa_53_0.z)));
    uint4 fxo_ssa_59_0 = asuint((fxo_precise_59));
    uint4 fxo_ssa_66_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).y, asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_66_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z);
    float4 fxo_expr_9 = asfloat(fxo_ssa_66_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_expr_12 = asuint(fxo_expr_11);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.z, fxo_expr_12.z, fxo_expr_12.z, fxo_expr_12.z);
    float4 fxo_expr_14 = abs(asfloat(fxo_expr_13));
    float4 fxo_expr_15 = asfloat(fxo_ssa_66_0.yyyy);
    bool4 fxo_expr_16 = (fxo_expr_14 < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_6);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.z, fxo_expr_18.z, fxo_expr_18.z, fxo_expr_18.z);
    float4 fxo_expr_20 = asfloat(fxo_ssa_66_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_104_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_17).w, asuint(fxo_expr_17).w, asuint(fxo_expr_17).w, asuint(fxo_expr_17).w))) != 0u ? asfloat(fxo_ssa_66_0.yyyy) : asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))));
    uint fxo_expr_23 = fxo_ssa_104_0.z;
    uint4 fxo_expr_24 = uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23);
    float4 fxo_expr_25 = abs(asfloat(fxo_expr_24));
    float4 fxo_expr_26 = asfloat(fxo_ssa_66_0.xxxx);
    bool4 fxo_expr_27 = (fxo_expr_25 < abs(fxo_expr_26));
    float4 fxo_expr_28 = asfloat((fxo_expr_27) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_122_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_28).w, asuint(fxo_expr_28).w, asuint(fxo_expr_28).w, asuint(fxo_expr_28).w))) != 0u ? asfloat(fxo_ssa_66_0.xxxx) : asfloat(uint4(fxo_ssa_104_0.z, fxo_ssa_104_0.z, fxo_ssa_104_0.z, fxo_ssa_104_0.z))));
    uint4 fxo_ssa_131_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_142_0 = ((uint4)(min(asuint(fxo_ssa_131_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    g_mip1UAV[asuint(fxo_ssa_142_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_122_0.z, fxo_ssa_122_0.z, fxo_ssa_122_0.z, fxo_ssa_122_0.z));
    uint4 fxo_ssa_155_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).y, asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).x)).xy).xyzw));
    uint4 fxo_ssa_166_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).y, asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).x)).xy).xyzw));
    float4 fxo_expr_29 = asfloat(fxo_ssa_155_0.wwww);
    float4 fxo_expr_30 = asfloat(fxo_ssa_155_0.zzzz);
    bool4 fxo_expr_31 = (abs(fxo_expr_29) < abs(fxo_expr_30));
    float4 fxo_expr_32 = asfloat((fxo_expr_31) ? 0xffffffffu : 0u);
    uint4 fxo_expr_33 = asuint(fxo_expr_32);
    uint4 fxo_expr_34 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
    float4 fxo_expr_35 = asfloat(fxo_ssa_155_0.zzzz);
    float4 fxo_expr_36 = asfloat(fxo_ssa_155_0.wwww);
    float4 fxo_expr_37 = (asuint(asfloat(fxo_expr_34)) != 0u ? fxo_expr_35 : fxo_expr_36);
    uint4 fxo_ssa_195_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_37).z, asuint(fxo_expr_37).z, asuint(fxo_expr_37).z, asuint(fxo_expr_37).z))) < abs(asfloat(uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_38 = asuint(fxo_expr_32);
    uint4 fxo_expr_39 = uint4(fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x, fxo_expr_38.x);
    float4 fxo_expr_40 = asfloat(fxo_ssa_155_0.zzzz);
    float4 fxo_expr_41 = asfloat(fxo_ssa_155_0.wwww);
    float4 fxo_expr_42 = (asuint(asfloat(fxo_expr_39)) != 0u ? fxo_expr_40 : fxo_expr_41);
    uint4 fxo_ssa_204_0 = asuint((asuint(asfloat(uint4(fxo_ssa_195_0.w, fxo_ssa_195_0.w, fxo_ssa_195_0.w, fxo_ssa_195_0.w))) != 0u ? asfloat(uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y)) : asfloat(uint4(asuint(fxo_expr_42).z, asuint(fxo_expr_42).z, asuint(fxo_expr_42).z, asuint(fxo_expr_42).z))));
    uint4 fxo_ssa_213_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_204_0.y, fxo_ssa_204_0.y, fxo_ssa_204_0.y, fxo_ssa_204_0.y))) < abs(asfloat(uint4(fxo_ssa_155_0.x, fxo_ssa_155_0.x, fxo_ssa_155_0.x, fxo_ssa_155_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_222_0 = asuint((asuint(asfloat(uint4(fxo_ssa_213_0.z, fxo_ssa_213_0.z, fxo_ssa_213_0.z, fxo_ssa_213_0.z))) != 0u ? asfloat(uint4(fxo_ssa_155_0.x, fxo_ssa_155_0.x, fxo_ssa_155_0.x, fxo_ssa_155_0.x)) : asfloat(uint4(fxo_ssa_204_0.y, fxo_ssa_204_0.y, fxo_ssa_204_0.y, fxo_ssa_204_0.y))));
    float4 fxo_expr_43 = asfloat(fxo_ssa_166_0.wwww);
    float4 fxo_expr_44 = asfloat(fxo_ssa_166_0.zzzz);
    bool4 fxo_expr_45 = (abs(fxo_expr_43) < abs(fxo_expr_44));
    float4 fxo_expr_46 = asfloat((fxo_expr_45) ? 0xffffffffu : 0u);
    uint4 fxo_expr_47 = asuint(fxo_expr_46);
    uint4 fxo_expr_48 = uint4(fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x, fxo_expr_47.x);
    float4 fxo_expr_49 = asfloat(fxo_ssa_166_0.zzzz);
    float4 fxo_expr_50 = asfloat(fxo_ssa_166_0.wwww);
    float4 fxo_expr_51 = (asuint(asfloat(fxo_expr_48)) != 0u ? fxo_expr_49 : fxo_expr_50);
    uint4 fxo_ssa_249_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z, asuint(fxo_expr_51).z))) < abs(asfloat(uint4(fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_52 = asuint(fxo_expr_46);
    uint4 fxo_expr_53 = uint4(fxo_expr_52.x, fxo_expr_52.x, fxo_expr_52.x, fxo_expr_52.x);
    float4 fxo_expr_54 = asfloat(fxo_ssa_166_0.zzzz);
    float4 fxo_expr_55 = asfloat(fxo_ssa_166_0.wwww);
    float4 fxo_expr_56 = (asuint(asfloat(fxo_expr_53)) != 0u ? fxo_expr_54 : fxo_expr_55);
    uint4 fxo_ssa_258_0 = asuint((asuint(asfloat(uint4(fxo_ssa_249_0.w, fxo_ssa_249_0.w, fxo_ssa_249_0.w, fxo_ssa_249_0.w))) != 0u ? asfloat(uint4(fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y)) : asfloat(uint4(asuint(fxo_expr_56).z, asuint(fxo_expr_56).z, asuint(fxo_expr_56).z, asuint(fxo_expr_56).z))));
    uint4 fxo_ssa_267_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_258_0.y, fxo_ssa_258_0.y, fxo_ssa_258_0.y, fxo_ssa_258_0.y))) < abs(asfloat(uint4(fxo_ssa_166_0.x, fxo_ssa_166_0.x, fxo_ssa_166_0.x, fxo_ssa_166_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_276_0 = asuint((asuint(asfloat(uint4(fxo_ssa_267_0.z, fxo_ssa_267_0.z, fxo_ssa_267_0.z, fxo_ssa_267_0.z))) != 0u ? asfloat(uint4(fxo_ssa_166_0.x, fxo_ssa_166_0.x, fxo_ssa_166_0.x, fxo_ssa_166_0.x)) : asfloat(uint4(fxo_ssa_258_0.y, fxo_ssa_258_0.y, fxo_ssa_258_0.y, fxo_ssa_258_0.y))));
    g_waterMip1UAV[asuint(fxo_ssa_142_0.xyzw.xyzw).xy] = asfloat(uint4(fxo_ssa_222_0.x, fxo_ssa_276_0.y, fxo_ssa_222_0.z, fxo_ssa_222_0.w));
    r0.x = fxo_ssa_166_0.x;
    r0.y = fxo_ssa_258_0.y;
    r0.z = fxo_ssa_267_0.z;
    r0.w = fxo_ssa_249_0.w;
    r1.xyzw = fxo_ssa_142_0.xyzw;
    r2.x = fxo_ssa_222_0.x;
    r2.y = fxo_ssa_276_0.y;
    r2.zw = fxo_ssa_222_0.zw;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_166_0.wwww)) < abs(asfloat(fxo_ssa_166_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    return;

}

// Shader permutation values:
// shader #73

// shader #74 -> fxo_shader_group3()
[numthreads(16, 16, 1)]
void fxo_shader_group3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_48_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_53_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_59 = (asfloat(uint4(fxo_ssa_48_0.x, fxo_ssa_48_0.y, fxo_ssa_48_0.x, fxo_ssa_48_0.x)) / asfloat(uint4(fxo_ssa_53_0.z, fxo_ssa_53_0.w, fxo_ssa_53_0.z, fxo_ssa_53_0.z)));
    uint4 fxo_ssa_59_0 = asuint((fxo_precise_59));
    uint4 fxo_ssa_66_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).y, asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).x)).xy).xyzw));
    uint4 fxo_ssa_77_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).y, asuint(fxo_ssa_59_0).x, asuint(fxo_ssa_59_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_66_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_66_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_106_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_66_0.y, fxo_ssa_66_0.y, fxo_ssa_66_0.y, fxo_ssa_66_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_66_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_66_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_115_0 = asuint((asuint(asfloat(uint4(fxo_ssa_106_0.w, fxo_ssa_106_0.w, fxo_ssa_106_0.w, fxo_ssa_106_0.w))) != 0u ? asfloat(uint4(fxo_ssa_66_0.y, fxo_ssa_66_0.y, fxo_ssa_66_0.y, fxo_ssa_66_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_124_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_115_0.y, fxo_ssa_115_0.y, fxo_ssa_115_0.y, fxo_ssa_115_0.y))) < abs(asfloat(uint4(fxo_ssa_66_0.x, fxo_ssa_66_0.x, fxo_ssa_66_0.x, fxo_ssa_66_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_133_0 = asuint((asuint(asfloat(uint4(fxo_ssa_124_0.z, fxo_ssa_124_0.z, fxo_ssa_124_0.z, fxo_ssa_124_0.z))) != 0u ? asfloat(uint4(fxo_ssa_66_0.x, fxo_ssa_66_0.x, fxo_ssa_66_0.x, fxo_ssa_66_0.x)) : asfloat(uint4(fxo_ssa_115_0.y, fxo_ssa_115_0.y, fxo_ssa_115_0.y, fxo_ssa_115_0.y))));
    uint4 fxo_ssa_142_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_153_0 = ((uint4)(min(asuint(fxo_ssa_142_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    g_mip1UAV[asuint(fxo_ssa_153_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_133_0.x, fxo_ssa_133_0.x, fxo_ssa_133_0.x, fxo_ssa_133_0.x));
    float4 fxo_expr_17 = asfloat(fxo_ssa_77_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_77_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_77_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_77_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_184_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_77_0.y, fxo_ssa_77_0.y, fxo_ssa_77_0.y, fxo_ssa_77_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_77_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_77_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_193_0 = asuint((asuint(asfloat(uint4(fxo_ssa_184_0.w, fxo_ssa_184_0.w, fxo_ssa_184_0.w, fxo_ssa_184_0.w))) != 0u ? asfloat(uint4(fxo_ssa_77_0.y, fxo_ssa_77_0.y, fxo_ssa_77_0.y, fxo_ssa_77_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_202_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_193_0.y, fxo_ssa_193_0.y, fxo_ssa_193_0.y, fxo_ssa_193_0.y))) < abs(asfloat(uint4(fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_211_0 = asuint((asuint(asfloat(uint4(fxo_ssa_202_0.z, fxo_ssa_202_0.z, fxo_ssa_202_0.z, fxo_ssa_202_0.z))) != 0u ? asfloat(uint4(fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x)) : asfloat(uint4(fxo_ssa_193_0.y, fxo_ssa_193_0.y, fxo_ssa_193_0.y, fxo_ssa_193_0.y))));
    uint4 fxo_ssa_220_0 = asuint(((0.0f).xxxx));
    g_waterMip1UAV[asuint(fxo_ssa_153_0.xyzw.xyzw).xy] = asfloat(uint4(fxo_ssa_211_0.x, fxo_ssa_220_0.y, fxo_ssa_211_0.z, fxo_ssa_211_0.w));
    r0.x = fxo_ssa_211_0.x;
    r0.y = fxo_ssa_220_0.y;
    r0.zw = fxo_ssa_211_0.zw;
    r1.x = asuint(asfloat(((abs(asfloat(fxo_ssa_77_0.wwww)) < abs(asfloat(fxo_ssa_77_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.y = fxo_ssa_115_0.y;
    r1.z = fxo_ssa_124_0.z;
    r1.w = fxo_ssa_106_0.w;
    r2.xyzw = fxo_ssa_153_0.xyzw;
    return;

}

// Shader permutation values:
// shader #74


// shader #75 -> fxo_shader_group4()
[numthreads(16, 16, 1)]
void fxo_shader_group4(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_64_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_73_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_81 = asuint(asfloat(uint4(fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w)));
    const uint4 fxo_divisor_81 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_81 = max(fxo_divisor_81, 1u);
    uint4 fxo_ssa_90_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w)) >= asuint(uint4(fxo_ssa_64_0.y, fxo_ssa_64_0.y, fxo_ssa_64_0.y, fxo_ssa_64_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_97_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_104 = asuint(asfloat(uint4((fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x)));
    const uint4 fxo_divisor_104 = asuint(asfloat(uint4(fxo_ssa_97_0.z, fxo_ssa_97_0.z, fxo_ssa_97_0.z, fxo_ssa_97_0.z)));
    const uint4 fxo_safe_divisor_104 = max(fxo_divisor_104, 1u);
    r0.x = (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 / fxo_safe_divisor_81).x;
    r0.y = fxo_ssa_90_0.y;
    r0.z = fxo_ssa_97_0.z;
    r0.w = fxo_ssa_73_0.w;
    r1.x = (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x;
    r2.x = (fxo_divisor_104 == 0u ? 0xffffffffu : fxo_dividend_104 / fxo_safe_divisor_104).x;
    r3.x = (fxo_divisor_104 == 0u ? 0xffffffffu : fxo_dividend_104 % fxo_safe_divisor_104).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_148_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_165 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x)));
    const uint4 fxo_divisor_165 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_165 = max(fxo_divisor_165, 1u);
    uint4 fxo_ssa_180_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 % fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_196_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_207_0 = ((uint4)(min(asuint(fxo_ssa_180_0), asuint(fxo_ssa_196_0))));
    r0.xyzw = fxo_ssa_207_0.xyzw;
    r1.x = (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 % fxo_safe_divisor_165).x;
    r1.y = (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x;
    r2.xyzw = fxo_ssa_196_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_223_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_223_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_250_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_255_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_261 = (asfloat(uint4(fxo_ssa_250_0.x, fxo_ssa_250_0.y, fxo_ssa_250_0.x, fxo_ssa_250_0.x)) / asfloat(uint4(fxo_ssa_255_0.z, fxo_ssa_255_0.w, fxo_ssa_255_0.z, fxo_ssa_255_0.z)));
    uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
    uint4 fxo_ssa_268_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x)).xy).xyzw));
    uint4 fxo_ssa_279_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x)).xy).xyzw));
    uint4 fxo_ssa_290_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_268_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_268_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_319_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_268_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_328_0 = asuint((asuint(asfloat(uint4(fxo_ssa_319_0.w, fxo_ssa_319_0.w, fxo_ssa_319_0.w, fxo_ssa_319_0.w))) != 0u ? asfloat(uint4(fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_337_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_328_0.y, fxo_ssa_328_0.y, fxo_ssa_328_0.y, fxo_ssa_328_0.y))) < abs(asfloat(uint4(fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_346_0 = asuint((asuint(asfloat(uint4(fxo_ssa_337_0.z, fxo_ssa_337_0.z, fxo_ssa_337_0.z, fxo_ssa_337_0.z))) != 0u ? asfloat(uint4(fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x)) : asfloat(uint4(fxo_ssa_328_0.y, fxo_ssa_328_0.y, fxo_ssa_328_0.y, fxo_ssa_328_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_279_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w);
    float4 fxo_expr_20 = asfloat(fxo_ssa_279_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_expr_23 = asuint(fxo_expr_22);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.w, fxo_expr_23.w, fxo_expr_23.w, fxo_expr_23.w);
    float4 fxo_expr_25 = abs(asfloat(fxo_expr_24));
    float4 fxo_expr_26 = asfloat(fxo_ssa_279_0.yyyy);
    bool4 fxo_expr_27 = (fxo_expr_25 < abs(fxo_expr_26));
    float4 fxo_expr_28 = asfloat((fxo_expr_27) ? 0xffffffffu : 0u);
    uint4 fxo_expr_29 = asuint(fxo_expr_17);
    uint4 fxo_expr_30 = uint4(fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w, fxo_expr_29.w);
    float4 fxo_expr_31 = asfloat(fxo_ssa_279_0.zzzz);
    float4 fxo_expr_32 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_33 = (asuint(asfloat(fxo_expr_30)) != 0u ? fxo_expr_31 : fxo_expr_32);
    uint4 fxo_ssa_382_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_28).z, asuint(fxo_expr_28).z, asuint(fxo_expr_28).z, asuint(fxo_expr_28).z))) != 0u ? asfloat(uint4(fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y)) : asfloat(uint4(asuint(fxo_expr_33).w, asuint(fxo_expr_33).w, asuint(fxo_expr_33).w, asuint(fxo_expr_33).w))));
    uint4 fxo_ssa_391_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_382_0.w, fxo_ssa_382_0.w, fxo_ssa_382_0.w, fxo_ssa_382_0.w))) < abs(asfloat(uint4(fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_400_0 = asuint((asuint(asfloat(uint4(fxo_ssa_391_0.y, fxo_ssa_391_0.y, fxo_ssa_391_0.y, fxo_ssa_391_0.y))) != 0u ? asfloat(uint4(fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x)) : asfloat(uint4(fxo_ssa_382_0.w, fxo_ssa_382_0.w, fxo_ssa_382_0.w, fxo_ssa_382_0.w))));
    float4 fxo_expr_34 = asfloat(fxo_ssa_290_0.wwww);
    float4 fxo_expr_35 = asfloat(fxo_ssa_290_0.zzzz);
    bool4 fxo_expr_36 = (abs(fxo_expr_34) < abs(fxo_expr_35));
    float4 fxo_expr_37 = asfloat((fxo_expr_36) ? 0xffffffffu : 0u);
    uint4 fxo_expr_38 = asuint(fxo_expr_37);
    uint4 fxo_expr_39 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
    float4 fxo_expr_40 = asfloat(fxo_ssa_290_0.zzzz);
    float4 fxo_expr_41 = asfloat(fxo_ssa_290_0.wwww);
    float4 fxo_expr_42 = (asuint(asfloat(fxo_expr_39)) != 0u ? fxo_expr_40 : fxo_expr_41);
    uint4 fxo_ssa_427_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_42).z, asuint(fxo_expr_42).z, asuint(fxo_expr_42).z, asuint(fxo_expr_42).z))) < abs(asfloat(uint4(fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_43 = asuint(fxo_expr_37);
    uint4 fxo_expr_44 = uint4(fxo_expr_43.w, fxo_expr_43.w, fxo_expr_43.w, fxo_expr_43.w);
    float4 fxo_expr_45 = asfloat(fxo_ssa_290_0.zzzz);
    float4 fxo_expr_46 = asfloat(fxo_ssa_290_0.wwww);
    float4 fxo_expr_47 = (asuint(asfloat(fxo_expr_44)) != 0u ? fxo_expr_45 : fxo_expr_46);
    uint4 fxo_ssa_436_0 = asuint((asuint(asfloat(uint4(fxo_ssa_427_0.w, fxo_ssa_427_0.w, fxo_ssa_427_0.w, fxo_ssa_427_0.w))) != 0u ? asfloat(uint4(fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y, fxo_ssa_290_0.y)) : asfloat(uint4(asuint(fxo_expr_47).z, asuint(fxo_expr_47).z, asuint(fxo_expr_47).z, asuint(fxo_expr_47).z))));
    uint4 fxo_ssa_445_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_436_0.y, fxo_ssa_436_0.y, fxo_ssa_436_0.y, fxo_ssa_436_0.y))) < abs(asfloat(uint4(fxo_ssa_290_0.x, fxo_ssa_290_0.x, fxo_ssa_290_0.x, fxo_ssa_290_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_454_0 = asuint((asuint(asfloat(uint4(fxo_ssa_445_0.z, fxo_ssa_445_0.z, fxo_ssa_445_0.z, fxo_ssa_445_0.z))) != 0u ? asfloat(uint4(fxo_ssa_290_0.x, fxo_ssa_290_0.x, fxo_ssa_290_0.x, fxo_ssa_290_0.x)) : asfloat(uint4(fxo_ssa_436_0.y, fxo_ssa_436_0.y, fxo_ssa_436_0.y, fxo_ssa_436_0.y))));
    fxo_shared_75_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_346_0.x, fxo_ssa_400_0.y, fxo_ssa_454_0.z, fxo_ssa_346_0.x)).x;
    fxo_shared_75_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_346_0.x, fxo_ssa_400_0.y, fxo_ssa_454_0.z, fxo_ssa_346_0.x)).y;
    fxo_shared_75_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_346_0.x, fxo_ssa_400_0.y, fxo_ssa_454_0.z, fxo_ssa_346_0.x)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_346_0.x, fxo_ssa_346_0.x, fxo_ssa_346_0.x, fxo_ssa_346_0.x));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_400_0.y, fxo_ssa_454_0.z, fxo_ssa_400_0.y, fxo_ssa_400_0.y));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_436_0.y;
    r1.z = fxo_ssa_445_0.z;
    r1.w = fxo_ssa_427_0.w;
    r2.x = fxo_ssa_346_0.x;
    r2.y = fxo_ssa_400_0.y;
    r2.z = fxo_ssa_454_0.z;
    r2.w = asuint(asfloat(((abs(asfloat(fxo_ssa_290_0.wwww)) < abs(asfloat(fxo_ssa_290_0.zzzz)))) ? 0xffffffffu : 0u)).w;
    r3.x = fxo_ssa_279_0.x;
    r3.y = fxo_ssa_391_0.y;
    r3.z = asuint(asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).w, asuint(fxo_expr_22).w, asuint(fxo_expr_22).w, asuint(fxo_expr_22).w))) < abs(asfloat(fxo_ssa_279_0.yyyy)))) ? 0xffffffffu : 0u)).z;
    r3.w = fxo_ssa_279_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_268_0.wwww)) < abs(asfloat(fxo_ssa_268_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(1u, 1u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 16u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.xw = asuint((asfloat(uint4(fxo_shared_75_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_75_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_75_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_75_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).xw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_75_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.xwxx)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxwx) : asfloat(r1.xxzx))).xz;
        r2.xw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).xw;
        r1.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.zw = asuint((asfloat(((abs(asfloat(r1.xxxy)) < abs(asfloat(r2.yyyz)))) ? 0xffffffffu : 0u))).zw;
        r1.xyzw = asuint((asuint(asfloat(r1.zwzz)) != 0u ? asfloat(r2.yzyy) : asfloat(r1.xyxx))).xyzw;
        r0.xyzw = (r0 >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #75


// shader #76 -> fxo_shader_group5()
[numthreads(16, 16, 1)]
void fxo_shader_group5(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_64_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_73_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_81 = asuint(asfloat(uint4(fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w)));
    const uint4 fxo_divisor_81 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_81 = max(fxo_divisor_81, 1u);
    uint4 fxo_ssa_90_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w, fxo_ssa_73_0.w)) >= asuint(uint4(fxo_ssa_64_0.y, fxo_ssa_64_0.y, fxo_ssa_64_0.y, fxo_ssa_64_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_97_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_104 = asuint(asfloat(uint4((fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x, (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x)));
    const uint4 fxo_divisor_104 = asuint(asfloat(uint4(fxo_ssa_97_0.z, fxo_ssa_97_0.z, fxo_ssa_97_0.z, fxo_ssa_97_0.z)));
    const uint4 fxo_safe_divisor_104 = max(fxo_divisor_104, 1u);
    r0.x = (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 / fxo_safe_divisor_81).x;
    r0.y = fxo_ssa_90_0.y;
    r0.z = fxo_ssa_97_0.z;
    r0.w = fxo_ssa_73_0.w;
    r1.x = (fxo_divisor_81 == 0u ? 0xffffffffu : fxo_dividend_81 % fxo_safe_divisor_81).x;
    r2.x = (fxo_divisor_104 == 0u ? 0xffffffffu : fxo_dividend_104 / fxo_safe_divisor_104).x;
    r3.x = (fxo_divisor_104 == 0u ? 0xffffffffu : fxo_dividend_104 % fxo_safe_divisor_104).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_148_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_165 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x, fxo_ssa_148_0.x))).x)));
    const uint4 fxo_divisor_165 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_165 = max(fxo_divisor_165, 1u);
    uint4 fxo_ssa_180_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 % fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x, (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_196_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_207_0 = ((uint4)(min(asuint(fxo_ssa_180_0), asuint(fxo_ssa_196_0))));
    r0.xyzw = fxo_ssa_207_0.xyzw;
    r1.x = (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 % fxo_safe_divisor_165).x;
    r1.y = (fxo_divisor_165 == 0u ? 0xffffffffu : fxo_dividend_165 / fxo_safe_divisor_165).x;
    r2.xyzw = fxo_ssa_196_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_223_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_223_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_250_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_255_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_261 = (asfloat(uint4(fxo_ssa_250_0.x, fxo_ssa_250_0.y, fxo_ssa_250_0.x, fxo_ssa_250_0.x)) / asfloat(uint4(fxo_ssa_255_0.z, fxo_ssa_255_0.w, fxo_ssa_255_0.z, fxo_ssa_255_0.z)));
    uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
    uint4 fxo_ssa_268_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x)).xy).xyzw));
    uint4 fxo_ssa_279_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_268_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_268_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_308_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_268_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_268_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_317_0 = asuint((asuint(asfloat(uint4(fxo_ssa_308_0.w, fxo_ssa_308_0.w, fxo_ssa_308_0.w, fxo_ssa_308_0.w))) != 0u ? asfloat(uint4(fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y, fxo_ssa_268_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_326_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_317_0.y, fxo_ssa_317_0.y, fxo_ssa_317_0.y, fxo_ssa_317_0.y))) < abs(asfloat(uint4(fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_335_0 = asuint((asuint(asfloat(uint4(fxo_ssa_326_0.z, fxo_ssa_326_0.z, fxo_ssa_326_0.z, fxo_ssa_326_0.z))) != 0u ? asfloat(uint4(fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x, fxo_ssa_268_0.x)) : asfloat(uint4(fxo_ssa_317_0.y, fxo_ssa_317_0.y, fxo_ssa_317_0.y, fxo_ssa_317_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_279_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w);
    float4 fxo_expr_20 = asfloat(fxo_ssa_279_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_362_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.w, fxo_expr_23.w, fxo_expr_23.w, fxo_expr_23.w);
    float4 fxo_expr_25 = asfloat(fxo_ssa_279_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_279_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_371_0 = asuint((asuint(asfloat(uint4(fxo_ssa_362_0.w, fxo_ssa_362_0.w, fxo_ssa_362_0.w, fxo_ssa_362_0.w))) != 0u ? asfloat(uint4(fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y, fxo_ssa_279_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_380_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_371_0.y, fxo_ssa_371_0.y, fxo_ssa_371_0.y, fxo_ssa_371_0.y))) < abs(asfloat(uint4(fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_389_0 = asuint((asuint(asfloat(uint4(fxo_ssa_380_0.z, fxo_ssa_380_0.z, fxo_ssa_380_0.z, fxo_ssa_380_0.z))) != 0u ? asfloat(uint4(fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x, fxo_ssa_279_0.x)) : asfloat(uint4(fxo_ssa_371_0.y, fxo_ssa_371_0.y, fxo_ssa_371_0.y, fxo_ssa_371_0.y))));
    uint4 fxo_ssa_405_0 = asuint(((0.0f).xxxx));
    fxo_shared_76_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_335_0.x, fxo_ssa_389_0.y, fxo_ssa_405_0.z, fxo_ssa_335_0.x)).x;
    fxo_shared_76_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_335_0.x, fxo_ssa_389_0.y, fxo_ssa_405_0.z, fxo_ssa_335_0.x)).y;
    fxo_shared_76_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_335_0.x, fxo_ssa_389_0.y, fxo_ssa_405_0.z, fxo_ssa_335_0.x)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_335_0.x, fxo_ssa_335_0.x, fxo_ssa_335_0.x, fxo_ssa_335_0.x));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_389_0.y, fxo_ssa_405_0.z, fxo_ssa_389_0.y, fxo_ssa_389_0.y));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_371_0.y;
    r1.z = fxo_ssa_380_0.z;
    r1.w = fxo_ssa_362_0.w;
    r2.x = fxo_ssa_335_0.x;
    r2.y = fxo_ssa_389_0.y;
    r2.z = fxo_ssa_405_0.z;
    r2.w = asuint(asfloat(((abs(asfloat(fxo_ssa_279_0.wwww)) < abs(asfloat(fxo_ssa_279_0.zzzz)))) ? 0xffffffffu : 0u)).w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_268_0.wwww)) < abs(asfloat(fxo_ssa_268_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(1u, 1u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 16u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_76_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_76_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.yyyy)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip2UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #76


// shader #77 -> fxo_shader_group6()
[numthreads(16, 16, 1)]
void fxo_shader_group6(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_ssa_45_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_56_0 = ((uint4)(min(asuint(fxo_ssa_45_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_76_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_81_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_87 = (asfloat(uint4(fxo_ssa_76_0.x, fxo_ssa_76_0.y, fxo_ssa_76_0.x, fxo_ssa_76_0.x)) / asfloat(uint4(fxo_ssa_81_0.z, fxo_ssa_81_0.w, fxo_ssa_81_0.z, fxo_ssa_81_0.z)));
    uint4 fxo_ssa_87_0 = asuint((fxo_precise_87));
    uint4 fxo_ssa_94_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).y, asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).x)).xy).xyzw));
    uint4 fxo_ssa_105_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).y, asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).x)).xy).xyzw));
    uint4 fxo_ssa_116_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).y, asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_94_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_94_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_145_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_94_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_154_0 = asuint((asuint(asfloat(uint4(fxo_ssa_145_0.w, fxo_ssa_145_0.w, fxo_ssa_145_0.w, fxo_ssa_145_0.w))) != 0u ? asfloat(uint4(fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_163_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_154_0.y, fxo_ssa_154_0.y, fxo_ssa_154_0.y, fxo_ssa_154_0.y))) < abs(asfloat(uint4(fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_172_0 = asuint((asuint(asfloat(uint4(fxo_ssa_163_0.z, fxo_ssa_163_0.z, fxo_ssa_163_0.z, fxo_ssa_163_0.z))) != 0u ? asfloat(uint4(fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x)) : asfloat(uint4(fxo_ssa_154_0.y, fxo_ssa_154_0.y, fxo_ssa_154_0.y, fxo_ssa_154_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_105_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w);
    float4 fxo_expr_23 = asfloat(fxo_ssa_105_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_expr_26 = asuint(fxo_expr_25);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w);
    float4 fxo_expr_28 = abs(asfloat(fxo_expr_27));
    float4 fxo_expr_29 = asfloat(fxo_ssa_105_0.yyyy);
    bool4 fxo_expr_30 = (fxo_expr_28 < abs(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_expr_32 = asuint(fxo_expr_20);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
    float4 fxo_expr_34 = asfloat(fxo_ssa_105_0.zzzz);
    float4 fxo_expr_35 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_36 = (asuint(asfloat(fxo_expr_33)) != 0u ? fxo_expr_34 : fxo_expr_35);
    uint4 fxo_ssa_208_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z, asuint(fxo_expr_31).z))) != 0u ? asfloat(uint4(fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y)) : asfloat(uint4(asuint(fxo_expr_36).w, asuint(fxo_expr_36).w, asuint(fxo_expr_36).w, asuint(fxo_expr_36).w))));
    uint4 fxo_ssa_217_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_208_0.w, fxo_ssa_208_0.w, fxo_ssa_208_0.w, fxo_ssa_208_0.w))) < abs(asfloat(uint4(fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_226_0 = asuint((asuint(asfloat(uint4(fxo_ssa_217_0.y, fxo_ssa_217_0.y, fxo_ssa_217_0.y, fxo_ssa_217_0.y))) != 0u ? asfloat(uint4(fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x)) : asfloat(uint4(fxo_ssa_208_0.w, fxo_ssa_208_0.w, fxo_ssa_208_0.w, fxo_ssa_208_0.w))));
    float4 fxo_expr_37 = asfloat(fxo_ssa_116_0.wwww);
    float4 fxo_expr_38 = asfloat(fxo_ssa_116_0.zzzz);
    bool4 fxo_expr_39 = (abs(fxo_expr_37) < abs(fxo_expr_38));
    float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
    uint4 fxo_expr_41 = asuint(fxo_expr_40);
    uint4 fxo_expr_42 = uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w);
    float4 fxo_expr_43 = asfloat(fxo_ssa_116_0.zzzz);
    float4 fxo_expr_44 = asfloat(fxo_ssa_116_0.wwww);
    float4 fxo_expr_45 = (asuint(asfloat(fxo_expr_42)) != 0u ? fxo_expr_43 : fxo_expr_44);
    uint4 fxo_ssa_253_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_45).z, asuint(fxo_expr_45).z, asuint(fxo_expr_45).z, asuint(fxo_expr_45).z))) < abs(asfloat(uint4(fxo_ssa_116_0.y, fxo_ssa_116_0.y, fxo_ssa_116_0.y, fxo_ssa_116_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_46 = asuint(fxo_expr_40);
    uint4 fxo_expr_47 = uint4(fxo_expr_46.w, fxo_expr_46.w, fxo_expr_46.w, fxo_expr_46.w);
    float4 fxo_expr_48 = asfloat(fxo_ssa_116_0.zzzz);
    float4 fxo_expr_49 = asfloat(fxo_ssa_116_0.wwww);
    float4 fxo_expr_50 = (asuint(asfloat(fxo_expr_47)) != 0u ? fxo_expr_48 : fxo_expr_49);
    uint4 fxo_ssa_262_0 = asuint((asuint(asfloat(uint4(fxo_ssa_253_0.w, fxo_ssa_253_0.w, fxo_ssa_253_0.w, fxo_ssa_253_0.w))) != 0u ? asfloat(uint4(fxo_ssa_116_0.y, fxo_ssa_116_0.y, fxo_ssa_116_0.y, fxo_ssa_116_0.y)) : asfloat(uint4(asuint(fxo_expr_50).z, asuint(fxo_expr_50).z, asuint(fxo_expr_50).z, asuint(fxo_expr_50).z))));
    uint4 fxo_ssa_271_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_262_0.y, fxo_ssa_262_0.y, fxo_ssa_262_0.y, fxo_ssa_262_0.y))) < abs(asfloat(uint4(fxo_ssa_116_0.x, fxo_ssa_116_0.x, fxo_ssa_116_0.x, fxo_ssa_116_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_280_0 = asuint((asuint(asfloat(uint4(fxo_ssa_271_0.z, fxo_ssa_271_0.z, fxo_ssa_271_0.z, fxo_ssa_271_0.z))) != 0u ? asfloat(uint4(fxo_ssa_116_0.x, fxo_ssa_116_0.x, fxo_ssa_116_0.x, fxo_ssa_116_0.x)) : asfloat(uint4(fxo_ssa_262_0.y, fxo_ssa_262_0.y, fxo_ssa_262_0.y, fxo_ssa_262_0.y))));
    fxo_shared_77_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_172_0.x, fxo_ssa_226_0.y, fxo_ssa_280_0.z, fxo_ssa_172_0.x)).x;
    fxo_shared_77_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_172_0.x, fxo_ssa_226_0.y, fxo_ssa_280_0.z, fxo_ssa_172_0.x)).y;
    fxo_shared_77_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_172_0.x, fxo_ssa_226_0.y, fxo_ssa_280_0.z, fxo_ssa_172_0.x)).z;
    g_mip1UAV[asuint(fxo_ssa_56_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_172_0.x, fxo_ssa_172_0.x, fxo_ssa_172_0.x, fxo_ssa_172_0.x));
    g_waterMip1UAV[asuint(fxo_ssa_56_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_226_0.y, fxo_ssa_280_0.z, fxo_ssa_226_0.y, fxo_ssa_226_0.y));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_56_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_262_0.y;
    r1.z = fxo_ssa_271_0.z;
    r1.w = fxo_ssa_253_0.w;
    r2.x = fxo_ssa_172_0.x;
    r2.y = fxo_ssa_226_0.y;
    r2.z = fxo_ssa_280_0.z;
    r2.w = asuint(asfloat(((abs(asfloat(fxo_ssa_116_0.wwww)) < abs(asfloat(fxo_ssa_116_0.zzzz)))) ? 0xffffffffu : 0u)).w;
    r3.x = fxo_ssa_105_0.x;
    r3.y = fxo_ssa_217_0.y;
    r3.z = asuint(asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w, asuint(fxo_expr_25).w))) < abs(asfloat(fxo_ssa_105_0.yyyy)))) ? 0xffffffffu : 0u)).z;
    r3.w = fxo_ssa_105_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_94_0.wwww)) < abs(asfloat(fxo_ssa_94_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(1u, 1u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 16u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.xw = asuint((asfloat(uint4(fxo_shared_77_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_77_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_77_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_77_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).xw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_77_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.xwxx)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxwx) : asfloat(r1.xxzx))).xz;
        r2.xw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).xw;
        r1.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.zw = asuint((asfloat(((abs(asfloat(r1.xxxy)) < abs(asfloat(r2.yyyz)))) ? 0xffffffffu : 0u))).zw;
        r1.xyzw = asuint((asuint(asfloat(r1.zwzz)) != 0u ? asfloat(r2.yzyy) : asfloat(r1.xyxx))).xyzw;
        r0.xyzw = (r0 >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #77


// shader #78 -> fxo_shader_group7()
[numthreads(16, 16, 1)]
void fxo_shader_group7(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_ssa_45_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_56_0 = ((uint4)(min(asuint(fxo_ssa_45_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_76_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_81_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_87 = (asfloat(uint4(fxo_ssa_76_0.x, fxo_ssa_76_0.y, fxo_ssa_76_0.x, fxo_ssa_76_0.x)) / asfloat(uint4(fxo_ssa_81_0.z, fxo_ssa_81_0.w, fxo_ssa_81_0.z, fxo_ssa_81_0.z)));
    uint4 fxo_ssa_87_0 = asuint((fxo_precise_87));
    uint4 fxo_ssa_94_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).y, asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).x)).xy).xyzw));
    uint4 fxo_ssa_105_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).y, asuint(fxo_ssa_87_0).x, asuint(fxo_ssa_87_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_94_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_94_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_134_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_94_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_94_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_143_0 = asuint((asuint(asfloat(uint4(fxo_ssa_134_0.w, fxo_ssa_134_0.w, fxo_ssa_134_0.w, fxo_ssa_134_0.w))) != 0u ? asfloat(uint4(fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y, fxo_ssa_94_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_152_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y))) < abs(asfloat(uint4(fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_161_0 = asuint((asuint(asfloat(uint4(fxo_ssa_152_0.z, fxo_ssa_152_0.z, fxo_ssa_152_0.z, fxo_ssa_152_0.z))) != 0u ? asfloat(uint4(fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x, fxo_ssa_94_0.x)) : asfloat(uint4(fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y, fxo_ssa_143_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_105_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w);
    float4 fxo_expr_23 = asfloat(fxo_ssa_105_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_188_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w);
    float4 fxo_expr_28 = asfloat(fxo_ssa_105_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_105_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_197_0 = asuint((asuint(asfloat(uint4(fxo_ssa_188_0.w, fxo_ssa_188_0.w, fxo_ssa_188_0.w, fxo_ssa_188_0.w))) != 0u ? asfloat(uint4(fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y, fxo_ssa_105_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_206_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_197_0.y, fxo_ssa_197_0.y, fxo_ssa_197_0.y, fxo_ssa_197_0.y))) < abs(asfloat(uint4(fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_215_0 = asuint((asuint(asfloat(uint4(fxo_ssa_206_0.z, fxo_ssa_206_0.z, fxo_ssa_206_0.z, fxo_ssa_206_0.z))) != 0u ? asfloat(uint4(fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x, fxo_ssa_105_0.x)) : asfloat(uint4(fxo_ssa_197_0.y, fxo_ssa_197_0.y, fxo_ssa_197_0.y, fxo_ssa_197_0.y))));
    uint4 fxo_ssa_231_0 = asuint(((0.0f).xxxx));
    fxo_shared_78_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_161_0.x, fxo_ssa_215_0.y, fxo_ssa_231_0.z, fxo_ssa_161_0.x)).x;
    fxo_shared_78_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_161_0.x, fxo_ssa_215_0.y, fxo_ssa_231_0.z, fxo_ssa_161_0.x)).y;
    fxo_shared_78_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_161_0.x, fxo_ssa_215_0.y, fxo_ssa_231_0.z, fxo_ssa_161_0.x)).z;
    g_mip1UAV[asuint(fxo_ssa_56_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_161_0.x, fxo_ssa_161_0.x, fxo_ssa_161_0.x, fxo_ssa_161_0.x));
    g_waterMip1UAV[asuint(fxo_ssa_56_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_215_0.y, fxo_ssa_231_0.z, fxo_ssa_215_0.y, fxo_ssa_215_0.y));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_56_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_197_0.y;
    r1.z = fxo_ssa_206_0.z;
    r1.w = fxo_ssa_188_0.w;
    r2.x = fxo_ssa_161_0.x;
    r2.y = fxo_ssa_215_0.y;
    r2.z = fxo_ssa_231_0.z;
    r2.w = asuint(asfloat(((abs(asfloat(fxo_ssa_105_0.wwww)) < abs(asfloat(fxo_ssa_105_0.zzzz)))) ? 0xffffffffu : 0u)).w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_94_0.wwww)) < abs(asfloat(fxo_ssa_94_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(1u, 1u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 16u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_78_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_78_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.yyyy)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip2UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #78


// shader #79 -> fxo_shader_group8()
[numthreads(16, 16, 1)]
void fxo_shader_group8(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_68_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_77_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_85 = asuint(asfloat(uint4(fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w)));
    const uint4 fxo_divisor_85 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_85 = max(fxo_divisor_85, 1u);
    uint4 fxo_ssa_94_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w)) >= asuint(uint4(fxo_ssa_68_0.y, fxo_ssa_68_0.y, fxo_ssa_68_0.y, fxo_ssa_68_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_101_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_108 = asuint(asfloat(uint4((fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x)));
    const uint4 fxo_divisor_108 = asuint(asfloat(uint4(fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z)));
    const uint4 fxo_safe_divisor_108 = max(fxo_divisor_108, 1u);
    r0.x = (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 / fxo_safe_divisor_85).x;
    r0.y = fxo_ssa_94_0.y;
    r0.z = fxo_ssa_101_0.z;
    r0.w = fxo_ssa_77_0.w;
    r1.x = (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x;
    r2.x = (fxo_divisor_108 == 0u ? 0xffffffffu : fxo_dividend_108 / fxo_safe_divisor_108).x;
    r3.x = (fxo_divisor_108 == 0u ? 0xffffffffu : fxo_dividend_108 % fxo_safe_divisor_108).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_152_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_169 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x)));
    const uint4 fxo_divisor_169 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_169 = max(fxo_divisor_169, 1u);
    uint4 fxo_ssa_184_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 % fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_200_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_211_0 = ((uint4)(min(asuint(fxo_ssa_184_0), asuint(fxo_ssa_200_0))));
    r0.xyzw = fxo_ssa_211_0.xyzw;
    r1.x = (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 % fxo_safe_divisor_169).x;
    r1.y = (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x;
    r2.xyzw = fxo_ssa_200_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_227_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_227_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_254_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_259_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_265 = (asfloat(uint4(fxo_ssa_254_0.x, fxo_ssa_254_0.y, fxo_ssa_254_0.x, fxo_ssa_254_0.x)) / asfloat(uint4(fxo_ssa_259_0.z, fxo_ssa_259_0.w, fxo_ssa_259_0.z, fxo_ssa_259_0.z)));
    uint4 fxo_ssa_265_0 = asuint((fxo_precise_265));
    uint4 fxo_ssa_272_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).y, asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).x)).xy).xyzw));
    uint4 fxo_ssa_283_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).y, asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).x)).xy).xyzw));
    uint4 fxo_ssa_294_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).y, asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_272_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_272_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_323_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_272_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_332_0 = asuint((asuint(asfloat(uint4(fxo_ssa_323_0.w, fxo_ssa_323_0.w, fxo_ssa_323_0.w, fxo_ssa_323_0.w))) != 0u ? asfloat(uint4(fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_341_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_332_0.y, fxo_ssa_332_0.y, fxo_ssa_332_0.y, fxo_ssa_332_0.y))) < abs(asfloat(uint4(fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_350_0 = asuint((asuint(asfloat(uint4(fxo_ssa_341_0.z, fxo_ssa_341_0.z, fxo_ssa_341_0.z, fxo_ssa_341_0.z))) != 0u ? asfloat(uint4(fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x)) : asfloat(uint4(fxo_ssa_332_0.y, fxo_ssa_332_0.y, fxo_ssa_332_0.y, fxo_ssa_332_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_283_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_283_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_377_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_283_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_386_0 = asuint((asuint(asfloat(uint4(fxo_ssa_377_0.w, fxo_ssa_377_0.w, fxo_ssa_377_0.w, fxo_ssa_377_0.w))) != 0u ? asfloat(uint4(fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_395_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_386_0.y, fxo_ssa_386_0.y, fxo_ssa_386_0.y, fxo_ssa_386_0.y))) < abs(asfloat(uint4(fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_404_0 = asuint((asuint(asfloat(uint4(fxo_ssa_395_0.z, fxo_ssa_395_0.z, fxo_ssa_395_0.z, fxo_ssa_395_0.z))) != 0u ? asfloat(uint4(fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x)) : asfloat(uint4(fxo_ssa_386_0.y, fxo_ssa_386_0.y, fxo_ssa_386_0.y, fxo_ssa_386_0.y))));
    float4 fxo_expr_28 = asfloat(fxo_ssa_294_0.wwww);
    float4 fxo_expr_29 = asfloat(fxo_ssa_294_0.zzzz);
    bool4 fxo_expr_30 = (abs(fxo_expr_28) < abs(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_expr_32 = asuint(fxo_expr_31);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
    float4 fxo_expr_34 = asfloat(fxo_ssa_294_0.zzzz);
    float4 fxo_expr_35 = asfloat(fxo_ssa_294_0.wwww);
    float4 fxo_expr_36 = (asuint(asfloat(fxo_expr_33)) != 0u ? fxo_expr_34 : fxo_expr_35);
    uint4 fxo_ssa_431_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z))) < abs(asfloat(uint4(fxo_ssa_294_0.y, fxo_ssa_294_0.y, fxo_ssa_294_0.y, fxo_ssa_294_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_37 = asuint(fxo_expr_31);
    uint4 fxo_expr_38 = uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x);
    float4 fxo_expr_39 = asfloat(fxo_ssa_294_0.zzzz);
    float4 fxo_expr_40 = asfloat(fxo_ssa_294_0.wwww);
    float4 fxo_expr_41 = (asuint(asfloat(fxo_expr_38)) != 0u ? fxo_expr_39 : fxo_expr_40);
    uint4 fxo_ssa_440_0 = asuint((asuint(asfloat(uint4(fxo_ssa_431_0.w, fxo_ssa_431_0.w, fxo_ssa_431_0.w, fxo_ssa_431_0.w))) != 0u ? asfloat(uint4(fxo_ssa_294_0.y, fxo_ssa_294_0.y, fxo_ssa_294_0.y, fxo_ssa_294_0.y)) : asfloat(uint4(asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z))));
    uint4 fxo_ssa_449_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_440_0.y, fxo_ssa_440_0.y, fxo_ssa_440_0.y, fxo_ssa_440_0.y))) < abs(asfloat(uint4(fxo_ssa_294_0.x, fxo_ssa_294_0.x, fxo_ssa_294_0.x, fxo_ssa_294_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_458_0 = asuint((asuint(asfloat(uint4(fxo_ssa_449_0.z, fxo_ssa_449_0.z, fxo_ssa_449_0.z, fxo_ssa_449_0.z))) != 0u ? asfloat(uint4(fxo_ssa_294_0.x, fxo_ssa_294_0.x, fxo_ssa_294_0.x, fxo_ssa_294_0.x)) : asfloat(uint4(fxo_ssa_440_0.y, fxo_ssa_440_0.y, fxo_ssa_440_0.y, fxo_ssa_440_0.y))));
    fxo_shared_79_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_350_0.y, fxo_ssa_404_0.x, fxo_ssa_458_0.z, fxo_ssa_350_0.y)).x;
    fxo_shared_79_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_350_0.y, fxo_ssa_404_0.x, fxo_ssa_458_0.z, fxo_ssa_350_0.y)).y;
    fxo_shared_79_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_350_0.y, fxo_ssa_404_0.x, fxo_ssa_458_0.z, fxo_ssa_350_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_350_0.y, fxo_ssa_350_0.y, fxo_ssa_350_0.y, fxo_ssa_350_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_404_0.x, fxo_ssa_458_0.z, fxo_ssa_404_0.x, fxo_ssa_404_0.x));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_440_0.y;
    r1.z = fxo_ssa_449_0.z;
    r1.w = fxo_ssa_431_0.w;
    r2.x = fxo_ssa_404_0.x;
    r2.y = fxo_ssa_350_0.y;
    r2.z = fxo_ssa_458_0.z;
    r2.w = fxo_ssa_323_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_294_0.wwww)) < abs(asfloat(fxo_ssa_294_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_386_0.y;
    r3.z = fxo_ssa_395_0.z;
    r3.w = fxo_ssa_377_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_283_0.wwww)) < abs(asfloat(fxo_ssa_283_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.xzxx)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxzx) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_79_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.wzww).x;
        fxo_shared_79_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.wzww).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzxw);
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).yw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_79_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #79


// shader #80 -> fxo_shader_group9()
[numthreads(16, 16, 1)]
void fxo_shader_group9(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_68_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_77_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_85 = asuint(asfloat(uint4(fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w)));
    const uint4 fxo_divisor_85 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_85 = max(fxo_divisor_85, 1u);
    uint4 fxo_ssa_94_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w, fxo_ssa_77_0.w)) >= asuint(uint4(fxo_ssa_68_0.y, fxo_ssa_68_0.y, fxo_ssa_68_0.y, fxo_ssa_68_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_101_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_108 = asuint(asfloat(uint4((fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x, (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x)));
    const uint4 fxo_divisor_108 = asuint(asfloat(uint4(fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z, fxo_ssa_101_0.z)));
    const uint4 fxo_safe_divisor_108 = max(fxo_divisor_108, 1u);
    r0.x = (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 / fxo_safe_divisor_85).x;
    r0.y = fxo_ssa_94_0.y;
    r0.z = fxo_ssa_101_0.z;
    r0.w = fxo_ssa_77_0.w;
    r1.x = (fxo_divisor_85 == 0u ? 0xffffffffu : fxo_dividend_85 % fxo_safe_divisor_85).x;
    r2.x = (fxo_divisor_108 == 0u ? 0xffffffffu : fxo_dividend_108 / fxo_safe_divisor_108).x;
    r3.x = (fxo_divisor_108 == 0u ? 0xffffffffu : fxo_dividend_108 % fxo_safe_divisor_108).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_152_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_169 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x, fxo_ssa_152_0.x))).x)));
    const uint4 fxo_divisor_169 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_169 = max(fxo_divisor_169, 1u);
    uint4 fxo_ssa_184_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 % fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x, (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_200_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_211_0 = ((uint4)(min(asuint(fxo_ssa_184_0), asuint(fxo_ssa_200_0))));
    r0.xyzw = fxo_ssa_211_0.xyzw;
    r1.x = (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 % fxo_safe_divisor_169).x;
    r1.y = (fxo_divisor_169 == 0u ? 0xffffffffu : fxo_dividend_169 / fxo_safe_divisor_169).x;
    r2.xyzw = fxo_ssa_200_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_227_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_227_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_254_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_259_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_265 = (asfloat(uint4(fxo_ssa_254_0.x, fxo_ssa_254_0.y, fxo_ssa_254_0.x, fxo_ssa_254_0.x)) / asfloat(uint4(fxo_ssa_259_0.z, fxo_ssa_259_0.w, fxo_ssa_259_0.z, fxo_ssa_259_0.z)));
    uint4 fxo_ssa_265_0 = asuint((fxo_precise_265));
    uint4 fxo_ssa_272_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).y, asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).x)).xy).xyzw));
    uint4 fxo_ssa_283_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).y, asuint(fxo_ssa_265_0).x, asuint(fxo_ssa_265_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_272_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_272_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_312_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_272_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_272_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_321_0 = asuint((asuint(asfloat(uint4(fxo_ssa_312_0.w, fxo_ssa_312_0.w, fxo_ssa_312_0.w, fxo_ssa_312_0.w))) != 0u ? asfloat(uint4(fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y, fxo_ssa_272_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_330_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_321_0.y, fxo_ssa_321_0.y, fxo_ssa_321_0.y, fxo_ssa_321_0.y))) < abs(asfloat(uint4(fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_339_0 = asuint((asuint(asfloat(uint4(fxo_ssa_330_0.z, fxo_ssa_330_0.z, fxo_ssa_330_0.z, fxo_ssa_330_0.z))) != 0u ? asfloat(uint4(fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x, fxo_ssa_272_0.x)) : asfloat(uint4(fxo_ssa_321_0.y, fxo_ssa_321_0.y, fxo_ssa_321_0.y, fxo_ssa_321_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_283_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_283_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_366_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_283_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_283_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_375_0 = asuint((asuint(asfloat(uint4(fxo_ssa_366_0.w, fxo_ssa_366_0.w, fxo_ssa_366_0.w, fxo_ssa_366_0.w))) != 0u ? asfloat(uint4(fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y, fxo_ssa_283_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_384_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_375_0.y, fxo_ssa_375_0.y, fxo_ssa_375_0.y, fxo_ssa_375_0.y))) < abs(asfloat(uint4(fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_393_0 = asuint((asuint(asfloat(uint4(fxo_ssa_384_0.z, fxo_ssa_384_0.z, fxo_ssa_384_0.z, fxo_ssa_384_0.z))) != 0u ? asfloat(uint4(fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x, fxo_ssa_283_0.x)) : asfloat(uint4(fxo_ssa_375_0.y, fxo_ssa_375_0.y, fxo_ssa_375_0.y, fxo_ssa_375_0.y))));
    uint4 fxo_ssa_409_0 = asuint(((0.0f).xxxx));
    fxo_shared_80_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_339_0.y, fxo_ssa_393_0.x, fxo_ssa_409_0.z, fxo_ssa_339_0.y)).x;
    fxo_shared_80_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_339_0.y, fxo_ssa_393_0.x, fxo_ssa_409_0.z, fxo_ssa_339_0.y)).y;
    fxo_shared_80_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_339_0.y, fxo_ssa_393_0.x, fxo_ssa_409_0.z, fxo_ssa_339_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_339_0.y, fxo_ssa_339_0.y, fxo_ssa_339_0.y, fxo_ssa_339_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_393_0.x, fxo_ssa_409_0.z, fxo_ssa_393_0.x, fxo_ssa_393_0.x));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_375_0.y;
    r1.z = fxo_ssa_384_0.z;
    r1.w = fxo_ssa_366_0.w;
    r2.x = fxo_ssa_393_0.x;
    r2.y = fxo_ssa_339_0.y;
    r2.z = fxo_ssa_409_0.z;
    r2.w = fxo_ssa_312_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_283_0.wwww)) < abs(asfloat(fxo_ssa_283_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_80_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_80_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip3UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #80


// shader #81 -> fxo_shader_group10()
[numthreads(16, 16, 1)]
void fxo_shader_group10(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_ssa_49_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_60_0 = ((uint4)(min(asuint(fxo_ssa_49_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_80_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_85_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_91 = (asfloat(uint4(fxo_ssa_80_0.x, fxo_ssa_80_0.y, fxo_ssa_80_0.x, fxo_ssa_80_0.x)) / asfloat(uint4(fxo_ssa_85_0.z, fxo_ssa_85_0.w, fxo_ssa_85_0.z, fxo_ssa_85_0.z)));
    uint4 fxo_ssa_91_0 = asuint((fxo_precise_91));
    uint4 fxo_ssa_98_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).y, asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).x)).xy).xyzw));
    uint4 fxo_ssa_109_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).y, asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).x)).xy).xyzw));
    uint4 fxo_ssa_120_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).y, asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_98_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_98_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_149_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_98_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_158_0 = asuint((asuint(asfloat(uint4(fxo_ssa_149_0.w, fxo_ssa_149_0.w, fxo_ssa_149_0.w, fxo_ssa_149_0.w))) != 0u ? asfloat(uint4(fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_167_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_158_0.y, fxo_ssa_158_0.y, fxo_ssa_158_0.y, fxo_ssa_158_0.y))) < abs(asfloat(uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_176_0 = asuint((asuint(asfloat(uint4(fxo_ssa_167_0.z, fxo_ssa_167_0.z, fxo_ssa_167_0.z, fxo_ssa_167_0.z))) != 0u ? asfloat(uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x)) : asfloat(uint4(fxo_ssa_158_0.y, fxo_ssa_158_0.y, fxo_ssa_158_0.y, fxo_ssa_158_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_109_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_109_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_203_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_109_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_212_0 = asuint((asuint(asfloat(uint4(fxo_ssa_203_0.w, fxo_ssa_203_0.w, fxo_ssa_203_0.w, fxo_ssa_203_0.w))) != 0u ? asfloat(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_221_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_212_0.y, fxo_ssa_212_0.y, fxo_ssa_212_0.y, fxo_ssa_212_0.y))) < abs(asfloat(uint4(fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_230_0 = asuint((asuint(asfloat(uint4(fxo_ssa_221_0.z, fxo_ssa_221_0.z, fxo_ssa_221_0.z, fxo_ssa_221_0.z))) != 0u ? asfloat(uint4(fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x)) : asfloat(uint4(fxo_ssa_212_0.y, fxo_ssa_212_0.y, fxo_ssa_212_0.y, fxo_ssa_212_0.y))));
    float4 fxo_expr_31 = asfloat(fxo_ssa_120_0.wwww);
    float4 fxo_expr_32 = asfloat(fxo_ssa_120_0.zzzz);
    bool4 fxo_expr_33 = (abs(fxo_expr_31) < abs(fxo_expr_32));
    float4 fxo_expr_34 = asfloat((fxo_expr_33) ? 0xffffffffu : 0u);
    uint4 fxo_expr_35 = asuint(fxo_expr_34);
    uint4 fxo_expr_36 = uint4(fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x);
    float4 fxo_expr_37 = asfloat(fxo_ssa_120_0.zzzz);
    float4 fxo_expr_38 = asfloat(fxo_ssa_120_0.wwww);
    float4 fxo_expr_39 = (asuint(asfloat(fxo_expr_36)) != 0u ? fxo_expr_37 : fxo_expr_38);
    uint4 fxo_ssa_257_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z))) < abs(asfloat(uint4(fxo_ssa_120_0.y, fxo_ssa_120_0.y, fxo_ssa_120_0.y, fxo_ssa_120_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_40 = asuint(fxo_expr_34);
    uint4 fxo_expr_41 = uint4(fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x);
    float4 fxo_expr_42 = asfloat(fxo_ssa_120_0.zzzz);
    float4 fxo_expr_43 = asfloat(fxo_ssa_120_0.wwww);
    float4 fxo_expr_44 = (asuint(asfloat(fxo_expr_41)) != 0u ? fxo_expr_42 : fxo_expr_43);
    uint4 fxo_ssa_266_0 = asuint((asuint(asfloat(uint4(fxo_ssa_257_0.w, fxo_ssa_257_0.w, fxo_ssa_257_0.w, fxo_ssa_257_0.w))) != 0u ? asfloat(uint4(fxo_ssa_120_0.y, fxo_ssa_120_0.y, fxo_ssa_120_0.y, fxo_ssa_120_0.y)) : asfloat(uint4(asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z))));
    uint4 fxo_ssa_275_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_266_0.y, fxo_ssa_266_0.y, fxo_ssa_266_0.y, fxo_ssa_266_0.y))) < abs(asfloat(uint4(fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_284_0 = asuint((asuint(asfloat(uint4(fxo_ssa_275_0.z, fxo_ssa_275_0.z, fxo_ssa_275_0.z, fxo_ssa_275_0.z))) != 0u ? asfloat(uint4(fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x, fxo_ssa_120_0.x)) : asfloat(uint4(fxo_ssa_266_0.y, fxo_ssa_266_0.y, fxo_ssa_266_0.y, fxo_ssa_266_0.y))));
    fxo_shared_81_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_176_0.y, fxo_ssa_230_0.x, fxo_ssa_284_0.z, fxo_ssa_176_0.y)).x;
    fxo_shared_81_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_176_0.y, fxo_ssa_230_0.x, fxo_ssa_284_0.z, fxo_ssa_176_0.y)).y;
    fxo_shared_81_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_176_0.y, fxo_ssa_230_0.x, fxo_ssa_284_0.z, fxo_ssa_176_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_60_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_176_0.y, fxo_ssa_176_0.y, fxo_ssa_176_0.y, fxo_ssa_176_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_60_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_230_0.x, fxo_ssa_284_0.z, fxo_ssa_230_0.x, fxo_ssa_230_0.x));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_60_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_266_0.y;
    r1.z = fxo_ssa_275_0.z;
    r1.w = fxo_ssa_257_0.w;
    r2.x = fxo_ssa_230_0.x;
    r2.y = fxo_ssa_176_0.y;
    r2.z = fxo_ssa_284_0.z;
    r2.w = fxo_ssa_149_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_120_0.wwww)) < abs(asfloat(fxo_ssa_120_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_212_0.y;
    r3.z = fxo_ssa_221_0.z;
    r3.w = fxo_ssa_203_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_109_0.wwww)) < abs(asfloat(fxo_ssa_109_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.xzxx)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxzx) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_81_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.wzww).x;
        fxo_shared_81_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.wzww).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzxw);
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).yw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_81_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #81


// shader #82 -> fxo_shader_group11()
[numthreads(16, 16, 1)]
void fxo_shader_group11(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_ssa_49_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_60_0 = ((uint4)(min(asuint(fxo_ssa_49_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_80_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_85_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_91 = (asfloat(uint4(fxo_ssa_80_0.x, fxo_ssa_80_0.y, fxo_ssa_80_0.x, fxo_ssa_80_0.x)) / asfloat(uint4(fxo_ssa_85_0.z, fxo_ssa_85_0.w, fxo_ssa_85_0.z, fxo_ssa_85_0.z)));
    uint4 fxo_ssa_91_0 = asuint((fxo_precise_91));
    uint4 fxo_ssa_98_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).y, asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).x)).xy).xyzw));
    uint4 fxo_ssa_109_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).y, asuint(fxo_ssa_91_0).x, asuint(fxo_ssa_91_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_98_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_98_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_138_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_98_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_98_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_147_0 = asuint((asuint(asfloat(uint4(fxo_ssa_138_0.w, fxo_ssa_138_0.w, fxo_ssa_138_0.w, fxo_ssa_138_0.w))) != 0u ? asfloat(uint4(fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y, fxo_ssa_98_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_156_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_147_0.y, fxo_ssa_147_0.y, fxo_ssa_147_0.y, fxo_ssa_147_0.y))) < abs(asfloat(uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_165_0 = asuint((asuint(asfloat(uint4(fxo_ssa_156_0.z, fxo_ssa_156_0.z, fxo_ssa_156_0.z, fxo_ssa_156_0.z))) != 0u ? asfloat(uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x)) : asfloat(uint4(fxo_ssa_147_0.y, fxo_ssa_147_0.y, fxo_ssa_147_0.y, fxo_ssa_147_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_109_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_109_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_192_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_109_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_109_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_201_0 = asuint((asuint(asfloat(uint4(fxo_ssa_192_0.w, fxo_ssa_192_0.w, fxo_ssa_192_0.w, fxo_ssa_192_0.w))) != 0u ? asfloat(uint4(fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y, fxo_ssa_109_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_210_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_201_0.y, fxo_ssa_201_0.y, fxo_ssa_201_0.y, fxo_ssa_201_0.y))) < abs(asfloat(uint4(fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_219_0 = asuint((asuint(asfloat(uint4(fxo_ssa_210_0.z, fxo_ssa_210_0.z, fxo_ssa_210_0.z, fxo_ssa_210_0.z))) != 0u ? asfloat(uint4(fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x, fxo_ssa_109_0.x)) : asfloat(uint4(fxo_ssa_201_0.y, fxo_ssa_201_0.y, fxo_ssa_201_0.y, fxo_ssa_201_0.y))));
    uint4 fxo_ssa_235_0 = asuint(((0.0f).xxxx));
    fxo_shared_82_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_165_0.y, fxo_ssa_219_0.x, fxo_ssa_235_0.z, fxo_ssa_165_0.y)).x;
    fxo_shared_82_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_165_0.y, fxo_ssa_219_0.x, fxo_ssa_235_0.z, fxo_ssa_165_0.y)).y;
    fxo_shared_82_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_165_0.y, fxo_ssa_219_0.x, fxo_ssa_235_0.z, fxo_ssa_165_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_60_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y, fxo_ssa_165_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_60_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_219_0.x, fxo_ssa_235_0.z, fxo_ssa_219_0.x, fxo_ssa_219_0.x));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_60_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_201_0.y;
    r1.z = fxo_ssa_210_0.z;
    r1.w = fxo_ssa_192_0.w;
    r2.x = fxo_ssa_219_0.x;
    r2.y = fxo_ssa_165_0.y;
    r2.z = fxo_ssa_235_0.z;
    r2.w = fxo_ssa_138_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_109_0.wwww)) < abs(asfloat(fxo_ssa_109_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_82_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_82_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip3UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #82


// shader #83 -> fxo_shader_group12()
[numthreads(16, 16, 1)]
void fxo_shader_group12(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_72_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_81_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_89 = asuint(asfloat(uint4(fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w)));
    const uint4 fxo_divisor_89 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_89 = max(fxo_divisor_89, 1u);
    uint4 fxo_ssa_98_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w)) >= asuint(uint4(fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_105_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_112 = asuint(asfloat(uint4((fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x)));
    const uint4 fxo_divisor_112 = asuint(asfloat(uint4(fxo_ssa_105_0.z, fxo_ssa_105_0.z, fxo_ssa_105_0.z, fxo_ssa_105_0.z)));
    const uint4 fxo_safe_divisor_112 = max(fxo_divisor_112, 1u);
    r0.x = (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 / fxo_safe_divisor_89).x;
    r0.y = fxo_ssa_98_0.y;
    r0.z = fxo_ssa_105_0.z;
    r0.w = fxo_ssa_81_0.w;
    r1.x = (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x;
    r2.x = (fxo_divisor_112 == 0u ? 0xffffffffu : fxo_dividend_112 / fxo_safe_divisor_112).x;
    r3.x = (fxo_divisor_112 == 0u ? 0xffffffffu : fxo_dividend_112 % fxo_safe_divisor_112).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_156_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_173 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x)));
    const uint4 fxo_divisor_173 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_173 = max(fxo_divisor_173, 1u);
    uint4 fxo_ssa_188_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 % fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_204_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_215_0 = ((uint4)(min(asuint(fxo_ssa_188_0), asuint(fxo_ssa_204_0))));
    r0.xyzw = fxo_ssa_215_0.xyzw;
    r1.x = (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 % fxo_safe_divisor_173).x;
    r1.y = (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x;
    r2.xyzw = fxo_ssa_204_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_231_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_231_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_258_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_263_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_269 = (asfloat(uint4(fxo_ssa_258_0.x, fxo_ssa_258_0.y, fxo_ssa_258_0.x, fxo_ssa_258_0.x)) / asfloat(uint4(fxo_ssa_263_0.z, fxo_ssa_263_0.w, fxo_ssa_263_0.z, fxo_ssa_263_0.z)));
    uint4 fxo_ssa_269_0 = asuint((fxo_precise_269));
    uint4 fxo_ssa_276_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).y, asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).x)).xy).xyzw));
    uint4 fxo_ssa_287_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).y, asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).x)).xy).xyzw));
    uint4 fxo_ssa_298_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).y, asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_276_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_276_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_327_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_276_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_336_0 = asuint((asuint(asfloat(uint4(fxo_ssa_327_0.w, fxo_ssa_327_0.w, fxo_ssa_327_0.w, fxo_ssa_327_0.w))) != 0u ? asfloat(uint4(fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_345_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_336_0.y, fxo_ssa_336_0.y, fxo_ssa_336_0.y, fxo_ssa_336_0.y))) < abs(asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_354_0 = asuint((asuint(asfloat(uint4(fxo_ssa_345_0.z, fxo_ssa_345_0.z, fxo_ssa_345_0.z, fxo_ssa_345_0.z))) != 0u ? asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x)) : asfloat(uint4(fxo_ssa_336_0.y, fxo_ssa_336_0.y, fxo_ssa_336_0.y, fxo_ssa_336_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_287_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_287_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_381_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_287_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_390_0 = asuint((asuint(asfloat(uint4(fxo_ssa_381_0.w, fxo_ssa_381_0.w, fxo_ssa_381_0.w, fxo_ssa_381_0.w))) != 0u ? asfloat(uint4(fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_399_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_390_0.y, fxo_ssa_390_0.y, fxo_ssa_390_0.y, fxo_ssa_390_0.y))) < abs(asfloat(uint4(fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_408_0 = asuint((asuint(asfloat(uint4(fxo_ssa_399_0.z, fxo_ssa_399_0.z, fxo_ssa_399_0.z, fxo_ssa_399_0.z))) != 0u ? asfloat(uint4(fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x)) : asfloat(uint4(fxo_ssa_390_0.y, fxo_ssa_390_0.y, fxo_ssa_390_0.y, fxo_ssa_390_0.y))));
    float4 fxo_expr_28 = asfloat(fxo_ssa_298_0.wwww);
    float4 fxo_expr_29 = asfloat(fxo_ssa_298_0.zzzz);
    bool4 fxo_expr_30 = (abs(fxo_expr_28) < abs(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_expr_32 = asuint(fxo_expr_31);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
    float4 fxo_expr_34 = asfloat(fxo_ssa_298_0.zzzz);
    float4 fxo_expr_35 = asfloat(fxo_ssa_298_0.wwww);
    float4 fxo_expr_36 = (asuint(asfloat(fxo_expr_33)) != 0u ? fxo_expr_34 : fxo_expr_35);
    uint4 fxo_ssa_435_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z))) < abs(asfloat(uint4(fxo_ssa_298_0.y, fxo_ssa_298_0.y, fxo_ssa_298_0.y, fxo_ssa_298_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_37 = asuint(fxo_expr_31);
    uint4 fxo_expr_38 = uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x);
    float4 fxo_expr_39 = asfloat(fxo_ssa_298_0.zzzz);
    float4 fxo_expr_40 = asfloat(fxo_ssa_298_0.wwww);
    float4 fxo_expr_41 = (asuint(asfloat(fxo_expr_38)) != 0u ? fxo_expr_39 : fxo_expr_40);
    uint4 fxo_ssa_444_0 = asuint((asuint(asfloat(uint4(fxo_ssa_435_0.w, fxo_ssa_435_0.w, fxo_ssa_435_0.w, fxo_ssa_435_0.w))) != 0u ? asfloat(uint4(fxo_ssa_298_0.y, fxo_ssa_298_0.y, fxo_ssa_298_0.y, fxo_ssa_298_0.y)) : asfloat(uint4(asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z))));
    uint4 fxo_ssa_453_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_444_0.y, fxo_ssa_444_0.y, fxo_ssa_444_0.y, fxo_ssa_444_0.y))) < abs(asfloat(uint4(fxo_ssa_298_0.x, fxo_ssa_298_0.x, fxo_ssa_298_0.x, fxo_ssa_298_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_462_0 = asuint((asuint(asfloat(uint4(fxo_ssa_453_0.z, fxo_ssa_453_0.z, fxo_ssa_453_0.z, fxo_ssa_453_0.z))) != 0u ? asfloat(uint4(fxo_ssa_298_0.x, fxo_ssa_298_0.x, fxo_ssa_298_0.x, fxo_ssa_298_0.x)) : asfloat(uint4(fxo_ssa_444_0.y, fxo_ssa_444_0.y, fxo_ssa_444_0.y, fxo_ssa_444_0.y))));
    fxo_shared_83_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_354_0.y, fxo_ssa_408_0.w, fxo_ssa_462_0.z, fxo_ssa_354_0.y)).x;
    fxo_shared_83_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_354_0.y, fxo_ssa_408_0.w, fxo_ssa_462_0.z, fxo_ssa_354_0.y)).y;
    fxo_shared_83_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_354_0.y, fxo_ssa_408_0.w, fxo_ssa_462_0.z, fxo_ssa_354_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_354_0.y, fxo_ssa_354_0.y, fxo_ssa_354_0.y, fxo_ssa_354_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_408_0.w, fxo_ssa_462_0.z, fxo_ssa_408_0.w, fxo_ssa_408_0.w));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_444_0.y;
    r1.z = fxo_ssa_453_0.z;
    r1.w = fxo_ssa_435_0.w;
    r2.x = fxo_ssa_276_0.x;
    r2.y = fxo_ssa_354_0.y;
    r2.z = fxo_ssa_462_0.z;
    r2.w = fxo_ssa_408_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_298_0.wwww)) < abs(asfloat(fxo_ssa_298_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_390_0.y;
    r3.z = fxo_ssa_399_0.z;
    r3.w = fxo_ssa_381_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_287_0.wwww)) < abs(asfloat(fxo_ssa_287_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_83_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_83_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    else {
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_83_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_83_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).yw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_83_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #83


// shader #84 -> fxo_shader_group13()
[numthreads(16, 16, 1)]
void fxo_shader_group13(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_72_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_81_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_89 = asuint(asfloat(uint4(fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w)));
    const uint4 fxo_divisor_89 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_89 = max(fxo_divisor_89, 1u);
    uint4 fxo_ssa_98_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w, fxo_ssa_81_0.w)) >= asuint(uint4(fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_105_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_112 = asuint(asfloat(uint4((fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x, (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x)));
    const uint4 fxo_divisor_112 = asuint(asfloat(uint4(fxo_ssa_105_0.z, fxo_ssa_105_0.z, fxo_ssa_105_0.z, fxo_ssa_105_0.z)));
    const uint4 fxo_safe_divisor_112 = max(fxo_divisor_112, 1u);
    r0.x = (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 / fxo_safe_divisor_89).x;
    r0.y = fxo_ssa_98_0.y;
    r0.z = fxo_ssa_105_0.z;
    r0.w = fxo_ssa_81_0.w;
    r1.x = (fxo_divisor_89 == 0u ? 0xffffffffu : fxo_dividend_89 % fxo_safe_divisor_89).x;
    r2.x = (fxo_divisor_112 == 0u ? 0xffffffffu : fxo_dividend_112 / fxo_safe_divisor_112).x;
    r3.x = (fxo_divisor_112 == 0u ? 0xffffffffu : fxo_dividend_112 % fxo_safe_divisor_112).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_156_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_173 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x, fxo_ssa_156_0.x))).x)));
    const uint4 fxo_divisor_173 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_173 = max(fxo_divisor_173, 1u);
    uint4 fxo_ssa_188_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 % fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x, (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_204_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_215_0 = ((uint4)(min(asuint(fxo_ssa_188_0), asuint(fxo_ssa_204_0))));
    r0.xyzw = fxo_ssa_215_0.xyzw;
    r1.x = (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 % fxo_safe_divisor_173).x;
    r1.y = (fxo_divisor_173 == 0u ? 0xffffffffu : fxo_dividend_173 / fxo_safe_divisor_173).x;
    r2.xyzw = fxo_ssa_204_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_231_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_231_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_258_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_263_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_269 = (asfloat(uint4(fxo_ssa_258_0.x, fxo_ssa_258_0.y, fxo_ssa_258_0.x, fxo_ssa_258_0.x)) / asfloat(uint4(fxo_ssa_263_0.z, fxo_ssa_263_0.w, fxo_ssa_263_0.z, fxo_ssa_263_0.z)));
    uint4 fxo_ssa_269_0 = asuint((fxo_precise_269));
    uint4 fxo_ssa_276_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).y, asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).x)).xy).xyzw));
    uint4 fxo_ssa_287_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).y, asuint(fxo_ssa_269_0).x, asuint(fxo_ssa_269_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_276_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_276_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_316_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_276_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_276_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_325_0 = asuint((asuint(asfloat(uint4(fxo_ssa_316_0.w, fxo_ssa_316_0.w, fxo_ssa_316_0.w, fxo_ssa_316_0.w))) != 0u ? asfloat(uint4(fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_334_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_325_0.y, fxo_ssa_325_0.y, fxo_ssa_325_0.y, fxo_ssa_325_0.y))) < abs(asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_343_0 = asuint((asuint(asfloat(uint4(fxo_ssa_334_0.z, fxo_ssa_334_0.z, fxo_ssa_334_0.z, fxo_ssa_334_0.z))) != 0u ? asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x)) : asfloat(uint4(fxo_ssa_325_0.y, fxo_ssa_325_0.y, fxo_ssa_325_0.y, fxo_ssa_325_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_287_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_287_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_370_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_287_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_287_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_379_0 = asuint((asuint(asfloat(uint4(fxo_ssa_370_0.w, fxo_ssa_370_0.w, fxo_ssa_370_0.w, fxo_ssa_370_0.w))) != 0u ? asfloat(uint4(fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y, fxo_ssa_287_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_388_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_379_0.y, fxo_ssa_379_0.y, fxo_ssa_379_0.y, fxo_ssa_379_0.y))) < abs(asfloat(uint4(fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_397_0 = asuint((asuint(asfloat(uint4(fxo_ssa_388_0.z, fxo_ssa_388_0.z, fxo_ssa_388_0.z, fxo_ssa_388_0.z))) != 0u ? asfloat(uint4(fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x, fxo_ssa_287_0.x)) : asfloat(uint4(fxo_ssa_379_0.y, fxo_ssa_379_0.y, fxo_ssa_379_0.y, fxo_ssa_379_0.y))));
    uint4 fxo_ssa_413_0 = asuint(((0.0f).xxxx));
    fxo_shared_84_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_343_0.y, fxo_ssa_397_0.x, fxo_ssa_413_0.z, fxo_ssa_343_0.y)).x;
    fxo_shared_84_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_343_0.y, fxo_ssa_397_0.x, fxo_ssa_413_0.z, fxo_ssa_343_0.y)).y;
    fxo_shared_84_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_343_0.y, fxo_ssa_397_0.x, fxo_ssa_413_0.z, fxo_ssa_343_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_343_0.y, fxo_ssa_343_0.y, fxo_ssa_343_0.y, fxo_ssa_343_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_397_0.x, fxo_ssa_413_0.z, fxo_ssa_397_0.x, fxo_ssa_397_0.x));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_379_0.y;
    r1.z = fxo_ssa_388_0.z;
    r1.w = fxo_ssa_370_0.w;
    r2.x = fxo_ssa_397_0.x;
    r2.y = fxo_ssa_343_0.y;
    r2.z = fxo_ssa_413_0.z;
    r2.w = fxo_ssa_316_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_287_0.wwww)) < abs(asfloat(fxo_ssa_287_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_84_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_84_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_84_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_84_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip4UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #84


// shader #85 -> fxo_shader_group14()
[numthreads(16, 16, 1)]
void fxo_shader_group14(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_ssa_53_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_64_0 = ((uint4)(min(asuint(fxo_ssa_53_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_84_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_89_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_95 = (asfloat(uint4(fxo_ssa_84_0.x, fxo_ssa_84_0.y, fxo_ssa_84_0.x, fxo_ssa_84_0.x)) / asfloat(uint4(fxo_ssa_89_0.z, fxo_ssa_89_0.w, fxo_ssa_89_0.z, fxo_ssa_89_0.z)));
    uint4 fxo_ssa_95_0 = asuint((fxo_precise_95));
    uint4 fxo_ssa_102_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).y, asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).x)).xy).xyzw));
    uint4 fxo_ssa_113_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).y, asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).x)).xy).xyzw));
    uint4 fxo_ssa_124_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).y, asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_102_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_102_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_153_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_102_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_162_0 = asuint((asuint(asfloat(uint4(fxo_ssa_153_0.w, fxo_ssa_153_0.w, fxo_ssa_153_0.w, fxo_ssa_153_0.w))) != 0u ? asfloat(uint4(fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_171_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y))) < abs(asfloat(uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_180_0 = asuint((asuint(asfloat(uint4(fxo_ssa_171_0.z, fxo_ssa_171_0.z, fxo_ssa_171_0.z, fxo_ssa_171_0.z))) != 0u ? asfloat(uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x)) : asfloat(uint4(fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y, fxo_ssa_162_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_113_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_113_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_207_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_113_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_216_0 = asuint((asuint(asfloat(uint4(fxo_ssa_207_0.w, fxo_ssa_207_0.w, fxo_ssa_207_0.w, fxo_ssa_207_0.w))) != 0u ? asfloat(uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_225_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_216_0.y, fxo_ssa_216_0.y, fxo_ssa_216_0.y, fxo_ssa_216_0.y))) < abs(asfloat(uint4(fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_234_0 = asuint((asuint(asfloat(uint4(fxo_ssa_225_0.z, fxo_ssa_225_0.z, fxo_ssa_225_0.z, fxo_ssa_225_0.z))) != 0u ? asfloat(uint4(fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x)) : asfloat(uint4(fxo_ssa_216_0.y, fxo_ssa_216_0.y, fxo_ssa_216_0.y, fxo_ssa_216_0.y))));
    float4 fxo_expr_31 = asfloat(fxo_ssa_124_0.wwww);
    float4 fxo_expr_32 = asfloat(fxo_ssa_124_0.zzzz);
    bool4 fxo_expr_33 = (abs(fxo_expr_31) < abs(fxo_expr_32));
    float4 fxo_expr_34 = asfloat((fxo_expr_33) ? 0xffffffffu : 0u);
    uint4 fxo_expr_35 = asuint(fxo_expr_34);
    uint4 fxo_expr_36 = uint4(fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x);
    float4 fxo_expr_37 = asfloat(fxo_ssa_124_0.zzzz);
    float4 fxo_expr_38 = asfloat(fxo_ssa_124_0.wwww);
    float4 fxo_expr_39 = (asuint(asfloat(fxo_expr_36)) != 0u ? fxo_expr_37 : fxo_expr_38);
    uint4 fxo_ssa_261_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z))) < abs(asfloat(uint4(fxo_ssa_124_0.y, fxo_ssa_124_0.y, fxo_ssa_124_0.y, fxo_ssa_124_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_40 = asuint(fxo_expr_34);
    uint4 fxo_expr_41 = uint4(fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x);
    float4 fxo_expr_42 = asfloat(fxo_ssa_124_0.zzzz);
    float4 fxo_expr_43 = asfloat(fxo_ssa_124_0.wwww);
    float4 fxo_expr_44 = (asuint(asfloat(fxo_expr_41)) != 0u ? fxo_expr_42 : fxo_expr_43);
    uint4 fxo_ssa_270_0 = asuint((asuint(asfloat(uint4(fxo_ssa_261_0.w, fxo_ssa_261_0.w, fxo_ssa_261_0.w, fxo_ssa_261_0.w))) != 0u ? asfloat(uint4(fxo_ssa_124_0.y, fxo_ssa_124_0.y, fxo_ssa_124_0.y, fxo_ssa_124_0.y)) : asfloat(uint4(asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z))));
    uint4 fxo_ssa_279_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_270_0.y, fxo_ssa_270_0.y, fxo_ssa_270_0.y, fxo_ssa_270_0.y))) < abs(asfloat(uint4(fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_288_0 = asuint((asuint(asfloat(uint4(fxo_ssa_279_0.z, fxo_ssa_279_0.z, fxo_ssa_279_0.z, fxo_ssa_279_0.z))) != 0u ? asfloat(uint4(fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x, fxo_ssa_124_0.x)) : asfloat(uint4(fxo_ssa_270_0.y, fxo_ssa_270_0.y, fxo_ssa_270_0.y, fxo_ssa_270_0.y))));
    fxo_shared_85_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_180_0.y, fxo_ssa_234_0.w, fxo_ssa_288_0.z, fxo_ssa_180_0.y)).x;
    fxo_shared_85_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_180_0.y, fxo_ssa_234_0.w, fxo_ssa_288_0.z, fxo_ssa_180_0.y)).y;
    fxo_shared_85_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_180_0.y, fxo_ssa_234_0.w, fxo_ssa_288_0.z, fxo_ssa_180_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_64_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_180_0.y, fxo_ssa_180_0.y, fxo_ssa_180_0.y, fxo_ssa_180_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_64_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_234_0.w, fxo_ssa_288_0.z, fxo_ssa_234_0.w, fxo_ssa_234_0.w));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_64_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_270_0.y;
    r1.z = fxo_ssa_279_0.z;
    r1.w = fxo_ssa_261_0.w;
    r2.x = fxo_ssa_102_0.x;
    r2.y = fxo_ssa_180_0.y;
    r2.z = fxo_ssa_288_0.z;
    r2.w = fxo_ssa_234_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_124_0.wwww)) < abs(asfloat(fxo_ssa_124_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_216_0.y;
    r3.z = fxo_ssa_225_0.z;
    r3.w = fxo_ssa_207_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_113_0.wwww)) < abs(asfloat(fxo_ssa_113_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_85_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_85_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    else {
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_85_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_85_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.yw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u])))).yw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).yw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_85_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #85


// shader #86 -> fxo_shader_group15()
[numthreads(16, 16, 1)]
void fxo_shader_group15(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_ssa_53_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_64_0 = ((uint4)(min(asuint(fxo_ssa_53_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_84_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_89_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_95 = (asfloat(uint4(fxo_ssa_84_0.x, fxo_ssa_84_0.y, fxo_ssa_84_0.x, fxo_ssa_84_0.x)) / asfloat(uint4(fxo_ssa_89_0.z, fxo_ssa_89_0.w, fxo_ssa_89_0.z, fxo_ssa_89_0.z)));
    uint4 fxo_ssa_95_0 = asuint((fxo_precise_95));
    uint4 fxo_ssa_102_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).y, asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).x)).xy).xyzw));
    uint4 fxo_ssa_113_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).y, asuint(fxo_ssa_95_0).x, asuint(fxo_ssa_95_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_102_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_102_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_142_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_102_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_102_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_151_0 = asuint((asuint(asfloat(uint4(fxo_ssa_142_0.w, fxo_ssa_142_0.w, fxo_ssa_142_0.w, fxo_ssa_142_0.w))) != 0u ? asfloat(uint4(fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y, fxo_ssa_102_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_160_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y))) < abs(asfloat(uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_169_0 = asuint((asuint(asfloat(uint4(fxo_ssa_160_0.z, fxo_ssa_160_0.z, fxo_ssa_160_0.z, fxo_ssa_160_0.z))) != 0u ? asfloat(uint4(fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x, fxo_ssa_102_0.x)) : asfloat(uint4(fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_113_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_113_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_196_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_113_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_113_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_205_0 = asuint((asuint(asfloat(uint4(fxo_ssa_196_0.w, fxo_ssa_196_0.w, fxo_ssa_196_0.w, fxo_ssa_196_0.w))) != 0u ? asfloat(uint4(fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y, fxo_ssa_113_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_214_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_205_0.y, fxo_ssa_205_0.y, fxo_ssa_205_0.y, fxo_ssa_205_0.y))) < abs(asfloat(uint4(fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_223_0 = asuint((asuint(asfloat(uint4(fxo_ssa_214_0.z, fxo_ssa_214_0.z, fxo_ssa_214_0.z, fxo_ssa_214_0.z))) != 0u ? asfloat(uint4(fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x, fxo_ssa_113_0.x)) : asfloat(uint4(fxo_ssa_205_0.y, fxo_ssa_205_0.y, fxo_ssa_205_0.y, fxo_ssa_205_0.y))));
    uint4 fxo_ssa_239_0 = asuint(((0.0f).xxxx));
    fxo_shared_86_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_169_0.y, fxo_ssa_223_0.x, fxo_ssa_239_0.z, fxo_ssa_169_0.y)).x;
    fxo_shared_86_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_169_0.y, fxo_ssa_223_0.x, fxo_ssa_239_0.z, fxo_ssa_169_0.y)).y;
    fxo_shared_86_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_169_0.y, fxo_ssa_223_0.x, fxo_ssa_239_0.z, fxo_ssa_169_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_64_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_169_0.y, fxo_ssa_169_0.y, fxo_ssa_169_0.y, fxo_ssa_169_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_64_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_223_0.x, fxo_ssa_239_0.z, fxo_ssa_223_0.x, fxo_ssa_223_0.x));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_64_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_205_0.y;
    r1.z = fxo_ssa_214_0.z;
    r1.w = fxo_ssa_196_0.w;
    r2.x = fxo_ssa_223_0.x;
    r2.y = fxo_ssa_169_0.y;
    r2.z = fxo_ssa_239_0.z;
    r2.w = fxo_ssa_142_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_113_0.wwww)) < abs(asfloat(fxo_ssa_113_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_86_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_86_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_86_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.y = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).y;
        r1.w = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).w;
        r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_86_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip4UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #86


// shader #87 -> fxo_shader_group16()
[numthreads(16, 16, 1)]
void fxo_shader_group16(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_76_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_85_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_93 = asuint(asfloat(uint4(fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w)));
    const uint4 fxo_divisor_93 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_93 = max(fxo_divisor_93, 1u);
    uint4 fxo_ssa_102_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w)) >= asuint(uint4(fxo_ssa_76_0.y, fxo_ssa_76_0.y, fxo_ssa_76_0.y, fxo_ssa_76_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_109_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_116 = asuint(asfloat(uint4((fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x)));
    const uint4 fxo_divisor_116 = asuint(asfloat(uint4(fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z)));
    const uint4 fxo_safe_divisor_116 = max(fxo_divisor_116, 1u);
    r0.x = (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 / fxo_safe_divisor_93).x;
    r0.y = fxo_ssa_102_0.y;
    r0.z = fxo_ssa_109_0.z;
    r0.w = fxo_ssa_85_0.w;
    r1.x = (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x;
    r2.x = (fxo_divisor_116 == 0u ? 0xffffffffu : fxo_dividend_116 / fxo_safe_divisor_116).x;
    r3.x = (fxo_divisor_116 == 0u ? 0xffffffffu : fxo_dividend_116 % fxo_safe_divisor_116).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_160_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_177 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x)));
    const uint4 fxo_divisor_177 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_177 = max(fxo_divisor_177, 1u);
    uint4 fxo_ssa_192_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 % fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_208_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_219_0 = ((uint4)(min(asuint(fxo_ssa_192_0), asuint(fxo_ssa_208_0))));
    r0.xyzw = fxo_ssa_219_0.xyzw;
    r1.x = (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 % fxo_safe_divisor_177).x;
    r1.y = (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x;
    r2.xyzw = fxo_ssa_208_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_235_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_235_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_262_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_267_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_273 = (asfloat(uint4(fxo_ssa_262_0.x, fxo_ssa_262_0.y, fxo_ssa_262_0.x, fxo_ssa_262_0.x)) / asfloat(uint4(fxo_ssa_267_0.z, fxo_ssa_267_0.w, fxo_ssa_267_0.z, fxo_ssa_267_0.z)));
    uint4 fxo_ssa_273_0 = asuint((fxo_precise_273));
    uint4 fxo_ssa_280_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).y, asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).x)).xy).xyzw));
    uint4 fxo_ssa_291_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).y, asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).x)).xy).xyzw));
    uint4 fxo_ssa_302_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).y, asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_280_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_280_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_331_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_280_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_340_0 = asuint((asuint(asfloat(uint4(fxo_ssa_331_0.w, fxo_ssa_331_0.w, fxo_ssa_331_0.w, fxo_ssa_331_0.w))) != 0u ? asfloat(uint4(fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_349_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_340_0.y, fxo_ssa_340_0.y, fxo_ssa_340_0.y, fxo_ssa_340_0.y))) < abs(asfloat(uint4(fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_358_0 = asuint((asuint(asfloat(uint4(fxo_ssa_349_0.z, fxo_ssa_349_0.z, fxo_ssa_349_0.z, fxo_ssa_349_0.z))) != 0u ? asfloat(uint4(fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x)) : asfloat(uint4(fxo_ssa_340_0.y, fxo_ssa_340_0.y, fxo_ssa_340_0.y, fxo_ssa_340_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_291_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_291_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_385_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_291_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_394_0 = asuint((asuint(asfloat(uint4(fxo_ssa_385_0.w, fxo_ssa_385_0.w, fxo_ssa_385_0.w, fxo_ssa_385_0.w))) != 0u ? asfloat(uint4(fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_403_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y))) < abs(asfloat(uint4(fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_412_0 = asuint((asuint(asfloat(uint4(fxo_ssa_403_0.z, fxo_ssa_403_0.z, fxo_ssa_403_0.z, fxo_ssa_403_0.z))) != 0u ? asfloat(uint4(fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x)) : asfloat(uint4(fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y, fxo_ssa_394_0.y))));
    float4 fxo_expr_28 = asfloat(fxo_ssa_302_0.wwww);
    float4 fxo_expr_29 = asfloat(fxo_ssa_302_0.zzzz);
    bool4 fxo_expr_30 = (abs(fxo_expr_28) < abs(fxo_expr_29));
    float4 fxo_expr_31 = asfloat((fxo_expr_30) ? 0xffffffffu : 0u);
    uint4 fxo_expr_32 = asuint(fxo_expr_31);
    uint4 fxo_expr_33 = uint4(fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x, fxo_expr_32.x);
    float4 fxo_expr_34 = asfloat(fxo_ssa_302_0.zzzz);
    float4 fxo_expr_35 = asfloat(fxo_ssa_302_0.wwww);
    float4 fxo_expr_36 = (asuint(asfloat(fxo_expr_33)) != 0u ? fxo_expr_34 : fxo_expr_35);
    uint4 fxo_ssa_439_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z, asuint(fxo_expr_36).z))) < abs(asfloat(uint4(fxo_ssa_302_0.y, fxo_ssa_302_0.y, fxo_ssa_302_0.y, fxo_ssa_302_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_37 = asuint(fxo_expr_31);
    uint4 fxo_expr_38 = uint4(fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x, fxo_expr_37.x);
    float4 fxo_expr_39 = asfloat(fxo_ssa_302_0.zzzz);
    float4 fxo_expr_40 = asfloat(fxo_ssa_302_0.wwww);
    float4 fxo_expr_41 = (asuint(asfloat(fxo_expr_38)) != 0u ? fxo_expr_39 : fxo_expr_40);
    uint4 fxo_ssa_448_0 = asuint((asuint(asfloat(uint4(fxo_ssa_439_0.w, fxo_ssa_439_0.w, fxo_ssa_439_0.w, fxo_ssa_439_0.w))) != 0u ? asfloat(uint4(fxo_ssa_302_0.y, fxo_ssa_302_0.y, fxo_ssa_302_0.y, fxo_ssa_302_0.y)) : asfloat(uint4(asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z, asuint(fxo_expr_41).z))));
    uint4 fxo_ssa_457_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_448_0.y, fxo_ssa_448_0.y, fxo_ssa_448_0.y, fxo_ssa_448_0.y))) < abs(asfloat(uint4(fxo_ssa_302_0.x, fxo_ssa_302_0.x, fxo_ssa_302_0.x, fxo_ssa_302_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_466_0 = asuint((asuint(asfloat(uint4(fxo_ssa_457_0.z, fxo_ssa_457_0.z, fxo_ssa_457_0.z, fxo_ssa_457_0.z))) != 0u ? asfloat(uint4(fxo_ssa_302_0.x, fxo_ssa_302_0.x, fxo_ssa_302_0.x, fxo_ssa_302_0.x)) : asfloat(uint4(fxo_ssa_448_0.y, fxo_ssa_448_0.y, fxo_ssa_448_0.y, fxo_ssa_448_0.y))));
    fxo_shared_87_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_358_0.y, fxo_ssa_412_0.w, fxo_ssa_466_0.z, fxo_ssa_358_0.y)).x;
    fxo_shared_87_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_358_0.y, fxo_ssa_412_0.w, fxo_ssa_466_0.z, fxo_ssa_358_0.y)).y;
    fxo_shared_87_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_358_0.y, fxo_ssa_412_0.w, fxo_ssa_466_0.z, fxo_ssa_358_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_358_0.y, fxo_ssa_358_0.y, fxo_ssa_358_0.y, fxo_ssa_358_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_412_0.w, fxo_ssa_466_0.z, fxo_ssa_412_0.w, fxo_ssa_412_0.w));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_448_0.y;
    r1.z = fxo_ssa_457_0.z;
    r1.w = fxo_ssa_439_0.w;
    r2.x = fxo_ssa_280_0.x;
    r2.y = fxo_ssa_358_0.y;
    r2.z = fxo_ssa_466_0.z;
    r2.w = fxo_ssa_412_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_302_0.wwww)) < abs(asfloat(fxo_ssa_302_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_394_0.y;
    r3.z = fxo_ssa_403_0.z;
    r3.w = fxo_ssa_385_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_291_0.wwww)) < abs(asfloat(fxo_ssa_291_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    else {
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_87_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_87_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(((asint(uint4(groupThreadID, 0u).xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
        r1.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 1u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u])))).xy;
        r1.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 1u])))).zw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 1u])))).yw;
        r3.xy = asuint((asfloat(((abs(asfloat(r2.ywyy)) < abs(asfloat(r1.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.zw = asuint((asuint(asfloat(r3.xxxy)) != 0u ? asfloat(r1.zzzw) : asfloat(r2.yyyw))).zw;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.zzzw)) < abs(asfloat(r1.xxxy)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.xyxx) : asfloat(r1.zwzz))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
        g_waterMip5UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #87


// shader #88 -> fxo_shader_group17()
[numthreads(16, 16, 1)]
void fxo_shader_group17(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
    r0.yz = ((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u))).yz;
    uint4 fxo_ssa_76_0 = ((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy)));
    uint4 fxo_ssa_85_0 = (((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * uint4(groupID, 0u).yyyy) + uint4(groupID, 0u).xxxx));
    const uint4 fxo_dividend_93 = asuint(asfloat(uint4(fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w)));
    const uint4 fxo_divisor_93 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
    const uint4 fxo_safe_divisor_93 = max(fxo_divisor_93, 1u);
    uint4 fxo_ssa_102_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w, fxo_ssa_85_0.w)) >= asuint(uint4(fxo_ssa_76_0.y, fxo_ssa_76_0.y, fxo_ssa_76_0.y, fxo_ssa_76_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_109_0 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
    const uint4 fxo_dividend_116 = asuint(asfloat(uint4((fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x, (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x)));
    const uint4 fxo_divisor_116 = asuint(asfloat(uint4(fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z, fxo_ssa_109_0.z)));
    const uint4 fxo_safe_divisor_116 = max(fxo_divisor_116, 1u);
    r0.x = (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 / fxo_safe_divisor_93).x;
    r0.y = fxo_ssa_102_0.y;
    r0.z = fxo_ssa_109_0.z;
    r0.w = fxo_ssa_85_0.w;
    r1.x = (fxo_divisor_93 == 0u ? 0xffffffffu : fxo_dividend_93 % fxo_safe_divisor_93).x;
    r2.x = (fxo_divisor_116 == 0u ? 0xffffffffu : fxo_dividend_116 / fxo_safe_divisor_116).x;
    r3.x = (fxo_divisor_116 == 0u ? 0xffffffffu : fxo_dividend_116 % fxo_safe_divisor_116).x;
    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
    r4.y = ((r1.xxxx & (31u).xxxx)).y;
    r2.y = r3.xxxx.y;
    uint4 fxo_ssa_0 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
    r0.yz = fxo_ssa_0.yz;
    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
    uint4 fxo_ssa_160_0 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
    const uint4 fxo_dividend_177 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x, fxo_ssa_160_0.x))).x)));
    const uint4 fxo_divisor_177 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
    const uint4 fxo_safe_divisor_177 = max(fxo_divisor_177, 1u);
    uint4 fxo_ssa_192_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u))) | ((asuint(uint4((fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 % fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x, (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x)) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 28u, 28u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 28u, 28u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 4u, 4u)) & 31u)))));
    uint4 fxo_ssa_208_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_219_0 = ((uint4)(min(asuint(fxo_ssa_192_0), asuint(fxo_ssa_208_0))));
    r0.xyzw = fxo_ssa_219_0.xyzw;
    r1.x = (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 % fxo_safe_divisor_177).x;
    r1.y = (fxo_divisor_177 == 0u ? 0xffffffffu : fxo_dividend_177 / fxo_safe_divisor_177).x;
    r2.xyzw = fxo_ssa_208_0.xyzw;
    r1.zw = (uint4(groupThreadID, 0u).xxxy << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
    uint4 fxo_ssa_235_0 = ((uint4)((asuint(r1.zwzz) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u))) | ((asuint(r1.xyxx) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(5u, 5u, 0u, 0u)) & 31u)))));
    r1.xy = fxo_ssa_235_0.xy;
    r1.xy = (asint((r1.xyxx + uint4(1u, 1u, 0u, 0u)))).xy;
    uint4 fxo_ssa_262_0 = asuint((float4(r1.xyxx)));
    uint4 fxo_ssa_267_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_273 = (asfloat(uint4(fxo_ssa_262_0.x, fxo_ssa_262_0.y, fxo_ssa_262_0.x, fxo_ssa_262_0.x)) / asfloat(uint4(fxo_ssa_267_0.z, fxo_ssa_267_0.w, fxo_ssa_267_0.z, fxo_ssa_267_0.z)));
    uint4 fxo_ssa_273_0 = asuint((fxo_precise_273));
    uint4 fxo_ssa_280_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).y, asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).x)).xy).xyzw));
    uint4 fxo_ssa_291_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).y, asuint(fxo_ssa_273_0).x, asuint(fxo_ssa_273_0).x)).xy).xyzw));
    float4 fxo_expr_0 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_1 = asfloat(fxo_ssa_280_0.zzzz);
    bool4 fxo_expr_2 = (abs(fxo_expr_0) < abs(fxo_expr_1));
    float4 fxo_expr_3 = asfloat((fxo_expr_2) ? 0xffffffffu : 0u);
    uint4 fxo_expr_4 = asuint(fxo_expr_3);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    float4 fxo_expr_6 = asfloat(fxo_ssa_280_0.zzzz);
    float4 fxo_expr_7 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_8 = (asuint(asfloat(fxo_expr_5)) != 0u ? fxo_expr_6 : fxo_expr_7);
    uint4 fxo_ssa_320_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z, asuint(fxo_expr_8).z))) < abs(asfloat(uint4(fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_9 = asuint(fxo_expr_3);
    uint4 fxo_expr_10 = uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x);
    float4 fxo_expr_11 = asfloat(fxo_ssa_280_0.zzzz);
    float4 fxo_expr_12 = asfloat(fxo_ssa_280_0.wwww);
    float4 fxo_expr_13 = (asuint(asfloat(fxo_expr_10)) != 0u ? fxo_expr_11 : fxo_expr_12);
    uint4 fxo_ssa_329_0 = asuint((asuint(asfloat(uint4(fxo_ssa_320_0.w, fxo_ssa_320_0.w, fxo_ssa_320_0.w, fxo_ssa_320_0.w))) != 0u ? asfloat(uint4(fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y)) : asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z))));
    uint4 fxo_ssa_338_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_329_0.y, fxo_ssa_329_0.y, fxo_ssa_329_0.y, fxo_ssa_329_0.y))) < abs(asfloat(uint4(fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_347_0 = asuint((asuint(asfloat(uint4(fxo_ssa_338_0.z, fxo_ssa_338_0.z, fxo_ssa_338_0.z, fxo_ssa_338_0.z))) != 0u ? asfloat(uint4(fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x, fxo_ssa_280_0.x)) : asfloat(uint4(fxo_ssa_329_0.y, fxo_ssa_329_0.y, fxo_ssa_329_0.y, fxo_ssa_329_0.y))));
    float4 fxo_expr_14 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_15 = asfloat(fxo_ssa_291_0.zzzz);
    bool4 fxo_expr_16 = (abs(fxo_expr_14) < abs(fxo_expr_15));
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_expr_18 = asuint(fxo_expr_17);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_ssa_291_0.zzzz);
    float4 fxo_expr_21 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_22 = (asuint(asfloat(fxo_expr_19)) != 0u ? fxo_expr_20 : fxo_expr_21);
    uint4 fxo_ssa_374_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z, asuint(fxo_expr_22).z))) < abs(asfloat(uint4(fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_23 = asuint(fxo_expr_17);
    uint4 fxo_expr_24 = uint4(fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x, fxo_expr_23.x);
    float4 fxo_expr_25 = asfloat(fxo_ssa_291_0.zzzz);
    float4 fxo_expr_26 = asfloat(fxo_ssa_291_0.wwww);
    float4 fxo_expr_27 = (asuint(asfloat(fxo_expr_24)) != 0u ? fxo_expr_25 : fxo_expr_26);
    uint4 fxo_ssa_383_0 = asuint((asuint(asfloat(uint4(fxo_ssa_374_0.w, fxo_ssa_374_0.w, fxo_ssa_374_0.w, fxo_ssa_374_0.w))) != 0u ? asfloat(uint4(fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y, fxo_ssa_291_0.y)) : asfloat(uint4(asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z, asuint(fxo_expr_27).z))));
    uint4 fxo_ssa_392_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_383_0.y, fxo_ssa_383_0.y, fxo_ssa_383_0.y, fxo_ssa_383_0.y))) < abs(asfloat(uint4(fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_401_0 = asuint((asuint(asfloat(uint4(fxo_ssa_392_0.z, fxo_ssa_392_0.z, fxo_ssa_392_0.z, fxo_ssa_392_0.z))) != 0u ? asfloat(uint4(fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x, fxo_ssa_291_0.x)) : asfloat(uint4(fxo_ssa_383_0.y, fxo_ssa_383_0.y, fxo_ssa_383_0.y, fxo_ssa_383_0.y))));
    uint4 fxo_ssa_417_0 = asuint(((0.0f).xxxx));
    fxo_shared_88_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_347_0.y, fxo_ssa_401_0.x, fxo_ssa_417_0.z, fxo_ssa_347_0.y)).x;
    fxo_shared_88_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_347_0.y, fxo_ssa_401_0.x, fxo_ssa_417_0.z, fxo_ssa_347_0.y)).y;
    fxo_shared_88_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_347_0.y, fxo_ssa_401_0.x, fxo_ssa_417_0.z, fxo_ssa_347_0.y)).z;
    g_mip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_347_0.y, fxo_ssa_347_0.y, fxo_ssa_347_0.y, fxo_ssa_347_0.y));
    g_waterMip1UAV[asuint(r0.xwww).xy] = asfloat(uint4(fxo_ssa_401_0.x, fxo_ssa_417_0.z, fxo_ssa_401_0.x, fxo_ssa_401_0.x));
    GroupMemoryBarrierWithGroupSync();
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_383_0.y;
    r1.z = fxo_ssa_392_0.z;
    r1.w = fxo_ssa_374_0.w;
    r2.x = fxo_ssa_401_0.x;
    r2.y = fxo_ssa_347_0.y;
    r2.z = fxo_ssa_417_0.z;
    r2.w = fxo_ssa_320_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_291_0.wwww)) < abs(asfloat(fxo_ssa_291_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_88_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_88_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_88_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_88_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_88_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_88_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(((asint(uint4(groupThreadID, 0u).xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
        r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u])))).x;
        r1.y = asuint((asfloat(uint4(fxo_shared_88_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u])))).y;
        r1.z = asuint((asfloat(uint4(fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u])))).z;
        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
        r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip5UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #88


// shader #89 -> fxo_shader_group18()
[numthreads(16, 16, 1)]
void fxo_shader_group18(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_ssa_57_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_68_0 = ((uint4)(min(asuint(fxo_ssa_57_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_88_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_93_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_99 = (asfloat(uint4(fxo_ssa_88_0.x, fxo_ssa_88_0.y, fxo_ssa_88_0.x, fxo_ssa_88_0.x)) / asfloat(uint4(fxo_ssa_93_0.z, fxo_ssa_93_0.w, fxo_ssa_93_0.z, fxo_ssa_93_0.z)));
    uint4 fxo_ssa_99_0 = asuint((fxo_precise_99));
    uint4 fxo_ssa_106_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).x)).xy).xyzw));
    uint4 fxo_ssa_117_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).x)).xy).xyzw));
    uint4 fxo_ssa_128_0 = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_106_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_106_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_157_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_106_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_166_0 = asuint((asuint(asfloat(uint4(fxo_ssa_157_0.w, fxo_ssa_157_0.w, fxo_ssa_157_0.w, fxo_ssa_157_0.w))) != 0u ? asfloat(uint4(fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_175_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y))) < abs(asfloat(uint4(fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_184_0 = asuint((asuint(asfloat(uint4(fxo_ssa_175_0.z, fxo_ssa_175_0.z, fxo_ssa_175_0.z, fxo_ssa_175_0.z))) != 0u ? asfloat(uint4(fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x)) : asfloat(uint4(fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y, fxo_ssa_166_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_117_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_117_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_211_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_117_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_220_0 = asuint((asuint(asfloat(uint4(fxo_ssa_211_0.w, fxo_ssa_211_0.w, fxo_ssa_211_0.w, fxo_ssa_211_0.w))) != 0u ? asfloat(uint4(fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_229_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_220_0.y, fxo_ssa_220_0.y, fxo_ssa_220_0.y, fxo_ssa_220_0.y))) < abs(asfloat(uint4(fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_238_0 = asuint((asuint(asfloat(uint4(fxo_ssa_229_0.z, fxo_ssa_229_0.z, fxo_ssa_229_0.z, fxo_ssa_229_0.z))) != 0u ? asfloat(uint4(fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x)) : asfloat(uint4(fxo_ssa_220_0.y, fxo_ssa_220_0.y, fxo_ssa_220_0.y, fxo_ssa_220_0.y))));
    float4 fxo_expr_31 = asfloat(fxo_ssa_128_0.wwww);
    float4 fxo_expr_32 = asfloat(fxo_ssa_128_0.zzzz);
    bool4 fxo_expr_33 = (abs(fxo_expr_31) < abs(fxo_expr_32));
    float4 fxo_expr_34 = asfloat((fxo_expr_33) ? 0xffffffffu : 0u);
    uint4 fxo_expr_35 = asuint(fxo_expr_34);
    uint4 fxo_expr_36 = uint4(fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x, fxo_expr_35.x);
    float4 fxo_expr_37 = asfloat(fxo_ssa_128_0.zzzz);
    float4 fxo_expr_38 = asfloat(fxo_ssa_128_0.wwww);
    float4 fxo_expr_39 = (asuint(asfloat(fxo_expr_36)) != 0u ? fxo_expr_37 : fxo_expr_38);
    uint4 fxo_ssa_265_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z, asuint(fxo_expr_39).z))) < abs(asfloat(uint4(fxo_ssa_128_0.y, fxo_ssa_128_0.y, fxo_ssa_128_0.y, fxo_ssa_128_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_40 = asuint(fxo_expr_34);
    uint4 fxo_expr_41 = uint4(fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x, fxo_expr_40.x);
    float4 fxo_expr_42 = asfloat(fxo_ssa_128_0.zzzz);
    float4 fxo_expr_43 = asfloat(fxo_ssa_128_0.wwww);
    float4 fxo_expr_44 = (asuint(asfloat(fxo_expr_41)) != 0u ? fxo_expr_42 : fxo_expr_43);
    uint4 fxo_ssa_274_0 = asuint((asuint(asfloat(uint4(fxo_ssa_265_0.w, fxo_ssa_265_0.w, fxo_ssa_265_0.w, fxo_ssa_265_0.w))) != 0u ? asfloat(uint4(fxo_ssa_128_0.y, fxo_ssa_128_0.y, fxo_ssa_128_0.y, fxo_ssa_128_0.y)) : asfloat(uint4(asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z, asuint(fxo_expr_44).z))));
    uint4 fxo_ssa_283_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_274_0.y, fxo_ssa_274_0.y, fxo_ssa_274_0.y, fxo_ssa_274_0.y))) < abs(asfloat(uint4(fxo_ssa_128_0.x, fxo_ssa_128_0.x, fxo_ssa_128_0.x, fxo_ssa_128_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_292_0 = asuint((asuint(asfloat(uint4(fxo_ssa_283_0.z, fxo_ssa_283_0.z, fxo_ssa_283_0.z, fxo_ssa_283_0.z))) != 0u ? asfloat(uint4(fxo_ssa_128_0.x, fxo_ssa_128_0.x, fxo_ssa_128_0.x, fxo_ssa_128_0.x)) : asfloat(uint4(fxo_ssa_274_0.y, fxo_ssa_274_0.y, fxo_ssa_274_0.y, fxo_ssa_274_0.y))));
    fxo_shared_89_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_184_0.y, fxo_ssa_238_0.w, fxo_ssa_292_0.z, fxo_ssa_184_0.y)).x;
    fxo_shared_89_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_184_0.y, fxo_ssa_238_0.w, fxo_ssa_292_0.z, fxo_ssa_184_0.y)).y;
    fxo_shared_89_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_184_0.y, fxo_ssa_238_0.w, fxo_ssa_292_0.z, fxo_ssa_184_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_68_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_184_0.y, fxo_ssa_184_0.y, fxo_ssa_184_0.y, fxo_ssa_184_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_68_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_238_0.w, fxo_ssa_292_0.z, fxo_ssa_238_0.w, fxo_ssa_238_0.w));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_68_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_274_0.y;
    r1.z = fxo_ssa_283_0.z;
    r1.w = fxo_ssa_265_0.w;
    r2.x = fxo_ssa_106_0.x;
    r2.y = fxo_ssa_184_0.y;
    r2.z = fxo_ssa_292_0.z;
    r2.w = fxo_ssa_238_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_128_0.wwww)) < abs(asfloat(fxo_ssa_128_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r3.y = fxo_ssa_220_0.y;
    r3.z = fxo_ssa_229_0.z;
    r3.w = fxo_ssa_211_0.w;
    r4.x = asuint(asfloat(((abs(asfloat(fxo_ssa_117_0.wwww)) < abs(asfloat(fxo_ssa_117_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).zw;
        r1.xw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 1u])))).xw;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
        r3.xy = asuint((asfloat(((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww)))) ? 0xffffffffu : 0u))).xy;
        r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    else {
        r2.xz = r2.wwzw.xz;
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 1u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).xy;
        r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 1u])))).zw;
        r1.xz = asuint((asfloat(uint4(fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 1u], fxo_shared_89_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).xz;
        r4.xy = asuint((asfloat(((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
        r3.zw = asuint((asfloat(((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy)))) ? 0xffffffffu : 0u))).zw;
        r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_89_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(((asint(uint4(groupThreadID, 0u).xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
        r1.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 1u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u])))).xy;
        r1.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 1u])))).zw;
        r2.yw = asuint((asfloat(uint4(fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 1u])))).yw;
        r3.xy = asuint((asfloat(((abs(asfloat(r2.ywyy)) < abs(asfloat(r1.zwzz)))) ? 0xffffffffu : 0u))).xy;
        r1.zw = asuint((asuint(asfloat(r3.xxxy)) != 0u ? asfloat(r1.zzzw) : asfloat(r2.yyyw))).zw;
        r2.yw = asuint((asfloat(((abs(asfloat(r1.zzzw)) < abs(asfloat(r1.xxxy)))) ? 0xffffffffu : 0u))).yw;
        r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.xyxx) : asfloat(r1.zwzz))).xy;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r1.x = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz)))) ? 0xffffffffu : 0u))).x;
        r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
        r0.xyzw = (r0 >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
        g_waterMip5UAV[asuint(r0.xyzw).xy] = asfloat(r3.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #89


// shader #90 -> fxo_shader_group19()
[numthreads(16, 16, 1)]
void fxo_shader_group19(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_ssa_57_0 = (asint((asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u))));
    uint4 fxo_ssa_68_0 = ((uint4)(min(asuint(fxo_ssa_57_0), asuint(uint4(dispatchThreadID, 0u).xyyy))));
    uint4 fxo_expr_0 = uint4(dispatchThreadID, 0u);
    int4 fxo_expr_1 = (fxo_expr_0.xyxx * uint4(2u, 2u, 0u, 0u));
    int4 fxo_expr_2 = (fxo_expr_1 + uint4(1u, 1u, 0u, 0u));
    uint4 fxo_ssa_88_0 = asuint((float4(uint4(fxo_expr_2.x, fxo_expr_2.y, fxo_expr_2.x, fxo_expr_2.x))));
    uint4 fxo_ssa_93_0 = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_precise_99 = (asfloat(uint4(fxo_ssa_88_0.x, fxo_ssa_88_0.y, fxo_ssa_88_0.x, fxo_ssa_88_0.x)) / asfloat(uint4(fxo_ssa_93_0.z, fxo_ssa_93_0.w, fxo_ssa_93_0.z, fxo_ssa_93_0.z)));
    uint4 fxo_ssa_99_0 = asuint((fxo_precise_99));
    uint4 fxo_ssa_106_0 = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).x)).xy).xyzw));
    uint4 fxo_ssa_117_0 = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).y, asuint(fxo_ssa_99_0).x, asuint(fxo_ssa_99_0).x)).xy).xyzw));
    float4 fxo_expr_3 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_4 = asfloat(fxo_ssa_106_0.zzzz);
    bool4 fxo_expr_5 = (abs(fxo_expr_3) < abs(fxo_expr_4));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_expr_7 = asuint(fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x, fxo_expr_7.x);
    float4 fxo_expr_9 = asfloat(fxo_ssa_106_0.zzzz);
    float4 fxo_expr_10 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_11 = (asuint(asfloat(fxo_expr_8)) != 0u ? fxo_expr_9 : fxo_expr_10);
    uint4 fxo_ssa_146_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z))) < abs(asfloat(uint4(fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_12 = asuint(fxo_expr_6);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x);
    float4 fxo_expr_14 = asfloat(fxo_ssa_106_0.zzzz);
    float4 fxo_expr_15 = asfloat(fxo_ssa_106_0.wwww);
    float4 fxo_expr_16 = (asuint(asfloat(fxo_expr_13)) != 0u ? fxo_expr_14 : fxo_expr_15);
    uint4 fxo_ssa_155_0 = asuint((asuint(asfloat(uint4(fxo_ssa_146_0.w, fxo_ssa_146_0.w, fxo_ssa_146_0.w, fxo_ssa_146_0.w))) != 0u ? asfloat(uint4(fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y, fxo_ssa_106_0.y)) : asfloat(uint4(asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z, asuint(fxo_expr_16).z))));
    uint4 fxo_ssa_164_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y))) < abs(asfloat(uint4(fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_173_0 = asuint((asuint(asfloat(uint4(fxo_ssa_164_0.z, fxo_ssa_164_0.z, fxo_ssa_164_0.z, fxo_ssa_164_0.z))) != 0u ? asfloat(uint4(fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x, fxo_ssa_106_0.x)) : asfloat(uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y))));
    float4 fxo_expr_17 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_18 = asfloat(fxo_ssa_117_0.zzzz);
    bool4 fxo_expr_19 = (abs(fxo_expr_17) < abs(fxo_expr_18));
    float4 fxo_expr_20 = asfloat((fxo_expr_19) ? 0xffffffffu : 0u);
    uint4 fxo_expr_21 = asuint(fxo_expr_20);
    uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x, fxo_expr_21.x);
    float4 fxo_expr_23 = asfloat(fxo_ssa_117_0.zzzz);
    float4 fxo_expr_24 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_25 = (asuint(asfloat(fxo_expr_22)) != 0u ? fxo_expr_23 : fxo_expr_24);
    uint4 fxo_ssa_200_0 = asuint((asfloat(((abs(asfloat(uint4(asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z, asuint(fxo_expr_25).z))) < abs(asfloat(uint4(fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y))))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_26 = asuint(fxo_expr_20);
    uint4 fxo_expr_27 = uint4(fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x, fxo_expr_26.x);
    float4 fxo_expr_28 = asfloat(fxo_ssa_117_0.zzzz);
    float4 fxo_expr_29 = asfloat(fxo_ssa_117_0.wwww);
    float4 fxo_expr_30 = (asuint(asfloat(fxo_expr_27)) != 0u ? fxo_expr_28 : fxo_expr_29);
    uint4 fxo_ssa_209_0 = asuint((asuint(asfloat(uint4(fxo_ssa_200_0.w, fxo_ssa_200_0.w, fxo_ssa_200_0.w, fxo_ssa_200_0.w))) != 0u ? asfloat(uint4(fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y, fxo_ssa_117_0.y)) : asfloat(uint4(asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z, asuint(fxo_expr_30).z))));
    uint4 fxo_ssa_218_0 = asuint((asfloat(((abs(asfloat(uint4(fxo_ssa_209_0.y, fxo_ssa_209_0.y, fxo_ssa_209_0.y, fxo_ssa_209_0.y))) < abs(asfloat(uint4(fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x))))) ? 0xffffffffu : 0u)));
    uint4 fxo_ssa_227_0 = asuint((asuint(asfloat(uint4(fxo_ssa_218_0.z, fxo_ssa_218_0.z, fxo_ssa_218_0.z, fxo_ssa_218_0.z))) != 0u ? asfloat(uint4(fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x, fxo_ssa_117_0.x)) : asfloat(uint4(fxo_ssa_209_0.y, fxo_ssa_209_0.y, fxo_ssa_209_0.y, fxo_ssa_209_0.y))));
    uint4 fxo_ssa_243_0 = asuint(((0.0f).xxxx));
    fxo_shared_90_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 0u] = asuint(uint4(fxo_ssa_173_0.y, fxo_ssa_227_0.x, fxo_ssa_243_0.z, fxo_ssa_173_0.y)).x;
    fxo_shared_90_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 1u] = asuint(uint4(fxo_ssa_173_0.y, fxo_ssa_227_0.x, fxo_ssa_243_0.z, fxo_ssa_173_0.y)).y;
    fxo_shared_90_0[groupThreadID.x].words[(asuint(uint4((uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x, (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x)).x >> 2) + 2u] = asuint(uint4(fxo_ssa_173_0.y, fxo_ssa_227_0.x, fxo_ssa_243_0.z, fxo_ssa_173_0.y)).z;
    g_mip1UAV[asuint(fxo_ssa_68_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_173_0.y, fxo_ssa_173_0.y, fxo_ssa_173_0.y, fxo_ssa_173_0.y));
    g_waterMip1UAV[asuint(fxo_ssa_68_0.xyzw.xwww).xy] = asfloat(uint4(fxo_ssa_227_0.x, fxo_ssa_243_0.z, fxo_ssa_227_0.x, fxo_ssa_227_0.x));
    GroupMemoryBarrierWithGroupSync();
    r0.xyzw = fxo_ssa_68_0.xyzw;
    r1.x = (uint4(groupThreadID, 0u).yyyy * asuint((asfloat(12u)).xxxx)).x;
    r1.y = fxo_ssa_209_0.y;
    r1.z = fxo_ssa_218_0.z;
    r1.w = fxo_ssa_200_0.w;
    r2.x = fxo_ssa_227_0.x;
    r2.y = fxo_ssa_173_0.y;
    r2.z = fxo_ssa_243_0.z;
    r2.w = fxo_ssa_146_0.w;
    r3.x = asuint(asfloat(((abs(asfloat(fxo_ssa_117_0.wwww)) < abs(asfloat(fxo_ssa_117_0.zzzz)))) ? 0xffffffffu : 0u)).x;
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xy = ((r1.ywyy & r1.xzxx)).xy;
    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).x;
        r1.zw = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 0u, 12u, 12u)) + uint4(0u, 0u, 4u, 16u))).zw;
        r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r3.y = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).y;
        r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.wwww).x >> 2) + 0u])))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).w;
        r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.w = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).w;
        r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        fxo_shared_90_0[groupThreadID.x].words[(asuint(r1.zzzz).x >> 2) + 0u] = asuint(r2.xxxx).x;
        r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.z = asuint(((0.0f).xxxx)).z;
        g_waterMip2UAV[asuint(r3.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 28u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_90_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_90_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_waterMip3UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = ((uint4(groupThreadID, 0u).xyxx & uint4(7u, 7u, 0u, 0u))).xy;
    r1.xy = asuint((asfloat(((asint(r1.xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r1.x = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).x;
        r1.yz = (((uint4(groupThreadID, 0u).yyyy * uint4(0u, 12u, 12u, 0u)) + uint4(0u, 4u, 52u, 0u))).yz;
        r1.w = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).w;
        r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_90_0[asuint(r1.xxxx).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
        r1.z = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).z;
        r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
        r2.z = asuint(((0.0f).xxxx)).z;
        fxo_shared_90_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 0u] = asuint(r2.xzxx).x;
        fxo_shared_90_0[groupThreadID.x].words[(asuint(r1.yyyy).x >> 2) + 1u] = asuint(r2.xzxx).y;
        r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_waterMip4UAV[asuint(r1.xyzw).xy] = asfloat(r2.yzwx);
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(((asint(uint4(groupThreadID, 0u).xyxx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xy;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
        r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u])))).x;
        r1.y = asuint((asfloat(uint4(fxo_shared_90_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u])))).y;
        r1.z = asuint((asfloat(uint4(fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((8u).xxxx).x].words[(asuint((100u).xxxx).x >> 2) + 0u])))).z;
        r1.w = asuint((asfloat(((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy)))) ? 0xffffffffu : 0u))).w;
        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
        r1.z = asuint((asfloat(((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx)))) ? 0xffffffffu : 0u))).z;
        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
        r1.y = asuint((asfloat(((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx)))) ? 0xffffffffu : 0u))).y;
        r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
        r0.xyzw = (r0 >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
        r1.y = asuint(((0.0f).xxxx)).y;
        g_waterMip5UAV[asuint(r0.xyzw).xy] = asfloat(r1.xyzw);
    }
    return;

}

// Shader permutation values:
// shader #90

technique BuildDepthStencil
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GREATER;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 255;
            StencilMask = 240;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_considerHyperbolicWater, g_considerWater);
    }
}

technique Copy16
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry2(g_swizzleThreads);
    }
}

technique DebugDraw
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4(g_debugLinearDepth);
    }
}

technique GraphicsSingleLevelDownsampler
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 255;
            StencilMask = 240;
            StencilWriteMask = 255;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = RED;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry5();
    }
}

technique GraphicsUnpack
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = RED;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry6();
    }
}

technique SingleLevelDownsampler16
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry7(g_buildHiZMip, g_buildWaterHiZMip, g_considerHyperbolicWater, g_includeExtraColumn, g_includeExtraRow, g_swizzleThreads);
    }
}

technique SinglePassDownsampler16
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        // シェーダー参照を一意に解決できませんでした。
    }
}

technique Unpack16
{
    pass Pass
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry9(g_considerHyperbolicWater, g_swizzleThreads);
    }
}

