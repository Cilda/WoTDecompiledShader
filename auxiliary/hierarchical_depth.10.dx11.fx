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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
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

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    o1.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 oDepth = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            r0.x = asuint((g_waterMip1SRV.Load(asint(asfloat(r0.xyzw)).xyz).yxzw)).x;
            oDepth.x = (abs(asfloat(r0.xxxx))).x;
        }
        else {
            r0.x = asuint((g_waterMip1SRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
            precise float4 fxo_shader_fxo_precise_180 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzxz) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx;
            r0.yz = asuint((fxo_shader_fxo_precise_180)).yz;
            precise float4 fxo_shader_fxo_precise_435 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx / asfloat(r0.yyzy);
            r0.yz = asuint((fxo_shader_fxo_precise_435)).yz;
            precise float4 fxo_shader_fxo_precise_620 = asfloat(r0.zzzz) / abs(asfloat(r0.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_620)).x;
            precise float4 fxo_shader_fxo_precise_741 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
            r0.x = asuint((fxo_shader_fxo_precise_741)).x;
            precise float4 fxo_shader_fxo_precise_857 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
            oDepth.x = (fxo_shader_fxo_precise_857).x;
        }
    }
    else {
        r0.x = asuint((g_mip1SRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
        precise float4 fxo_shader_fxo_precise_175 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzxz) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx;
        r0.yz = asuint((fxo_shader_fxo_precise_175)).yz;
        precise float4 fxo_shader_fxo_precise_430 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx / asfloat(r0.yyzy);
        r0.yz = asuint((fxo_shader_fxo_precise_430)).yz;
        precise float4 fxo_shader_fxo_precise_615 = asfloat(r0.zzzz) / asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_615)).x;
        precise float4 fxo_shader_fxo_precise_731 = asfloat(r0.yyyy) + asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_731)).x;
        precise float4 fxo_shader_fxo_precise_847 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
        oDepth.x = (fxo_shader_fxo_precise_847).x;
    }
    output.sv_depth0 = oDepth.x;
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection0 == true) {
        uint4 r3 = 0u;
        uint4 r4 = 0u;

        r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
        r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
        uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
        uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
        uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
        uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
        uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
        fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
        r0.y = (fxo_shader_fxo_mul_low_327).y;
        r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
        const uint4 fxo_shader_fxo_dividend_64 = asuint(asfloat(r0.wwww));
        const uint4 fxo_shader_fxo_divisor_64 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_shader_fxo_safe_divisor_64 = max(fxo_shader_fxo_divisor_64, 1u);
        r0.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 / fxo_shader_fxo_safe_divisor_64).x;
        r1.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 % fxo_shader_fxo_safe_divisor_64).x;
        r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
        r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
        const uint4 fxo_shader_fxo_dividend_87 = asuint(asfloat(r1.xxxx));
        const uint4 fxo_shader_fxo_divisor_87 = asuint(asfloat(r0.zzzz));
        const uint4 fxo_shader_fxo_safe_divisor_87 = max(fxo_shader_fxo_divisor_87, 1u);
        r2.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 / fxo_shader_fxo_safe_divisor_87).x;
        r3.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 % fxo_shader_fxo_safe_divisor_87).x;
        r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
        r4.y = (r1.xxxx & (31u).xxxx).y;
        r2.y = asuint((asfloat(r3.xxxx))).y;
        r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
        r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
        r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
        r0.x = (r0.zzzz + r0.xxxx).x;
        const uint4 fxo_shader_fxo_dividend_148 = asuint(asfloat(r0.xxxx));
        const uint4 fxo_shader_fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
        const uint4 fxo_shader_fxo_safe_divisor_148 = max(fxo_shader_fxo_divisor_148, 1u);
        r0.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 / fxo_shader_fxo_safe_divisor_148).x;
        r1.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 % fxo_shader_fxo_safe_divisor_148).x;
        r1.xz = asuint((asfloat(r1.xxxx))).xz;
        r1.yw = asuint((asfloat(r0.xxxx))).yw;
        r0.xyzw = (r1.xyzw << (uint4(5u, 5u, 5u, 5u) & 31u)).xyzw;
        r0.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) * uint4(2u, 2u, 2u, 2u) + r0.xyzw).xyzw;
        r0.xyzw = (r0.xyzw + uint4(1u, 1u, 1u, 1u)).xyzw;
    }
    else {

        r0.xyzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxy) * uint4(2u, 2u, 2u, 2u) + uint4(1u, 1u, 1u, 1u)).xyzw;
    }
    r1.xy = asuint((asfloat((asuint(asfloat(r0.zwzz)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
    r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
    if (asuint((asfloat(r1.xxxx)).x) == 0u) {
        r0.xyzw = asuint((float4(r0.xyzw))).xyzw;
        r1.xy = asuint((float4(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))).xy;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4421 = asfloat(r0.zwzz) / asfloat(r1.xyxx);
            r1.xy = asuint((fxo_shader_fxo_precise_4421)).xy;
        }
        else {
            precise float4 fxo_shader_fxo_precise_661 = asfloat(r0.zwzz) / asfloat(r1.xyxx);
            r1.xy = asuint((fxo_shader_fxo_precise_661)).xy;
        }
        r1.xyzw = asuint((g_curWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_4674 = asfloat(r0.zwzw) + float4(-0.5f, -0.5f, 0.5f, -0.5f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_4674)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_912 = asfloat(r0.zwzw) + float4(-0.5f, -0.5f, 0.5f, -0.5f);
            r2.xyzw = asuint((fxo_shader_fxo_precise_912)).xyzw;
        }
        r2.xyzw = asuint((asfloat(int4(asfloat(r2.xyzw))))).xyzw;
        g_curMipUAV[asuint(asfloat(r2.xyyy)).xy] = asfloat(r1.wwww);
        g_curMipUAV[asuint(asfloat(r2.zwww)).xy] = asfloat(r1.zzzz);
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_5020 = asfloat(r0.xyzw) + float4(-0.5f, 0.5f, 0.5f, 0.5f);
            r0.xyzw = asuint((fxo_shader_fxo_precise_5020)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_1256 = asfloat(r0.xyzw) + float4(-0.5f, 0.5f, 0.5f, 0.5f);
            r0.xyzw = asuint((fxo_shader_fxo_precise_1256)).xyzw;
        }
        r0.xyzw = asuint((asfloat(int4(asfloat(r0.xyzw))))).xyzw;
        g_curMipUAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r1.xxxx);
        g_curMipUAV[asuint(asfloat(r0.zwww)).xy] = asfloat(r1.yyyy);
    }
    return;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    float4 fxo_shader_fxo_cb_1[74];
    fxo_shader_fxo_cb_1[0] = float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]);
    fxo_shader_fxo_cb_1[1] = float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]);
    fxo_shader_fxo_cb_1[2] = float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]);
    fxo_shader_fxo_cb_1[3] = float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]);
    fxo_shader_fxo_cb_1[4] = float4(g_invViewMat[0][0], g_invViewMat[0][1], g_invViewMat[0][2], g_invViewMat[0][3]);
    fxo_shader_fxo_cb_1[5] = float4(g_invViewMat[1][0], g_invViewMat[1][1], g_invViewMat[1][2], g_invViewMat[1][3]);
    fxo_shader_fxo_cb_1[6] = float4(g_invViewMat[2][0], g_invViewMat[2][1], g_invViewMat[2][2], g_invViewMat[2][3]);
    fxo_shader_fxo_cb_1[7] = float4(g_invViewMat[3][0], g_invViewMat[3][1], g_invViewMat[3][2], g_invViewMat[3][3]);
    fxo_shader_fxo_cb_1[8] = float4(g_projMat[0][0], g_projMat[0][1], g_projMat[0][2], g_projMat[0][3]);
    fxo_shader_fxo_cb_1[9] = float4(g_projMat[1][0], g_projMat[1][1], g_projMat[1][2], g_projMat[1][3]);
    fxo_shader_fxo_cb_1[10] = float4(g_projMat[2][0], g_projMat[2][1], g_projMat[2][2], g_projMat[2][3]);
    fxo_shader_fxo_cb_1[11] = float4(g_projMat[3][0], g_projMat[3][1], g_projMat[3][2], g_projMat[3][3]);
    fxo_shader_fxo_cb_1[12] = float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]);
    fxo_shader_fxo_cb_1[13] = float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]);
    fxo_shader_fxo_cb_1[14] = float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]);
    fxo_shader_fxo_cb_1[15] = float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]);
    fxo_shader_fxo_cb_1[16] = float4(g_invViewProjMat[0][0], g_invViewProjMat[0][1], g_invViewProjMat[0][2], g_invViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[17] = float4(g_invViewProjMat[1][0], g_invViewProjMat[1][1], g_invViewProjMat[1][2], g_invViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[18] = float4(g_invViewProjMat[2][0], g_invViewProjMat[2][1], g_invViewProjMat[2][2], g_invViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[19] = float4(g_invViewProjMat[3][0], g_invViewProjMat[3][1], g_invViewProjMat[3][2], g_invViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[20] = float4(g_lastViewProjMat[0][0], g_lastViewProjMat[0][1], g_lastViewProjMat[0][2], g_lastViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[21] = float4(g_lastViewProjMat[1][0], g_lastViewProjMat[1][1], g_lastViewProjMat[1][2], g_lastViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[22] = float4(g_lastViewProjMat[2][0], g_lastViewProjMat[2][1], g_lastViewProjMat[2][2], g_lastViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[23] = float4(g_lastViewProjMat[3][0], g_lastViewProjMat[3][1], g_lastViewProjMat[3][2], g_lastViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[24] = float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]);
    fxo_shader_fxo_cb_1[25] = float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]);
    fxo_shader_fxo_cb_1[26] = float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]);
    fxo_shader_fxo_cb_1[27] = float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]);
    fxo_shader_fxo_cb_1[28] = float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]);
    fxo_shader_fxo_cb_1[29] = float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]);
    fxo_shader_fxo_cb_1[30] = float4(g_jitteredProjMat[2][0], g_jitteredProjMat[2][1], g_jitteredProjMat[2][2], g_jitteredProjMat[2][3]);
    fxo_shader_fxo_cb_1[31] = float4(g_jitteredProjMat[3][0], g_jitteredProjMat[3][1], g_jitteredProjMat[3][2], g_jitteredProjMat[3][3]);
    fxo_shader_fxo_cb_1[32] = float4(g_environmentMat[0][0], g_environmentMat[0][1], g_environmentMat[0][2], g_environmentMat[0][3]);
    fxo_shader_fxo_cb_1[33] = float4(g_environmentMat[1][0], g_environmentMat[1][1], g_environmentMat[1][2], g_environmentMat[1][3]);
    fxo_shader_fxo_cb_1[34] = float4(g_environmentMat[2][0], g_environmentMat[2][1], g_environmentMat[2][2], g_environmentMat[2][3]);
    fxo_shader_fxo_cb_1[35] = float4(g_environmentMat[3][0], g_environmentMat[3][1], g_environmentMat[3][2], g_environmentMat[3][3]);
    fxo_shader_fxo_cb_1[36] = float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]);
    fxo_shader_fxo_cb_1[37] = float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]);
    fxo_shader_fxo_cb_1[38] = float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]);
    fxo_shader_fxo_cb_1[39] = float4(g_cameraDirsWS[3][0], g_cameraDirsWS[3][1], g_cameraDirsWS[3][2], g_cameraDirsWS[3][3]);
    fxo_shader_fxo_cb_1[40] = float4(g_cameraDirsVS[0][0], g_cameraDirsVS[0][1], g_cameraDirsVS[0][2], g_cameraDirsVS[0][3]);
    fxo_shader_fxo_cb_1[41] = float4(g_cameraDirsVS[1][0], g_cameraDirsVS[1][1], g_cameraDirsVS[1][2], g_cameraDirsVS[1][3]);
    fxo_shader_fxo_cb_1[42] = float4(g_cameraDirsVS[2][0], g_cameraDirsVS[2][1], g_cameraDirsVS[2][2], g_cameraDirsVS[2][3]);
    fxo_shader_fxo_cb_1[43] = float4(g_cameraDirsVS[3][0], g_cameraDirsVS[3][1], g_cameraDirsVS[3][2], g_cameraDirsVS[3][3]);
    fxo_shader_fxo_cb_1[44] = float4(g_asmDistantIndexTexMat[0][0], g_asmDistantIndexTexMat[0][1], g_asmDistantIndexTexMat[0][2], g_asmDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[45] = float4(g_asmDistantIndexTexMat[1][0], g_asmDistantIndexTexMat[1][1], g_asmDistantIndexTexMat[1][2], g_asmDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[46] = float4(g_asmDistantIndexTexMat[2][0], g_asmDistantIndexTexMat[2][1], g_asmDistantIndexTexMat[2][2], g_asmDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[47] = float4(g_asmDistantIndexTexMat[3][0], g_asmDistantIndexTexMat[3][1], g_asmDistantIndexTexMat[3][2], g_asmDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[48] = float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[49] = float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[50] = float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[51] = float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[52] = float4(g_asmInvDistantIndexTexMat[0][0], g_asmInvDistantIndexTexMat[0][1], g_asmInvDistantIndexTexMat[0][2], g_asmInvDistantIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[53] = float4(g_asmInvDistantIndexTexMat[1][0], g_asmInvDistantIndexTexMat[1][1], g_asmInvDistantIndexTexMat[1][2], g_asmInvDistantIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[54] = float4(g_asmInvDistantIndexTexMat[2][0], g_asmInvDistantIndexTexMat[2][1], g_asmInvDistantIndexTexMat[2][2], g_asmInvDistantIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[55] = float4(g_asmInvDistantIndexTexMat[3][0], g_asmInvDistantIndexTexMat[3][1], g_asmInvDistantIndexTexMat[3][2], g_asmInvDistantIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[56] = float4(g_asmInvIndexTexMat[0][0], g_asmInvIndexTexMat[0][1], g_asmInvIndexTexMat[0][2], g_asmInvIndexTexMat[0][3]);
    fxo_shader_fxo_cb_1[57] = float4(g_asmInvIndexTexMat[1][0], g_asmInvIndexTexMat[1][1], g_asmInvIndexTexMat[1][2], g_asmInvIndexTexMat[1][3]);
    fxo_shader_fxo_cb_1[58] = float4(g_asmInvIndexTexMat[2][0], g_asmInvIndexTexMat[2][1], g_asmInvIndexTexMat[2][2], g_asmInvIndexTexMat[2][3]);
    fxo_shader_fxo_cb_1[59] = float4(g_asmInvIndexTexMat[3][0], g_asmInvIndexTexMat[3][1], g_asmInvIndexTexMat[3][2], g_asmInvIndexTexMat[3][3]);
    fxo_shader_fxo_cb_1[60] = float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]);
    fxo_shader_fxo_cb_1[61] = float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]);
    fxo_shader_fxo_cb_1[62] = float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]);
    fxo_shader_fxo_cb_1[63] = float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]);
    fxo_shader_fxo_cb_1[64] = float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w);
    fxo_shader_fxo_cb_1[65] = float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w);
    fxo_shader_fxo_cb_1[66] = float4(g_lastCameraPos.x, g_lastCameraPos.y, g_lastCameraPos.z, g_lastCameraPos.w);
    fxo_shader_fxo_cb_1[67] = float4(g_lodCameraPos.x, g_lodCameraPos.y, g_lodCameraPos.z, g_lodCameraPos.w);
    fxo_shader_fxo_cb_1[68] = float4(g_cameraDir.x, g_cameraDir.y, g_cameraDir.z, 0.0f);
    fxo_shader_fxo_cb_1[69] = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
    fxo_shader_fxo_cb_1[70] = float4(g_farPlane.x, g_farPlane.y, g_farPlane.z, g_farPlane.w);
    fxo_shader_fxo_cb_1[71] = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w);
    fxo_shader_fxo_cb_1[72] = float4(g_clipPlane.x, g_clipPlane.y, g_clipPlane.z, g_clipPlane.w);
    fxo_shader_fxo_cb_1[73] = float4(asfloat((g_clipPlaneEnable) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);

    v0.xyzw = input.position0;
    v1.xy = input.texcoord0;

    o0.xy = (v0.xyxx).xy;
    o0.zw = (float4(0.0f, 0.0f, 0.0f, 1.0f)).zw;
    precise float4 fxo_shader_fxo_precise_71 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[1][0], g_cameraDirsWS[1][1], g_cameraDirsWS[1][2], g_cameraDirsWS[1][3]).xyzx;
    r0.xyz = asuint((fxo_shader_fxo_precise_71)).xyz;
    precise float4 fxo_shader_fxo_precise_358 = asfloat(r0.xyzx) * float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).yyyy;
    r0.xyz = asuint((fxo_shader_fxo_precise_358)).xyz;
    precise float4 fxo_shader_fxo_precise_533 = (-float4(g_cameraDirsWS[0][0], g_cameraDirsWS[0][1], g_cameraDirsWS[0][2], g_cameraDirsWS[0][3]).xyzx) + float4(g_cameraDirsWS[2][0], g_cameraDirsWS[2][1], g_cameraDirsWS[2][2], g_cameraDirsWS[2][3]).xyzx;
    r1.xyz = asuint((fxo_shader_fxo_precise_533)).xyz;
    precise float4 fxo_shader_fxo_precise_822 = mad(asfloat(r1.xyzx), float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxx, asfloat(r0.xyzx));
    r0.xyz = asuint((fxo_shader_fxo_precise_822)).xyz;
    r0.w = asuint((asfloat(uint4(v0.zzzz)))).w;
    precise float4 fxo_shader_fxo_precise_1067 = (-asfloat(r0.xyzx)) + fxo_shader_fxo_cb_1[(36 + asuint((asfloat(r0.wwww)).x))].xyzx;
    o1.xyz = (fxo_shader_fxo_precise_1067).xyz;
    o2.xy = (v1.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyz;
    output.texcoord1 = o2.xy;
    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool fxo_selection0)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.texcoord0;
    v2.xy = input.texcoord1;

    r0.x = asuint((float4(asuint(float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).xxxx)))).x;
    if (fxo_selection0 == true) {
        r0.x = asuint((tex2Dlod(g_debugSRVSampler, float4(v2.xyxx.xy, 0.0f, asfloat(r0.xxxx).x)).xyzw)).x;
    }
    else {
        r0.x = asuint((tex2Dlod(g_debugSRVSampler, float4(v2.xyxx.xy, 0.0f, asfloat(r0.xxxx).x)).yxzw)).x;
    }
    r0.x = asuint((min(abs(asfloat(r0.xxxx)), float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).zzzz))).x;
    precise float4 fxo_shader_fxo_precise_365 = asfloat(r0.xxxx) + (-float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).yyyy);
    r0.x = asuint((fxo_shader_fxo_precise_365)).x;
    precise float4 fxo_shader_fxo_precise_552 = asfloat(r0.xxxx) / float4(asfloat(g_debugMip), g_debugRemapRangeStart, g_debugRemapRangeEnd, 0.0f).zzzz;
    o0.xyzw = (fxo_shader_fxo_precise_552).xyzw;
    output.sv_target0 = o0.xyzw;
    return output;
}

