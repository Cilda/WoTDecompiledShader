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

ubuffer GPUParticlesPerInstance
{
    float3 g_forceFrom < bool exposed = true; string groupName = "External force"; string xyzName = "Force from (in world coordinates)"; >;
    float3 g_forceTo < bool exposed = true; string groupName = "External force"; string xyzName = "Force to (in world coordinates)"; >;
    bool g_useForceTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for force"; string control = "CheckBox"; >;
    float g_forceOverLifetime < string groupName = "Curves & gradients"; string name = "Force coefficient over lifetime"; bool curveSlice = true; string curveSwitch = "g_useForceTimeline"; >;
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
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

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

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xzyx)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.w = fxo_tmp_ssa_s7.w;
    r1.xyz = fxo_tmp_ssa_s4.xyz;
    r2.xyz = fxo_tmp_ssa_s5.xyz;
    r3.xyz = fxo_tmp_ssa_s6.xyz;
    r1.w = ((r0.wwww & (1048575u).xxxx)).w;
    uint4 fxo_tmp_ssa_s8 = asuint((float4(r1.wwww)));
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)) * (9.5367526e-05f).xxxx);
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    r1.w = asuint(fxo_tmp_ssa_s10).w;
    r2.w = (r0.wwww >> ((20u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s11 = asuint((float4(r2.wwww)));
    precise float4 fxo_tmp_precise_s12 = (asfloat(uint4(fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w)) * (0.024420027f).xxxx);
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint4 fxo_tmp_ssa_s14 = asuint((float4(asuint(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).wwww))));
    precise float4 fxo_tmp_precise_s15 = (asfloat(uint4(fxo_tmp_ssa_s14.w, fxo_tmp_ssa_s14.w, fxo_tmp_ssa_s14.w, fxo_tmp_ssa_s14.w)) * float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).yyyy);
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    uint fxo_tmp_expr_s17 = asuint(fxo_tmp_ssa_s16).w;
    uint4 fxo_tmp_ssa_s18 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(fxo_tmp_expr_s17, fxo_tmp_expr_s17, fxo_tmp_expr_s17, fxo_tmp_expr_s17)) : float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz));
    uint fxo_tmp_expr_s19 = asuint(fxo_tmp_ssa_s13).w;
    uint4 fxo_tmp_ssa_s20 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19, fxo_tmp_expr_s19)))));
    precise float4 fxo_tmp_precise_s21 = saturate((asfloat(r1.wwww) * asfloat(uint4(fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w))));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    uint fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s22).w;
    precise float4 fxo_tmp_precise_s24 = ((-asfloat(uint4(fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    uint fxo_tmp_expr_s26 = asuint(fxo_tmp_ssa_s25).w;
    precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26)), (0.984375f).xxxx, (0.0078125f).xxxx);
    uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
    uint4 fxo_tmp_ssa_s29 = asuint(((0.5f).xxxx));
    uint4 fxo_tmp_ssa_s30 = asuint((float4(g_forceOverLifetime, 0.0f, 0.0f, 0.0f).xxxx));
    uint4 fxo_tmp_ssa_s31 = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s28).x, fxo_tmp_ssa_s29.y, fxo_tmp_ssa_s30.z, asuint(fxo_tmp_ssa_s28).x)).xyz, (0.0f).xxxx.x).yzwx));
    uint4 fxo_tmp_ssa_s32 = asuint((asuint(float4(g_forceTo.x, g_forceTo.y, g_forceTo.z, asfloat((g_useForceTimeline) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w)) : (1.0f).xxxx));
    r1.w = fxo_tmp_ssa_s32.w;
    r2.w = fxo_tmp_ssa_s20.w;
    r3.w = fxo_tmp_ssa_s18.w;
    r4.x = asuint(fxo_tmp_ssa_s28).x;
    r4.y = fxo_tmp_ssa_s29.y;
    r4.z = fxo_tmp_ssa_s30.z;
    r0.yz = (asint((r0.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_4 = (r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 0u));
    int4 fxo_expr_5 = (fxo_expr_4 + uint4(1013904223u, 1013904223u, 1013904223u, 0u));
    uint4 fxo_ssa_271_0 = (((uint4(fxo_expr_5.y, fxo_expr_5.y, fxo_expr_5.y, fxo_expr_5.y) * uint4(fxo_expr_5.z, fxo_expr_5.z, fxo_expr_5.z, fxo_expr_5.z)) + uint4(fxo_expr_5.x, fxo_expr_5.x, fxo_expr_5.x, fxo_expr_5.x)));
    int4 fxo_expr_6 = (r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 0u));
    int4 fxo_expr_7 = (fxo_expr_6 + uint4(1013904223u, 1013904223u, 1013904223u, 0u));
    uint4 fxo_ssa_280_0 = (((uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) * uint4(fxo_ssa_271_0.x, fxo_ssa_271_0.x, fxo_ssa_271_0.x, fxo_ssa_271_0.x)) + uint4(fxo_expr_7.y, fxo_expr_7.y, fxo_expr_7.y, fxo_expr_7.y)));
    int4 fxo_expr_8 = (r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 0u));
    int4 fxo_expr_9 = (fxo_expr_8 + uint4(1013904223u, 1013904223u, 1013904223u, 0u));
    uint4 fxo_ssa_289_0 = (((uint4(fxo_ssa_271_0.x, fxo_ssa_271_0.x, fxo_ssa_271_0.x, fxo_ssa_271_0.x) * uint4(fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y, fxo_ssa_280_0.y)) + uint4(fxo_expr_9.z, fxo_expr_9.z, fxo_expr_9.z, fxo_expr_9.z)));
    uint4 fxo_tmp_ssa_s38 = ((r0.xyzx * uint4(1664525u, 1664525u, 1664525u, 0u)) + uint4(1013904223u, 1013904223u, 1013904223u, 0u));
    r0.xyz = asuint(fxo_tmp_ssa_s38).xyz;
    r4.x = fxo_ssa_271_0.x;
    r4.y = fxo_ssa_280_0.y;
    r4.z = fxo_ssa_289_0.z;
    r0.xyz = (r4.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
    uint4 fxo_tmp_expr_s39 = asuint(r0.xyzx);
    uint4 fxo_tmp_expr_s40 = asuint(r4.xyzx);
    uint4 fxo_tmp_expr_s41 = (fxo_tmp_expr_s39 ^ fxo_tmp_expr_s40);
    uint4 fxo_tmp_ssa_s42 = (((uint4(fxo_tmp_expr_s41.y, fxo_tmp_expr_s41.y, fxo_tmp_expr_s41.y, fxo_tmp_expr_s41.y) * uint4(fxo_tmp_expr_s41.z, fxo_tmp_expr_s41.z, fxo_tmp_expr_s41.z, fxo_tmp_expr_s41.z)) + uint4(fxo_tmp_expr_s41.x, fxo_tmp_expr_s41.x, fxo_tmp_expr_s41.x, fxo_tmp_expr_s41.x)));
    uint4 fxo_expr_13 = (asuint(r0.xyzx) ^ asuint(r4.xyzx));
    uint4 fxo_ssa_324_0 = (((uint4(fxo_expr_13.z, fxo_expr_13.z, fxo_expr_13.z, fxo_expr_13.z) * uint4(fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x)) + uint4(fxo_expr_13.y, fxo_expr_13.y, fxo_expr_13.y, fxo_expr_13.y)));
    uint4 fxo_expr_14 = (asuint(r0.xyzx) ^ asuint(r4.xyzx));
    uint4 fxo_ssa_333_0 = (((uint4(fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.x) * uint4(fxo_ssa_324_0.y, fxo_ssa_324_0.y, fxo_ssa_324_0.y, fxo_ssa_324_0.y)) + uint4(fxo_expr_14.z, fxo_expr_14.z, fxo_expr_14.z, fxo_expr_14.z)));
    uint4 fxo_tmp_ssa_s46 = (asuint(r0.xyzx) ^ asuint(r4.xyzx));
    r0.xyz = fxo_tmp_ssa_s46.xyz;
    r4.x = fxo_tmp_ssa_s42.x;
    r4.y = fxo_ssa_324_0.y;
    r4.z = fxo_ssa_333_0.z;
    r0.xyz = (r4.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
    r0.xyz = (asint((r0.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
    precise float4 fxo_tmp_precise_s47 = (asfloat(r0.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
    precise float4 fxo_tmp_precise_s49 = ((-float4(g_forceFrom.x, g_forceFrom.y, g_forceFrom.z, 0.0f).xyzx) + float4(g_forceTo.x, g_forceTo.y, g_forceTo.z, asfloat((g_useForceTimeline) ? 0xffffffffu : 0u)).xyzx);
    uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
    precise float4 fxo_tmp_precise_s51 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s48).x, asuint(fxo_tmp_ssa_s48).y, asuint(fxo_tmp_ssa_s48).z, asuint(fxo_tmp_ssa_s48).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s50).x, asuint(fxo_tmp_ssa_s50).y, asuint(fxo_tmp_ssa_s50).z, asuint(fxo_tmp_ssa_s50).x)), float4(g_forceFrom.x, g_forceFrom.y, g_forceFrom.z, 0.0f).xyzx);
    uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
    precise float4 fxo_tmp_precise_s53 = (asfloat(uint4(asuint(fxo_tmp_ssa_s52).x, asuint(fxo_tmp_ssa_s52).y, asuint(fxo_tmp_ssa_s52).z, asuint(fxo_tmp_ssa_s52).x)) * asfloat(r1.wwww));
    uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
    precise float4 fxo_tmp_precise_s55 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s54).x, asuint(fxo_tmp_ssa_s54).y, asuint(fxo_tmp_ssa_s54).z, asuint(fxo_tmp_ssa_s54).x)), asfloat(r3.wwww), asfloat(r3.xyzx));
    uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
    g_particles.Store(asuint(r1.xxxx).x + 0u, asuint(r2.xyzx).x);
    g_particles.Store(asuint(r1.xxxx).x + 4u, asuint(r2.xyzx).y);
    g_particles.Store(asuint(r1.xxxx).x + 8u, asuint(r2.xyzx).z);
    g_particles.Store(asuint(r1.yyyy).x + 0u, asuint(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).x)).x);
    g_particles.Store(asuint(r1.yyyy).x + 4u, asuint(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).x)).y);
    g_particles.Store(asuint(r1.yyyy).x + 8u, asuint(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).x)).z);
    g_particles.Store(asuint(r1.zzzz).x + 0u, asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x);
    r0.xyz = asuint(fxo_tmp_ssa_s56).xyz;
    r4.xyz = asuint(fxo_tmp_ssa_s50).xyz;
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 0; int dispatchOrderAttribute = 4; >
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

