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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer GPUParticlesPerSystem
{
    uint g_particleStride;
    uint g_systemGpuId;
    uint g_particleBufferCapacity;
    bool g_physicalBaseEffect;
    uint4x4 g_fieldOffsets;
};

ubuffer GPUParticlesPerFrame
{
    float g_particleSpeedFactor;
    float g_particleTime;
    float g_particleDeltaTime;
    uint g_physicsSimulationCount;
    float g_physicsAccumulatedDeltaTime;
    float g_physicsTickTime;
    bool g_sniperMode;
    float g_gpuParticlesPerFramepadding1;
};

ubuffer VTConstants
{
    float4x4 g_vtFrustum0IndirectionTexMat;
    float4x4 g_vtFrustum1IndirectionTexMat;
    float4 g_vtFrustum0Params;
    float4 g_vtFrustum1Params;
    float4 g_vtAtlas0Params;
    float4 g_vtAtlas1Params;
    float4 g_vtAtlas2Params;
    float4 g_vtSlowCacheAtlas0Params;
    float4 g_vtSlowCacheAtlas1Params;
    float4 g_vtSlowCacheAtlas2Params;
    float4 g_vtParams;
    float4 g_vtSpaceSize;
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

ubuffer GPUParticlesPerInstance
{
    float4 g_decayAmount < bool exposed = true; string groupName = "Decay"; string xName = "Decay from (Air)"; string yName = "Decay to (Air)"; string zName = "Decay from (Water)"; string wName = "Decay to (Water)"; > = float4(0.1, 0.2, 5.0, 8.0);
    float4 g_spaceBounds;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];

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
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer<uint> g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture2D g_waterDepthMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_waterDepthMapSampler = sampler_state
{
    Texture = g_waterDepthMap;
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

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxxx)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.z, fxo_tmp_ssa_s6.z)).x)).xxxx));
    uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx)));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x)).xxxx));
    r0.x = fxo_tmp_ssa_s8.x;
    r0.y = fxo_tmp_ssa_s4.y;
    r0.z = fxo_tmp_ssa_s6.z;
    r0.w = fxo_tmp_ssa_s7.w;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r1.w = fxo_tmp_ssa_s9.w;
    r2.x = asuint(((uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    r2.y = (r2.xxxx >> ((28u).xxxx & 31u)).y;
    r2.y = (asint((r2.yyyy + (4u).xxxx))).y;
    r2.y = (r2.xxxx >> (r2.yyyy & 31u)).y;
    uint4 fxo_tmp_expr_s10 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = (uint4(fxo_tmp_expr_s10.x, fxo_tmp_expr_s10.x, fxo_tmp_expr_s10.x, fxo_tmp_expr_s10.x) * asuint((5.638329e-29f).xxxx)).x;
    r2.y = (r2.xxxx >> ((22u).xxxx & 31u)).y;
    precise float4 fxo_tmp_precise_s11 = (asfloat(r1.xxzx) + (-float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w).xxyx));
    uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
    precise float4 fxo_tmp_expr_s13 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
    precise float4 fxo_tmp_precise_s14 = ((-fxo_tmp_expr_s13.xyxx) + fxo_tmp_expr_s13.zwzz);
    uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
    precise float4 fxo_tmp_precise_s16 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s15).x, asuint(fxo_tmp_ssa_s15).y, asuint(fxo_tmp_ssa_s15).x, asuint(fxo_tmp_ssa_s15).x))));
    uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
    uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s17).y;
    precise float4 fxo_tmp_precise_s19 = ((-asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    uint4 fxo_tmp_ssa_s21 = asuint((tex2Dlod(g_waterDepthMapSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
    uint4 fxo_tmp_ssa_s22 = asuint((max(asfloat(r1.xxxz), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy)));
    uint4 fxo_tmp_ssa_s23 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s22.z, fxo_tmp_ssa_s22.z, fxo_tmp_ssa_s22.z, fxo_tmp_ssa_s22.w)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzzw)));
    precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.z, fxo_tmp_ssa_s23.z, fxo_tmp_ssa_s23.z, fxo_tmp_ssa_s23.w)) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxxy));
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).w, asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).z)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx);
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    uint4 fxo_tmp_ssa_s28 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).x, asuint(fxo_tmp_ssa_s27).x)))));
    precise float4 fxo_tmp_precise_s29 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw);
    uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));
    precise float4 fxo_tmp_precise_s31 = (asfloat(uint4(asuint(fxo_tmp_ssa_s30).z, asuint(fxo_tmp_ssa_s30).z, asuint(fxo_tmp_ssa_s30).z, asuint(fxo_tmp_ssa_s30).w)) + float4(0.0f, 0.0f, -1.0f, -1.0f));
    uint4 fxo_tmp_ssa_s32 = asuint((fxo_tmp_precise_s31));
    uint4 fxo_tmp_ssa_s33 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    uint4 fxo_tmp_ssa_s34 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s32).z, asuint(fxo_tmp_ssa_s32).w, asuint(fxo_tmp_ssa_s32).z, asuint(fxo_tmp_ssa_s32).z)), asfloat(uint4(fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.x)))));
    precise float4 fxo_tmp_precise_s35 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).z, asuint(fxo_tmp_ssa_s25).w)), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy, (-asfloat(uint4(fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.y))));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    precise float4 fxo_tmp_precise_s37 = (asfloat(uint4(fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.y, fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    precise float4 fxo_tmp_precise_s39 = (asfloat(uint4(asuint(fxo_tmp_ssa_s38).x, asuint(fxo_tmp_ssa_s38).y, asuint(fxo_tmp_ssa_s38).x, asuint(fxo_tmp_ssa_s38).x)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    uint4 fxo_tmp_ssa_s41 = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).y, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
    uint fxo_tmp_expr_s44 = asuint(fxo_tmp_ssa_s43).y;
    uint4 fxo_tmp_ssa_s45 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s44, fxo_tmp_expr_s44, fxo_tmp_expr_s44, fxo_tmp_expr_s44)))));
    precise float4 fxo_tmp_precise_s46 = (asfloat(uint4(fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y)) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
    uint fxo_tmp_expr_s48 = asuint(fxo_tmp_ssa_s47).y;
    precise float4 fxo_tmp_precise_s49 = ((-asfloat(uint4(fxo_tmp_expr_s48, fxo_tmp_expr_s48, fxo_tmp_expr_s48, fxo_tmp_expr_s48))) + asfloat(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x)));
    uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
    uint fxo_tmp_expr_s51 = asuint(fxo_tmp_ssa_s50).x;
    uint4 fxo_tmp_ssa_s52 = asuint((floor(asfloat(uint4(fxo_tmp_expr_s51, fxo_tmp_expr_s51, fxo_tmp_expr_s51, fxo_tmp_expr_s51)))));
    precise float4 fxo_tmp_precise_s53 = mad(asfloat(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
    uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
    precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
    precise float4 fxo_tmp_precise_s57 = (asfloat(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).x)) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx);
    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
    precise float4 fxo_tmp_precise_s59 = (asfloat(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s45.y)) + float4(0.0f, 0.0f, 1.0f, 1.0f));
    uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
    precise float4 fxo_tmp_precise_s61 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).w)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
    uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
    precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).z, asuint(fxo_tmp_ssa_s62).w)) + float4(0.0f, 0.0f, -0.5f, -0.5f));
    uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
    precise float4 fxo_tmp_precise_s65 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).w)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy, (-asfloat(uint4(asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).y))));
    uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
    precise float4 fxo_tmp_precise_s67 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s66).z, asuint(fxo_tmp_ssa_s66).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).y)));
    uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
    uint4 fxo_tmp_ssa_s69 = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).w, asuint(fxo_tmp_ssa_s68).z, asuint(fxo_tmp_ssa_s68).z)).xy, 0.0f, (0.0f).xxxx.x)).yzxw));
    uint4 fxo_tmp_ssa_s70 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.z, fxo_tmp_ssa_s69.z)) < asfloat(uint4(fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y)))) ? 0xffffffffu : 0u)));
    precise float4 fxo_tmp_precise_s71 = mad(asfloat(r0.wwww), (-0.5f).xxxx, asfloat(r1.yyyy));
    uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
    uint fxo_tmp_expr_s73 = asuint(fxo_tmp_ssa_s72).w;
    uint4 fxo_tmp_ssa_s74 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = fxo_tmp_ssa_s74.x;
    r2.y = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s73, fxo_tmp_expr_s73, fxo_tmp_expr_s73, fxo_tmp_expr_s73)) < asfloat(uint4(fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y)))) ? 0xffffffffu : 0u)).y;
    r2.z = fxo_tmp_ssa_s70.z;
    r2.w = asuint(fxo_tmp_ssa_s72).w;
    r3.xy = asuint(fxo_tmp_ssa_s58).xy;
    r3.zw = asuint(fxo_tmp_ssa_s66).zw;
    r4.x = fxo_tmp_ssa_s52.x;
    r4.y = fxo_tmp_ssa_s45.y;
    r2.y = ((r2.yyyy & r2.zzzz)).y;
    uint4 fxo_tmp_ssa_s75 = asuint((asuint(asfloat(r2.yyyy)) != 0u ? float4(g_decayAmount.x, g_decayAmount.y, g_decayAmount.z, g_decayAmount.w).zzwz : float4(g_decayAmount.x, g_decayAmount.y, g_decayAmount.z, g_decayAmount.w).xxyx));
    uint4 fxo_tmp_ssa_s76 = ((uint4(r2.x, r2.x, r2.x, r2.x) * (747796405u).xxxx) + (2891336453u).xxxx);
    r2.x = asuint(fxo_tmp_ssa_s76).x;
    r2.yz = fxo_tmp_ssa_s75.yz;
    r2.w = (r2.xxxx >> ((28u).xxxx & 31u)).w;
    r2.w = (asint((r2.wwww + (4u).xxxx))).w;
    r2.w = (r2.xxxx >> (r2.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s77 = (asuint(r2.xxxx) ^ asuint(r2.wwww));
    r2.x = (uint4(fxo_tmp_expr_s77.x, fxo_tmp_expr_s77.x, fxo_tmp_expr_s77.x, fxo_tmp_expr_s77.x) * asuint((5.638329e-29f).xxxx)).x;
    r2.w = (r2.xxxx >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s78 = (asuint(r2.xxxx) ^ asuint(r2.wwww));
    r2.x = fxo_tmp_ssa_s78.x;
    r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s79 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
    precise float4 fxo_tmp_precise_s81 = ((-asfloat(uint4(r2.y, r2.y, r2.y, r2.y))) + asfloat(uint4(r2.z, r2.z, r2.z, r2.z)));
    uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
    uint fxo_tmp_expr_s83 = asuint(fxo_tmp_ssa_s80).x;
    uint fxo_tmp_expr_s84 = asuint(fxo_tmp_ssa_s82).z;
    precise float4 fxo_tmp_precise_s85 = mad(asfloat(uint4(fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83, fxo_tmp_expr_s83)), asfloat(uint4(fxo_tmp_expr_s84, fxo_tmp_expr_s84, fxo_tmp_expr_s84, fxo_tmp_expr_s84)), asfloat(uint4(r2.y, r2.y, r2.y, r2.y)));
    uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
    precise float4 fxo_tmp_precise_s87 = mad((-float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz), asfloat(uint4(asuint(fxo_tmp_ssa_s86).x, asuint(fxo_tmp_ssa_s86).x, asuint(fxo_tmp_ssa_s86).x, asuint(fxo_tmp_ssa_s86).x)), asfloat(r1.wwww));
    uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
    g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(uint4(r1.x, r1.y, r1.z, r1.x)).x);
    g_particles.Store(asuint(r0.yyyy).x + 4u, asuint(uint4(r1.x, r1.y, r1.z, r1.x)).y);
    g_particles.Store(asuint(r0.yyyy).x + 8u, asuint(uint4(r1.x, r1.y, r1.z, r1.x)).z);
    g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r0.wwww).x);
    g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(uint4(asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w, asuint(fxo_tmp_ssa_s88).w)).x);
    r1.w = asuint(fxo_tmp_ssa_s88).w;
    r2.x = asuint(fxo_tmp_ssa_s86).x;
    r2.z = asuint(fxo_tmp_ssa_s82).z;
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 4161; int externalAttributes = 4; int dispatchOrderAttribute = 4; >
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

