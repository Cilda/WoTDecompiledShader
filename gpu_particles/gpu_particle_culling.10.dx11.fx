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

ubuffer GPUParticlesCulling
{
    float4 g_frustumPlanes[6];
    uint g_hiZWidth;
    uint g_hiZHeight;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float g_defaultParticleRadius < bool exposed = true; string name = "Particle Radius"; string desc = "Used as particle radius if 'Use particle size' option is disabled"; string groupName = "Common"; > = 1.0;
bool g_useSizeTimeline;
float g_sizeOverLifetime;
float4 g_meshParams;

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
Texture2D g_hiZMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWStructuredBuffer<uint> g_visibleList;

SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxxx)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzw));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s7 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z)).x)).xxxx));
    uint4 fxo_tmp_ssa_s9 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y, fxo_tmp_ssa_s6.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)) : float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, g_defaultParticleRadius, asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).zzzz));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.y = fxo_tmp_ssa_s9.y;
    r0.z = fxo_tmp_ssa_s8.z;
    r1.xyzw = fxo_tmp_ssa_s5.xyzw;
    if (asuint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, g_defaultParticleRadius, asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        r0.z = ((r1.wwww & (1048575u).xxxx)).z;
        r0.z = asuint((float4(r0.zzzz))).z;
        r0.w = (r1.wwww >> ((20u).xxxx & 31u)).w;
        r0.w = asuint((float4(r0.wwww))).w;
        precise float4 fxo_tmp_precise_s41 = (asfloat(r0.zzzw) * float4(0.0f, 0.0f, 9.5367526e-05f, 0.024420027f));
        uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
        r0.zw = fxo_tmp_ssa_s42.zw;
        r0.w = asuint(((1.0f / asfloat(r0.wwww)))).w;
        precise float4 fxo_tmp_precise_s43 = saturate((asfloat(r0.wwww) * asfloat(r0.zzzz)));
        uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
        r0.z = fxo_tmp_ssa_s44.z;
        precise float4 fxo_tmp_precise_s45 = ((-asfloat(r0.zzzz)) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
        r0.z = fxo_tmp_ssa_s46.z;
        precise float4 fxo_tmp_precise_s47 = mad(asfloat(r0.zzzz), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
        r2.x = fxo_tmp_ssa_s48.x;
        r2.y = asuint(((0.5f).xxxx)).y;
        r2.z = asuint((float4(g_sizeOverLifetime, 0.0f, 0.0f, 0.0f).xxxx)).z;
        r0.z = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).yzxw)).z;
        precise float4 fxo_tmp_precise_s49 = (asfloat(r0.zzzz) * asfloat(r0.yyyy));
        uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
        r0.y = fxo_tmp_ssa_s50.y;
    }
    precise float4 fxo_tmp_precise_s10 = (asfloat(r0.yyyy) * float4(g_meshParams.x, g_meshParams.y, g_meshParams.z, g_meshParams.w).wwww);
    uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
    precise float4 fxo_tmp_precise_s12 = mad((-float4(g_meshParams.x, g_meshParams.y, g_meshParams.z, g_meshParams.w).xyzx), asfloat(r0.yyyy), asfloat(r1.xyzx));
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint4 fxo_tmp_ssa_s14 = asuint((dot(float4(g_frustumPlanes[0].x, g_frustumPlanes[0].y, g_frustumPlanes[0].z, g_frustumPlanes[0].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s13).x, asuint(fxo_tmp_ssa_s13).y, asuint(fxo_tmp_ssa_s13).z, asuint(fxo_tmp_ssa_s13).x)).xyz).xxxx));
    precise float4 fxo_tmp_precise_s15 = (asfloat(uint4(fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s14.z)) + float4(g_frustumPlanes[0].x, g_frustumPlanes[0].y, g_frustumPlanes[0].z, g_frustumPlanes[0].w).wwww);
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    uint4 fxo_tmp_ssa_s17 = asuint((dot(float4(g_frustumPlanes[1].x, g_frustumPlanes[1].y, g_frustumPlanes[1].z, g_frustumPlanes[1].w).xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s13).x, asuint(fxo_tmp_ssa_s13).y, asuint(fxo_tmp_ssa_s13).z, asuint(fxo_tmp_ssa_s13).x)).xyz).xxxx));
    precise float4 fxo_tmp_precise_s18 = (asfloat(uint4(fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w)) + float4(g_frustumPlanes[1].x, g_frustumPlanes[1].y, g_frustumPlanes[1].z, g_frustumPlanes[1].w).wwww);
    uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
    uint fxo_tmp_expr_s20 = asuint(fxo_tmp_ssa_s11).w;
    uint4 fxo_tmp_ssa_s21 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s19).w)) >= (-asfloat(uint4(fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20))))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_tmp_ssa_s21.zw;
    r1.xyz = asuint(fxo_tmp_ssa_s13).xyz;
    r2.w = asuint(fxo_tmp_ssa_s11).w;
    r0.z = ((r0.wwww & r0.zzzz)).z;
    precise float4 fxo_tmp_expr_s22 = float4(g_frustumPlanes[2].x, g_frustumPlanes[2].y, g_frustumPlanes[2].z, g_frustumPlanes[2].w);
    precise float4 fxo_tmp_expr_s23 = dot(fxo_tmp_expr_s22.xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx;
    precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_expr_s23).w, asuint(fxo_tmp_expr_s23).w, asuint(fxo_tmp_expr_s23).w, asuint(fxo_tmp_expr_s23).w)) + fxo_tmp_expr_s22.wwww);
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    uint fxo_tmp_expr_s26 = asuint(fxo_tmp_ssa_s25).w;
    r0.w = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26)) >= (-asfloat(r2.wwww)))) ? 0xffffffffu : 0u)).w;
    r0.z = ((r0.wwww & r0.zzzz)).z;
    precise float4 fxo_tmp_expr_s27 = float4(g_frustumPlanes[3].x, g_frustumPlanes[3].y, g_frustumPlanes[3].z, g_frustumPlanes[3].w);
    precise float4 fxo_tmp_expr_s28 = dot(fxo_tmp_expr_s27.xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx;
    precise float4 fxo_tmp_precise_s29 = (asfloat(uint4(asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).w)) + fxo_tmp_expr_s27.wwww);
    uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));
    uint fxo_tmp_expr_s31 = asuint(fxo_tmp_ssa_s30).w;
    r0.w = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s31, fxo_tmp_expr_s31, fxo_tmp_expr_s31, fxo_tmp_expr_s31)) >= (-asfloat(r2.wwww)))) ? 0xffffffffu : 0u)).w;
    r0.z = ((r0.wwww & r0.zzzz)).z;
    precise float4 fxo_tmp_expr_s32 = float4(g_frustumPlanes[4].x, g_frustumPlanes[4].y, g_frustumPlanes[4].z, g_frustumPlanes[4].w);
    precise float4 fxo_tmp_expr_s33 = dot(fxo_tmp_expr_s32.xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx;
    precise float4 fxo_tmp_precise_s34 = (asfloat(uint4(asuint(fxo_tmp_expr_s33).w, asuint(fxo_tmp_expr_s33).w, asuint(fxo_tmp_expr_s33).w, asuint(fxo_tmp_expr_s33).w)) + fxo_tmp_expr_s32.wwww);
    uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
    uint fxo_tmp_expr_s36 = asuint(fxo_tmp_ssa_s35).w;
    r0.w = asuint(asfloat(((asfloat(uint4(fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36, fxo_tmp_expr_s36)) >= (-asfloat(r2.wwww)))) ? 0xffffffffu : 0u)).w;
    r0.z = ((r0.wwww & r0.zzzz)).z;
    precise float4 fxo_tmp_expr_s37 = float4(g_frustumPlanes[5].x, g_frustumPlanes[5].y, g_frustumPlanes[5].z, g_frustumPlanes[5].w);
    precise float4 fxo_tmp_expr_s38 = dot(fxo_tmp_expr_s37.xyzx.xyz, asfloat(r1.xyzx).xyz).xxxx;
    precise float4 fxo_tmp_precise_s39 = (asfloat(uint4(asuint(fxo_tmp_expr_s38).w, asuint(fxo_tmp_expr_s38).w, asuint(fxo_tmp_expr_s38).w, asuint(fxo_tmp_expr_s38).w)) + fxo_tmp_expr_s37.wwww);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    r0.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w)) >= (-asfloat(r2.wwww)))) ? 0xffffffffu : 0u)).w;
    r0.z = ((r0.wwww & r0.zzzz)).z;
    if (asuint((r0.zzzz).x) != 0u) {
        precise float4 fxo_tmp_precise_s51 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).xzyz);
        r3.xyzw = asuint((fxo_tmp_precise_s51)).xyzw;
        precise float4 fxo_tmp_precise_s52 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).xzyz, asfloat(r3));
        r3.xyzw = asuint((fxo_tmp_precise_s52)).xyzw;
        precise float4 fxo_tmp_precise_s53 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).xzyz, asfloat(r3));
        r1.xyzw = asuint((fxo_tmp_precise_s53)).xyzw;
        precise float4 fxo_tmp_precise_s54 = (asfloat(r1) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).xzyz);
        r1.xyzw = asuint((fxo_tmp_precise_s54)).xyzw;
        precise float4 fxo_tmp_precise_s55 = mad(float4(g_meshParams.x, g_meshParams.y, g_meshParams.z, g_meshParams.w).wwww, asfloat(r0.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
        uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
        r0.w = fxo_tmp_ssa_s56.w;
        r0.w = asuint((asfloat(((asfloat(r1.wwww) >= asfloat(r0.wwww))) ? 0xffffffffu : 0u))).w;
        if (asuint((r0.wwww).x) != 0u) {
            r0.w = asuint((dot((-asfloat(r1.xyxx)).xy, (-asfloat(r1.xyxx)).xy).xxxx)).w;
            precise float4 fxo_tmp_precise_s57 = mad((-asfloat(r2.wwww)), asfloat(r2.wwww), asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
            r0.w = fxo_tmp_ssa_s58.w;
            r2.y = asuint((sqrt(asfloat(r0.wwww)))).y;
            r2.z = asuint(((-asfloat(r2.wwww)))).z;
            r0.w = asuint((dot((-asfloat(r1.xyxx)).xy, asfloat(r2.yzyy).xy).xxxx)).w;
            r3.x = asuint((dot((-asfloat(r1.yxyy)).xy, asfloat(r2.ywyy).xy).xxxx)).x;
            r3.y = asuint((dot((-asfloat(r1.xyxx)).xy, asfloat(r2.ywyy).xy).xxxx)).y;
            r1.x = asuint((dot((-asfloat(r1.yxyy)).xy, asfloat(r2.yzyy).xy).xxxx)).x;
            r1.y = asuint((dot((-asfloat(r1.zwzz)).xy, (-asfloat(r1.zwzz)).xy).xxxx)).y;
            precise float4 fxo_tmp_precise_s59 = mad((-asfloat(r2.wwww)), asfloat(r2.wwww), asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
            r1.y = fxo_tmp_ssa_s60.y;
            r2.x = asuint((sqrt(asfloat(r1.yyyy)))).x;
            r1.y = asuint((dot((-asfloat(r1.zwzz)).xy, asfloat(r2.xzxx).xy).xxxx)).y;
            r2.y = asuint((dot((-asfloat(r1.wzww)).xy, asfloat(r2.xwxx).xy).xxxx)).y;
            r2.w = asuint((dot((-asfloat(r1.zwzz)).xy, asfloat(r2.xwxx).xy).xxxx)).w;
            r1.z = asuint((dot((-asfloat(r1.wzww)).xy, asfloat(r2.xzxx).xy).xxxx)).z;
            precise float4 fxo_tmp_precise_s61 = (asfloat(r0.wwww) / asfloat(r3.xxxx));
            uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
            r0.w = fxo_tmp_ssa_s62.w;
            precise float4 fxo_precise_626 = (asfloat(r0.wwww) * float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).xxxx);
            uint4 fxo_ssa_626_0 = asuint((fxo_precise_626));
            r4.x = fxo_ssa_626_0.x;
            precise float4 fxo_tmp_precise_s65 = (asfloat(r1.yyyy) / asfloat(r2.yyyy));
            uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
            r0.w = fxo_tmp_ssa_s66.w;
            precise float4 fxo_precise_641 = (asfloat(r0.wwww) * float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).yyyy);
            uint4 fxo_ssa_641_0 = asuint((fxo_precise_641));
            r4.w = fxo_ssa_641_0.w;
            precise float4 fxo_tmp_precise_s69 = (asfloat(r3.yyyy) / asfloat(r1.xxxx));
            uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
            r0.w = fxo_tmp_ssa_s70.w;
            precise float4 fxo_precise_656 = (asfloat(r0.wwww) * float4(g_jitteredProjMat[0][0], g_jitteredProjMat[0][1], g_jitteredProjMat[0][2], g_jitteredProjMat[0][3]).xxxx);
            uint4 fxo_ssa_656_0 = asuint((fxo_precise_656));
            r4.z = fxo_ssa_656_0.z;
            precise float4 fxo_tmp_precise_s71 = (asfloat(r2.wwww) / asfloat(r1.zzzz));
            uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
            r0.w = fxo_tmp_ssa_s72.w;
            precise float4 fxo_precise_671 = (asfloat(r0.wwww) * float4(g_jitteredProjMat[1][0], g_jitteredProjMat[1][1], g_jitteredProjMat[1][2], g_jitteredProjMat[1][3]).yyyy);
            uint4 fxo_ssa_671_0 = asuint((fxo_precise_671));
            r4.y = fxo_ssa_671_0.y;
            precise float4 fxo_tmp_precise_s73 = saturate(mad(asfloat(r4), float4(0.5f, -0.5f, 0.5f, -0.5f), float4(0.5f, 0.5f, 0.5f, 0.5f)));
            r2.xyzw = asuint((fxo_tmp_precise_s73)).xyzw;
            r3.xyzw = asuint((float4(asuint(float4(asfloat(g_hiZWidth), asfloat(g_hiZHeight), 0.0f, 0.0f).xyxy)))).xyzw;
            precise float4 fxo_tmp_precise_s74 = ((-asfloat(r2.xyxx)) + asfloat(r2.zwzz));
            uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
            r1.xy = fxo_tmp_ssa_s75.xy;
            precise float4 fxo_tmp_precise_s76 = (asfloat(r3.xyxx) * asfloat(r1.xyxx));
            uint4 fxo_tmp_ssa_s77 = asuint((fxo_tmp_precise_s76));
            r1.xy = fxo_tmp_ssa_s77.xy;
            r0.w = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).w;
            r0.w = asuint((max(asfloat(r0.wwww), (1.0f).xxxx))).w;
            r0.w = asuint((log2(asfloat(r0.wwww)))).w;
            r0.w = asuint((ceil(asfloat(r0.wwww)))).w;
            r0.w = asuint((asfloat(int4(asfloat(r0.wwww))))).w;
            r4.zw = ((uint4)(asuint(min(asint(r0.wwww), asint(uint4(0u, 0u, 7u, 7u)))))).zw;
            r0.w = ((1u).xxxx << (r4.wwww & 31u)).w;
            r0.w = asuint((float4(r0.wwww))).w;
            precise float4 fxo_tmp_precise_s78 = (asfloat(r3) / asfloat(r0.wwww));
            r3.xyzw = asuint((fxo_tmp_precise_s78)).xyzw;
            r3.xyzw = asuint((max(asfloat(r3), float4(1.0f, 1.0f, 1.0f, 1.0f)))).xyzw;
            r5.xyzw = asuint((asfloat(int4(asfloat(r3.zwzw))))).xyzw;
            r3.xyzw = asuint((trunc(asfloat(r3)))).xyzw;
            precise float4 fxo_tmp_precise_s79 = (asfloat(r2) * asfloat(r3));
            r2.xyzw = asuint((fxo_tmp_precise_s79)).xyzw;
            r2.xyzw = asuint((floor(asfloat(r2)))).xyzw;
            r2.xyzw = asuint((asfloat(int4(asfloat(r2))))).xyzw;
            r3.xyzw = (asint((r5 + uint4(4294967294u, 4294967294u, 4294967295u, 4294967295u)))).xyzw;
            r1.xy = ((uint4)(asuint(max(asint(r3.xyxx), asint(uint4(0u, 0u, 0u, 0u)))))).xy;
            r2.xy = ((uint4)(asuint(max(asint(r2.xyxx), asint(uint4(0u, 0u, 0u, 0u)))))).xy;
            r4.xy = ((uint4)(asuint(min(asint(r1.xyxx), asint(r2.xyxx))))).xy;
            r1.xy = ((uint4)(asuint(max(asint(r2.zwzz), asint(r4.xyxx))))).xy;
            r1.xy = ((uint4)(asuint(min(asint(r3.zwzz), asint(r1.xyxx))))).xy;
            r2.xyzw = (asint((r4.xyxy + uint4(1u, 1u, 1u, 0u)))).xyzw;
            r1.xy = asuint((asfloat(((asint(r2.xyxx) >= asint(r1.xyxx))) ? 0xffffffffu : 0u))).xy;
            r0.w = ((r1.yyyy & r1.xxxx)).w;
            r1.x = asuint((g_hiZMap.Load(asint(r4.xyzw).xyz).xyzw)).x;
            r3.xy = r2.zwzz.xy;
            r3.zw = r4.wwww.zw;
            r1.y = asuint((g_hiZMap.Load(asint(r3.xyzw).xyz).yxzw)).y;
            r4.xy = (asint((r4.xyxx + uint4(0u, 1u, 0u, 0u)))).xy;
            r4.zw = r3.wwww.zw;
            r1.z = asuint((g_hiZMap.Load(asint(r4.xyzw).xyz).yzxw)).z;
            r2.zw = r4.wwww.zw;
            r2.x = asuint((g_hiZMap.Load(asint(r2.xyzw).xyz).xyzw)).x;
            r1.z = asuint((min(asfloat(r1.zzzz), asfloat(r2.xxxx)))).z;
            r1.y = asuint((min(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
            r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
            precise float4 fxo_tmp_precise_s80 = mad((-float4(g_meshParams.x, g_meshParams.y, g_meshParams.z, g_meshParams.w).wwww), asfloat(r0.yyyy), asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
            r0.y = fxo_tmp_ssa_s81.y;
            precise float4 fxo_tmp_precise_s82 = (asfloat(r0.yyyy) + (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx));
            uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
            r1.y = fxo_tmp_ssa_s83.y;
            precise float4 fxo_tmp_precise_s84 = (asfloat(r1.yyyy) * (-float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz));
            uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
            r1.y = fxo_tmp_ssa_s85.y;
            precise float4 fxo_tmp_expr_s86 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            precise float4 fxo_tmp_precise_s87 = ((-fxo_tmp_expr_s86.zzzz) + fxo_tmp_expr_s86.xxxx);
            uint4 fxo_tmp_ssa_s88 = asuint((fxo_tmp_precise_s87));
            r1.z = fxo_tmp_ssa_s88.z;
            precise float4 fxo_tmp_precise_s89 = (asfloat(r0.yyyy) * asfloat(r1.zzzz));
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            r0.y = fxo_tmp_ssa_s90.y;
            r0.y = asuint(((1.0f / asfloat(r0.yyyy)))).y;
            precise float4 fxo_tmp_precise_s91 = (asfloat(r0.yyyy) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
            r0.y = fxo_tmp_ssa_s92.y;
            r0.w = ((uint4)(~asuint(r0.wwww))).w;
            r0.y = asuint((asfloat(((asfloat(r0.yyyy) >= asfloat(r1.xxxx))) ? 0xffffffffu : 0u))).y;
            r0.z = ((uint4)((asuint(r0.yyyy) | asuint(r0.wwww)))).z;
        }
        if (asuint((r0.zzzz).x) != 0u) {
            r0.y = ((uint4)((asuint((16u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).y;
            uint fxo_atomic_previous_1065;
            g_counters.InterlockedAdd(asuint(r0.yyyy).x, asuint((1u).xxxx).x, fxo_atomic_previous_1065);
            r1.x = (fxo_atomic_previous_1065.xxxx).x;
            g_visibleList[asuint(r1.xxxx).x] = asuint(r0.xxxx).x;
        }
    }
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 1; int externalAttributes = 0; int dispatchOrderAttribute = 0; >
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