PS_OUTPUT_2 fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 oDepth = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    precise float4 fxo_shader_fxo_precise_0 = v0.xyxx + v0.xyxx;
    r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
    r0.xy = asuint((asfloat(uint4(asfloat(r0.xyxx))))).xy;
    r0.xy = asuint((float4(r0.xyxx))).xy;
    r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
    precise float4 fxo_shader_fxo_precise_314 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
    r0.xy = asuint((fxo_shader_fxo_precise_314)).xy;
    r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r0.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
    r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
    r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
    r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
    r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
    precise float4 fxo_shader_fxo_precise_1250 = (-asfloat(r1.xxxx)) + (0.9999f).xxxx;
    r1.y = asuint((fxo_shader_fxo_precise_1250)).y;
    r1.y = asuint((asfloat((asfloat(r1.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r1.yyyy)).x) != 0u) {
        discard;
    }
    o0.x = (asfloat(r1.xxxx)).x;
    precise float4 fxo_shader_fxo_precise_1551 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzxz) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx;
    r1.yz = asuint((fxo_shader_fxo_precise_1551)).yz;
    precise float4 fxo_shader_fxo_precise_1808 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxzx / asfloat(r1.yyzy);
    r1.yz = asuint((fxo_shader_fxo_precise_1808)).yz;
    precise float4 fxo_shader_fxo_precise_1995 = asfloat(r1.zzzz) / abs(asfloat(r1.xxxx));
    r1.x = asuint((fxo_shader_fxo_precise_1995)).x;
    precise float4 fxo_shader_fxo_precise_2118 = asfloat(r1.yyyy) + asfloat(r1.xxxx);
    r1.x = asuint((fxo_shader_fxo_precise_2118)).x;
    precise float4 fxo_shader_fxo_precise_2236 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
    oDepth.x = (fxo_shader_fxo_precise_2236).x;
    r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
    r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
    r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
    r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
    r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
    o1.x = (asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy)).x;
    output.sv_target0 = o0.x;
    output.sv_target1 = o1.x;
    output.sv_depth0 = oDepth.x;
    return output;
}

