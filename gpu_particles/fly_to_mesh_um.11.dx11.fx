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
    float2 g_attractionPower < bool exposed = true; string groupName = "Attraction to mesh"; string xyName = "Attraction power (from / to)"; string xyDesc = "The absolute value controls the attraction power, while the sign may reverse the vector of movement"; > = float2(1.0, 1.0);
    bool g_useMeshAttractionTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for mesh attraction influence"; string control = "CheckBox"; >;
    float g_meshAttractionOverLifetime < string groupName = "Curves & gradients"; string name = "Mesh attraction power over lifetime"; bool curveSlice = true; string curveSwitch = "g_useMeshAttractionTimeline"; >;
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
    uint4 r5 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xyzx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xxxx));
    uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz)));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)).x)).xyzx));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.yz = fxo_tmp_ssa_s4.yz;
    r0.w = fxo_tmp_ssa_s7.w;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r1.w = fxo_tmp_ssa_s8.w;
    r2.xyz = fxo_tmp_ssa_s6.xyz;
    r3.xyz = fxo_tmp_ssa_s9.xyz;
    r1.w = ((r0.wwww & (1048575u).xxxx)).w;
    uint4 fxo_tmp_ssa_s10 = asuint((float4(r1.wwww)));
    precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w, fxo_tmp_ssa_s10.w)) * (9.5367526e-05f).xxxx);
    uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
    r1.w = asuint(fxo_tmp_ssa_s12).w;
    r0.w = (r0.wwww >> ((20u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s13 = asuint((float4(r0.wwww)));
    precise float4 fxo_tmp_precise_s14 = (asfloat(uint4(fxo_tmp_ssa_s13.w, fxo_tmp_ssa_s13.w, fxo_tmp_ssa_s13.w, fxo_tmp_ssa_s13.w)) * (0.024420027f).xxxx);
    uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
    uint fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s15).w;
    uint4 fxo_tmp_ssa_s17 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16)))));
    precise float4 fxo_tmp_precise_s18 = saturate((asfloat(uint4(fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w, fxo_tmp_ssa_s17.w)) * asfloat(r1.wwww)));
    uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
    uint fxo_tmp_expr_s20 = asuint(fxo_tmp_ssa_s19).w;
    precise float4 fxo_tmp_precise_s21 = ((-asfloat(uint4(fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    uint fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s22).w;
    precise float4 fxo_tmp_precise_s24 = mad(asfloat(uint4(fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23, fxo_tmp_expr_s23)), (0.984375f).xxxx, (0.0078125f).xxxx);
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    uint4 fxo_tmp_ssa_s26 = asuint(((0.5f).xxxx));
    uint4 fxo_tmp_ssa_s27 = asuint((float4(g_attractionPower.x, g_attractionPower.y, asfloat((g_useMeshAttractionTimeline) ? 0xffffffffu : 0u), g_meshAttractionOverLifetime).wwww));
    uint4 fxo_tmp_ssa_s28 = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s27.z, asuint(fxo_tmp_ssa_s25).x)).xyz, (0.0f).xxxx.x).yzwx));
    uint4 fxo_tmp_ssa_s29 = asuint((asuint(float4(g_attractionPower.x, g_attractionPower.y, asfloat((g_useMeshAttractionTimeline) ? 0xffffffffu : 0u), g_meshAttractionOverLifetime).zzzz) != 0u ? asfloat(uint4(fxo_tmp_ssa_s28.w, fxo_tmp_ssa_s28.w, fxo_tmp_ssa_s28.w, fxo_tmp_ssa_s28.w)) : (0.5f).xxxx));
    uint4 fxo_tmp_ssa_s30 = ((uint4(r0.x, r0.x, r0.x, r0.x) * (747796405u).xxxx) + (2891336453u).xxxx);
    r0.x = asuint(fxo_tmp_ssa_s30).x;
    r0.w = fxo_tmp_ssa_s29.w;
    r4.x = asuint(fxo_tmp_ssa_s25).x;
    r4.y = fxo_tmp_ssa_s26.y;
    r4.z = fxo_tmp_ssa_s27.z;
    r1.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.xxxx >> (r1.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s31 = (asuint(r0.xxxx) ^ asuint(r1.wwww));
    r0.x = (uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x) * asuint((5.638329e-29f).xxxx)).x;
    r1.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s32 = (asuint(r0.xxxx) ^ asuint(r1.wwww));
    r0.x = fxo_tmp_ssa_s32.x;
    r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
    r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s33 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));
    precise float4 fxo_tmp_precise_s35 = ((-float4(g_attractionPower.x, g_attractionPower.y, asfloat((g_useMeshAttractionTimeline) ? 0xffffffffu : 0u), g_meshAttractionOverLifetime).xxxx) + float4(g_attractionPower.x, g_attractionPower.y, asfloat((g_useMeshAttractionTimeline) ? 0xffffffffu : 0u), g_meshAttractionOverLifetime).yyyy);
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    uint fxo_tmp_expr_s37 = asuint(fxo_tmp_ssa_s34).x;
    uint fxo_tmp_expr_s38 = asuint(fxo_tmp_ssa_s36).w;
    precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_expr_s37, fxo_tmp_expr_s37, fxo_tmp_expr_s37, fxo_tmp_expr_s37)), asfloat(uint4(fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38)), float4(g_attractionPower.x, g_attractionPower.y, asfloat((g_useMeshAttractionTimeline) ? 0xffffffffu : 0u), g_meshAttractionOverLifetime).xxxx);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    precise float4 fxo_tmp_precise_s41 = ((-asfloat(uint4(r1.x, r1.y, r1.z, r1.x))) + asfloat(r3.xyzx));
    uint4 fxo_tmp_ssa_s42 = asuint((fxo_tmp_precise_s41));
    uint4 fxo_tmp_expr_s43 = asuint(fxo_tmp_ssa_s42);
    uint4 fxo_tmp_expr_s44 = uint4(fxo_tmp_expr_s43.x, fxo_tmp_expr_s43.y, fxo_tmp_expr_s43.z, fxo_tmp_expr_s43.x);
    float4 fxo_expr_8 = asfloat(fxo_tmp_expr_s44);
    float4 fxo_expr_9 = dot(fxo_expr_8.xyz, fxo_expr_8.xyz).xxxx;
    float4 fxo_expr_10 = asfloat(fxo_tmp_expr_s44);
    float4 fxo_expr_11 = dot(fxo_expr_10.xyz, fxo_expr_10.xyz).xxxx;
    uint4 fxo_ssa_363_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_11).w, asuint(fxo_expr_11).w, asuint(fxo_expr_11).w, asuint(fxo_expr_11).w)))));
    precise float4 fxo_precise_368 = (asfloat(uint4(fxo_ssa_363_0.w, fxo_ssa_363_0.w, fxo_ssa_363_0.w, fxo_ssa_363_0.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s42).x, asuint(fxo_tmp_ssa_s42).y, asuint(fxo_tmp_ssa_s42).z, asuint(fxo_tmp_ssa_s42).x)));
    uint4 fxo_ssa_368_0 = asuint((fxo_precise_368));
    uint4 fxo_expr_12 = asuint(fxo_expr_9);
    uint4 fxo_expr_13 = uint4(fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w);
    bool4 fxo_expr_14 = (asfloat(fxo_expr_13) < (1e-07f).xxxx);
    float4 fxo_expr_15 = asfloat((fxo_expr_14) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_375_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w))) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(asuint(fxo_ssa_368_0).x, asuint(fxo_ssa_368_0).y, asuint(fxo_ssa_368_0).z, asuint(fxo_ssa_368_0).x))));
    precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(r0.w, r0.w, r0.w, r0.w)) * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz);
    uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
    precise float4 fxo_tmp_precise_s57 = (asfloat(uint4(asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x, asuint(fxo_tmp_ssa_s40).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s56).w, asuint(fxo_tmp_ssa_s56).w, asuint(fxo_tmp_ssa_s56).w, asuint(fxo_tmp_ssa_s56).w)));
    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
    precise float4 fxo_precise_402 = mad(asfloat(uint4(fxo_ssa_375_0.x, fxo_ssa_375_0.y, fxo_ssa_375_0.z, fxo_ssa_375_0.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x, asuint(fxo_tmp_ssa_s58).x)), asfloat(uint4(r1.x, r1.y, r1.z, r1.x)));
    uint4 fxo_ssa_402_0 = asuint((fxo_precise_402));
    precise float4 fxo_precise_411 = ((-asfloat(uint4(asuint(fxo_ssa_402_0).x, asuint(fxo_ssa_402_0).y, asuint(fxo_ssa_402_0).z, asuint(fxo_ssa_402_0).x))) + asfloat(r3.xyzx));
    uint4 fxo_ssa_411_0 = asuint((fxo_precise_411));
    uint4 fxo_ssa_419_0 = asuint((dot(asfloat(uint4(fxo_ssa_375_0.x, fxo_ssa_375_0.y, fxo_ssa_375_0.z, fxo_ssa_375_0.x)).xyz, asfloat(uint4(asuint(fxo_ssa_411_0).x, asuint(fxo_ssa_411_0).y, asuint(fxo_ssa_411_0).z, asuint(fxo_ssa_411_0).x)).xyz).xxxx));
    uint fxo_expr_16 = fxo_ssa_419_0.x;
    uint4 fxo_expr_17 = uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16);
    bool4 fxo_expr_18 = (asfloat(fxo_expr_17) < (0.0f).xxxx);
    float4 fxo_expr_19 = asfloat((fxo_expr_18) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_433_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x))) != 0u ? asfloat(r3.xyzx) : asfloat(uint4(asuint(fxo_ssa_402_0).x, asuint(fxo_ssa_402_0).y, asuint(fxo_ssa_402_0).z, asuint(fxo_ssa_402_0).x))));
    uint fxo_expr_20 = fxo_ssa_419_0.x;
    uint4 fxo_expr_21 = uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20);
    bool4 fxo_expr_22 = (asfloat(fxo_expr_21) < (0.0f).xxxx);
    float4 fxo_expr_23 = asfloat((fxo_expr_22) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_442_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_23).x, asuint(fxo_expr_23).x, asuint(fxo_expr_23).x, asuint(fxo_expr_23).x))) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(r2.x, r2.y, r2.z, r2.x))));
    g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 0u, asuint(uint4(fxo_ssa_433_0.x, fxo_ssa_433_0.y, fxo_ssa_433_0.z, fxo_ssa_433_0.x)).x);
    g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 4u, asuint(uint4(fxo_ssa_433_0.x, fxo_ssa_433_0.y, fxo_ssa_433_0.z, fxo_ssa_433_0.x)).y);
    g_particles.Store(asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x + 8u, asuint(uint4(fxo_ssa_433_0.x, fxo_ssa_433_0.y, fxo_ssa_433_0.z, fxo_ssa_433_0.x)).z);
    g_particles.Store(asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x + 0u, asuint(uint4(fxo_ssa_442_0.x, fxo_ssa_442_0.y, fxo_ssa_442_0.z, fxo_ssa_442_0.x)).x);
    g_particles.Store(asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x + 4u, asuint(uint4(fxo_ssa_442_0.x, fxo_ssa_442_0.y, fxo_ssa_442_0.z, fxo_ssa_442_0.x)).y);
    g_particles.Store(asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x + 8u, asuint(uint4(fxo_ssa_442_0.x, fxo_ssa_442_0.y, fxo_ssa_442_0.z, fxo_ssa_442_0.x)).z);
    r0.x = asuint(asfloat(((asfloat(uint4(fxo_ssa_419_0.x, fxo_ssa_419_0.x, fxo_ssa_419_0.x, fxo_ssa_419_0.x)) < (0.0f).xxxx)) ? 0xffffffffu : 0u)).x;
    r0.w = asuint(fxo_tmp_ssa_s56).w;
    r1.xyz = fxo_ssa_433_0.xyz;
    r1.w = fxo_ssa_363_0.w;
    r2.xyz = fxo_ssa_442_0.xyz;
    r2.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_expr_9).w, asuint(fxo_expr_9).w, asuint(fxo_expr_9).w, asuint(fxo_expr_9).w)) < (1e-07f).xxxx)) ? 0xffffffffu : 0u)).w;
    r4.xyz = fxo_ssa_375_0.xyz;
    r5.xyz = asuint(fxo_ssa_411_0).xyz;
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 1031; int externalAttributes = 0; int dispatchOrderAttribute = 4; >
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

