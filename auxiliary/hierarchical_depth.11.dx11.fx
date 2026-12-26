// Decompiled by fxopack.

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
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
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
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz;
    output.texcoord1 = input.texcoord0;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool DebugLinearDepth)
{
    PS_OUTPUT output;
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

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    float4 deviceDepthSRVSample = g_deviceDepthSRV.Load(int3(int2(input.sv_position0.xy), 0));
    if (deviceDepthSRVSample.x - 0.0001 < 0.0)
    {
        discard;
    }
    output.sv_target0 = g_farNearPlane.z / lerp(g_farNearPlane.x, g_farNearPlane.z, 1.0 - deviceDepthSRVSample.x);
    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool SwizzleThreads)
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
        const uint4 fxo_dividend_65 = asuint(asfloat(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)));
        const uint4 fxo_divisor_65 = asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)));
        const uint4 fxo_safe_divisor_65 = max(fxo_divisor_65, 1u);
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)) >= asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s4 = ((uint4)(max(asuint(uint4(r0.z, r0.z, r0.z, r0.z)), asuint((1u).xxxx))));
        const uint4 fxo_dividend_88 = asuint(asfloat(uint4((fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 % fxo_safe_divisor_65).x, (fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 % fxo_safe_divisor_65).x, (fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 % fxo_safe_divisor_65).x, (fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 % fxo_safe_divisor_65).x)));
        const uint4 fxo_divisor_88 = asuint(asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
        const uint4 fxo_safe_divisor_88 = max(fxo_divisor_88, 1u);
        r0.x = (fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 / fxo_safe_divisor_65).x;
        r0.y = fxo_tmp_ssa_s3.y;
        r0.z = fxo_tmp_ssa_s4.z;
        r0.w = fxo_tmp_ssa_s2.w;
        r1.x = (fxo_divisor_65 == 0u ? 0xffffffffu : fxo_dividend_65 % fxo_safe_divisor_65).x;
        r2.x = (fxo_divisor_88 == 0u ? 0xffffffffu : fxo_dividend_88 / fxo_safe_divisor_88).x;
        r3.x = (fxo_divisor_88 == 0u ? 0xffffffffu : fxo_dividend_88 % fxo_safe_divisor_88).x;
        r4.x = (r1.xxxx >> ((5u).xxxx & 31u)).x;
        r4.y = ((r1.xxxx & (31u).xxxx)).y;
        r2.y = r3.xxxx.y;
        uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r2.xxyx) : asfloat(r4.xxyx)));
        r0.yz = fxo_tmp_ssa_s5.yz;
        r0.x = (r0.xxxx << ((5u).xxxx & 31u)).x;
        uint4 fxo_tmp_ssa_s6 = (((r0.yyyy * asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx)) + r0.xxxx));
        const uint4 fxo_dividend_149 = asuint(asfloat(uint4(asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x, asint((uint4(r0.z, r0.z, r0.z, r0.z) + uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x))).x)));
        const uint4 fxo_divisor_149 = asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).xxxx);
        const uint4 fxo_safe_divisor_149 = max(fxo_divisor_149, 1u);
        uint4 fxo_ssa_164_0 = ((uint4)((asuint(uint4(groupThreadID, 0u).xyxx) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u))) | ((asuint(uint4((fxo_divisor_149 == 0u ? 0xffffffffu : fxo_dividend_149 % fxo_safe_divisor_149).x, (fxo_divisor_149 == 0u ? 0xffffffffu : fxo_dividend_149 / fxo_safe_divisor_149).x, (fxo_divisor_149 == 0u ? 0xffffffffu : fxo_dividend_149 % fxo_safe_divisor_149).x, (fxo_divisor_149 == 0u ? 0xffffffffu : fxo_dividend_149 % fxo_safe_divisor_149).x)) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(28u, 28u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(28u, 28u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(4u, 4u, 0u, 0u)) & 31u)))));
        uint4 fxo_ssa_180_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_164_0.x, fxo_ssa_164_0.y, fxo_ssa_164_0.x, fxo_ssa_164_0.x)) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
        r0.xy = fxo_ssa_164_0.xy;
        r1.x = (asuint(uint4(fxo_ssa_180_0.y, fxo_ssa_180_0.y, fxo_ssa_180_0.y, fxo_ssa_180_0.y)) | asuint(uint4(fxo_ssa_180_0.x, fxo_ssa_180_0.x, fxo_ssa_180_0.x, fxo_ssa_180_0.x))).x;
        r1.y = fxo_ssa_180_0.y;
        if (asuint((r1.xxxx).x) == 0u) {
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.z = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).yzxw)).z;
            precise float4 fxo_tmp_precise_s7 = ((-asfloat(r0.zzzz)) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
            r0.z = fxo_tmp_ssa_s8.z;
            precise float4 fxo_tmp_expr_s9 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s10 = ((-fxo_tmp_expr_s9.xxxx) + fxo_tmp_expr_s9.zzzz);
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            r0.w = fxo_tmp_ssa_s11.w;
            precise float4 fxo_tmp_precise_s12 = mad(asfloat(r0.zzzz), asfloat(r0.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
            r0.z = fxo_tmp_ssa_s13.z;
            precise float4 fxo_tmp_precise_s14 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.zzzz));
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            r0.z = fxo_tmp_ssa_s15.z;
            g_mip0UAV[asuint(r0.xyyy).xy] = asfloat(r0.zzzz);
        }
    }
    else {

        uint4 fxo_tmp_ssa_s16 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xyxx) >= asuint(asuint(float4(asfloat(g_groupsCountX), asfloat(g_groupsCountY), asfloat(g_curMipWidth), asfloat(g_curMipHeight)).zwzz)))) ? 0xffffffffu : 0u)));
        r0.x = (asuint(uint4(fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s16.y)) | asuint(uint4(fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x))).x;
        r0.y = fxo_tmp_ssa_s16.y;
        if (asuint((r0.xxxx).x) == 0u) {
            r0.xy = uint4(dispatchThreadID, 0u).xyxx.xy;
            r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            r0.x = asuint((g_deviceDepthSRV.Load(asint(r0.xyzw).xyz).xyzw)).x;
            precise float4 fxo_tmp_precise_s17 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
            r0.x = fxo_tmp_ssa_s18.x;
            precise float4 fxo_tmp_expr_s19 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s20 = ((-fxo_tmp_expr_s19.xxxx) + fxo_tmp_expr_s19.zzzz);
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            r0.y = fxo_tmp_ssa_s21.y;
            precise float4 fxo_tmp_precise_s22 = mad(asfloat(r0.xxxx), asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
            uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
            r0.x = fxo_tmp_ssa_s23.x;
            precise float4 fxo_tmp_precise_s24 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r0.xxxx));
            uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
            r0.x = fxo_tmp_ssa_s25.x;
            g_mip0UAV[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
        }
    }
    return;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_debugLinearDepth);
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3();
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
        ComputeShader = compile cs_5_0 fxo_entry4(g_swizzleThreads);
    }
}