PS_OUTPUT_3 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_3 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    uint4 r0 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xy = input.texcoord0;

    r0.xy = asuint((asfloat(int4(v0.xyxx)))).xy;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r0.x = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
    precise float4 fxo_shader_fxo_precise_182 = asfloat(r0.xxxx) + (-1e-04f).xxxx;
    r0.y = asuint((fxo_shader_fxo_precise_182)).y;
    precise float4 fxo_shader_fxo_precise_292 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
    r0.x = asuint((fxo_shader_fxo_precise_292)).x;
    r0.y = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        discard;
    }
    precise float4 fxo_shader_fxo_precise_558 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
    r0.y = asuint((fxo_shader_fxo_precise_558)).y;
    precise float4 fxo_shader_fxo_precise_811 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_811)).x;
    precise float4 fxo_shader_fxo_precise_1016 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx);
    r0.x = asuint((fxo_shader_fxo_precise_1016)).x;
    o0.x = (asfloat(r0.xxxx)).x;
    o1.x = (asfloat(r0.xxxx)).x;
    output.sv_target0 = o0.x;
    output.sv_target1 = o1.x;
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry7(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2, uniform bool fxo_selection3, uniform bool fxo_selection4, uniform bool fxo_selection5)
{
    if (fxo_selection5 == true) {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_72 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_72 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_72 = max(fxo_shader_fxo_divisor_72, 1u);
                    r0.x = (fxo_shader_fxo_divisor_72 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_72 / fxo_shader_fxo_safe_divisor_72).x;
                    r1.x = (fxo_shader_fxo_divisor_72 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_72 % fxo_shader_fxo_safe_divisor_72).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_95 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_95 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_95 = max(fxo_shader_fxo_divisor_95, 1u);
                    r2.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 / fxo_shader_fxo_safe_divisor_95).x;
                    r3.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 % fxo_shader_fxo_safe_divisor_95).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_156 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_156 = max(fxo_shader_fxo_divisor_156, 1u);
                    r0.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 / fxo_shader_fxo_safe_divisor_156).x;
                    r1.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 % fxo_shader_fxo_safe_divisor_156).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r2.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.z = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).z;
                        r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.zzzz))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.zzzz))).z;
                        g_curMipUAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r1.zzzz);
                        r2.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                        r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                        r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                        r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                        r2.xzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).xzw;
                        r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r2.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).y;
                        g_curWaterMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r2.xyzw);
                    }
                }
                else {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_64 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_64 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_64 = max(fxo_shader_fxo_divisor_64, 1u);
                    r0.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 / fxo_shader_fxo_safe_divisor_64).x;
                    r1.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 % fxo_shader_fxo_safe_divisor_64).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_87 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_87 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_87 = max(fxo_shader_fxo_divisor_87, 1u);
                    r2.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 / fxo_shader_fxo_safe_divisor_87).x;
                    r3.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 % fxo_shader_fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_148 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_148 = max(fxo_shader_fxo_divisor_148, 1u);
                    r0.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 / fxo_shader_fxo_safe_divisor_148).x;
                    r1.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 % fxo_shader_fxo_safe_divisor_148).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r2.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                        r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                        r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                        r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                        r2.xzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).xzw;
                        r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r2.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).y;
                        g_curWaterMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r2.xyzw);
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_64 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_64 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_64 = max(fxo_shader_fxo_divisor_64, 1u);
                    r0.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 / fxo_shader_fxo_safe_divisor_64).x;
                    r1.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 % fxo_shader_fxo_safe_divisor_64).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_87 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_87 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_87 = max(fxo_shader_fxo_divisor_87, 1u);
                    r2.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 / fxo_shader_fxo_safe_divisor_87).x;
                    r3.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 % fxo_shader_fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_148 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_148 = max(fxo_shader_fxo_divisor_148, 1u);
                    r0.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 / fxo_shader_fxo_safe_divisor_148).x;
                    r1.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 % fxo_shader_fxo_safe_divisor_148).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xxxx);
                    }
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_72 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_72 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_72 = max(fxo_shader_fxo_divisor_72, 1u);
                    r0.x = (fxo_shader_fxo_divisor_72 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_72 / fxo_shader_fxo_safe_divisor_72).x;
                    r1.x = (fxo_shader_fxo_divisor_72 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_72 % fxo_shader_fxo_safe_divisor_72).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_95 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_95 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_95 = max(fxo_shader_fxo_divisor_95, 1u);
                    r2.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 / fxo_shader_fxo_safe_divisor_95).x;
                    r3.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 % fxo_shader_fxo_safe_divisor_95).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_156 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_156 = max(fxo_shader_fxo_divisor_156, 1u);
                    r0.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 / fxo_shader_fxo_safe_divisor_156).x;
                    r1.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 % fxo_shader_fxo_safe_divisor_156).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r2.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r1.z = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).z;
                        r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.zzzz))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                        r1.z = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.zzzz))).z;
                        g_curMipUAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r1.zzzz);
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curWaterMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xxxx);
                    }
                }
                else {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_64 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_64 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_64 = max(fxo_shader_fxo_divisor_64, 1u);
                    r0.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 / fxo_shader_fxo_safe_divisor_64).x;
                    r1.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 % fxo_shader_fxo_safe_divisor_64).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_87 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_87 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_87 = max(fxo_shader_fxo_divisor_87, 1u);
                    r2.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 / fxo_shader_fxo_safe_divisor_87).x;
                    r3.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 % fxo_shader_fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_148 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_148 = max(fxo_shader_fxo_divisor_148, 1u);
                    r0.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 / fxo_shader_fxo_safe_divisor_148).x;
                    r1.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 % fxo_shader_fxo_safe_divisor_148).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curWaterMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xxxx);
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;
                    uint4 r3 = 0u;
                    uint4 r4 = 0u;

                    r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                    r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                    uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                    uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                    uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                    uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                    uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                    uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                    fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                    r0.y = (fxo_shader_fxo_mul_low_327).y;
                    r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                    const uint4 fxo_shader_fxo_dividend_64 = asuint(asfloat(r0.wwww));
                    const uint4 fxo_shader_fxo_divisor_64 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_safe_divisor_64 = max(fxo_shader_fxo_divisor_64, 1u);
                    r0.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 / fxo_shader_fxo_safe_divisor_64).x;
                    r1.x = (fxo_shader_fxo_divisor_64 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_64 % fxo_shader_fxo_safe_divisor_64).x;
                    r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                    const uint4 fxo_shader_fxo_dividend_87 = asuint(asfloat(r1.xxxx));
                    const uint4 fxo_shader_fxo_divisor_87 = asuint(asfloat(r0.zzzz));
                    const uint4 fxo_shader_fxo_safe_divisor_87 = max(fxo_shader_fxo_divisor_87, 1u);
                    r2.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 / fxo_shader_fxo_safe_divisor_87).x;
                    r3.x = (fxo_shader_fxo_divisor_87 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_87 % fxo_shader_fxo_safe_divisor_87).x;
                    r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                    r4.y = (r1.xxxx & (31u).xxxx).y;
                    r2.y = asuint((asfloat(r3.xxxx))).y;
                    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                    r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                    r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                    r0.x = (r0.zzzz + r0.xxxx).x;
                    const uint4 fxo_shader_fxo_dividend_148 = asuint(asfloat(r0.xxxx));
                    const uint4 fxo_shader_fxo_divisor_148 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                    const uint4 fxo_shader_fxo_safe_divisor_148 = max(fxo_shader_fxo_divisor_148, 1u);
                    r0.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 / fxo_shader_fxo_safe_divisor_148).x;
                    r1.x = (fxo_shader_fxo_divisor_148 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_148 % fxo_shader_fxo_safe_divisor_148).x;
                    r1.y = asuint((asfloat(r0.xxxx))).y;
                    r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                    r1.zw = asuint((asfloat((asuint(asfloat(r0.xxxw)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zzzw)) ? 0xffffffffu : 0u))).zw;
                    r1.z = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint(asfloat(r1.zzzz))))).z;
                    if (asuint((asfloat(r1.zzzz)).x) == 0u) {
                        r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                        r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                        r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                        r1.xy = asuint((float4(r1.xyxx))).xy;
                        r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_5422 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                        r1.xy = asuint((fxo_shader_fxo_precise_5422)).xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                        g_curMipUAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xxxx);
                    }
                }
            }
        }
    }
    else {
        if (fxo_selection2 == true) {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.z = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
                        r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.zzzz))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.zzzz);
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).xzw;
                        r2.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).y;
                        g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r1.xyzw);
                    }
                }
                else {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;
                    uint4 r2 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r1.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.xyzw = asuint((g_prevWaterMipSRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                        r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                        r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).xzw;
                        r2.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r1.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).y;
                        g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r1.xyzw);
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r0.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                }
            }
        }
        else {
            if (fxo_selection1 == true) {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r1.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r0.z = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
                        r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.zzzz))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).w;
                        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.zzzz);
                        r0.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                }
                else {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r0.xyzw = asuint((g_prevWaterMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curWaterMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                }
            }
            else {
                if (fxo_selection0 == true) {
                    uint4 r0 = 0u;
                    uint4 r1 = 0u;

                    r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
                    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
                    if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                        r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                        r0.xy = asuint((float4(r0.xyxx))).xy;
                        r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                        precise float4 fxo_shader_fxo_precise_646 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                        r0.xy = asuint((fxo_shader_fxo_precise_646)).xy;
                        r0.xyzw = asuint((g_prevMipSRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                        r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                        r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                        r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                        r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                        r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                        r0.x = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).x;
                        g_curMipUAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                    }
                }
            }
        }
    }
    return;
}

[numthreads(16, 16, 1)]
void fxo_entry8(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform uint fxo_selection2)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (fxo_selection2 == 2) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xy = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(4294967264u, 31u, 0u, 0u)).xy;
                uint4 fxo_shader_fxo_mul_left_171 = asuint(asfloat(r0.xxxx));
                uint4 fxo_shader_fxo_mul_right_171 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_171 = (fxo_shader_fxo_mul_left_171 & 0xffffu) * (fxo_shader_fxo_mul_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_171 = (fxo_shader_fxo_mul_left_171 >> 16) * (fxo_shader_fxo_mul_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_171 = (fxo_shader_fxo_mul_left_171 & 0xffffu) * (fxo_shader_fxo_mul_right_171 >> 16);
                uint4 fxo_shader_fxo_mul_carry_171 = (fxo_shader_fxo_mul_partial_low_171 >> 16) + (fxo_shader_fxo_mul_partial_high_left_171 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_171 = (fxo_shader_fxo_mul_partial_low_171 & 0xffffu) | (fxo_shader_fxo_mul_carry_171 << 16);
                uint4 fxo_shader_fxo_mul_high_171 = (fxo_shader_fxo_mul_left_171 >> 16) * (fxo_shader_fxo_mul_right_171 >> 16) + (fxo_shader_fxo_mul_partial_high_left_171 >> 16) + (fxo_shader_fxo_mul_partial_high_right_171 >> 16) + (fxo_shader_fxo_mul_carry_171 >> 16);
                fxo_shader_fxo_mul_high_171 -= ((asint(fxo_shader_fxo_mul_left_171) < 0) ? fxo_shader_fxo_mul_right_171 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_171) < 0) ? fxo_shader_fxo_mul_left_171 : (0u).xxxx);
                r0.x = (fxo_shader_fxo_mul_low_171).x;
                r0.y = asuint((asfloat(max(asuint(asfloat(r0.yyyy)), asuint((asfloat(1u)).xxxx))))).y;
                r0.z = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).z;
                r0.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) >= asuint(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).x;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).w;
                const uint4 fxo_shader_fxo_dividend_86 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_divisor_86 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_safe_divisor_86 = max(fxo_shader_fxo_divisor_86, 1u);
                r1.x = (fxo_shader_fxo_divisor_86 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_86 / fxo_shader_fxo_safe_divisor_86).x;
                r2.x = (fxo_shader_fxo_divisor_86 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_86 % fxo_shader_fxo_safe_divisor_86).x;
                const uint4 fxo_shader_fxo_dividend_95 = asuint(asfloat(r2.xxxx));
                const uint4 fxo_shader_fxo_divisor_95 = asuint(asfloat(r0.yyyy));
                const uint4 fxo_shader_fxo_safe_divisor_95 = max(fxo_shader_fxo_divisor_95, 1u);
                r3.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 / fxo_shader_fxo_safe_divisor_95).x;
                r4.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 % fxo_shader_fxo_safe_divisor_95).x;
                r3.y = asuint((asfloat(r4.xxxx))).y;
                r4.x = (r2.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r2.xxxx & (31u).xxxx).y;
                r0.y = (r1.xxxx << ((5u).xxxx & 31u)).y;
                r0.xz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx))).xz;
                r0.x = (r0.xxxx * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.yyyy).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_156 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_156 = max(fxo_shader_fxo_divisor_156, 1u);
                r0.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 / fxo_shader_fxo_safe_divisor_156).x;
                r1.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 % fxo_shader_fxo_safe_divisor_156).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) << (uint4(1u, 1u, 0u, 0u) & 31u)).xy;
                r0.xy = asuint((asfloat((asuint(asfloat(r0.xyxx)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r0.xy = (r0.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r0.xy = asuint((float4(r0.xyxx))).xy;
                r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5068 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                r0.xy = asuint((fxo_shader_fxo_precise_5068)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.z = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r0.zzzz))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r0.zzzz))).z;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r1.xyzw = asuint((asfloat(min(asuint(asfloat(r1.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                g_mip1UAV[asuint(asfloat(r1.xwww)).xy] = asfloat(r0.zzzz);
                r2.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.xzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).xzw;
                r3.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                r0.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).y;
                g_waterMip1UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.xyzw);
            }
            else {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xy = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(4294967264u, 31u, 0u, 0u)).xy;
                uint4 fxo_shader_fxo_mul_left_171 = asuint(asfloat(r0.xxxx));
                uint4 fxo_shader_fxo_mul_right_171 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_171 = (fxo_shader_fxo_mul_left_171 & 0xffffu) * (fxo_shader_fxo_mul_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_171 = (fxo_shader_fxo_mul_left_171 >> 16) * (fxo_shader_fxo_mul_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_171 = (fxo_shader_fxo_mul_left_171 & 0xffffu) * (fxo_shader_fxo_mul_right_171 >> 16);
                uint4 fxo_shader_fxo_mul_carry_171 = (fxo_shader_fxo_mul_partial_low_171 >> 16) + (fxo_shader_fxo_mul_partial_high_left_171 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_171 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_171 = (fxo_shader_fxo_mul_partial_low_171 & 0xffffu) | (fxo_shader_fxo_mul_carry_171 << 16);
                uint4 fxo_shader_fxo_mul_high_171 = (fxo_shader_fxo_mul_left_171 >> 16) * (fxo_shader_fxo_mul_right_171 >> 16) + (fxo_shader_fxo_mul_partial_high_left_171 >> 16) + (fxo_shader_fxo_mul_partial_high_right_171 >> 16) + (fxo_shader_fxo_mul_carry_171 >> 16);
                fxo_shader_fxo_mul_high_171 -= ((asint(fxo_shader_fxo_mul_left_171) < 0) ? fxo_shader_fxo_mul_right_171 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_171) < 0) ? fxo_shader_fxo_mul_left_171 : (0u).xxxx);
                r0.x = (fxo_shader_fxo_mul_low_171).x;
                r0.y = asuint((asfloat(max(asuint(asfloat(r0.yyyy)), asuint((asfloat(1u)).xxxx))))).y;
                r0.z = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).z;
                r0.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) >= asuint(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).x;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).w;
                const uint4 fxo_shader_fxo_dividend_86 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_divisor_86 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_safe_divisor_86 = max(fxo_shader_fxo_divisor_86, 1u);
                r1.x = (fxo_shader_fxo_divisor_86 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_86 / fxo_shader_fxo_safe_divisor_86).x;
                r2.x = (fxo_shader_fxo_divisor_86 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_86 % fxo_shader_fxo_safe_divisor_86).x;
                const uint4 fxo_shader_fxo_dividend_95 = asuint(asfloat(r2.xxxx));
                const uint4 fxo_shader_fxo_divisor_95 = asuint(asfloat(r0.yyyy));
                const uint4 fxo_shader_fxo_safe_divisor_95 = max(fxo_shader_fxo_divisor_95, 1u);
                r3.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 / fxo_shader_fxo_safe_divisor_95).x;
                r4.x = (fxo_shader_fxo_divisor_95 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_95 % fxo_shader_fxo_safe_divisor_95).x;
                r3.y = asuint((asfloat(r4.xxxx))).y;
                r4.x = (r2.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r2.xxxx & (31u).xxxx).y;
                r0.y = (r1.xxxx << ((5u).xxxx & 31u)).y;
                r0.xz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r3.xxyx) : asfloat(r4.xxyx))).xz;
                r0.x = (r0.xxxx * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.yyyy).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_156 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_156 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_156 = max(fxo_shader_fxo_divisor_156, 1u);
                r0.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 / fxo_shader_fxo_safe_divisor_156).x;
                r1.x = (fxo_shader_fxo_divisor_156 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_156 % fxo_shader_fxo_safe_divisor_156).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) << (uint4(1u, 1u, 0u, 0u) & 31u)).xy;
                r0.xy = asuint((asfloat((asuint(asfloat(r0.xyxx)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r0.xy = (r0.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r0.xy = asuint((float4(r0.xyxx))).xy;
                r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5068 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                r0.xy = asuint((fxo_shader_fxo_precise_5068)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
                r3.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r1.xyzw = asuint((asfloat(min(asuint(asfloat(r1.xyzw)), asuint(asfloat(r3.xyzw)))))).xyzw;
                g_mip1UAV[asuint(asfloat(r1.xwww)).xy] = asfloat(r2.xxxx);
                r2.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                r0.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                r0.xzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).xzw;
                r0.y = asuint(((0.0f).xxxx)).y;
                g_waterMip1UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r0.xyzw);
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;

                r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r0.xy = asuint((float4(r0.xyxx))).xy;
                r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_275 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                r0.xy = asuint((fxo_shader_fxo_precise_275)).xy;
                r1.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.z = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
                r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r0.zzzz))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).w;
                r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r0.zzzz))).z;
                r1.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r1.xyzw = asuint((asfloat(min(asuint(asfloat(r1.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                g_mip1UAV[asuint(asfloat(r1.xwww)).xy] = asfloat(r0.zzzz);
                r2.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.xzw = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).xzw;
                r3.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                r0.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).y;
                g_waterMip1UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.xyzw);
            }
            else {

                r0.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r0.xy = asuint((float4(r0.xyxx))).xy;
                r0.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_275 = asfloat(r0.xyxx) / asfloat(r0.zwzz);
                r0.xy = asuint((fxo_shader_fxo_precise_275)).xy;
                r1.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r0.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r0.xyxx).xy).xyzw)).xyzw;
                r2.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r2.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r2.xyzw = asuint((asfloat(min(asuint(asfloat(r2.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                g_mip1UAV[asuint(asfloat(r2.xwww)).xy] = asfloat(r1.xxxx);
                r1.x = asuint((asfloat((abs(asfloat(r0.wwww)) < abs(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
                r0.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.wwww))).z;
                r0.w = asuint((asfloat((abs(asfloat(r0.zzzz)) < abs(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).y;
                r0.z = asuint((asfloat((abs(asfloat(r0.yyyy)) < abs(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).z;
                r0.xzw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.xxxx) : asfloat(r0.yyyy))).xzw;
                r0.y = asuint(((0.0f).xxxx)).y;
                g_waterMip1UAV[asuint(asfloat(r2.xyzw)).xy] = asfloat(r0.xyzw);
            }
        }
    }
    else if (fxo_selection2 == 3) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_81 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_81 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_81 = max(fxo_shader_fxo_divisor_81, 1u);
                r0.x = (fxo_shader_fxo_divisor_81 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_81 / fxo_shader_fxo_safe_divisor_81).x;
                r1.x = (fxo_shader_fxo_divisor_81 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_81 % fxo_shader_fxo_safe_divisor_81).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_104 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_104 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_104 = max(fxo_shader_fxo_divisor_104, 1u);
                r2.x = (fxo_shader_fxo_divisor_104 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_104 / fxo_shader_fxo_safe_divisor_104).x;
                r3.x = (fxo_shader_fxo_divisor_104 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_104 % fxo_shader_fxo_safe_divisor_104).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_165 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_165 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_165 = max(fxo_shader_fxo_divisor_165, 1u);
                r0.x = (fxo_shader_fxo_divisor_165 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_165 / fxo_shader_fxo_safe_divisor_165).x;
                r1.x = (fxo_shader_fxo_divisor_165 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_165 % fxo_shader_fxo_safe_divisor_165).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
                r2.w = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).w;
                r2.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).w;
                r3.z = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.yyyy) : asfloat(r2.wwww))).w;
                r3.y = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
                r2.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.wwww))).y;
                r2.w = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_7585 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_7585 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 >> 16);
                uint4 fxo_shader_fxo_mul_carry_7585 = (fxo_shader_fxo_mul_partial_low_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_7585 = (fxo_shader_fxo_mul_partial_low_7585 & 0xffffu) | (fxo_shader_fxo_mul_carry_7585 << 16);
                uint4 fxo_shader_fxo_mul_high_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_right_7585 >> 16) + (fxo_shader_fxo_mul_carry_7585 >> 16);
                fxo_shader_fxo_mul_high_7585 -= ((asint(fxo_shader_fxo_mul_left_7585) < 0) ? fxo_shader_fxo_mul_right_7585 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_7585) < 0) ? fxo_shader_fxo_mul_left_7585 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_7585).x;
                fxo_shared_75_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.xyzx)).x;
                fxo_shared_75_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.xyzx)).y;
                fxo_shared_75_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.xyzx)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xxxx);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yzyy);
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 16u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.xw = asuint((asfloat(uint4(fxo_shared_75_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).xw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_75_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.xwxx))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxwx) : asfloat(r1.xxzx))).xz;
                    r2.xw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).xw;
                    r1.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.zw = asuint((asfloat((abs(asfloat(r1.xxxy)) < abs(asfloat(r2.yyyz))) ? 0xffffffffu : 0u))).zw;
                    r1.xyzw = asuint((asuint(asfloat(r1.zwzz)) != 0u ? asfloat(r2.yzyy) : asfloat(r1.xyxx))).xyzw;
                    r0.xyzw = (r0.xyzw >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_81 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_81 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_81 = max(fxo_shader_fxo_divisor_81, 1u);
                r0.x = (fxo_shader_fxo_divisor_81 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_81 / fxo_shader_fxo_safe_divisor_81).x;
                r1.x = (fxo_shader_fxo_divisor_81 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_81 % fxo_shader_fxo_safe_divisor_81).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_104 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_104 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_104 = max(fxo_shader_fxo_divisor_104, 1u);
                r2.x = (fxo_shader_fxo_divisor_104 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_104 / fxo_shader_fxo_safe_divisor_104).x;
                r3.x = (fxo_shader_fxo_divisor_104 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_104 % fxo_shader_fxo_safe_divisor_104).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_165 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_165 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_165 = max(fxo_shader_fxo_divisor_165, 1u);
                r0.x = (fxo_shader_fxo_divisor_165 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_165 / fxo_shader_fxo_safe_divisor_165).x;
                r1.x = (fxo_shader_fxo_divisor_165 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_165 % fxo_shader_fxo_safe_divisor_165).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
                r2.w = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).y;
                uint4 fxo_shader_fxo_mul_left_6885 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_6885 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 >> 16);
                uint4 fxo_shader_fxo_mul_carry_6885 = (fxo_shader_fxo_mul_partial_low_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_6885 = (fxo_shader_fxo_mul_partial_low_6885 & 0xffffu) | (fxo_shader_fxo_mul_carry_6885 << 16);
                uint4 fxo_shader_fxo_mul_high_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_right_6885 >> 16) + (fxo_shader_fxo_mul_carry_6885 >> 16);
                fxo_shader_fxo_mul_high_6885 -= ((asint(fxo_shader_fxo_mul_left_6885) < 0) ? fxo_shader_fxo_mul_right_6885 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_6885) < 0) ? fxo_shader_fxo_mul_left_6885 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_6885).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_76_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.xyzx)).x;
                fxo_shared_76_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.xyzx)).y;
                fxo_shared_76_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.xyzx)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xxxx);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yzyy);
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 16u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_76_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_76_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip2UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
                r2.w = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).w;
                r2.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).w;
                r3.z = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.yyyy) : asfloat(r2.wwww))).w;
                r3.y = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
                r2.y = asuint((asuint(asfloat(r3.yyyy)) != 0u ? asfloat(r3.xxxx) : asfloat(r2.wwww))).y;
                r2.w = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_2805 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2805 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2805 = (fxo_shader_fxo_mul_partial_low_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2805 = (fxo_shader_fxo_mul_partial_low_2805 & 0xffffu) | (fxo_shader_fxo_mul_carry_2805 << 16);
                uint4 fxo_shader_fxo_mul_high_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2805 >> 16) + (fxo_shader_fxo_mul_carry_2805 >> 16);
                fxo_shader_fxo_mul_high_2805 -= ((asint(fxo_shader_fxo_mul_left_2805) < 0) ? fxo_shader_fxo_mul_right_2805 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2805) < 0) ? fxo_shader_fxo_mul_left_2805 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2805).x;
                fxo_shared_77_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.xyzx)).x;
                fxo_shared_77_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.xyzx)).y;
                fxo_shared_77_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.xyzx)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xxxx);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yzyy);
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 16u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.xw = asuint((asfloat(uint4(fxo_shared_77_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).xw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_77_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.xwxx))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxwx) : asfloat(r1.xxzx))).xz;
                    r2.xw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).xw;
                    r1.xy = asuint((asuint(asfloat(r2.xwxx)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.zw = asuint((asfloat((abs(asfloat(r1.xxxy)) < abs(asfloat(r2.yyyz))) ? 0xffffffffu : 0u))).zw;
                    r1.xyzw = asuint((asuint(asfloat(r1.zwzz)) != 0u ? asfloat(r2.yzyy) : asfloat(r1.xyxx))).xyzw;
                    r0.xyzw = (r0.xyzw >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).x;
                r2.w = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).w;
                r1.z = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).y;
                uint4 fxo_shader_fxo_mul_left_2105 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2105 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2105 = (fxo_shader_fxo_mul_partial_low_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2105 = (fxo_shader_fxo_mul_partial_low_2105 & 0xffffu) | (fxo_shader_fxo_mul_carry_2105 << 16);
                uint4 fxo_shader_fxo_mul_high_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2105 >> 16) + (fxo_shader_fxo_mul_carry_2105 >> 16);
                fxo_shader_fxo_mul_high_2105 -= ((asint(fxo_shader_fxo_mul_left_2105) < 0) ? fxo_shader_fxo_mul_right_2105 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2105) < 0) ? fxo_shader_fxo_mul_left_2105 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2105).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_78_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.xyzx)).x;
                fxo_shared_78_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.xyzx)).y;
                fxo_shared_78_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.xyzx)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xxxx);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yzyy);
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 16u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_78_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_78_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.yyyy) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip2UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
    }
    else if (fxo_selection2 == 4) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_85 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_85 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_85 = max(fxo_shader_fxo_divisor_85, 1u);
                r0.x = (fxo_shader_fxo_divisor_85 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_85 / fxo_shader_fxo_safe_divisor_85).x;
                r1.x = (fxo_shader_fxo_divisor_85 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_85 % fxo_shader_fxo_safe_divisor_85).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_108 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_108 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_108 = max(fxo_shader_fxo_divisor_108, 1u);
                r2.x = (fxo_shader_fxo_divisor_108 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_108 / fxo_shader_fxo_safe_divisor_108).x;
                r3.x = (fxo_shader_fxo_divisor_108 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_108 % fxo_shader_fxo_safe_divisor_108).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_169 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_169 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_169 = max(fxo_shader_fxo_divisor_169, 1u);
                r0.x = (fxo_shader_fxo_divisor_169 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_169 / fxo_shader_fxo_safe_divisor_169).x;
                r1.x = (fxo_shader_fxo_divisor_169 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_169 % fxo_shader_fxo_safe_divisor_169).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).x;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_7585 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_7585 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 >> 16);
                uint4 fxo_shader_fxo_mul_carry_7585 = (fxo_shader_fxo_mul_partial_low_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_7585 = (fxo_shader_fxo_mul_partial_low_7585 & 0xffffu) | (fxo_shader_fxo_mul_carry_7585 << 16);
                uint4 fxo_shader_fxo_mul_high_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_right_7585 >> 16) + (fxo_shader_fxo_mul_carry_7585 >> 16);
                fxo_shader_fxo_mul_high_7585 -= ((asint(fxo_shader_fxo_mul_left_7585) < 0) ? fxo_shader_fxo_mul_right_7585 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_7585) < 0) ? fxo_shader_fxo_mul_left_7585 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_7585).x;
                fxo_shared_79_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_79_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_79_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.xzxx))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxzx) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_79_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.wzww)).x;
                    fxo_shared_79_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.wzww)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzxw);
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).yw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_79_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_85 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_85 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_85 = max(fxo_shader_fxo_divisor_85, 1u);
                r0.x = (fxo_shader_fxo_divisor_85 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_85 / fxo_shader_fxo_safe_divisor_85).x;
                r1.x = (fxo_shader_fxo_divisor_85 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_85 % fxo_shader_fxo_safe_divisor_85).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_108 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_108 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_108 = max(fxo_shader_fxo_divisor_108, 1u);
                r2.x = (fxo_shader_fxo_divisor_108 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_108 / fxo_shader_fxo_safe_divisor_108).x;
                r3.x = (fxo_shader_fxo_divisor_108 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_108 % fxo_shader_fxo_safe_divisor_108).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_169 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_169 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_169 = max(fxo_shader_fxo_divisor_169, 1u);
                r0.x = (fxo_shader_fxo_divisor_169 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_169 / fxo_shader_fxo_safe_divisor_169).x;
                r1.x = (fxo_shader_fxo_divisor_169 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_169 % fxo_shader_fxo_safe_divisor_169).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_6885 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_6885 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 >> 16);
                uint4 fxo_shader_fxo_mul_carry_6885 = (fxo_shader_fxo_mul_partial_low_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_6885 = (fxo_shader_fxo_mul_partial_low_6885 & 0xffffu) | (fxo_shader_fxo_mul_carry_6885 << 16);
                uint4 fxo_shader_fxo_mul_high_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_right_6885 >> 16) + (fxo_shader_fxo_mul_carry_6885 >> 16);
                fxo_shader_fxo_mul_high_6885 -= ((asint(fxo_shader_fxo_mul_left_6885) < 0) ? fxo_shader_fxo_mul_right_6885 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_6885) < 0) ? fxo_shader_fxo_mul_left_6885 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_6885).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_80_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_80_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_80_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_80_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_80_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip3UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).x;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_2805 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2805 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2805 = (fxo_shader_fxo_mul_partial_low_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2805 = (fxo_shader_fxo_mul_partial_low_2805 & 0xffffu) | (fxo_shader_fxo_mul_carry_2805 << 16);
                uint4 fxo_shader_fxo_mul_high_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2805 >> 16) + (fxo_shader_fxo_mul_carry_2805 >> 16);
                fxo_shader_fxo_mul_high_2805 -= ((asint(fxo_shader_fxo_mul_left_2805) < 0) ? fxo_shader_fxo_mul_right_2805 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2805) < 0) ? fxo_shader_fxo_mul_left_2805 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2805).x;
                fxo_shared_81_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_81_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_81_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.xzxx))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.xxzx) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_81_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.wzww)).x;
                    fxo_shared_81_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.wzww)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzxw);
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).yw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_81_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_2105 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2105 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2105 = (fxo_shader_fxo_mul_partial_low_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2105 = (fxo_shader_fxo_mul_partial_low_2105 & 0xffffu) | (fxo_shader_fxo_mul_carry_2105 << 16);
                uint4 fxo_shader_fxo_mul_high_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2105 >> 16) + (fxo_shader_fxo_mul_carry_2105 >> 16);
                fxo_shader_fxo_mul_high_2105 -= ((asint(fxo_shader_fxo_mul_left_2105) < 0) ? fxo_shader_fxo_mul_right_2105 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2105) < 0) ? fxo_shader_fxo_mul_left_2105 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2105).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_82_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_82_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_82_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_82_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_82_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip3UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
    }
    else if (fxo_selection2 == 5) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_89 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_89 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_89 = max(fxo_shader_fxo_divisor_89, 1u);
                r0.x = (fxo_shader_fxo_divisor_89 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_89 / fxo_shader_fxo_safe_divisor_89).x;
                r1.x = (fxo_shader_fxo_divisor_89 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_89 % fxo_shader_fxo_safe_divisor_89).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_112 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_112 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_112 = max(fxo_shader_fxo_divisor_112, 1u);
                r2.x = (fxo_shader_fxo_divisor_112 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_112 / fxo_shader_fxo_safe_divisor_112).x;
                r3.x = (fxo_shader_fxo_divisor_112 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_112 % fxo_shader_fxo_safe_divisor_112).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_173 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_173 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_173 = max(fxo_shader_fxo_divisor_173, 1u);
                r0.x = (fxo_shader_fxo_divisor_173 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_173 / fxo_shader_fxo_safe_divisor_173).x;
                r1.x = (fxo_shader_fxo_divisor_173 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_173 % fxo_shader_fxo_safe_divisor_173).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).w;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_7585 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_7585 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 >> 16);
                uint4 fxo_shader_fxo_mul_carry_7585 = (fxo_shader_fxo_mul_partial_low_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_7585 = (fxo_shader_fxo_mul_partial_low_7585 & 0xffffu) | (fxo_shader_fxo_mul_carry_7585 << 16);
                uint4 fxo_shader_fxo_mul_high_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_right_7585 >> 16) + (fxo_shader_fxo_mul_carry_7585 >> 16);
                fxo_shader_fxo_mul_high_7585 -= ((asint(fxo_shader_fxo_mul_left_7585) < 0) ? fxo_shader_fxo_mul_right_7585 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_7585) < 0) ? fxo_shader_fxo_mul_left_7585 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_7585).x;
                fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.ywzy)).x;
                fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.ywzy)).y;
                fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.ywzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.wzww);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                else {
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_83_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).yw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_83_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_89 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_89 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_89 = max(fxo_shader_fxo_divisor_89, 1u);
                r0.x = (fxo_shader_fxo_divisor_89 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_89 / fxo_shader_fxo_safe_divisor_89).x;
                r1.x = (fxo_shader_fxo_divisor_89 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_89 % fxo_shader_fxo_safe_divisor_89).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_112 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_112 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_112 = max(fxo_shader_fxo_divisor_112, 1u);
                r2.x = (fxo_shader_fxo_divisor_112 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_112 / fxo_shader_fxo_safe_divisor_112).x;
                r3.x = (fxo_shader_fxo_divisor_112 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_112 % fxo_shader_fxo_safe_divisor_112).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_173 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_173 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_173 = max(fxo_shader_fxo_divisor_173, 1u);
                r0.x = (fxo_shader_fxo_divisor_173 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_173 / fxo_shader_fxo_safe_divisor_173).x;
                r1.x = (fxo_shader_fxo_divisor_173 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_173 % fxo_shader_fxo_safe_divisor_173).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_6885 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_6885 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 >> 16);
                uint4 fxo_shader_fxo_mul_carry_6885 = (fxo_shader_fxo_mul_partial_low_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_6885 = (fxo_shader_fxo_mul_partial_low_6885 & 0xffffu) | (fxo_shader_fxo_mul_carry_6885 << 16);
                uint4 fxo_shader_fxo_mul_high_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_right_6885 >> 16) + (fxo_shader_fxo_mul_carry_6885 >> 16);
                fxo_shader_fxo_mul_high_6885 -= ((asint(fxo_shader_fxo_mul_left_6885) < 0) ? fxo_shader_fxo_mul_right_6885 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_6885) < 0) ? fxo_shader_fxo_mul_left_6885 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_6885).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_84_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_84_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip4UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).w;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_2805 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2805 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2805 = (fxo_shader_fxo_mul_partial_low_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2805 = (fxo_shader_fxo_mul_partial_low_2805 & 0xffffu) | (fxo_shader_fxo_mul_carry_2805 << 16);
                uint4 fxo_shader_fxo_mul_high_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2805 >> 16) + (fxo_shader_fxo_mul_carry_2805 >> 16);
                fxo_shader_fxo_mul_high_2805 -= ((asint(fxo_shader_fxo_mul_left_2805) < 0) ? fxo_shader_fxo_mul_right_2805 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2805) < 0) ? fxo_shader_fxo_mul_left_2805 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2805).x;
                fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.ywzy)).x;
                fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.ywzy)).y;
                fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.ywzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.wzww);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                else {
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_85_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.yw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u])))).yw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).yw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_85_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r2.ywyy))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.yywy) : asfloat(r1.xxzx))).xz;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r1.yyyw))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.ywyy) : asfloat(r1.xzxx))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_2105 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2105 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2105 = (fxo_shader_fxo_mul_partial_low_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2105 = (fxo_shader_fxo_mul_partial_low_2105 & 0xffffu) | (fxo_shader_fxo_mul_carry_2105 << 16);
                uint4 fxo_shader_fxo_mul_high_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2105 >> 16) + (fxo_shader_fxo_mul_carry_2105 >> 16);
                fxo_shader_fxo_mul_high_2105 -= ((asint(fxo_shader_fxo_mul_left_2105) < 0) ? fxo_shader_fxo_mul_right_2105 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2105) < 0) ? fxo_shader_fxo_mul_left_2105 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2105).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_86_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.y = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).y;
                    r1.w = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).w;
                    r1.x = asuint((asfloat(uint4(fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_86_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.xxxx))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip4UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
    }
    else {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_93 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_93 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_93 = max(fxo_shader_fxo_divisor_93, 1u);
                r0.x = (fxo_shader_fxo_divisor_93 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_93 / fxo_shader_fxo_safe_divisor_93).x;
                r1.x = (fxo_shader_fxo_divisor_93 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_93 % fxo_shader_fxo_safe_divisor_93).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_116 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_116 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_116 = max(fxo_shader_fxo_divisor_116, 1u);
                r2.x = (fxo_shader_fxo_divisor_116 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_116 / fxo_shader_fxo_safe_divisor_116).x;
                r3.x = (fxo_shader_fxo_divisor_116 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_116 % fxo_shader_fxo_safe_divisor_116).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_177 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_177 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_177 = max(fxo_shader_fxo_divisor_177, 1u);
                r0.x = (fxo_shader_fxo_divisor_177 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_177 / fxo_shader_fxo_safe_divisor_177).x;
                r1.x = (fxo_shader_fxo_divisor_177 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_177 % fxo_shader_fxo_safe_divisor_177).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).w;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_7585 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_7585 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_7585 = (fxo_shader_fxo_mul_left_7585 & 0xffffu) * (fxo_shader_fxo_mul_right_7585 >> 16);
                uint4 fxo_shader_fxo_mul_carry_7585 = (fxo_shader_fxo_mul_partial_low_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_7585 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_7585 = (fxo_shader_fxo_mul_partial_low_7585 & 0xffffu) | (fxo_shader_fxo_mul_carry_7585 << 16);
                uint4 fxo_shader_fxo_mul_high_7585 = (fxo_shader_fxo_mul_left_7585 >> 16) * (fxo_shader_fxo_mul_right_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7585 >> 16) + (fxo_shader_fxo_mul_partial_high_right_7585 >> 16) + (fxo_shader_fxo_mul_carry_7585 >> 16);
                fxo_shader_fxo_mul_high_7585 -= ((asint(fxo_shader_fxo_mul_left_7585) < 0) ? fxo_shader_fxo_mul_right_7585 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_7585) < 0) ? fxo_shader_fxo_mul_left_7585 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_7585).x;
                fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.ywzy)).x;
                fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.ywzy)).y;
                fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.ywzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.wzww);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                else {
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_87_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_87_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = asuint((asfloat((asint(asfloat(uint4(groupThreadID, 0u)).xyxx) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
                    r1.xy = asuint((asfloat(uint4(fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 1u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).xy;
                    r1.zw = asuint((asfloat(uint4(fxo_shared_87_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 1u])))).zw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_87_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 1u])))).yw;
                    r3.xy = asuint((asfloat((abs(asfloat(r2.ywyy)) < abs(asfloat(r1.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.zw = asuint((asuint(asfloat(r3.xxxy)) != 0u ? asfloat(r1.zzzw) : asfloat(r2.yyyw))).zw;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.zzzw)) < abs(asfloat(r1.xxxy))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.xyxx) : asfloat(r1.zwzz))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
                    g_waterMip5UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
                r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
                uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
                uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
                uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
                uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
                uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
                fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
                r0.y = (fxo_shader_fxo_mul_low_327).y;
                r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
                const uint4 fxo_shader_fxo_dividend_93 = asuint(asfloat(r0.wwww));
                const uint4 fxo_shader_fxo_divisor_93 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_safe_divisor_93 = max(fxo_shader_fxo_divisor_93, 1u);
                r0.x = (fxo_shader_fxo_divisor_93 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_93 / fxo_shader_fxo_safe_divisor_93).x;
                r1.x = (fxo_shader_fxo_divisor_93 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_93 % fxo_shader_fxo_safe_divisor_93).x;
                r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
                r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
                const uint4 fxo_shader_fxo_dividend_116 = asuint(asfloat(r1.xxxx));
                const uint4 fxo_shader_fxo_divisor_116 = asuint(asfloat(r0.zzzz));
                const uint4 fxo_shader_fxo_safe_divisor_116 = max(fxo_shader_fxo_divisor_116, 1u);
                r2.x = (fxo_shader_fxo_divisor_116 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_116 / fxo_shader_fxo_safe_divisor_116).x;
                r3.x = (fxo_shader_fxo_divisor_116 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_116 % fxo_shader_fxo_safe_divisor_116).x;
                r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
                r4.y = (r1.xxxx & (31u).xxxx).y;
                r2.y = asuint((asfloat(r3.xxxx))).y;
                r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
                r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
                r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
                r0.x = (r0.zzzz + r0.xxxx).x;
                const uint4 fxo_shader_fxo_dividend_177 = asuint(asfloat(r0.xxxx));
                const uint4 fxo_shader_fxo_divisor_177 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
                const uint4 fxo_shader_fxo_safe_divisor_177 = max(fxo_shader_fxo_divisor_177, 1u);
                r0.x = (fxo_shader_fxo_divisor_177 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_177 / fxo_shader_fxo_safe_divisor_177).x;
                r1.x = (fxo_shader_fxo_divisor_177 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_177 % fxo_shader_fxo_safe_divisor_177).x;
                r1.y = asuint((asfloat(r0.xxxx))).y;
                r0.xyzw = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyyy) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u))) | ((asuint(asfloat(r1.xyyy)) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), asfloat(28u), asfloat(28u))), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), asfloat(4u), asfloat(4u))) & 31u)))))).xyzw;
                r2.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(r2.xyzw)))))).xyzw;
                r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxy) << (uint4(0u, 0u, 1u, 1u) & 31u)).zw;
                r1.xy = asuint((asfloat((asuint(asfloat(r1.zwzz)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(5u), asfloat(5u), 0.0f, 0.0f)) & 31u)))))).xy;
                r1.xy = (r1.xyxx + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_5374 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_5374)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_6885 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_6885 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_6885 = (fxo_shader_fxo_mul_left_6885 & 0xffffu) * (fxo_shader_fxo_mul_right_6885 >> 16);
                uint4 fxo_shader_fxo_mul_carry_6885 = (fxo_shader_fxo_mul_partial_low_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_6885 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_6885 = (fxo_shader_fxo_mul_partial_low_6885 & 0xffffu) | (fxo_shader_fxo_mul_carry_6885 << 16);
                uint4 fxo_shader_fxo_mul_high_6885 = (fxo_shader_fxo_mul_left_6885 >> 16) * (fxo_shader_fxo_mul_right_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6885 >> 16) + (fxo_shader_fxo_mul_partial_high_right_6885 >> 16) + (fxo_shader_fxo_mul_carry_6885 >> 16);
                fxo_shader_fxo_mul_high_6885 -= ((asint(fxo_shader_fxo_mul_left_6885) < 0) ? fxo_shader_fxo_mul_right_6885 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_6885) < 0) ? fxo_shader_fxo_mul_left_6885 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_6885).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_88_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_88_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = asuint((asfloat((asint(asfloat(uint4(groupThreadID, 0u)).xyxx) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
                    r1.x = asuint((asfloat(uint4(fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).x;
                    r1.y = asuint((asfloat(uint4(fxo_shared_88_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u])))).y;
                    r1.z = asuint((asfloat(uint4(fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_88_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u])))).z;
                    r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                    r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip5UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                uint4 r3 = 0u;
                uint4 r4 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherGreen(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r4.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r4.x = asuint((asfloat((abs(asfloat(r3.wwww)) < abs(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
                r3.z = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r3.zzzz) : asfloat(r3.wwww))).z;
                r3.w = asuint((asfloat((abs(asfloat(r3.zzzz)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                r3.y = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r3.zzzz))).y;
                r3.z = asuint((asfloat((abs(asfloat(r3.yyyy)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.w = asuint((asuint(asfloat(r3.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r3.yyyy))).w;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).z;
                uint4 fxo_shader_fxo_mul_left_2805 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2805 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2805 = (fxo_shader_fxo_mul_left_2805 & 0xffffu) * (fxo_shader_fxo_mul_right_2805 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2805 = (fxo_shader_fxo_mul_partial_low_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2805 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2805 = (fxo_shader_fxo_mul_partial_low_2805 & 0xffffu) | (fxo_shader_fxo_mul_carry_2805 << 16);
                uint4 fxo_shader_fxo_mul_high_2805 = (fxo_shader_fxo_mul_left_2805 >> 16) * (fxo_shader_fxo_mul_right_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2805 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2805 >> 16) + (fxo_shader_fxo_mul_carry_2805 >> 16);
                fxo_shader_fxo_mul_high_2805 -= ((asint(fxo_shader_fxo_mul_left_2805) < 0) ? fxo_shader_fxo_mul_right_2805 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2805) < 0) ? fxo_shader_fxo_mul_left_2805 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2805).x;
                fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.ywzy)).x;
                fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.ywzy)).y;
                fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.ywzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.wzww);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).zw;
                    r1.xw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 1u])))).xw;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xw = asuint((asuint(asfloat(r4.xxxy)) != 0u ? asfloat(r3.zzzw) : asfloat(r1.xxxw))).xw;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxw)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? asfloat(r3.xxxy) : asfloat(r1.xxxw))).xw;
                    r3.xy = asuint((asfloat((abs(asfloat(r1.xwxx)) < abs(asfloat(r2.wzww))) ? 0xffffffffu : 0u))).xy;
                    r2.xyzw = asuint((asuint(asfloat(r3.xxyx)) != 0u ? asfloat(r2.wwzw) : asfloat(r1.xxwx))).xyzw;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                else {
                    r2.xz = asuint((asfloat(r2.wwzw))).xz;
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r3.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).xy;
                    r3.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u])))).zw;
                    r1.xz = asuint((asfloat(uint4(fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 1u], fxo_shared_89_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).xz;
                    r4.xy = asuint((asfloat((abs(asfloat(r1.xzxx)) < abs(asfloat(r3.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.xz = asuint((asuint(asfloat(r4.xxyx)) != 0u ? asfloat(r3.zzwz) : asfloat(r1.xxzx))).xz;
                    r3.zw = asuint((asfloat((abs(asfloat(r1.xxxz)) < abs(asfloat(r3.xxxy))) ? 0xffffffffu : 0u))).zw;
                    r1.xz = asuint((asuint(asfloat(r3.zzwz)) != 0u ? asfloat(r3.xxyx) : asfloat(r1.xxzx))).xz;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r2.z = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.zzzz))).z;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_89_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = asuint((asfloat((asint(asfloat(uint4(groupThreadID, 0u)).xyxx) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
                    r1.xy = asuint((asfloat(uint4(fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 1u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).xy;
                    r1.zw = asuint((asfloat(uint4(fxo_shared_89_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 1u])))).zw;
                    r2.yw = asuint((asfloat(uint4(fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_89_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 1u])))).yw;
                    r3.xy = asuint((asfloat((abs(asfloat(r2.ywyy)) < abs(asfloat(r1.zwzz))) ? 0xffffffffu : 0u))).xy;
                    r1.zw = asuint((asuint(asfloat(r3.xxxy)) != 0u ? asfloat(r1.zzzw) : asfloat(r2.yyyw))).zw;
                    r2.yw = asuint((asfloat((abs(asfloat(r1.zzzw)) < abs(asfloat(r1.xxxy))) ? 0xffffffffu : 0u))).yw;
                    r1.xy = asuint((asuint(asfloat(r2.ywyy)) != 0u ? asfloat(r1.xyxx) : asfloat(r1.zwzz))).xy;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r3.xzw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r1.x = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                    r3.y = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r1.yyyy))).y;
                    r0.xyzw = (r0.xyzw >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
                    g_waterMip5UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r3.xyzw);
                }
            }
            else {
                uint4 r3 = 0u;

                r0.xyzw = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwww) + uint4(4294967295u, 4294967295u, 4294967295u, 4294967295u)).xyzw;
                r0.xyzw = asuint((asfloat(min(asuint(asfloat(r0.xyzw)), asuint(asfloat(uint4(dispatchThreadID, 0u)).xyyy))))).xyzw;
                r1.xy = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) * uint4(2u, 2u, 0u, 0u) + uint4(1u, 1u, 0u, 0u)).xy;
                r1.xy = asuint((float4(r1.xyxx))).xy;
                r1.zw = asuint((float4(asuint(float4(asfloat(g_prevMipWidth), asfloat(g_prevMipHeight), 0.0f, 0.0f).xxxy)))).zw;
                precise float4 fxo_shader_fxo_precise_596 = asfloat(r1.xyxx) / asfloat(r1.zwzz);
                r1.xy = asuint((fxo_shader_fxo_precise_596)).xy;
                r2.xyzw = asuint((g_mip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r1.xyzw = asuint((g_waterMip0SRV.GatherRed(SS_FILTER_POINT_ADDRESS_CLAMP_shared, asfloat(r1.xyxx).xy).xyzw)).xyzw;
                r3.x = asuint((asfloat((abs(asfloat(r2.wwww)) < abs(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).x;
                r2.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.zzzz) : asfloat(r2.wwww))).z;
                r2.w = asuint((asfloat((abs(asfloat(r2.zzzz)) < abs(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
                r2.y = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r2.yyyy) : asfloat(r2.zzzz))).y;
                r2.z = asuint((asfloat((abs(asfloat(r2.yyyy)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.y = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).y;
                r3.x = asuint((asfloat((abs(asfloat(r1.wwww)) < abs(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
                r1.z = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r1.zzzz) : asfloat(r1.wwww))).z;
                r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                r2.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                uint4 fxo_shader_fxo_mul_left_2105 = asuint(asfloat(uint4(groupThreadID, 0u)).yyyy);
                uint4 fxo_shader_fxo_mul_right_2105 = asuint((asfloat(12u)).xxxx);
                uint4 fxo_shader_fxo_mul_partial_low_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_left_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_partial_high_right_2105 = (fxo_shader_fxo_mul_left_2105 & 0xffffu) * (fxo_shader_fxo_mul_right_2105 >> 16);
                uint4 fxo_shader_fxo_mul_carry_2105 = (fxo_shader_fxo_mul_partial_low_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_2105 & 0xffffu);
                uint4 fxo_shader_fxo_mul_low_2105 = (fxo_shader_fxo_mul_partial_low_2105 & 0xffffu) | (fxo_shader_fxo_mul_carry_2105 << 16);
                uint4 fxo_shader_fxo_mul_high_2105 = (fxo_shader_fxo_mul_left_2105 >> 16) * (fxo_shader_fxo_mul_right_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_left_2105 >> 16) + (fxo_shader_fxo_mul_partial_high_right_2105 >> 16) + (fxo_shader_fxo_mul_carry_2105 >> 16);
                fxo_shader_fxo_mul_high_2105 -= ((asint(fxo_shader_fxo_mul_left_2105) < 0) ? fxo_shader_fxo_mul_right_2105 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_2105) < 0) ? fxo_shader_fxo_mul_left_2105 : (0u).xxxx);
                r1.x = (fxo_shader_fxo_mul_low_2105).x;
                r2.z = asuint(((0.0f).xxxx)).z;
                fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 0u] = asuint(asfloat(r2.yxzy)).x;
                fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 1u] = asuint(asfloat(r2.yxzy)).y;
                fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.xxxx)).x >> 2) + 2u] = asuint(asfloat(r2.yxzy)).z;
                g_mip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.yyyy);
                g_waterMip1UAV[asuint(asfloat(r0.xwww)).xy] = asfloat(r2.xzxx);
                GroupMemoryBarrierWithGroupSync();
                r1.xyzw = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxy) & uint4(1u, 1u, 3u, 3u)).xyzw;
                r1.xyzw = asuint((asfloat((asint(asfloat(r1.xyzw)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xyzw;
                r1.xy = (r1.ywyy & r1.xzxx).xy;
                if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (1u).xxxx).x;
                    r1.zw = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 0u, 12u, 12u) + uint4(0u, 0u, 4u, 16u)).zw;
                    r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r3.y = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).y;
                    r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.wwww)).x >> 2) + 0u])))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.yyyy) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
                    r1.x = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.w = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).w;
                    r2.xyw = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u] = asuint(asfloat(r2.xxxx)).x;
                    r3.xyzw = (r0.xwww >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    g_waterMip2UAV[asuint(asfloat(r3.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (2u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 28u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
                    g_waterMip3UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = (asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & uint4(7u, 7u, 0u, 0u)).xy;
                r1.xy = asuint((asfloat((asint(asfloat(r1.xyxx)) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
                    r1.x = (asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) + (4u).xxxx).x;
                    r1.yz = (asuint(asfloat(uint4(groupThreadID, 0u)).yyyy) * uint4(0u, 12u, 12u, 0u) + uint4(0u, 4u, 52u, 0u)).yz;
                    r1.w = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u])))).w;
                    r3.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(uint4(groupThreadID, 0u)).xxxx).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_90_0[asuint(asfloat(r1.xxxx)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r3.xxxx) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.wwww) : asfloat(r1.xxxx))).x;
                    r1.z = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).z;
                    r2.xyw = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xyw;
                    r2.z = asuint(((0.0f).xxxx)).z;
                    fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 0u] = asuint(asfloat(r2.xzxx)).x;
                    fxo_shared_90_0[groupThreadID.x].words[(asuint(asfloat(r1.yyyy)).x >> 2) + 1u] = asuint(asfloat(r2.xzxx)).y;
                    r1.xyzw = (r0.xwww >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
                    g_waterMip4UAV[asuint(asfloat(r1.xyzw)).xy] = asfloat(r2.yzwx);
                }
                GroupMemoryBarrierWithGroupSync();
                r1.xy = asuint((asfloat((asint(asfloat(uint4(groupThreadID, 0u)).xyxx) == asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
                r1.x = (r1.yyyy & r1.xxxx).x;
                if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
                    r1.x = asuint((asfloat(uint4(fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).x;
                    r1.y = asuint((asfloat(uint4(fxo_shared_90_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((0.0f).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u])))).y;
                    r1.z = asuint((asfloat(uint4(fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u], fxo_shared_90_0[asuint((asfloat(8u)).xxxx).x].words[(asuint((asfloat(100u)).xxxx).x >> 2) + 0u])))).z;
                    r1.w = asuint((asfloat((abs(asfloat(r1.zzzz)) < abs(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
                    r1.y = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(r1.yyyy) : asfloat(r1.zzzz))).y;
                    r1.z = asuint((asfloat((abs(asfloat(r1.yyyy)) < abs(asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).z;
                    r1.x = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xxxx) : asfloat(r1.yyyy))).x;
                    r1.y = asuint((asfloat((abs(asfloat(r1.xxxx)) < abs(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
                    r1.xzw = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xxxx) : asfloat(r1.xxxx))).xzw;
                    r0.xyzw = (r0.xyzw >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
                    r1.y = asuint(((0.0f).xxxx)).y;
                    g_waterMip5UAV[asuint(asfloat(r0.xyzw)).xy] = asfloat(r1.xyzw);
                }
            }
        }
    }
    return;
}

[numthreads(16, 16, 1)]
void fxo_entry9(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0, uniform bool fxo_selection1)
{
    uint4 r0 = 0u;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            uint4 r1 = 0u;
            uint4 r2 = 0u;
            uint4 r3 = 0u;
            uint4 r4 = 0u;

            r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
            r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
            uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
            uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
            uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
            uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
            uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
            fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
            r0.y = (fxo_shader_fxo_mul_low_327).y;
            r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
            const uint4 fxo_shader_fxo_dividend_69 = asuint(asfloat(r0.wwww));
            const uint4 fxo_shader_fxo_divisor_69 = asuint(asfloat(r0.xxxx));
            const uint4 fxo_shader_fxo_safe_divisor_69 = max(fxo_shader_fxo_divisor_69, 1u);
            r0.x = (fxo_shader_fxo_divisor_69 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_69 / fxo_shader_fxo_safe_divisor_69).x;
            r1.x = (fxo_shader_fxo_divisor_69 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_69 % fxo_shader_fxo_safe_divisor_69).x;
            r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
            r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
            const uint4 fxo_shader_fxo_dividend_92 = asuint(asfloat(r1.xxxx));
            const uint4 fxo_shader_fxo_divisor_92 = asuint(asfloat(r0.zzzz));
            const uint4 fxo_shader_fxo_safe_divisor_92 = max(fxo_shader_fxo_divisor_92, 1u);
            r2.x = (fxo_shader_fxo_divisor_92 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_92 / fxo_shader_fxo_safe_divisor_92).x;
            r3.x = (fxo_shader_fxo_divisor_92 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_92 % fxo_shader_fxo_safe_divisor_92).x;
            r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
            r4.y = (r1.xxxx & (31u).xxxx).y;
            r2.y = asuint((asfloat(r3.xxxx))).y;
            r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
            r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
            r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
            r0.x = (r0.zzzz + r0.xxxx).x;
            const uint4 fxo_shader_fxo_dividend_153 = asuint(asfloat(r0.xxxx));
            const uint4 fxo_shader_fxo_divisor_153 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
            const uint4 fxo_shader_fxo_safe_divisor_153 = max(fxo_shader_fxo_divisor_153, 1u);
            r0.x = (fxo_shader_fxo_divisor_153 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_153 / fxo_shader_fxo_safe_divisor_153).x;
            r1.x = (fxo_shader_fxo_divisor_153 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_153 % fxo_shader_fxo_safe_divisor_153).x;
            r1.y = asuint((asfloat(r0.xxxx))).y;
            r0.xy = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)))))).xy;
            r1.xy = asuint((asfloat((asuint(asfloat(r0.xyxx)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
            r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
            if (asuint((asfloat(r1.xxxx)).x) == 0u) {
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r1.y = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).yxzw)).y;
                precise float4 fxo_shader_fxo_precise_4663 = (-asfloat(r1.yyyy)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_4663)).z;
                precise float4 fxo_shader_fxo_precise_4787 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4787)).w;
                precise float4 fxo_shader_fxo_precise_5050 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_5050)).z;
                precise float4 fxo_shader_fxo_precise_5265 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz);
                r1.xzw = asuint((fxo_shader_fxo_precise_5265)).xzw;
                g_mip0UAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r1.wwww);
                g_waterMip0UAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r1.xyzw);
            }
        }
        else {
            uint4 r1 = 0u;
            uint4 r2 = 0u;
            uint4 r3 = 0u;
            uint4 r4 = 0u;

            r0.x = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy) << ((5u).xxxx & 31u)).x;
            r0.yz = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) & uint4(0u, 4294967264u, 31u, 0u)).yz;
            uint4 fxo_shader_fxo_mul_left_327 = asuint(asfloat(r0.yyyy));
            uint4 fxo_shader_fxo_mul_right_327 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).yyyy);
            uint4 fxo_shader_fxo_mul_partial_low_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_327 = (fxo_shader_fxo_mul_left_327 & 0xffffu) * (fxo_shader_fxo_mul_right_327 >> 16);
            uint4 fxo_shader_fxo_mul_carry_327 = (fxo_shader_fxo_mul_partial_low_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_327 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_327 = (fxo_shader_fxo_mul_partial_low_327 & 0xffffu) | (fxo_shader_fxo_mul_carry_327 << 16);
            uint4 fxo_shader_fxo_mul_high_327 = (fxo_shader_fxo_mul_left_327 >> 16) * (fxo_shader_fxo_mul_right_327 >> 16) + (fxo_shader_fxo_mul_partial_high_left_327 >> 16) + (fxo_shader_fxo_mul_partial_high_right_327 >> 16) + (fxo_shader_fxo_mul_carry_327 >> 16);
            fxo_shader_fxo_mul_high_327 -= ((asint(fxo_shader_fxo_mul_left_327) < 0) ? fxo_shader_fxo_mul_right_327 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_327) < 0) ? fxo_shader_fxo_mul_left_327 : (0u).xxxx);
            r0.y = (fxo_shader_fxo_mul_low_327).y;
            r0.w = (asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
            const uint4 fxo_shader_fxo_dividend_69 = asuint(asfloat(r0.wwww));
            const uint4 fxo_shader_fxo_divisor_69 = asuint(asfloat(r0.xxxx));
            const uint4 fxo_shader_fxo_safe_divisor_69 = max(fxo_shader_fxo_divisor_69, 1u);
            r0.x = (fxo_shader_fxo_divisor_69 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_69 / fxo_shader_fxo_safe_divisor_69).x;
            r1.x = (fxo_shader_fxo_divisor_69 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_69 % fxo_shader_fxo_safe_divisor_69).x;
            r0.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
            r0.z = asuint((asfloat(max(asuint(asfloat(r0.zzzz)), asuint((asfloat(1u)).xxxx))))).z;
            const uint4 fxo_shader_fxo_dividend_92 = asuint(asfloat(r1.xxxx));
            const uint4 fxo_shader_fxo_divisor_92 = asuint(asfloat(r0.zzzz));
            const uint4 fxo_shader_fxo_safe_divisor_92 = max(fxo_shader_fxo_divisor_92, 1u);
            r2.x = (fxo_shader_fxo_divisor_92 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_92 / fxo_shader_fxo_safe_divisor_92).x;
            r3.x = (fxo_shader_fxo_divisor_92 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_92 % fxo_shader_fxo_safe_divisor_92).x;
            r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
            r4.y = (r1.xxxx & (31u).xxxx).y;
            r2.y = asuint((asfloat(r3.xxxx))).y;
            r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx))).yz;
            r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
            r0.x = (r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx) + r0.xxxx).x;
            r0.x = (r0.zzzz + r0.xxxx).x;
            const uint4 fxo_shader_fxo_dividend_153 = asuint(asfloat(r0.xxxx));
            const uint4 fxo_shader_fxo_divisor_153 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
            const uint4 fxo_shader_fxo_safe_divisor_153 = max(fxo_shader_fxo_divisor_153, 1u);
            r0.x = (fxo_shader_fxo_divisor_153 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_153 / fxo_shader_fxo_safe_divisor_153).x;
            r1.x = (fxo_shader_fxo_divisor_153 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_153 % fxo_shader_fxo_safe_divisor_153).x;
            r1.y = asuint((asfloat(r0.xxxx))).y;
            r0.xy = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(r1.xyxx)) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(28u), asfloat(28u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(4u), asfloat(4u), 0.0f, 0.0f)) & 31u)))))).xy;
            r1.xy = asuint((asfloat((asuint(asfloat(r0.xyxx)) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
            r1.x = asuint((asfloat(asuint(asfloat(r1.yyyy)) | asuint(asfloat(r1.xxxx))))).x;
            if (asuint((asfloat(r1.xxxx)).x) == 0u) {
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r0.z = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).yzxw)).z;
                precise float4 fxo_shader_fxo_precise_4663 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
                r0.z = asuint((fxo_shader_fxo_precise_4663)).z;
                precise float4 fxo_shader_fxo_precise_4787 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
                r0.w = asuint((fxo_shader_fxo_precise_4787)).w;
                precise float4 fxo_shader_fxo_precise_5050 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                r0.z = asuint((fxo_shader_fxo_precise_5050)).z;
                precise float4 fxo_shader_fxo_precise_5265 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz);
                r0.z = asuint((fxo_shader_fxo_precise_5265)).z;
                g_mip0UAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r0.zzzz);
                g_waterMip0UAV[asuint(asfloat(r0.xyyy)).xy] = asfloat(r0.zzzz);
            }
        }
    }
    else {
        if (fxo_selection0 == true) {
            uint4 r1 = 0u;

            r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
            r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
            if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                r0.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r0.y = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).yxzw)).y;
                precise float4 fxo_shader_fxo_precise_572 = (-asfloat(r0.yyyy)) + (1.0f).xxxx;
                r1.x = asuint((fxo_shader_fxo_precise_572)).x;
                precise float4 fxo_shader_fxo_precise_693 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
                r1.y = asuint((fxo_shader_fxo_precise_693)).y;
                precise float4 fxo_shader_fxo_precise_954 = mad(asfloat(r1.xxxx), asfloat(r1.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                r1.x = asuint((fxo_shader_fxo_precise_954)).x;
                precise float4 fxo_shader_fxo_precise_1167 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.xxxx);
                r0.xzw = asuint((fxo_shader_fxo_precise_1167)).xzw;
                g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.wwww);
                g_waterMip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xyzw);
            }
        }
        else {

            r0.xy = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xyxx) >= asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)) ? 0xffffffffu : 0u))).xy;
            r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
            if (asuint((asfloat(r0.xxxx)).x) == 0u) {
                r0.xy = asuint((asfloat(uint4(dispatchThreadID, 0u)).xyxx)).xy;
                r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r0.x = asuint((g_deviceDepthSRV.Load(asint(asfloat(r0.xyzw)).xyz).xyzw)).x;
                precise float4 fxo_shader_fxo_precise_572 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_572)).x;
                precise float4 fxo_shader_fxo_precise_693 = (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx) + float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz;
                r0.y = asuint((fxo_shader_fxo_precise_693)).y;
                precise float4 fxo_shader_fxo_precise_954 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_954)).x;
                precise float4 fxo_shader_fxo_precise_1167 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx);
                r0.x = asuint((fxo_shader_fxo_precise_1167)).x;
                g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
                g_waterMip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
            }
        }
    }
    return;
}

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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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
        ComputeShader = compile cs_5_0 fxo_entry8(g_considerHyperbolicWater, g_swizzleThreads, g_waterMipsCount);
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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

