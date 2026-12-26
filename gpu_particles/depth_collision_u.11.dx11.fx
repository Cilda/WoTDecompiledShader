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
    float g_bounce < bool exposed = true; string name = "Bounce"; string groupName = "Common"; > = 1.0;
    float g_particleSize < bool exposed = true; string name = "Collision Radius"; string desc = "Used as particle size if 'Use particle size' option is disabled"; string groupName = "Common"; > = 0.25;
    float g_particleThickness < bool exposed = true; string name = "Thickness"; string groupName = "Common"; > = 0.5;
    float g_collisionEventSpeedThreshold < bool exposed = true; string name = "Speed Threshold"; string groupName = "Collision Event"; > = 1.0;
    float g_eventProbability < bool exposed = true; string name = "Event Probability"; string groupName = "Collision Event"; > = 1.0;
    bool g_disableBounce < bool exposed = true; string name = "Disable bounce"; string groupName = "Common"; >;
    float g_immuneTime < bool exposed = true; string name = "Immune time"; string groupName = "Common"; > = 0.02;
    bool g_extendedEvents < bool exposed = true; string groupName = "Common"; string name = "Extended events"; string desc = "Raise extended events with more parameters than the basic one"; string control = "CheckBox"; >;
    float4 g_speedThreshold < bool exposed = true; string xyName = "Bounce speed threshold"; string groupName = "Common"; >;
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
selection bool g_useParticleSize < bool exposed = true; string name = "Use particle size"; string groupName = "Common"; > = false : [true, false];
selection bool g_dieOnCollision < bool exposed = true; string name = "Die on collision"; string groupName = "Common"; > = false : [true, false];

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
Texture2D g_collisionDepthMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool DieOnCollision, uniform bool UseParticleSize)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    if (UseParticleSize == true) {
        uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xyzx));
        r0.x = fxo_tmp_ssa_s3.x;
        r0.yzw = fxo_tmp_ssa_s4.yzw;
        r1.xyz = fxo_tmp_ssa_s5.xyz;
        r1.w = fxo_tmp_ssa_s6.w;
        r2.xyz = fxo_tmp_ssa_s7.xyz;
        r2.w = ((r1.wwww & (1048575u).xxxx)).w;
    }
    else {
        uint4 fxo_tmp_ssa_s289 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xyzx)));
        uint4 fxo_tmp_ssa_s290 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s289.x, fxo_tmp_ssa_s289.x, fxo_tmp_ssa_s289.x, fxo_tmp_ssa_s289.x)).x)).xyzx));
        uint4 fxo_tmp_ssa_s291 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s289.y, fxo_tmp_ssa_s289.y, fxo_tmp_ssa_s289.y, fxo_tmp_ssa_s289.y)).x)).xxxx));
        uint4 fxo_tmp_ssa_s292 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s289.z, fxo_tmp_ssa_s289.z, fxo_tmp_ssa_s289.z, fxo_tmp_ssa_s289.z)).x)).xyzx));
        r0.xyz = fxo_tmp_ssa_s289.xyz;
        r0.w = fxo_tmp_ssa_s291.w;
        r1.xyz = fxo_tmp_ssa_s290.xyz;
        r2.xyz = fxo_tmp_ssa_s292.xyz;
        r1.w = ((r0.wwww & (1048575u).xxxx)).w;
        uint4 fxo_tmp_ssa_s293 = asuint((float4(r1.wwww)));
        r1.w = fxo_tmp_ssa_s293.w;
        r2.w = (r0.wwww >> ((20u).xxxx & 31u)).w;
    }
    uint4 fxo_tmp_ssa_s8 = asuint((float4(r2.wwww)));
    if (UseParticleSize == true) {
        r2.w = fxo_tmp_ssa_s8.w;
        r3.x = (r1.wwww >> ((20u).xxxx & 31u)).x;
        uint4 fxo_tmp_ssa_s9 = asuint((float4(r3.xxxx)));
        precise float4 fxo_tmp_precise_s10 = (asfloat(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
        uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).x;
        precise float4 fxo_tmp_precise_s13 = mad((-asfloat(r2.wwww)), (9.5367526e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        if (DieOnCollision == true) {
            uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s14).w;
            uint4 fxo_tmp_ssa_s16 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)))) ? 0xffffffffu : 0u)));
            r2.w = fxo_tmp_ssa_s16.w;
        }
        else {
            uint fxo_tmp_expr_s155 = asuint(fxo_tmp_ssa_s14).y;
            uint4 fxo_tmp_ssa_s156 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s155, fxo_tmp_expr_s155, fxo_tmp_expr_s155, fxo_tmp_expr_s155)))) ? 0xffffffffu : 0u)));
            r3.x = asuint(fxo_tmp_ssa_s11).x;
            r3.y = fxo_tmp_ssa_s156.y;
        }
        if (DieOnCollision == true) {
            r3.x = asuint(fxo_tmp_ssa_s11).x;
            if (asuint((r2.wwww).x) != 0u) {
                return;
            }
        }
        else {
            if (asuint((r3.yyyy).x) != 0u) {
                return;
            }
        }
        precise float4 fxo_tmp_precise_s17 = (asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xxyw);
        uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
        precise float4 fxo_tmp_precise_s19 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).w)));
        uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
        precise float4 fxo_tmp_precise_s21 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).w)));
        uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
        precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).w)) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xxyw);
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
        precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.y)) / asfloat(uint4(fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w, fxo_tmp_expr_s25.w)));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        r3.yz = asuint(fxo_tmp_ssa_s27).yz;
        r3.w = asuint(fxo_tmp_ssa_s24).w;
        r4.xy = asuint(asfloat(((float4(-1.0f, -1.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).z, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y)))) ? 0xffffffffu : 0u)).xy;
        r4.zw = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).z)) < float4(0.0f, 0.0f, 1.0f, 1.0f))) ? 0xffffffffu : 0u)).zw;
        r4.xy = ((r4.xyxx & r4.zwzz)).xy;
        if (DieOnCollision == true) {
            r2.w = ((r4.yyyy & r4.xxxx)).w;
            if (asuint((r2.wwww).x) != 0u) {
                precise float4 fxo_tmp_precise_s28 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
                uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
                r2.w = fxo_tmp_ssa_s29.w;
                precise float4 fxo_tmp_precise_s30 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                r2.w = fxo_tmp_ssa_s31.w;
                precise float4 fxo_tmp_precise_s32 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                r2.w = fxo_tmp_ssa_s33.w;
                precise float4 fxo_tmp_precise_s34 = (asfloat(r2.wwww) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
                uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
                r2.w = fxo_tmp_ssa_s35.w;
                r3.w = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).w;
                r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz))).x;
                r0.x = asuint((asfloat(g_particles.Load4(asuint(r0.xxxx).x)).xxxx)).x;
                r0.x = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r0.xxxx) : float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy)).x;
                precise float4 fxo_tmp_precise_s36 = mad(asfloat(r3.yyzy), float4(0.0f, 0.5f, -0.5f, 0.0f), float4(0.0f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                r3.yz = fxo_tmp_ssa_s37.yz;
                precise float4 fxo_tmp_precise_s38 = (asfloat(r3.yzyy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx);
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                r4.xy = fxo_tmp_ssa_s39.xy;
                r4.xy = asuint((asfloat(uint4(asfloat(r4.xyxx))))).xy;
                r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r3.w = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).yzwx)).w;
                precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_378 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_378_0 = asuint((fxo_precise_378));
                r4.z = fxo_ssa_378_0.z;
                precise float4 fxo_tmp_precise_s43 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
                r4.w = fxo_tmp_ssa_s44.w;
                precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_395 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_395_0 = asuint((fxo_precise_395));
                r5.x = fxo_ssa_395_0.x;
                precise float4 fxo_tmp_precise_s47 = mad(asfloat(r4.wwww), asfloat(r5.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
                r4.w = fxo_tmp_ssa_s48.w;
                precise float4 fxo_tmp_precise_s49 = (asfloat(r4.zzzz) / asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
                r4.z = fxo_tmp_ssa_s50.z;
                precise float4 fxo_tmp_precise_s51 = (asfloat(r0.xxxx) + asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
                r4.w = fxo_tmp_ssa_s52.w;
                r4.w = asuint((asfloat(((asfloat(r4.zzzz) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_tmp_precise_s53 = ((-asfloat(r0.xxxx)) + asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
                r2.w = fxo_tmp_ssa_s54.w;
                precise float4 fxo_tmp_precise_s55 = (asfloat(r4.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
                r4.z = fxo_tmp_ssa_s56.z;
                r2.w = asuint((asfloat(((asfloat(r2.wwww) < asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
                r2.w = ((r2.wwww & r4.wwww)).w;
                if (asuint((r2.wwww).x) != 0u) {
                    precise float4 fxo_tmp_expr_s57 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s58 = ((-fxo_tmp_expr_s57.zzzz) + fxo_tmp_expr_s57.xxxx);
                    uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
                    r2.w = fxo_tmp_ssa_s59.w;
                    precise float4 fxo_tmp_precise_s60 = mad(asfloat(r3.wwww), asfloat(r2.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
                    r3.w = fxo_tmp_ssa_s61.w;
                    precise float4 fxo_tmp_precise_s62 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
                    r3.w = fxo_tmp_ssa_s63.w;
                    r4.xyzw = (asint((r4.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                    r5.xy = r4.zwzz.xy;
                    r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r5.x = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).xyzw)).x;
                    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r4.x = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).xyzw)).x;
                    precise float4 fxo_tmp_precise_s64 = mad(asfloat(r5.xxxx), asfloat(r2.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
                    r4.y = fxo_tmp_ssa_s65.y;
                    precise float4 fxo_tmp_precise_s66 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
                    r4.y = fxo_tmp_ssa_s67.y;
                    precise float4 fxo_tmp_precise_s68 = mad(asfloat(r4.xxxx), asfloat(r2.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
                    r2.w = fxo_tmp_ssa_s69.w;
                    precise float4 fxo_tmp_precise_s70 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
                    r2.w = fxo_tmp_ssa_s71.w;
                    precise float4 fxo_precise_582 = (asfloat(r3.yyzy) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx));
                    uint4 fxo_ssa_582_0 = asuint((fxo_precise_582));
                    r4.xz = fxo_ssa_582_0.xz;
                    precise float4 fxo_tmp_precise_s74 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s75 = asuint((fxo_tmp_precise_s74));
                    r3.w = fxo_tmp_ssa_s75.w;
                    precise float4 fxo_tmp_precise_s76 = (asfloat(r4.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s76)).xyzw;
                    precise float4 fxo_tmp_precise_s77 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s77)).xyzw;
                    precise float4 fxo_precise_619 = mad(asfloat(r3.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_precise_619)).xyzw;
                    precise float4 fxo_precise_629 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_629)).xyzw;
                    precise float4 fxo_tmp_precise_s80 = (asfloat(r5.xxyz) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                    r4.xzw = fxo_tmp_ssa_s81.xzw;
                    precise float4 fxo_tmp_precise_s82 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r3.yzyy));
                    uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                    r5.xy = fxo_tmp_ssa_s83.xy;
                    precise float4 fxo_tmp_precise_s84 = (asfloat(r5.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
                    r5.xy = fxo_tmp_ssa_s85.xy;
                    precise float4 fxo_tmp_precise_s86 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
                    r3.w = fxo_tmp_ssa_s87.w;
                    precise float4 fxo_tmp_precise_s88 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s88)).xyzw;
                    precise float4 fxo_tmp_precise_s89 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s89)).xyzw;
                    precise float4 fxo_precise_694 = mad(asfloat(r3.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_precise_694)).xyzw;
                    precise float4 fxo_precise_704 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_704)).xyzw;
                    precise float4 fxo_tmp_precise_s90 = (asfloat(r5.yzxy) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
                    r5.xyz = fxo_tmp_ssa_s91.xyz;
                    precise float4 fxo_tmp_precise_s92 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz), float4(0.0f, 0.0f, 1.0f, 0.0f), asfloat(r3.yyzy));
                    uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
                    r3.yz = fxo_tmp_ssa_s93.yz;
                    precise float4 fxo_precise_733 = (asfloat(r3.yyzy) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx));
                    uint4 fxo_ssa_733_0 = asuint((fxo_precise_733));
                    r3.yz = fxo_ssa_733_0.yz;
                    precise float4 fxo_tmp_precise_s94 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
                    r2.w = fxo_tmp_ssa_s95.w;
                    precise float4 fxo_tmp_precise_s96 = (asfloat(r3.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s96)).xyzw;
                    precise float4 fxo_tmp_precise_s97 = mad(asfloat(r3.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s97)).xyzw;
                    precise float4 fxo_tmp_precise_s98 = mad(asfloat(r2.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s98)).xyzw;
                    precise float4 fxo_tmp_precise_s99 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s99)).xyzw;
                    precise float4 fxo_tmp_precise_s100 = (asfloat(r6.zzxy) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
                    r3.yzw = fxo_tmp_ssa_s101.yzw;
                    precise float4 fxo_tmp_precise_s102 = ((-asfloat(r4.wwxz)) + asfloat(r3.yyzw));
                    uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
                    r3.yzw = fxo_tmp_ssa_s103.yzw;
                    precise float4 fxo_tmp_precise_s104 = ((-asfloat(r4.zwxz)) + asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
                    r5.xyz = fxo_tmp_ssa_s105.xyz;
                    precise float4 fxo_tmp_precise_s106 = (asfloat(r3.yzwy) * asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
                    r6.xyz = fxo_tmp_ssa_s107.xyz;
                    precise float4 fxo_tmp_precise_s108 = mad(asfloat(r3.wwyz), asfloat(r5.yyzx), (-asfloat(r6.xxyz)));
                    uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
                    r3.yzw = fxo_tmp_ssa_s109.yzw;
                    r2.w = asuint((dot(asfloat(r3.yzwy).xyz, asfloat(r3.yzwy).xyz).xxxx)).w;
                    r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
                    precise float4 fxo_tmp_precise_s110 = (asfloat(r2.wwww) * asfloat(r3.yyzw));
                    uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
                    r3.yzw = fxo_tmp_ssa_s111.yzw;
                    r2.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).w;
                    r4.y = asuint((asfloat(((asfloat(r2.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                    if (asuint((r4.yyyy).x) != 0u) {
                        r4.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                        precise float4 fxo_tmp_precise_s112 = (asfloat(r2.wwww) + asfloat(r2.wwww));
                        uint4 fxo_tmp_ssa_s113 = asuint((fxo_tmp_precise_s112));
                        r5.x = fxo_tmp_ssa_s113.x;
                        precise float4 fxo_tmp_precise_s114 = mad(asfloat(r3.yyzw), (-asfloat(r5.xxxx)), asfloat(r2.xxyz));
                        uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
                        r3.yzw = fxo_tmp_ssa_s115.yzw;
                        precise float4 fxo_tmp_precise_s116 = (asfloat(r3.yzwy) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
                        r5.xyz = fxo_tmp_ssa_s117.xyz;
                        r3.x = (((r3.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                        r5.w = (r3.xxxx >> ((28u).xxxx & 31u)).w;
                        r5.w = (asint((r5.wwww + (4u).xxxx))).w;
                        r5.w = (r3.xxxx >> (r5.wwww & 31u)).w;
                        r3.x = ((uint4)((asuint(r3.xxxx) ^ asuint(r5.wwww)))).x;
                        r3.x = ((r3.xxxx * asuint((5.638329e-29f).xxxx))).x;
                        r5.w = (r3.xxxx >> ((22u).xxxx & 31u)).w;
                        r3.x = ((uint4)((asuint(r3.xxxx) ^ asuint(r5.wwww)))).x;
                        r3.x = (r3.xxxx >> ((9u).xxxx & 31u)).x;
                        r3.x = (asint((r3.xxxx + (1065353216u).xxxx))).x;
                        precise float4 fxo_tmp_precise_s118 = (asfloat(r3.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
                        r3.x = fxo_tmp_ssa_s119.x;
                        precise float4 fxo_tmp_expr_s120 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s121 = ((-fxo_tmp_expr_s120.xxxx) + fxo_tmp_expr_s120.yyyy);
                        uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
                        r5.w = fxo_tmp_ssa_s122.w;
                        precise float4 fxo_tmp_precise_s123 = mad(asfloat(r3.xxxx), asfloat(r5.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                        r3.x = fxo_tmp_ssa_s124.x;
                        precise float4 fxo_tmp_precise_s125 = (asfloat(r3.xxxx) * asfloat(r3.xxxx));
                        uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
                        r5.w = fxo_tmp_ssa_s126.w;
                        r6.x = asuint((asfloat((((0.0f).xxxx < asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
                        r3.x = asuint((asfloat(((asfloat(r3.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                        r3.x = (asint(((0u - r6.xxxx) + r3.xxxx))).x;
                        r3.x = asuint((float4(asint(r3.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s127 = (asfloat(r3.xxxx) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
                        r3.x = fxo_tmp_ssa_s128.x;
                        r3.x = asuint((asfloat(((asfloat(r4.yyyy) >= asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
                        r4.y = asuint((max(asfloat(r4.yyyy), (0.001f).xxxx))).y;
                        r4.y = asuint((rsqrt(asfloat(r4.yyyy)))).y;
                        precise float4 fxo_tmp_precise_s129 = (asfloat(r4.yyyy) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
                        r4.y = fxo_tmp_ssa_s130.y;
                        precise float4 fxo_tmp_precise_s131 = (asfloat(r2.xyzx) * asfloat(r4.yyyy));
                        uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                        r6.xyz = fxo_tmp_ssa_s132.xyz;
                        r5.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r5.xyzx) : asfloat(r6.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s133 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
                        r0.x = fxo_tmp_ssa_s134.x;
                        precise float4 fxo_tmp_precise_s135 = ((-asfloat(r1.xyzx)) + asfloat(r4.xzwx));
                        uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
                        r6.xyz = fxo_tmp_ssa_s136.xyz;
                        r3.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                        r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s137 = (asfloat(r3.xxxx) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
                        r6.xyz = fxo_tmp_ssa_s138.xyz;
                        precise float4 fxo_tmp_precise_s139 = mad(asfloat(r0.xxxx), asfloat(r6.xyzx), asfloat(r4.xzwx));
                        uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
                        r4.xyz = fxo_tmp_ssa_s140.xyz;
                        precise float4 fxo_tmp_precise_s141 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
                        r0.x = fxo_tmp_ssa_s142.x;
                        r2.w = asuint((saturate(asfloat(r2.wwww)))).w;
                        precise float4 fxo_tmp_precise_s143 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
                        r2.w = fxo_tmp_ssa_s144.w;
                        precise float4 fxo_tmp_precise_s145 = (asfloat(r0.xxxx) * asfloat(r2.wwww));
                        uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
                        r0.x = fxo_tmp_ssa_s146.x;
                        precise float4 fxo_tmp_precise_s147 = mad(asfloat(r3.yzwy), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.xyzx)));
                        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
                        r3.xyz = fxo_tmp_ssa_s148.xyz;
                        precise float4 fxo_tmp_precise_s149 = mad(asfloat(r3.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
                        r3.xyz = fxo_tmp_ssa_s150.xyz;
                        r0.x = asuint((min(abs(asfloat(r0.xxxx)), (1.0f).xxxx))).x;
                        precise float4 fxo_tmp_precise_s151 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
                        r0.x = fxo_tmp_ssa_s152.x;
                        precise float4 fxo_tmp_precise_s153 = (asfloat(r0.xxxx) * asfloat(r3.xyzx));
                        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
                        r3.xyz = fxo_tmp_ssa_s154.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r4.xyzx) : asfloat(r1.xyzx))).xyz;
                        r2.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzx) : asfloat(r5.xyzx))).xyz;
                        r1.w = ((r1.wwww & (4293918720u).xxxx)).w;
                    }
                }
            }
        }
        else {
            r3.w = ((r4.yyyy & r4.xxxx)).w;
            if (asuint((r3.wwww).x) != 0u) {
                precise float4 fxo_tmp_precise_s157 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
                uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
                r3.w = fxo_tmp_ssa_s158.w;
                precise float4 fxo_tmp_precise_s159 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
                r3.w = fxo_tmp_ssa_s160.w;
                precise float4 fxo_tmp_precise_s161 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
                r3.w = fxo_tmp_ssa_s162.w;
                precise float4 fxo_tmp_precise_s163 = (asfloat(r3.wwww) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
                uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
                r3.w = fxo_tmp_ssa_s164.w;
                r4.x = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).x;
                r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz))).x;
                r0.x = asuint((asfloat(g_particles.Load4(asuint(r0.xxxx).x)).xxxx)).x;
                r0.x = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r0.xxxx) : float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy)).x;
                precise float4 fxo_tmp_precise_s165 = mad(asfloat(r3.yyzy), float4(0.0f, 0.5f, -0.5f, 0.0f), float4(0.0f, 0.5f, 0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
                r3.yz = fxo_tmp_ssa_s166.yz;
                precise float4 fxo_tmp_precise_s167 = (asfloat(r3.yzyy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx);
                uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
                r4.xy = fxo_tmp_ssa_s168.xy;
                r4.xy = asuint((asfloat(uint4(asfloat(r4.xyxx))))).xy;
                r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r4.z = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).yzxw)).z;
                precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_378 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_378_0 = asuint((fxo_precise_378));
                r4.w = fxo_ssa_378_0.w;
                precise float4 fxo_tmp_precise_s172 = ((-asfloat(r4.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                r5.x = fxo_tmp_ssa_s173.x;
                precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_395 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_395_0 = asuint((fxo_precise_395));
                r5.y = fxo_ssa_395_0.y;
                precise float4 fxo_tmp_precise_s176 = mad(asfloat(r5.xxxx), asfloat(r5.yyyy), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
                r5.x = fxo_tmp_ssa_s177.x;
                precise float4 fxo_tmp_precise_s178 = (asfloat(r4.wwww) / asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
                r4.w = fxo_tmp_ssa_s179.w;
                precise float4 fxo_tmp_precise_s180 = (asfloat(r0.xxxx) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
                r5.x = fxo_tmp_ssa_s181.x;
                r5.x = asuint((asfloat(((asfloat(r4.wwww) < asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).x;
                precise float4 fxo_tmp_precise_s182 = ((-asfloat(r0.xxxx)) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
                r3.w = fxo_tmp_ssa_s183.w;
                precise float4 fxo_tmp_precise_s184 = (asfloat(r4.wwww) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
                r4.w = fxo_tmp_ssa_s185.w;
                r3.w = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                r3.w = ((r3.wwww & r5.xxxx)).w;
                if (asuint((r3.wwww).x) != 0u) {
                    precise float4 fxo_tmp_expr_s186 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s187 = ((-fxo_tmp_expr_s186.zzzz) + fxo_tmp_expr_s186.xxxx);
                    uint4 fxo_tmp_ssa_s188 = asuint((fxo_tmp_precise_s187));
                    r3.w = fxo_tmp_ssa_s188.w;
                    precise float4 fxo_tmp_precise_s189 = mad(asfloat(r4.zzzz), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    r4.z = fxo_tmp_ssa_s190.z;
                    precise float4 fxo_tmp_precise_s191 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
                    r4.z = fxo_tmp_ssa_s192.z;
                    r5.xyzw = (asint((r4.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                    r6.xy = r5.zwzz.xy;
                    r6.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r4.x = asuint((g_collisionDepthMap.Load(asint(r6.xyzw).xyz).xyzw)).x;
                    r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r4.y = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yxzw)).y;
                    precise float4 fxo_tmp_precise_s193 = mad(asfloat(r4.xxxx), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
                    r4.x = fxo_tmp_ssa_s194.x;
                    precise float4 fxo_tmp_precise_s195 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.xxxx));
                    uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
                    r4.x = fxo_tmp_ssa_s196.x;
                    precise float4 fxo_tmp_precise_s197 = mad(asfloat(r4.yyyy), asfloat(r3.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
                    r3.w = fxo_tmp_ssa_s198.w;
                    precise float4 fxo_tmp_precise_s199 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
                    r3.w = fxo_tmp_ssa_s200.w;
                    precise float4 fxo_tmp_precise_s201 = (asfloat(r3.yyyz) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy));
                    uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
                    r4.yw = fxo_tmp_ssa_s202.yw;
                    precise float4 fxo_tmp_precise_s203 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
                    r4.z = fxo_tmp_ssa_s204.z;
                    precise float4 fxo_tmp_precise_s205 = (asfloat(r4.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s205)).xyzw;
                    precise float4 fxo_tmp_precise_s206 = mad(asfloat(r4.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s206)).xyzw;
                    precise float4 fxo_tmp_precise_s207 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s207)).xyzw;
                    precise float4 fxo_precise_629 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_629)).xyzw;
                    precise float4 fxo_tmp_precise_s209 = (asfloat(r5.xxyz) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                    r4.yzw = fxo_tmp_ssa_s210.yzw;
                    precise float4 fxo_tmp_precise_s211 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r3.yzyy));
                    uint4 fxo_tmp_ssa_s212 = asuint((fxo_tmp_precise_s211));
                    r5.xy = fxo_tmp_ssa_s212.xy;
                    precise float4 fxo_tmp_precise_s213 = (asfloat(r5.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s214 = asuint((fxo_tmp_precise_s213));
                    r5.xy = fxo_tmp_ssa_s214.xy;
                    precise float4 fxo_tmp_precise_s215 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xxxx));
                    uint4 fxo_tmp_ssa_s216 = asuint((fxo_tmp_precise_s215));
                    r4.x = fxo_tmp_ssa_s216.x;
                    precise float4 fxo_tmp_precise_s217 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s217)).xyzw;
                    precise float4 fxo_tmp_precise_s218 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s218)).xyzw;
                    precise float4 fxo_tmp_precise_s219 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s219)).xyzw;
                    precise float4 fxo_precise_704 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_704)).xyzw;
                    precise float4 fxo_tmp_precise_s220 = (asfloat(r5.yzxy) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                    r5.xyz = fxo_tmp_ssa_s221.xyz;
                    precise float4 fxo_tmp_precise_s222 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzwz), float4(0.0f, 0.0f, 1.0f, 0.0f), asfloat(r3.yyzy));
                    uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                    r3.yz = fxo_tmp_ssa_s223.yz;
                    precise float4 fxo_tmp_precise_s224 = (asfloat(r3.yyzy) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx));
                    uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                    r3.yz = fxo_tmp_ssa_s225.yz;
                    precise float4 fxo_tmp_precise_s226 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                    r3.w = fxo_tmp_ssa_s227.w;
                    precise float4 fxo_tmp_precise_s228 = (asfloat(r3.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s228)).xyzw;
                    precise float4 fxo_tmp_precise_s229 = mad(asfloat(r3.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s229)).xyzw;
                    precise float4 fxo_tmp_precise_s230 = mad(asfloat(r3.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s230)).xyzw;
                    precise float4 fxo_tmp_precise_s231 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s231)).xyzw;
                    precise float4 fxo_tmp_precise_s232 = (asfloat(r6.zzxy) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
                    r3.yzw = fxo_tmp_ssa_s233.yzw;
                    precise float4 fxo_tmp_precise_s234 = ((-asfloat(r4.wwyz)) + asfloat(r3.yyzw));
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    r3.yzw = fxo_tmp_ssa_s235.yzw;
                    precise float4 fxo_tmp_precise_s236 = ((-asfloat(r4.zwyz)) + asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                    r5.xyz = fxo_tmp_ssa_s237.xyz;
                    precise float4 fxo_tmp_precise_s238 = (asfloat(r3.yzwy) * asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                    r6.xyz = fxo_tmp_ssa_s239.xyz;
                    precise float4 fxo_tmp_precise_s240 = mad(asfloat(r3.wwyz), asfloat(r5.yyzx), (-asfloat(r6.xxyz)));
                    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                    r3.yzw = fxo_tmp_ssa_s241.yzw;
                    r4.x = asuint((dot(asfloat(r3.yzwy).xyz, asfloat(r3.yzwy).xyz).xxxx)).x;
                    r4.x = asuint((rsqrt(asfloat(r4.xxxx)))).x;
                    precise float4 fxo_tmp_precise_s242 = (asfloat(r3.yyzw) * asfloat(r4.xxxx));
                    uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                    r3.yzw = fxo_tmp_ssa_s243.yzw;
                    r4.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.yzwy).xyz).xxxx)).x;
                    r5.x = asuint((asfloat(((asfloat(r4.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                    if (asuint((r5.xxxx).x) != 0u) {
                        r5.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).x;
                        precise float4 fxo_tmp_precise_s244 = (asfloat(r4.xxxx) + asfloat(r4.xxxx));
                        uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                        r5.y = fxo_tmp_ssa_s245.y;
                        precise float4 fxo_tmp_precise_s246 = mad(asfloat(r3.yyzw), (-asfloat(r5.yyyy)), asfloat(r2.xxyz));
                        uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                        r3.yzw = fxo_tmp_ssa_s247.yzw;
                        precise float4 fxo_tmp_precise_s248 = (asfloat(r3.yyzw) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s249 = asuint((fxo_tmp_precise_s248));
                        r5.yzw = fxo_tmp_ssa_s249.yzw;
                        r3.x = (((r3.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                        r6.x = (r3.xxxx >> ((28u).xxxx & 31u)).x;
                        r6.x = (asint((r6.xxxx + (4u).xxxx))).x;
                        r6.x = (r3.xxxx >> (r6.xxxx & 31u)).x;
                        r3.x = ((uint4)((asuint(r3.xxxx) ^ asuint(r6.xxxx)))).x;
                        r3.x = ((r3.xxxx * asuint((5.638329e-29f).xxxx))).x;
                        r6.x = (r3.xxxx >> ((22u).xxxx & 31u)).x;
                        r3.x = ((uint4)((asuint(r3.xxxx) ^ asuint(r6.xxxx)))).x;
                        r3.x = (r3.xxxx >> ((9u).xxxx & 31u)).x;
                        r3.x = (asint((r3.xxxx + (1065353216u).xxxx))).x;
                        precise float4 fxo_tmp_precise_s250 = (asfloat(r3.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s251 = asuint((fxo_tmp_precise_s250));
                        r3.x = fxo_tmp_ssa_s251.x;
                        precise float4 fxo_tmp_expr_s252 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s253 = ((-fxo_tmp_expr_s252.xxxx) + fxo_tmp_expr_s252.yyyy);
                        uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                        r6.x = fxo_tmp_ssa_s254.x;
                        precise float4 fxo_tmp_precise_s255 = mad(asfloat(r3.xxxx), asfloat(r6.xxxx), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                        r3.x = fxo_tmp_ssa_s256.x;
                        precise float4 fxo_tmp_precise_s257 = (asfloat(r3.xxxx) * asfloat(r3.xxxx));
                        uint4 fxo_tmp_ssa_s258 = asuint((fxo_tmp_precise_s257));
                        r6.x = fxo_tmp_ssa_s258.x;
                        r6.y = asuint((asfloat((((0.0f).xxxx < asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
                        r3.x = asuint((asfloat(((asfloat(r3.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                        r3.x = (asint(((0u - r6.yyyy) + r3.xxxx))).x;
                        r3.x = asuint((float4(asint(r3.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s259 = (asfloat(r3.xxxx) * asfloat(r6.xxxx));
                        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
                        r3.x = fxo_tmp_ssa_s260.x;
                        r3.x = asuint((asfloat(((asfloat(r5.xxxx) >= asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
                        r5.x = asuint((max(asfloat(r5.xxxx), (0.001f).xxxx))).x;
                        r5.x = asuint((rsqrt(asfloat(r5.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s261 = (asfloat(r5.xxxx) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
                        r5.x = fxo_tmp_ssa_s262.x;
                        precise float4 fxo_tmp_precise_s263 = (asfloat(r2.xyzx) * asfloat(r5.xxxx));
                        uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
                        r6.xyz = fxo_tmp_ssa_s264.xyz;
                        r5.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r5.yzwy) : asfloat(r6.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s265 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
                        r0.x = fxo_tmp_ssa_s266.x;
                        precise float4 fxo_tmp_precise_s267 = ((-asfloat(r1.xyzx)) + asfloat(r4.yzwy));
                        uint4 fxo_tmp_ssa_s268 = asuint((fxo_tmp_precise_s267));
                        r6.xyz = fxo_tmp_ssa_s268.xyz;
                        r3.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
                        r3.x = asuint((rsqrt(asfloat(r3.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s269 = (asfloat(r3.xxxx) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
                        r6.xyz = fxo_tmp_ssa_s270.xyz;
                        precise float4 fxo_tmp_precise_s271 = mad(asfloat(r0.xxxx), asfloat(r6.xxyz), asfloat(r4.yyzw));
                        uint4 fxo_tmp_ssa_s272 = asuint((fxo_tmp_precise_s271));
                        r4.yzw = fxo_tmp_ssa_s272.yzw;
                        precise float4 fxo_tmp_precise_s273 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s274 = asuint((fxo_tmp_precise_s273));
                        r0.x = fxo_tmp_ssa_s274.x;
                        r4.x = asuint((saturate(asfloat(r4.xxxx)))).x;
                        precise float4 fxo_tmp_precise_s275 = ((-asfloat(r4.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s276 = asuint((fxo_tmp_precise_s275));
                        r3.x = fxo_tmp_ssa_s276.x;
                        precise float4 fxo_tmp_precise_s277 = (asfloat(r0.xxxx) * asfloat(r3.xxxx));
                        uint4 fxo_tmp_ssa_s278 = asuint((fxo_tmp_precise_s277));
                        r0.x = fxo_tmp_ssa_s278.x;
                        precise float4 fxo_tmp_precise_s279 = mad(asfloat(r3.yzwy), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.xyzx)));
                        uint4 fxo_tmp_ssa_s280 = asuint((fxo_tmp_precise_s279));
                        r3.xyz = fxo_tmp_ssa_s280.xyz;
                        precise float4 fxo_tmp_precise_s281 = mad(asfloat(r3.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
                        r3.xyz = fxo_tmp_ssa_s282.xyz;
                        r0.x = asuint((min(abs(asfloat(r0.xxxx)), (1.0f).xxxx))).x;
                        precise float4 fxo_tmp_precise_s283 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s284 = asuint((fxo_tmp_precise_s283));
                        r0.x = fxo_tmp_ssa_s284.x;
                        precise float4 fxo_tmp_precise_s285 = (asfloat(r0.xxxx) * asfloat(r3.xyzx));
                        uint4 fxo_tmp_ssa_s286 = asuint((fxo_tmp_precise_s285));
                        r3.xyz = fxo_tmp_ssa_s286.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r4.yzwy) : asfloat(r1.xyzx))).xyz;
                        r2.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzx) : asfloat(r5.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s287 = (asfloat(r2.wwww) * (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                        r0.x = fxo_tmp_ssa_s288.x;
                        r0.x = asuint((asfloat(uint4(asfloat(r0.xxxx))))).x;
                        r1.w = ((uint4)((asuint(r1.wwww) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r0.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).w;
                    }
                }
            }
        }
        g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r1.xyzx).x);
        g_particles.Store(asuint(r0.yyyy).x + 4u, asuint(r1.xyzx).y);
        g_particles.Store(asuint(r0.yyyy).x + 8u, asuint(r1.xyzx).z);
        g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r1.wwww).x);
        g_particles.Store(asuint(r0.wwww).x + 0u, asuint(r2.xyzx).x);
        g_particles.Store(asuint(r0.wwww).x + 4u, asuint(r2.xyzx).y);
        g_particles.Store(asuint(r0.wwww).x + 8u, asuint(r2.xyzx).z);
    }
    else {
        precise float4 fxo_tmp_precise_s294 = (asfloat(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s295 = asuint((fxo_tmp_precise_s294));
        uint fxo_tmp_expr_s296 = asuint(fxo_tmp_ssa_s295).w;
        precise float4 fxo_tmp_precise_s297 = mad((-asfloat(r1.wwww)), (9.5367526e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s296, fxo_tmp_expr_s296, fxo_tmp_expr_s296, fxo_tmp_expr_s296)));
        uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
        if (DieOnCollision == true) {
            uint fxo_tmp_expr_s299 = asuint(fxo_tmp_ssa_s298).w;
            uint4 fxo_tmp_ssa_s300 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s299, fxo_tmp_expr_s299, fxo_tmp_expr_s299, fxo_tmp_expr_s299)))) ? 0xffffffffu : 0u)));
            r1.w = fxo_tmp_ssa_s300.w;
        }
        else {
            uint fxo_tmp_expr_s439 = asuint(fxo_tmp_ssa_s298).x;
            uint4 fxo_tmp_ssa_s440 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s439, fxo_tmp_expr_s439, fxo_tmp_expr_s439, fxo_tmp_expr_s439)))) ? 0xffffffffu : 0u)));
            r2.w = asuint(fxo_tmp_ssa_s295).w;
            r3.x = fxo_tmp_ssa_s440.x;
        }
        if (DieOnCollision == true) {
            r2.w = asuint(fxo_tmp_ssa_s295).w;
            if (asuint((r1.wwww).x) != 0u) {
                return;
            }
        }
        else {
            if (asuint((r3.xxxx).x) != 0u) {
                return;
            }
        }
        precise float4 fxo_tmp_precise_s301 = (asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
        precise float4 fxo_tmp_precise_s303 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).z, asuint(fxo_tmp_ssa_s302).x)));
        uint4 fxo_tmp_ssa_s304 = asuint((fxo_tmp_precise_s303));
        precise float4 fxo_tmp_precise_s305 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s304).x, asuint(fxo_tmp_ssa_s304).y, asuint(fxo_tmp_ssa_s304).z, asuint(fxo_tmp_ssa_s304).x)));
        uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
        precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).z, asuint(fxo_tmp_ssa_s306).x)) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
        uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
        uint4 fxo_tmp_expr_s309 = asuint(fxo_tmp_ssa_s308);
        precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(fxo_tmp_expr_s309.x, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.x, fxo_tmp_expr_s309.x)) / asfloat(uint4(fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z)));
        uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
        r3.xy = asuint(fxo_tmp_ssa_s311).xy;
        r3.zw = asuint(asfloat(((float4(0.0f, 0.0f, -1.0f, -1.0f) < asfloat(uint4(asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).y)))) ? 0xffffffffu : 0u)).zw;
        r4.xy = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).y, asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).x)) < float4(1.0f, 1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xy;
        r3.zw = ((r3.zzzw & r4.xxxy)).zw;
        if (DieOnCollision == true) {
            r1.w = ((r3.wwww & r3.zzzz)).w;
            if (asuint((r1.wwww).x) != 0u) {
                precise float4 fxo_tmp_precise_s312 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
                uint4 fxo_tmp_ssa_s313 = asuint((fxo_tmp_precise_s312));
                r1.w = fxo_tmp_ssa_s313.w;
                precise float4 fxo_tmp_precise_s314 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
                r1.w = fxo_tmp_ssa_s315.w;
                precise float4 fxo_tmp_precise_s316 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s317 = asuint((fxo_tmp_precise_s316));
                r1.w = fxo_tmp_ssa_s317.w;
                precise float4 fxo_tmp_precise_s318 = (asfloat(r1.wwww) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
                uint4 fxo_tmp_ssa_s319 = asuint((fxo_tmp_precise_s318));
                r1.w = fxo_tmp_ssa_s319.w;
                precise float4 fxo_tmp_precise_s320 = mad(asfloat(r3.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s321 = asuint((fxo_tmp_precise_s320));
                r3.xy = fxo_tmp_ssa_s321.xy;
                precise float4 fxo_tmp_precise_s322 = (asfloat(r3.xxxy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy);
                uint4 fxo_tmp_ssa_s323 = asuint((fxo_tmp_precise_s322));
                r3.zw = fxo_tmp_ssa_s323.zw;
                r4.xy = asuint((asfloat(uint4(asfloat(r3.zwzz))))).xy;
                r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r3.z = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).yzxw)).z;
                precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_340 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_340_0 = asuint((fxo_precise_340));
                r3.w = fxo_ssa_340_0.w;
                precise float4 fxo_tmp_precise_s327 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s328 = asuint((fxo_tmp_precise_s327));
                r4.z = fxo_tmp_ssa_s328.z;
                precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_357 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_357_0 = asuint((fxo_precise_357));
                r4.w = fxo_ssa_357_0.w;
                precise float4 fxo_tmp_precise_s331 = mad(asfloat(r4.zzzz), asfloat(r4.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
                r4.z = fxo_tmp_ssa_s332.z;
                precise float4 fxo_tmp_precise_s333 = (asfloat(r3.wwww) / asfloat(r4.zzzz));
                uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
                r3.w = fxo_tmp_ssa_s334.w;
                precise float4 fxo_tmp_precise_s335 = (asfloat(r1.wwww) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy);
                uint4 fxo_tmp_ssa_s336 = asuint((fxo_tmp_precise_s335));
                r4.z = fxo_tmp_ssa_s336.z;
                r4.z = asuint((asfloat(((asfloat(r3.wwww) < asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).z;
                precise float4 fxo_tmp_precise_s337 = (asfloat(r1.wwww) + (-float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy));
                uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
                r1.w = fxo_tmp_ssa_s338.w;
                precise float4 fxo_tmp_precise_s339 = (asfloat(r3.wwww) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
                r3.w = fxo_tmp_ssa_s340.w;
                r1.w = asuint((asfloat(((asfloat(r1.wwww) < asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
                r1.w = ((r1.wwww & r4.zzzz)).w;
                if (asuint((r1.wwww).x) != 0u) {
                    precise float4 fxo_tmp_expr_s341 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s342 = ((-fxo_tmp_expr_s341.zzzz) + fxo_tmp_expr_s341.xxxx);
                    uint4 fxo_tmp_ssa_s343 = asuint((fxo_tmp_precise_s342));
                    r1.w = fxo_tmp_ssa_s343.w;
                    precise float4 fxo_tmp_precise_s344 = mad(asfloat(r3.zzzz), asfloat(r1.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s345 = asuint((fxo_tmp_precise_s344));
                    r3.z = fxo_tmp_ssa_s345.z;
                    precise float4 fxo_tmp_precise_s346 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s347 = asuint((fxo_tmp_precise_s346));
                    r3.z = fxo_tmp_ssa_s347.z;
                    r4.xyzw = (asint((r4.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                    r5.xy = r4.zwzz.xy;
                    r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r3.w = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yzwx)).w;
                    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r4.x = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).xyzw)).x;
                    precise float4 fxo_tmp_precise_s348 = mad(asfloat(r3.wwww), asfloat(r1.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s349 = asuint((fxo_tmp_precise_s348));
                    r3.w = fxo_tmp_ssa_s349.w;
                    precise float4 fxo_tmp_precise_s350 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s351 = asuint((fxo_tmp_precise_s350));
                    r3.w = fxo_tmp_ssa_s351.w;
                    precise float4 fxo_tmp_precise_s352 = mad(asfloat(r4.xxxx), asfloat(r1.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s353 = asuint((fxo_tmp_precise_s352));
                    r1.w = fxo_tmp_ssa_s353.w;
                    precise float4 fxo_tmp_precise_s354 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s355 = asuint((fxo_tmp_precise_s354));
                    r1.w = fxo_tmp_ssa_s355.w;
                    precise float4 fxo_precise_546 = (asfloat(r3.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_ssa_546_0 = asuint((fxo_precise_546));
                    r4.xy = fxo_ssa_546_0.xy;
                    precise float4 fxo_tmp_precise_s358 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
                    r3.z = fxo_tmp_ssa_s359.z;
                    precise float4 fxo_tmp_precise_s360 = (asfloat(r4.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s360)).xyzw;
                    precise float4 fxo_tmp_precise_s361 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r5));
                    r4.xyzw = asuint((fxo_tmp_precise_s361)).xyzw;
                    precise float4 fxo_tmp_precise_s362 = mad(asfloat(r3.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r4));
                    r4.xyzw = asuint((fxo_tmp_precise_s362)).xyzw;
                    precise float4 fxo_tmp_precise_s363 = (asfloat(r4) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r4.xyzw = asuint((fxo_tmp_precise_s363)).xyzw;
                    precise float4 fxo_tmp_precise_s364 = (asfloat(r4.xyzx) / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));
                    r4.xyz = fxo_tmp_ssa_s365.xyz;
                    precise float4 fxo_tmp_precise_s366 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r3.xyxx));
                    uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
                    r5.xy = fxo_tmp_ssa_s367.xy;
                    precise float4 fxo_tmp_precise_s368 = (asfloat(r5.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s369 = asuint((fxo_tmp_precise_s368));
                    r5.xy = fxo_tmp_ssa_s369.xy;
                    precise float4 fxo_tmp_precise_s370 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));
                    r3.z = fxo_tmp_ssa_s371.z;
                    precise float4 fxo_tmp_precise_s372 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s372)).xyzw;
                    precise float4 fxo_tmp_precise_s373 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s373)).xyzw;
                    precise float4 fxo_tmp_precise_s374 = mad(asfloat(r3.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s374)).xyzw;
                    precise float4 fxo_tmp_precise_s375 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s375)).xyzw;
                    precise float4 fxo_tmp_precise_s376 = (asfloat(r5.yzxy) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s377 = asuint((fxo_tmp_precise_s376));
                    r5.xyz = fxo_tmp_ssa_s377.xyz;
                    precise float4 fxo_tmp_precise_s378 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r3.xyxx));
                    uint4 fxo_tmp_ssa_s379 = asuint((fxo_tmp_precise_s378));
                    r3.xy = fxo_tmp_ssa_s379.xy;
                    precise float4 fxo_precise_697 = (asfloat(r3.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_ssa_697_0 = asuint((fxo_precise_697));
                    r3.xy = fxo_ssa_697_0.xy;
                    precise float4 fxo_tmp_precise_s380 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s381 = asuint((fxo_tmp_precise_s380));
                    r1.w = fxo_tmp_ssa_s381.w;
                    precise float4 fxo_tmp_precise_s382 = (asfloat(r3.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s382)).xyzw;
                    precise float4 fxo_tmp_precise_s383 = mad(asfloat(r3.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r3.xyzw = asuint((fxo_tmp_precise_s383)).xyzw;
                    precise float4 fxo_tmp_precise_s384 = mad(asfloat(r1.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s384)).xyzw;
                    precise float4 fxo_tmp_precise_s385 = (asfloat(r3) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r3.xyzw = asuint((fxo_tmp_precise_s385)).xyzw;
                    precise float4 fxo_tmp_precise_s386 = (asfloat(r3.zxyz) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s387 = asuint((fxo_tmp_precise_s386));
                    r3.xyz = fxo_tmp_ssa_s387.xyz;
                    precise float4 fxo_tmp_precise_s388 = ((-asfloat(r4.zxyz)) + asfloat(r3.xyzx));
                    uint4 fxo_tmp_ssa_s389 = asuint((fxo_tmp_precise_s388));
                    r3.xyz = fxo_tmp_ssa_s389.xyz;
                    precise float4 fxo_tmp_precise_s390 = ((-asfloat(r4.yzxy)) + asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s391 = asuint((fxo_tmp_precise_s390));
                    r5.xyz = fxo_tmp_ssa_s391.xyz;
                    precise float4 fxo_tmp_precise_s392 = (asfloat(r3.xyzx) * asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s393 = asuint((fxo_tmp_precise_s392));
                    r6.xyz = fxo_tmp_ssa_s393.xyz;
                    precise float4 fxo_tmp_precise_s394 = mad(asfloat(r3.zxyz), asfloat(r5.yzxy), (-asfloat(r6.xyzx)));
                    uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));
                    r3.xyz = fxo_tmp_ssa_s395.xyz;
                    r1.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r1.w = asuint((rsqrt(asfloat(r1.wwww)))).w;
                    precise float4 fxo_tmp_precise_s396 = (asfloat(r1.wwww) * asfloat(r3.xyzx));
                    uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));
                    r3.xyz = fxo_tmp_ssa_s397.xyz;
                    r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r3.w = asuint((asfloat(((asfloat(r1.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    if (asuint((r3.wwww).x) != 0u) {
                        r3.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
                        precise float4 fxo_tmp_precise_s398 = (asfloat(r1.wwww) + asfloat(r1.wwww));
                        uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));
                        r4.w = fxo_tmp_ssa_s399.w;
                        precise float4 fxo_tmp_precise_s400 = mad(asfloat(r3.xyzx), (-asfloat(r4.wwww)), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s401 = asuint((fxo_tmp_precise_s400));
                        r3.xyz = fxo_tmp_ssa_s401.xyz;
                        precise float4 fxo_tmp_precise_s402 = (asfloat(r3.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s403 = asuint((fxo_tmp_precise_s402));
                        r5.xyz = fxo_tmp_ssa_s403.xyz;
                        r2.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r4.w = (r2.wwww >> ((28u).xxxx & 31u)).w;
                        r4.w = (asint((r4.wwww + (4u).xxxx))).w;
                        r4.w = (r2.wwww >> (r4.wwww & 31u)).w;
                        r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r4.wwww)))).w;
                        r2.w = ((r2.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r4.w = (r2.wwww >> ((22u).xxxx & 31u)).w;
                        r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r4.wwww)))).w;
                        r2.w = (r2.wwww >> ((9u).xxxx & 31u)).w;
                        r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s404 = (asfloat(r2.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s405 = asuint((fxo_tmp_precise_s404));
                        r2.w = fxo_tmp_ssa_s405.w;
                        precise float4 fxo_tmp_expr_s406 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s407 = ((-fxo_tmp_expr_s406.xxxx) + fxo_tmp_expr_s406.yyyy);
                        uint4 fxo_tmp_ssa_s408 = asuint((fxo_tmp_precise_s407));
                        r4.w = fxo_tmp_ssa_s408.w;
                        precise float4 fxo_tmp_precise_s409 = mad(asfloat(r2.wwww), asfloat(r4.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
                        r2.w = fxo_tmp_ssa_s410.w;
                        precise float4 fxo_tmp_precise_s411 = (asfloat(r2.wwww) * asfloat(r2.wwww));
                        uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));
                        r4.w = fxo_tmp_ssa_s412.w;
                        r5.w = asuint((asfloat((((0.0f).xxxx < asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
                        r2.w = asuint((asfloat(((asfloat(r2.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r2.w = (asint(((0u - r5.wwww) + r2.wwww))).w;
                        r2.w = asuint((float4(asint(r2.wwww)))).w;
                        precise float4 fxo_tmp_precise_s413 = (asfloat(r2.wwww) * asfloat(r4.wwww));
                        uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));
                        r2.w = fxo_tmp_ssa_s414.w;
                        r2.w = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
                        r3.w = asuint((max(asfloat(r3.wwww), (0.001f).xxxx))).w;
                        r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                        precise float4 fxo_tmp_precise_s415 = (asfloat(r3.wwww) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s416 = asuint((fxo_tmp_precise_s415));
                        r3.w = fxo_tmp_ssa_s416.w;
                        precise float4 fxo_tmp_precise_s417 = (asfloat(r2.xyzx) * asfloat(r3.wwww));
                        uint4 fxo_tmp_ssa_s418 = asuint((fxo_tmp_precise_s417));
                        r6.xyz = fxo_tmp_ssa_s418.xyz;
                        r5.xyz = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r5.xyzx) : asfloat(r6.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s419 = (float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s420 = asuint((fxo_tmp_precise_s419));
                        r2.w = fxo_tmp_ssa_s420.w;
                        precise float4 fxo_tmp_precise_s421 = ((-asfloat(r1.xyzx)) + asfloat(r4.xyzx));
                        uint4 fxo_tmp_ssa_s422 = asuint((fxo_tmp_precise_s421));
                        r6.xyz = fxo_tmp_ssa_s422.xyz;
                        r3.w = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).w;
                        r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                        precise float4 fxo_tmp_precise_s423 = (asfloat(r3.wwww) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
                        r6.xyz = fxo_tmp_ssa_s424.xyz;
                        precise float4 fxo_tmp_precise_s425 = mad(asfloat(r2.wwww), asfloat(r6.xyzx), asfloat(r4.xyzx));
                        uint4 fxo_tmp_ssa_s426 = asuint((fxo_tmp_precise_s425));
                        r4.xyz = fxo_tmp_ssa_s426.xyz;
                        precise float4 fxo_tmp_precise_s427 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
                        r2.w = fxo_tmp_ssa_s428.w;
                        r1.w = asuint((saturate(asfloat(r1.wwww)))).w;
                        precise float4 fxo_precise_1101 = ((-asfloat(r1.wwww)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1101_0 = asuint((fxo_precise_1101));
                        r1.w = fxo_ssa_1101_0.w;
                        precise float4 fxo_tmp_precise_s431 = (asfloat(r1.wwww) * asfloat(r2.wwww));
                        uint4 fxo_tmp_ssa_s432 = asuint((fxo_tmp_precise_s431));
                        r1.w = fxo_tmp_ssa_s432.w;
                        precise float4 fxo_tmp_precise_s433 = mad(asfloat(r3.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.xyzx)));
                        uint4 fxo_tmp_ssa_s434 = asuint((fxo_tmp_precise_s433));
                        r3.xyz = fxo_tmp_ssa_s434.xyz;
                        precise float4 fxo_tmp_precise_s435 = mad(asfloat(r3.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
                        r3.xyz = fxo_tmp_ssa_s436.xyz;
                        r1.w = asuint((min(abs(asfloat(r1.wwww)), (1.0f).xxxx))).w;
                        precise float4 fxo_precise_1147 = ((-asfloat(r1.wwww)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1147_0 = asuint((fxo_precise_1147));
                        r1.w = fxo_ssa_1147_0.w;
                        precise float4 fxo_tmp_precise_s437 = (asfloat(r1.wwww) * asfloat(r3.xyzx));
                        uint4 fxo_tmp_ssa_s438 = asuint((fxo_tmp_precise_s437));
                        r3.xyz = fxo_tmp_ssa_s438.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r4.xyzx) : asfloat(r1.xyzx))).xyz;
                        r2.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzx) : asfloat(r5.xyzx))).xyz;
                        r0.w = ((r0.wwww & (4293918720u).xxxx)).w;
                    }
                }
            }
        }
        else {
            r3.z = ((r3.wwww & r3.zzzz)).z;
            if (asuint((r3.zzzz).x) != 0u) {
                precise float4 fxo_tmp_precise_s441 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
                uint4 fxo_tmp_ssa_s442 = asuint((fxo_tmp_precise_s441));
                r3.z = fxo_tmp_ssa_s442.z;
                precise float4 fxo_tmp_precise_s443 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r3.zzzz));
                uint4 fxo_tmp_ssa_s444 = asuint((fxo_tmp_precise_s443));
                r3.z = fxo_tmp_ssa_s444.z;
                precise float4 fxo_tmp_precise_s445 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r3.zzzz));
                uint4 fxo_tmp_ssa_s446 = asuint((fxo_tmp_precise_s445));
                r3.z = fxo_tmp_ssa_s446.z;
                precise float4 fxo_tmp_precise_s447 = (asfloat(r3.zzzz) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
                uint4 fxo_tmp_ssa_s448 = asuint((fxo_tmp_precise_s447));
                r3.z = fxo_tmp_ssa_s448.z;
                precise float4 fxo_tmp_precise_s449 = mad(asfloat(r3.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s450 = asuint((fxo_tmp_precise_s449));
                r3.xy = fxo_tmp_ssa_s450.xy;
                precise float4 fxo_tmp_precise_s451 = (asfloat(r3.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx);
                uint4 fxo_tmp_ssa_s452 = asuint((fxo_tmp_precise_s451));
                r4.xy = fxo_tmp_ssa_s452.xy;
                r4.xy = asuint((asfloat(uint4(asfloat(r4.xyxx))))).xy;
                r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r3.w = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).yzwx)).w;
                precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_340 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_340_0 = asuint((fxo_precise_340));
                r4.z = fxo_ssa_340_0.z;
                precise float4 fxo_tmp_precise_s456 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s457 = asuint((fxo_tmp_precise_s456));
                r4.w = fxo_tmp_ssa_s457.w;
                precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                precise float4 fxo_precise_357 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_357_0 = asuint((fxo_precise_357));
                r5.x = fxo_ssa_357_0.x;
                precise float4 fxo_tmp_precise_s460 = mad(asfloat(r4.wwww), asfloat(r5.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s461 = asuint((fxo_tmp_precise_s460));
                r4.w = fxo_tmp_ssa_s461.w;
                precise float4 fxo_tmp_precise_s462 = (asfloat(r4.zzzz) / asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s463 = asuint((fxo_tmp_precise_s462));
                r4.z = fxo_tmp_ssa_s463.z;
                precise float4 fxo_tmp_precise_s464 = (asfloat(r3.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy);
                uint4 fxo_tmp_ssa_s465 = asuint((fxo_tmp_precise_s464));
                r4.w = fxo_tmp_ssa_s465.w;
                r4.w = asuint((asfloat(((asfloat(r4.zzzz) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_tmp_precise_s466 = (asfloat(r3.zzzz) + (-float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy));
                uint4 fxo_tmp_ssa_s467 = asuint((fxo_tmp_precise_s466));
                r3.z = fxo_tmp_ssa_s467.z;
                precise float4 fxo_tmp_precise_s468 = (asfloat(r4.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s469 = asuint((fxo_tmp_precise_s468));
                r4.z = fxo_tmp_ssa_s469.z;
                r3.z = asuint((asfloat(((asfloat(r3.zzzz) < asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).z;
                r3.z = ((r3.zzzz & r4.wwww)).z;
                if (asuint((r3.zzzz).x) != 0u) {
                    precise float4 fxo_tmp_expr_s470 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s471 = ((-fxo_tmp_expr_s470.zzzz) + fxo_tmp_expr_s470.xxxx);
                    uint4 fxo_tmp_ssa_s472 = asuint((fxo_tmp_precise_s471));
                    r3.z = fxo_tmp_ssa_s472.z;
                    precise float4 fxo_tmp_precise_s473 = mad(asfloat(r3.wwww), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s474 = asuint((fxo_tmp_precise_s473));
                    r3.w = fxo_tmp_ssa_s474.w;
                    r4.xyzw = (asint((r4.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                    r5.xy = r4.zwzz.xy;
                    r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r5.x = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).xyzw)).x;
                    r4.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                    r4.x = asuint((g_collisionDepthMap.Load(asint(r4.xyzw).xyz).xyzw)).x;
                    precise float4 fxo_tmp_precise_s475 = mad(asfloat(r5.xxxx), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s476 = asuint((fxo_tmp_precise_s475));
                    r4.y = fxo_tmp_ssa_s476.y;
                    precise float4 fxo_tmp_precise_s477 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s478 = asuint((fxo_tmp_precise_s477));
                    r4.y = fxo_tmp_ssa_s478.y;
                    precise float4 fxo_tmp_precise_s479 = mad(asfloat(r4.xxxx), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s480 = asuint((fxo_tmp_precise_s479));
                    r3.z = fxo_tmp_ssa_s480.z;
                    precise float4 fxo_tmp_precise_s481 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.zzzw));
                    uint4 fxo_tmp_ssa_s482 = asuint((fxo_tmp_precise_s481));
                    r3.zw = fxo_tmp_ssa_s482.zw;
                    precise float4 fxo_tmp_precise_s483 = (asfloat(r3.xxyx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx));
                    uint4 fxo_tmp_ssa_s484 = asuint((fxo_tmp_precise_s483));
                    r4.xz = fxo_tmp_ssa_s484.xz;
                    precise float4 fxo_tmp_precise_s485 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s486 = asuint((fxo_tmp_precise_s485));
                    r3.w = fxo_tmp_ssa_s486.w;
                    precise float4 fxo_tmp_precise_s487 = (asfloat(r4.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s487)).xyzw;
                    precise float4 fxo_tmp_precise_s488 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s488)).xyzw;
                    precise float4 fxo_precise_575 = mad(asfloat(r3.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_precise_575)).xyzw;
                    precise float4 fxo_precise_585 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_585)).xyzw;
                    precise float4 fxo_tmp_precise_s491 = (asfloat(r5.xxyz) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s492 = asuint((fxo_tmp_precise_s491));
                    r4.xzw = fxo_tmp_ssa_s492.xzw;
                    precise float4 fxo_tmp_precise_s493 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r3.xyxx));
                    uint4 fxo_tmp_ssa_s494 = asuint((fxo_tmp_precise_s493));
                    r5.xy = fxo_tmp_ssa_s494.xy;
                    precise float4 fxo_tmp_precise_s495 = (asfloat(r5.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s496 = asuint((fxo_tmp_precise_s495));
                    r5.xy = fxo_tmp_ssa_s496.xy;
                    precise float4 fxo_tmp_precise_s497 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s498 = asuint((fxo_tmp_precise_s497));
                    r3.w = fxo_tmp_ssa_s498.w;
                    precise float4 fxo_tmp_precise_s499 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s499)).xyzw;
                    precise float4 fxo_tmp_precise_s500 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s500)).xyzw;
                    precise float4 fxo_precise_650 = mad(asfloat(r3.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_precise_650)).xyzw;
                    precise float4 fxo_precise_660 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_precise_660)).xyzw;
                    precise float4 fxo_tmp_precise_s501 = (asfloat(r5.yzxy) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s502 = asuint((fxo_tmp_precise_s501));
                    r5.xyz = fxo_tmp_ssa_s502.xyz;
                    precise float4 fxo_tmp_precise_s503 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r3.xyxx));
                    uint4 fxo_tmp_ssa_s504 = asuint((fxo_tmp_precise_s503));
                    r3.xy = fxo_tmp_ssa_s504.xy;
                    precise float4 fxo_tmp_precise_s505 = (asfloat(r3.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s506 = asuint((fxo_tmp_precise_s505));
                    r3.xy = fxo_tmp_ssa_s506.xy;
                    precise float4 fxo_tmp_precise_s507 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s508 = asuint((fxo_tmp_precise_s507));
                    r3.z = fxo_tmp_ssa_s508.z;
                    precise float4 fxo_tmp_precise_s509 = (asfloat(r3.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s509)).xyzw;
                    precise float4 fxo_tmp_precise_s510 = mad(asfloat(r3.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s510)).xyzw;
                    precise float4 fxo_tmp_precise_s511 = mad(asfloat(r3.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r3.xyzw = asuint((fxo_tmp_precise_s511)).xyzw;
                    precise float4 fxo_tmp_precise_s512 = (asfloat(r3) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r3.xyzw = asuint((fxo_tmp_precise_s512)).xyzw;
                    precise float4 fxo_tmp_precise_s513 = (asfloat(r3.zxyz) / asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s514 = asuint((fxo_tmp_precise_s513));
                    r3.xyz = fxo_tmp_ssa_s514.xyz;
                    precise float4 fxo_tmp_precise_s515 = ((-asfloat(r4.wxzw)) + asfloat(r3.xyzx));
                    uint4 fxo_tmp_ssa_s516 = asuint((fxo_tmp_precise_s515));
                    r3.xyz = fxo_tmp_ssa_s516.xyz;
                    precise float4 fxo_tmp_precise_s517 = ((-asfloat(r4.zwxz)) + asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s518 = asuint((fxo_tmp_precise_s517));
                    r5.xyz = fxo_tmp_ssa_s518.xyz;
                    precise float4 fxo_tmp_precise_s519 = (asfloat(r3.xyzx) * asfloat(r5.xyzx));
                    uint4 fxo_tmp_ssa_s520 = asuint((fxo_tmp_precise_s519));
                    r6.xyz = fxo_tmp_ssa_s520.xyz;
                    precise float4 fxo_tmp_precise_s521 = mad(asfloat(r3.zxyz), asfloat(r5.yzxy), (-asfloat(r6.xyzx)));
                    uint4 fxo_tmp_ssa_s522 = asuint((fxo_tmp_precise_s521));
                    r3.xyz = fxo_tmp_ssa_s522.xyz;
                    r3.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                    precise float4 fxo_tmp_precise_s523 = (asfloat(r3.wwww) * asfloat(r3.xyzx));
                    uint4 fxo_tmp_ssa_s524 = asuint((fxo_tmp_precise_s523));
                    r3.xyz = fxo_tmp_ssa_s524.xyz;
                    r3.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                    r4.y = asuint((asfloat(((asfloat(r3.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                    if (asuint((r4.yyyy).x) != 0u) {
                        r4.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
                        precise float4 fxo_tmp_precise_s525 = (asfloat(r3.wwww) + asfloat(r3.wwww));
                        uint4 fxo_tmp_ssa_s526 = asuint((fxo_tmp_precise_s525));
                        r5.x = fxo_tmp_ssa_s526.x;
                        precise float4 fxo_tmp_precise_s527 = mad(asfloat(r3.xyzx), (-asfloat(r5.xxxx)), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s528 = asuint((fxo_tmp_precise_s527));
                        r3.xyz = fxo_tmp_ssa_s528.xyz;
                        precise float4 fxo_tmp_precise_s529 = (asfloat(r3.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s530 = asuint((fxo_tmp_precise_s529));
                        r5.xyz = fxo_tmp_ssa_s530.xyz;
                        r2.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r5.w = (r2.wwww >> ((28u).xxxx & 31u)).w;
                        r5.w = (asint((r5.wwww + (4u).xxxx))).w;
                        r5.w = (r2.wwww >> (r5.wwww & 31u)).w;
                        r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r5.wwww)))).w;
                        r2.w = ((r2.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r5.w = (r2.wwww >> ((22u).xxxx & 31u)).w;
                        r2.w = ((uint4)((asuint(r2.wwww) ^ asuint(r5.wwww)))).w;
                        r2.w = (r2.wwww >> ((9u).xxxx & 31u)).w;
                        r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s531 = (asfloat(r2.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s532 = asuint((fxo_tmp_precise_s531));
                        r2.w = fxo_tmp_ssa_s532.w;
                        precise float4 fxo_tmp_expr_s533 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s534 = ((-fxo_tmp_expr_s533.xxxx) + fxo_tmp_expr_s533.yyyy);
                        uint4 fxo_tmp_ssa_s535 = asuint((fxo_tmp_precise_s534));
                        r5.w = fxo_tmp_ssa_s535.w;
                        precise float4 fxo_tmp_precise_s536 = mad(asfloat(r2.wwww), asfloat(r5.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
                        r2.w = fxo_tmp_ssa_s537.w;
                        precise float4 fxo_tmp_precise_s538 = (asfloat(r2.wwww) * asfloat(r2.wwww));
                        uint4 fxo_tmp_ssa_s539 = asuint((fxo_tmp_precise_s538));
                        r5.w = fxo_tmp_ssa_s539.w;
                        r6.x = asuint((asfloat((((0.0f).xxxx < asfloat(r2.wwww))) ? 0xffffffffu : 0u))).x;
                        r2.w = asuint((asfloat(((asfloat(r2.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r2.w = (asint(((0u - r6.xxxx) + r2.wwww))).w;
                        r2.w = asuint((float4(asint(r2.wwww)))).w;
                        precise float4 fxo_tmp_precise_s540 = (asfloat(r2.wwww) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s541 = asuint((fxo_tmp_precise_s540));
                        r2.w = fxo_tmp_ssa_s541.w;
                        r2.w = asuint((asfloat(((asfloat(r4.yyyy) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
                        r4.y = asuint((max(asfloat(r4.yyyy), (0.001f).xxxx))).y;
                        r4.y = asuint((rsqrt(asfloat(r4.yyyy)))).y;
                        precise float4 fxo_tmp_precise_s542 = (asfloat(r4.yyyy) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s543 = asuint((fxo_tmp_precise_s542));
                        r4.y = fxo_tmp_ssa_s543.y;
                        precise float4 fxo_tmp_precise_s544 = (asfloat(r2.xyzx) * asfloat(r4.yyyy));
                        uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
                        r6.xyz = fxo_tmp_ssa_s545.xyz;
                        r5.xyz = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r5.xyzx) : asfloat(r6.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s546 = (float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s547 = asuint((fxo_tmp_precise_s546));
                        r2.w = fxo_tmp_ssa_s547.w;
                        precise float4 fxo_tmp_precise_s548 = ((-asfloat(r1.xyzx)) + asfloat(r4.xzwx));
                        uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
                        r6.xyz = fxo_tmp_ssa_s549.xyz;
                        r4.y = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).y;
                        r4.y = asuint((rsqrt(asfloat(r4.yyyy)))).y;
                        precise float4 fxo_tmp_precise_s550 = (asfloat(r4.yyyy) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s551 = asuint((fxo_tmp_precise_s550));
                        r6.xyz = fxo_tmp_ssa_s551.xyz;
                        precise float4 fxo_tmp_precise_s552 = mad(asfloat(r2.wwww), asfloat(r6.xyzx), asfloat(r4.xzwx));
                        uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
                        r4.xyz = fxo_tmp_ssa_s553.xyz;
                        precise float4 fxo_tmp_precise_s554 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
                        r2.w = fxo_tmp_ssa_s555.w;
                        r3.w = asuint((saturate(asfloat(r3.wwww)))).w;
                        precise float4 fxo_tmp_precise_s556 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s557 = asuint((fxo_tmp_precise_s556));
                        r3.w = fxo_tmp_ssa_s557.w;
                        precise float4 fxo_tmp_precise_s558 = (asfloat(r2.wwww) * asfloat(r3.wwww));
                        uint4 fxo_tmp_ssa_s559 = asuint((fxo_tmp_precise_s558));
                        r2.w = fxo_tmp_ssa_s559.w;
                        precise float4 fxo_tmp_precise_s560 = mad(asfloat(r3.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.xyzx)));
                        uint4 fxo_tmp_ssa_s561 = asuint((fxo_tmp_precise_s560));
                        r3.xyz = fxo_tmp_ssa_s561.xyz;
                        precise float4 fxo_tmp_precise_s562 = mad(asfloat(r3.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.xyzx));
                        uint4 fxo_tmp_ssa_s563 = asuint((fxo_tmp_precise_s562));
                        r3.xyz = fxo_tmp_ssa_s563.xyz;
                        r2.w = asuint((min(abs(asfloat(r2.wwww)), (1.0f).xxxx))).w;
                        precise float4 fxo_tmp_precise_s564 = ((-asfloat(r2.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s565 = asuint((fxo_tmp_precise_s564));
                        r2.w = fxo_tmp_ssa_s565.w;
                        precise float4 fxo_tmp_precise_s566 = (asfloat(r2.wwww) * asfloat(r3.xyzx));
                        uint4 fxo_tmp_ssa_s567 = asuint((fxo_tmp_precise_s566));
                        r3.xyz = fxo_tmp_ssa_s567.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r4.xyzx) : asfloat(r1.xyzx))).xyz;
                        r2.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3.xyzx) : asfloat(r5.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s568 = (asfloat(r1.wwww) * (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s569 = asuint((fxo_tmp_precise_s568));
                        r1.w = fxo_tmp_ssa_s569.w;
                        r1.w = asuint((asfloat(uint4(asfloat(r1.wwww))))).w;
                        r0.w = ((uint4)((asuint(r0.wwww) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r1.wwww) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).w;
                    }
                }
            }
        }
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r1.xyzx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r1.xyzx).y);
        g_particles.Store(asuint(r0.xxxx).x + 8u, asuint(r1.xyzx).z);
        g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r0.wwww).x);
        g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r2.xyzx).x);
        g_particles.Store(asuint(r0.zzzz).x + 4u, asuint(r2.xyzx).y);
        g_particles.Store(asuint(r0.zzzz).x + 8u, asuint(r2.xyzx).z);
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool DieOnCollision, uniform bool UseParticleSize)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xxyz));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.yzw = fxo_tmp_ssa_s4.yzw;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r2.x = fxo_tmp_ssa_s6.x;
    r2.yzw = fxo_tmp_ssa_s7.yzw;
    r3.x = ((r2.xxxx & (1048575u).xxxx)).x;
    uint4 fxo_tmp_ssa_s8 = asuint((float4(r3.xxxx)));
    r3.x = fxo_tmp_ssa_s8.x;
    if (DieOnCollision == true) {
        r3.y = (r2.xxxx >> ((20u).xxxx & 31u)).y;
        uint4 fxo_tmp_ssa_s9 = asuint((float4(r3.yyyy)));
        precise float4 fxo_tmp_precise_s10 = (asfloat(uint4(r3.x, r3.x, fxo_tmp_ssa_s9.y, r3.x)) * float4(9.5367526e-05f, 0.0f, 0.024420027f, 0.0f));
        uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
        uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).x;
        precise float4 fxo_tmp_precise_s13 = mad(asfloat(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)), (0.024420027f).xxxx, (-asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12))));
        uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
        uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s14).y;
        uint4 fxo_tmp_ssa_s16 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)))) ? 0xffffffffu : 0u)));
        r3.x = asuint(fxo_tmp_ssa_s11).x;
        r3.y = fxo_tmp_ssa_s16.y;
        r3.z = asuint(fxo_tmp_ssa_s11).z;
        if (asuint((r3.yyyy).x) != 0u) {
            return;
        }
    }
    else {
        r3.z = (r2.xxxx >> ((20u).xxxx & 31u)).z;
        uint4 fxo_tmp_ssa_s172 = asuint((float4(r3.zzzz)));
        precise float4 fxo_tmp_precise_s173 = (asfloat(uint4(r3.x, r3.x, r3.x, fxo_tmp_ssa_s172.z)) * float4(0.0f, 9.5367526e-05f, 0.0f, 0.024420027f));
        uint4 fxo_tmp_ssa_s174 = asuint((fxo_tmp_precise_s173));
        uint fxo_tmp_expr_s175 = asuint(fxo_tmp_ssa_s174).y;
        precise float4 fxo_tmp_precise_s176 = mad(asfloat(uint4(fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s172.z)), (0.024420027f).xxxx, (-asfloat(uint4(fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_expr_s175, fxo_tmp_expr_s175))));
        uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
        uint fxo_tmp_expr_s178 = asuint(fxo_tmp_ssa_s177).z;
        uint4 fxo_tmp_ssa_s179 = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).zzzz >= asfloat(uint4(fxo_tmp_expr_s178, fxo_tmp_expr_s178, fxo_tmp_expr_s178, fxo_tmp_expr_s178)))) ? 0xffffffffu : 0u)));
        r3.y = asuint(fxo_tmp_ssa_s174).y;
        r3.z = fxo_tmp_ssa_s179.z;
        r3.w = asuint(fxo_tmp_ssa_s174).w;
        if (asuint((r3.zzzz).x) != 0u) {
            return;
        }
    }
    precise float4 fxo_tmp_precise_s17 = (asfloat(r1.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).xywx);
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    precise float4 fxo_tmp_precise_s19 = mad(asfloat(r1.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).x)));
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    precise float4 fxo_tmp_precise_s21 = mad(asfloat(r1.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).x)));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(asuint(fxo_tmp_ssa_s22).x, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).x)) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).xywx);
    uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
    uint4 fxo_tmp_expr_s25 = asuint(fxo_tmp_ssa_s24);
    if (DieOnCollision == true) {
        precise float4 fxo_tmp_precise_s26 = (asfloat(uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y)) / asfloat(uint4(fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z)));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        r3.y = asuint(fxo_tmp_ssa_s27).y;
        r3.w = asuint(fxo_tmp_ssa_s27).w;
        r4.xy = asuint(asfloat(((float4(-1.0f, -1.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).w, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y)))) ? 0xffffffffu : 0u)).xy;
        r4.zw = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).y, asuint(fxo_tmp_ssa_s27).w)) < float4(0.0f, 0.0f, 1.0f, 1.0f))) ? 0xffffffffu : 0u)).zw;
        r4.xy = ((r4.xyxx & r4.zwzz)).xy;
        r4.x = ((r4.yyyy & r4.xxxx)).x;
        if (asuint((r4.xxxx).x) != 0u) {
            precise float4 fxo_tmp_precise_s28 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
            uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
            r4.x = fxo_tmp_ssa_s29.x;
            precise float4 fxo_tmp_precise_s30 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            r4.x = fxo_tmp_ssa_s31.x;
            precise float4 fxo_tmp_precise_s32 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            r4.x = fxo_tmp_ssa_s33.x;
            precise float4 fxo_tmp_precise_s34 = (asfloat(r4.xxxx) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
            uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
            r4.x = fxo_tmp_ssa_s35.x;
            if (UseParticleSize == true) {
                r4.y = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).y;
                r4.z = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz))).z;
                r4.z = asuint((asfloat(g_particles.Load4(asuint(r4.zzzz).x)).xxxx)).z;
                r4.y = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r4.zzzz) : float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy)).y;
            }
            else {
            }
            precise float4 fxo_tmp_precise_s36 = mad(asfloat(r3.yyyw), float4(0.0f, 0.5f, 0.0f, -0.5f), float4(0.0f, 0.5f, 0.0f, 0.5f));
            uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
            r3.yw = fxo_tmp_ssa_s37.yw;
            if (UseParticleSize == true) {
                precise float4 fxo_tmp_precise_s38 = (asfloat(r3.yyyw) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy);
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                r4.zw = fxo_tmp_ssa_s39.zw;
                r5.xy = asuint((asfloat(uint4(asfloat(r4.zwzz))))).xy;
            }
            else {
                precise float4 fxo_tmp_precise_s328 = (asfloat(r3.yywy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxyx);
                uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
                r4.yz = fxo_tmp_ssa_s329.yz;
                r5.xy = asuint((asfloat(uint4(asfloat(r4.yzyy))))).xy;
            }
            r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            if (UseParticleSize == true) {
                r4.z = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yzxw)).z;
            }
            else {
                r4.y = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yxzw)).y;
            }
            precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            if (UseParticleSize == true) {
                precise float4 fxo_precise_387 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_387_0 = asuint((fxo_precise_387));
                r4.w = fxo_ssa_387_0.w;
                precise float4 fxo_tmp_precise_s43 = ((-asfloat(r4.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
                r5.z = fxo_tmp_ssa_s44.z;
            }
            else {
                precise float4 fxo_precise_349 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
                r4.z = fxo_ssa_349_0.z;
                precise float4 fxo_tmp_precise_s330 = ((-asfloat(r4.yyyy)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s331 = asuint((fxo_tmp_precise_s330));
                r4.w = fxo_tmp_ssa_s331.w;
            }
            precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            if (UseParticleSize == true) {
                precise float4 fxo_precise_404 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_404_0 = asuint((fxo_precise_404));
                r5.w = fxo_ssa_404_0.w;
                precise float4 fxo_tmp_precise_s47 = mad(asfloat(r5.zzzz), asfloat(r5.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
                r5.z = fxo_tmp_ssa_s48.z;
                precise float4 fxo_tmp_precise_s49 = (asfloat(r4.wwww) / asfloat(r5.zzzz));
                uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
                r4.w = fxo_tmp_ssa_s50.w;
                precise float4 fxo_tmp_precise_s51 = (asfloat(r4.yyyy) + asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s52 = asuint((fxo_tmp_precise_s51));
                r5.z = fxo_tmp_ssa_s52.z;
                r5.z = asuint((asfloat(((asfloat(r4.wwww) < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).z;
                precise float4 fxo_tmp_precise_s53 = ((-asfloat(r4.yyyy)) + asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
                r4.x = fxo_tmp_ssa_s54.x;
                precise float4 fxo_tmp_precise_s55 = (asfloat(r4.wwww) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
                r4.w = fxo_tmp_ssa_s56.w;
                r4.x = asuint((asfloat(((asfloat(r4.xxxx) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).x;
                r4.x = ((r4.xxxx & r5.zzzz)).x;
            }
            else {
                precise float4 fxo_precise_366 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_366_0 = asuint((fxo_precise_366));
                r5.z = fxo_ssa_366_0.z;
                precise float4 fxo_tmp_precise_s332 = mad(asfloat(r4.wwww), asfloat(r5.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s333 = asuint((fxo_tmp_precise_s332));
                r4.w = fxo_tmp_ssa_s333.w;
                precise float4 fxo_tmp_precise_s334 = (asfloat(r4.zzzz) / asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s335 = asuint((fxo_tmp_precise_s334));
                r4.z = fxo_tmp_ssa_s335.z;
                precise float4 fxo_tmp_precise_s336 = (asfloat(r4.xxxx) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy);
                uint4 fxo_tmp_ssa_s337 = asuint((fxo_tmp_precise_s336));
                r4.w = fxo_tmp_ssa_s337.w;
                r4.w = asuint((asfloat(((asfloat(r4.zzzz) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_tmp_precise_s338 = (asfloat(r4.xxxx) + (-float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy));
                uint4 fxo_tmp_ssa_s339 = asuint((fxo_tmp_precise_s338));
                r4.x = fxo_tmp_ssa_s339.x;
                precise float4 fxo_tmp_precise_s340 = (asfloat(r4.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s341 = asuint((fxo_tmp_precise_s340));
                r4.z = fxo_tmp_ssa_s341.z;
                r4.x = asuint((asfloat(((asfloat(r4.xxxx) < asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).x;
                r4.x = ((r4.xxxx & r4.wwww)).x;
            }
            if (asuint((r4.xxxx).x) != 0u) {
                if (UseParticleSize == true) {
                    precise float4 fxo_tmp_expr_s57 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s58 = ((-fxo_tmp_expr_s57.zzzz) + fxo_tmp_expr_s57.xxxx);
                    uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
                    r4.x = fxo_tmp_ssa_s59.x;
                    precise float4 fxo_tmp_precise_s60 = mad(asfloat(r4.zzzz), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
                    r4.z = fxo_tmp_ssa_s61.z;
                    precise float4 fxo_tmp_precise_s62 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
                    r4.z = fxo_tmp_ssa_s63.z;
                }
                else {
                    precise float4 fxo_tmp_expr_s342 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s343 = ((-fxo_tmp_expr_s342.zzzz) + fxo_tmp_expr_s342.xxxx);
                    uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));
                    r4.x = fxo_tmp_ssa_s344.x;
                    precise float4 fxo_tmp_precise_s345 = mad(asfloat(r4.yyyy), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
                    r4.y = fxo_tmp_ssa_s346.y;
                    precise float4 fxo_tmp_precise_s347 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
                    r4.y = fxo_tmp_ssa_s348.y;
                }
                r5.xyzw = (asint((r5.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                r6.xy = r5.zwzz.xy;
                r6.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                if (UseParticleSize == true) {
                    r4.w = asuint((g_collisionDepthMap.Load(asint(r6.xyzw).xyz).yzwx)).w;
                }
                else {
                    r4.z = asuint((g_collisionDepthMap.Load(asint(r6.xyzw).xyz).yzxw)).z;
                }
                r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                if (UseParticleSize == true) {
                    r5.x = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).xyzw)).x;
                    precise float4 fxo_tmp_precise_s64 = mad(asfloat(r4.wwww), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
                    r4.w = fxo_tmp_ssa_s65.w;
                    precise float4 fxo_tmp_precise_s66 = mad(asfloat(r5.xxxx), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
                    r4.x = fxo_tmp_ssa_s67.x;
                    precise float4 fxo_tmp_precise_s68 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.xxxw));
                    uint4 fxo_tmp_ssa_s69 = asuint((fxo_tmp_precise_s68));
                    r4.xw = fxo_tmp_ssa_s69.xw;
                    precise float4 fxo_tmp_precise_s70 = (asfloat(r3.ywyy) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
                    r5.xy = fxo_tmp_ssa_s71.xy;
                    precise float4 fxo_tmp_precise_s72 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s73 = asuint((fxo_tmp_precise_s72));
                    r4.z = fxo_tmp_ssa_s73.z;
                    precise float4 fxo_tmp_precise_s74 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s74)).xyzw;
                    precise float4 fxo_tmp_precise_s75 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s75)).xyzw;
                    precise float4 fxo_tmp_precise_s76 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s76)).xyzw;
                    precise float4 fxo_tmp_precise_s77 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s77)).xyzw;
                    precise float4 fxo_tmp_precise_s78 = (asfloat(r5.xyzx) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                    r5.xyz = fxo_tmp_ssa_s79.xyz;
                    precise float4 fxo_tmp_precise_s80 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r3.ywyy));
                    uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                    r6.xy = fxo_tmp_ssa_s81.xy;
                    precise float4 fxo_tmp_precise_s82 = (asfloat(r6.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                    r6.xy = fxo_tmp_ssa_s83.xy;
                    precise float4 fxo_tmp_precise_s84 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
                    r4.z = fxo_tmp_ssa_s85.z;
                    precise float4 fxo_tmp_precise_s86 = (asfloat(r6.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s86)).xyzw;
                    precise float4 fxo_tmp_precise_s87 = mad(asfloat(r6.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r6.xyzw = asuint((fxo_tmp_precise_s87)).xyzw;
                    precise float4 fxo_tmp_precise_s88 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s88)).xyzw;
                    precise float4 fxo_tmp_precise_s89 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s89)).xyzw;
                    precise float4 fxo_tmp_precise_s90 = (asfloat(r6.yzxy) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s91 = asuint((fxo_tmp_precise_s90));
                    r6.xyz = fxo_tmp_ssa_s91.xyz;
                    precise float4 fxo_tmp_precise_s92 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw), float4(0.0f, 0.0f, 0.0f, 1.0f), asfloat(r3.yyyw));
                    uint4 fxo_tmp_ssa_s93 = asuint((fxo_tmp_precise_s92));
                    r3.yw = fxo_tmp_ssa_s93.yw;
                    precise float4 fxo_tmp_precise_s94 = (asfloat(r3.yyyw) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy));
                    uint4 fxo_tmp_ssa_s95 = asuint((fxo_tmp_precise_s94));
                    r3.yw = fxo_tmp_ssa_s95.yw;
                    precise float4 fxo_tmp_precise_s96 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xxxx));
                    uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
                    r4.x = fxo_tmp_ssa_s97.x;
                    precise float4 fxo_tmp_precise_s98 = (asfloat(r3.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s98)).xyzw;
                    precise float4 fxo_tmp_precise_s99 = mad(asfloat(r3.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r7.xyzw = asuint((fxo_tmp_precise_s99)).xyzw;
                    precise float4 fxo_tmp_precise_s100 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r7));
                    r7.xyzw = asuint((fxo_tmp_precise_s100)).xyzw;
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r7) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s101)).xyzw;
                    precise float4 fxo_tmp_precise_s102 = (asfloat(r7.zzxy) / asfloat(r7.wwww));
                    uint4 fxo_tmp_ssa_s103 = asuint((fxo_tmp_precise_s102));
                    r4.xzw = fxo_tmp_ssa_s103.xzw;
                    precise float4 fxo_tmp_precise_s104 = ((-asfloat(r5.zzxy)) + asfloat(r4.xxzw));
                    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
                    r4.xzw = fxo_tmp_ssa_s105.xzw;
                    precise float4 fxo_tmp_precise_s106 = ((-asfloat(r5.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s107 = asuint((fxo_tmp_precise_s106));
                    r6.xyz = fxo_tmp_ssa_s107.xyz;
                    precise float4 fxo_tmp_precise_s108 = (asfloat(r4.xzwx) * asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s109 = asuint((fxo_tmp_precise_s108));
                    r7.xyz = fxo_tmp_ssa_s109.xyz;
                    precise float4 fxo_tmp_precise_s110 = mad(asfloat(r4.wwxz), asfloat(r6.yyzx), (-asfloat(r7.xxyz)));
                    uint4 fxo_tmp_ssa_s111 = asuint((fxo_tmp_precise_s110));
                    r4.xzw = fxo_tmp_ssa_s111.xzw;
                    r3.y = asuint((dot(asfloat(r4.xzwx).xyz, asfloat(r4.xzwx).xyz).xxxx)).y;
                }
                else {
                    r4.w = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yzwx)).w;
                    precise float4 fxo_tmp_precise_s349 = mad(asfloat(r4.zzzz), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
                    r4.z = fxo_tmp_ssa_s350.z;
                    precise float4 fxo_tmp_precise_s351 = mad(asfloat(r4.wwww), asfloat(r4.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
                    r4.x = fxo_tmp_ssa_s352.x;
                    precise float4 fxo_tmp_precise_s353 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.xxzx));
                    uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
                    r4.xz = fxo_tmp_ssa_s354.xz;
                    precise float4 fxo_tmp_precise_s355 = (asfloat(r3.ywyy) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
                    r5.xy = fxo_tmp_ssa_s356.xy;
                    precise float4 fxo_tmp_precise_s357 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.yyyy));
                    uint4 fxo_tmp_ssa_s358 = asuint((fxo_tmp_precise_s357));
                    r4.y = fxo_tmp_ssa_s358.y;
                    precise float4 fxo_tmp_precise_s359 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s359)).xyzw;
                    precise float4 fxo_tmp_precise_s360 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s360)).xyzw;
                    precise float4 fxo_tmp_precise_s361 = mad(asfloat(r4.yyyy), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s361)).xyzw;
                    precise float4 fxo_tmp_precise_s362 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s362)).xyzw;
                    precise float4 fxo_tmp_precise_s363 = (asfloat(r5.xyzx) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s364 = asuint((fxo_tmp_precise_s363));
                    r5.xyz = fxo_tmp_ssa_s364.xyz;
                    precise float4 fxo_tmp_precise_s365 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw, float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r3.yyyw));
                    uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));
                    r4.yw = fxo_tmp_ssa_s366.yw;
                    precise float4 fxo_tmp_precise_s367 = (asfloat(r4.yyyw) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy));
                    uint4 fxo_tmp_ssa_s368 = asuint((fxo_tmp_precise_s367));
                    r4.yw = fxo_tmp_ssa_s368.yw;
                    precise float4 fxo_tmp_precise_s369 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));
                    r4.z = fxo_tmp_ssa_s370.z;
                    precise float4 fxo_tmp_precise_s371 = (asfloat(r4.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s371)).xyzw;
                    precise float4 fxo_tmp_precise_s372 = mad(asfloat(r4.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s372)).xyzw;
                    precise float4 fxo_tmp_precise_s373 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s373)).xyzw;
                    precise float4 fxo_precise_669 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_precise_669)).xyzw;
                    precise float4 fxo_tmp_precise_s375 = (asfloat(r6.yyzx) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));
                    r4.yzw = fxo_tmp_ssa_s376.yzw;
                    precise float4 fxo_tmp_precise_s377 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zzzw), float4(0.0f, 0.0f, 0.0f, 1.0f), asfloat(r3.yyyw));
                    uint4 fxo_tmp_ssa_s378 = asuint((fxo_tmp_precise_s377));
                    r3.yw = fxo_tmp_ssa_s378.yw;
                    precise float4 fxo_tmp_precise_s379 = (asfloat(r3.yyyw) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxxy));
                    uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));
                    r3.yw = fxo_tmp_ssa_s380.yw;
                    precise float4 fxo_tmp_precise_s381 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.xxxx));
                    uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
                    r4.x = fxo_tmp_ssa_s382.x;
                    precise float4 fxo_tmp_precise_s383 = (asfloat(r3.wwww) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s383)).xyzw;
                    precise float4 fxo_tmp_precise_s384 = mad(asfloat(r3.yyyy), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s384)).xyzw;
                    precise float4 fxo_tmp_precise_s385 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s385)).xyzw;
                    precise float4 fxo_precise_745 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_precise_745)).xyzw;
                    precise float4 fxo_tmp_precise_s386 = (asfloat(r6.zxyz) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s387 = asuint((fxo_tmp_precise_s386));
                    r6.xyz = fxo_tmp_ssa_s387.xyz;
                    precise float4 fxo_tmp_precise_s388 = ((-asfloat(r5.zxyz)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s389 = asuint((fxo_tmp_precise_s388));
                    r6.xyz = fxo_tmp_ssa_s389.xyz;
                    precise float4 fxo_tmp_precise_s390 = ((-asfloat(r5.yzxy)) + asfloat(r4.yzwy));
                    uint4 fxo_tmp_ssa_s391 = asuint((fxo_tmp_precise_s390));
                    r4.xyz = fxo_tmp_ssa_s391.xyz;
                    precise float4 fxo_tmp_precise_s392 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s393 = asuint((fxo_tmp_precise_s392));
                    r7.xyz = fxo_tmp_ssa_s393.xyz;
                    precise float4 fxo_tmp_precise_s394 = mad(asfloat(r6.zxyz), asfloat(r4.yzxy), (-asfloat(r7.xyzx)));
                    uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));
                    r4.xyz = fxo_tmp_ssa_s395.xyz;
                    r3.y = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
                }
                r3.y = asuint((rsqrt(asfloat(r3.yyyy)))).y;
                if (UseParticleSize == true) {
                    precise float4 fxo_tmp_precise_s112 = (asfloat(r3.yyyy) * asfloat(r4.xxzw));
                    uint4 fxo_tmp_ssa_s113 = asuint((fxo_tmp_precise_s112));
                    r4.xzw = fxo_tmp_ssa_s113.xzw;
                    r3.y = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r4.xzwx).xyz).xxxx)).y;
                }
                else {
                    precise float4 fxo_tmp_precise_s396 = (asfloat(r3.yyyy) * asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));
                    r4.xyz = fxo_tmp_ssa_s397.xyz;
                    r3.y = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r4.xyzx).xyz).xxxx)).y;
                }
                r3.w = asuint((asfloat(((asfloat(r3.yyyy) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                if (asuint((r3.wwww).x) != 0u) {
                    r3.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                    if (UseParticleSize == true) {
                        precise float4 fxo_tmp_precise_s114 = (asfloat(r3.yyyy) + asfloat(r3.yyyy));
                        uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
                        r5.w = fxo_tmp_ssa_s115.w;
                        precise float4 fxo_tmp_precise_s116 = mad(asfloat(r4.xzwx), (-asfloat(r5.wwww)), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s117 = asuint((fxo_tmp_precise_s116));
                        r6.xyz = fxo_tmp_ssa_s117.xyz;
                        precise float4 fxo_tmp_precise_s118 = (asfloat(r6.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
                        r7.xyz = fxo_tmp_ssa_s119.xyz;
                        r5.w = (((r3.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r6.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
                        r6.w = (asint((r6.wwww + (4u).xxxx))).w;
                        r6.w = (r5.wwww >> (r6.wwww & 31u)).w;
                        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
                        r5.w = ((r5.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r6.w = (r5.wwww >> ((22u).xxxx & 31u)).w;
                        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
                        r5.w = (r5.wwww >> ((9u).xxxx & 31u)).w;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s398 = (asfloat(r3.yyyy) + asfloat(r3.yyyy));
                        uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));
                        r4.w = fxo_tmp_ssa_s399.w;
                        precise float4 fxo_tmp_precise_s400 = mad(asfloat(r4.xyzx), (-asfloat(r4.wwww)), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s401 = asuint((fxo_tmp_precise_s400));
                        r6.xyz = fxo_tmp_ssa_s401.xyz;
                        precise float4 fxo_tmp_precise_s402 = (asfloat(r6.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s403 = asuint((fxo_tmp_precise_s402));
                        r7.xyz = fxo_tmp_ssa_s403.xyz;
                        r4.w = (((r3.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r5.w = (r4.wwww >> ((28u).xxxx & 31u)).w;
                    }
                    r5.w = (asint((r5.wwww + (((UseParticleSize == true) ? (1065353216u) : (4u))).xxxx))).w;
                    if (UseParticleSize == true) {
                        precise float4 fxo_tmp_precise_s120 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s121 = asuint((fxo_tmp_precise_s120));
                        r5.w = fxo_tmp_ssa_s121.w;
                        precise float4 fxo_tmp_expr_s122 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s123 = ((-fxo_tmp_expr_s122.xxxx) + fxo_tmp_expr_s122.yyyy);
                        uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                        r6.w = fxo_tmp_ssa_s124.w;
                        precise float4 fxo_tmp_precise_s125 = mad(asfloat(r5.wwww), asfloat(r6.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s126 = asuint((fxo_tmp_precise_s125));
                        r5.w = fxo_tmp_ssa_s126.w;
                        precise float4 fxo_tmp_precise_s127 = (asfloat(r5.wwww) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s128 = asuint((fxo_tmp_precise_s127));
                        r6.w = fxo_tmp_ssa_s128.w;
                        r7.w = asuint((asfloat((((0.0f).xxxx < asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
                        r5.w = asuint((asfloat(((asfloat(r5.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r5.w = (asint(((0u - r7.wwww) + r5.wwww))).w;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s129 = (asfloat(r5.wwww) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s130 = asuint((fxo_tmp_precise_s129));
                        r5.w = fxo_tmp_ssa_s130.w;
                        r5.w = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
                        r6.w = asuint((max(asfloat(r3.wwww), (0.001f).xxxx))).w;
                        r6.w = asuint((rsqrt(asfloat(r6.wwww)))).w;
                        precise float4 fxo_tmp_precise_s131 = (asfloat(r6.wwww) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                        r6.w = fxo_tmp_ssa_s132.w;
                        precise float4 fxo_tmp_precise_s133 = (asfloat(r2.yzwy) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
                        r8.xyz = fxo_tmp_ssa_s134.xyz;
                        r7.xyz = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r7.xyzx) : asfloat(r8.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s135 = (asfloat(r4.yyyy) * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
                        r5.w = fxo_tmp_ssa_s136.w;
                        precise float4 fxo_tmp_precise_s137 = ((-asfloat(r1.xyzx)) + asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
                        r8.xyz = fxo_tmp_ssa_s138.xyz;
                        r6.w = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                        r6.w = asuint((rsqrt(asfloat(r6.wwww)))).w;
                        precise float4 fxo_tmp_precise_s139 = (asfloat(r6.wwww) * asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
                        r8.xyz = fxo_tmp_ssa_s140.xyz;
                        precise float4 fxo_tmp_precise_s141 = mad(asfloat(r5.wwww), asfloat(r8.xyzx), asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
                        r5.xyz = fxo_tmp_ssa_s142.xyz;
                        precise float4 fxo_tmp_precise_s143 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
                        r5.w = fxo_tmp_ssa_s144.w;
                    }
                    else {
                        r5.w = (r4.wwww >> (r5.wwww & 31u)).w;
                        r4.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.wwww)))).w;
                        r4.w = ((r4.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r5.w = (r4.wwww >> ((22u).xxxx & 31u)).w;
                        r4.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.wwww)))).w;
                        r4.w = (r4.wwww >> ((9u).xxxx & 31u)).w;
                        r4.w = (asint((r4.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s404 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s405 = asuint((fxo_tmp_precise_s404));
                        r4.w = fxo_tmp_ssa_s405.w;
                        precise float4 fxo_tmp_expr_s406 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s407 = ((-fxo_tmp_expr_s406.xxxx) + fxo_tmp_expr_s406.yyyy);
                        uint4 fxo_tmp_ssa_s408 = asuint((fxo_tmp_precise_s407));
                        r5.w = fxo_tmp_ssa_s408.w;
                        precise float4 fxo_tmp_precise_s409 = mad(asfloat(r4.wwww), asfloat(r5.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
                        r4.w = fxo_tmp_ssa_s410.w;
                        precise float4 fxo_tmp_precise_s411 = (asfloat(r4.wwww) * asfloat(r4.wwww));
                        uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));
                        r5.w = fxo_tmp_ssa_s412.w;
                        r6.w = asuint((asfloat((((0.0f).xxxx < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                        r4.w = asuint((asfloat(((asfloat(r4.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r4.w = (asint(((0u - r6.wwww) + r4.wwww))).w;
                        r4.w = asuint((float4(asint(r4.wwww)))).w;
                        precise float4 fxo_tmp_precise_s413 = (asfloat(r4.wwww) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));
                        r4.w = fxo_tmp_ssa_s414.w;
                        r4.w = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r4.wwww))) ? 0xffffffffu : 0u))).w;
                        r5.w = asuint((max(asfloat(r3.wwww), (0.001f).xxxx))).w;
                        r5.w = asuint((rsqrt(asfloat(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s415 = (asfloat(r5.wwww) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s416 = asuint((fxo_tmp_precise_s415));
                        r5.w = fxo_tmp_ssa_s416.w;
                        precise float4 fxo_tmp_precise_s417 = (asfloat(r2.yzwy) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s418 = asuint((fxo_tmp_precise_s417));
                        r8.xyz = fxo_tmp_ssa_s418.xyz;
                        r7.xyz = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r7.xyzx) : asfloat(r8.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s419 = (float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s420 = asuint((fxo_tmp_precise_s419));
                        r4.w = fxo_tmp_ssa_s420.w;
                        precise float4 fxo_tmp_precise_s421 = ((-asfloat(r1.xyzx)) + asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s422 = asuint((fxo_tmp_precise_s421));
                        r8.xyz = fxo_tmp_ssa_s422.xyz;
                        r5.w = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                        r5.w = asuint((rsqrt(asfloat(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s423 = (asfloat(r5.wwww) * asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
                        r8.xyz = fxo_tmp_ssa_s424.xyz;
                        precise float4 fxo_tmp_precise_s425 = mad(asfloat(r4.wwww), asfloat(r8.xyzx), asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s426 = asuint((fxo_tmp_precise_s425));
                        r5.xyz = fxo_tmp_ssa_s426.xyz;
                        precise float4 fxo_tmp_precise_s427 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
                        r4.w = fxo_tmp_ssa_s428.w;
                    }
                    r3.y = asuint((saturate(asfloat(r3.yyyy)))).y;
                    if (UseParticleSize == true) {
                        precise float4 fxo_precise_1137 = ((-asfloat(r3.yyyy)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1137_0 = asuint((fxo_precise_1137));
                        r3.y = fxo_ssa_1137_0.y;
                        precise float4 fxo_tmp_precise_s147 = (asfloat(r3.yyyy) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
                        r3.y = fxo_tmp_ssa_s148.y;
                        precise float4 fxo_tmp_precise_s149 = mad(asfloat(r6.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.yzwy)));
                        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
                        r6.xyz = fxo_tmp_ssa_s150.xyz;
                        precise float4 fxo_tmp_precise_s151 = mad(asfloat(r6.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
                        r6.xyz = fxo_tmp_ssa_s152.xyz;
                    }
                    else {
                        precise float4 fxo_precise_1102 = ((-asfloat(r3.yyyy)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1102_0 = asuint((fxo_precise_1102));
                        r3.y = fxo_ssa_1102_0.y;
                        precise float4 fxo_tmp_precise_s431 = (asfloat(r3.yyyy) * asfloat(r4.wwww));
                        uint4 fxo_tmp_ssa_s432 = asuint((fxo_tmp_precise_s431));
                        r3.y = fxo_tmp_ssa_s432.y;
                        precise float4 fxo_tmp_precise_s433 = mad(asfloat(r6.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.yzwy)));
                        uint4 fxo_tmp_ssa_s434 = asuint((fxo_tmp_precise_s433));
                        r6.xyz = fxo_tmp_ssa_s434.xyz;
                        precise float4 fxo_tmp_precise_s435 = mad(asfloat(r6.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
                        r6.xyz = fxo_tmp_ssa_s436.xyz;
                    }
                    r3.y = asuint((min(abs(asfloat(r3.yyyy)), (1.0f).xxxx))).y;
                    if (UseParticleSize == true) {
                        precise float4 fxo_precise_1183 = ((-asfloat(r3.yyyy)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1183_0 = asuint((fxo_precise_1183));
                        r3.y = fxo_ssa_1183_0.y;
                        precise float4 fxo_tmp_precise_s153 = (asfloat(r3.yyyy) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s154 = asuint((fxo_tmp_precise_s153));
                        r6.xyz = fxo_tmp_ssa_s154.xyz;
                    }
                    else {
                        precise float4 fxo_precise_1148 = ((-asfloat(r3.yyyy)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1148_0 = asuint((fxo_precise_1148));
                        r3.y = fxo_ssa_1148_0.y;
                        precise float4 fxo_tmp_precise_s437 = (asfloat(r3.yyyy) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s438 = asuint((fxo_tmp_precise_s437));
                        r6.xyz = fxo_tmp_ssa_s438.xyz;
                    }
                    r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r5.xyzx) : asfloat(r1.xyzx))).xyz;
                    r2.yzw = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r6.xxyz) : asfloat(r7.xxyz))).yzw;
                    r2.x = ((r2.xxxx & (4293918720u).xxxx)).x;
                    r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                    r3.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
                    r3.y = (asint((r3.yyyy + (4u).xxxx))).y;
                    r3.y = (r0.xxxx >> (r3.yyyy & 31u)).y;
                    r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.yyyy)))).x;
                    r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
                    r3.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
                    r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.yyyy)))).x;
                    r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                    r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
                    if (UseParticleSize == true) {
                        precise float4 fxo_tmp_precise_s155 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s156 = asuint((fxo_tmp_precise_s155));
                        r0.x = fxo_tmp_ssa_s156.x;
                        precise float4 fxo_tmp_expr_s157 = float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold);
                        precise float4 fxo_tmp_precise_s158 = (fxo_tmp_expr_s157.wwww * fxo_tmp_expr_s157.wwww);
                        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
                        r3.y = fxo_tmp_ssa_s159.y;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s439 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s440 = asuint((fxo_tmp_precise_s439));
                        r0.x = fxo_tmp_ssa_s440.x;
                        precise float4 fxo_tmp_expr_s441 = float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold);
                        precise float4 fxo_tmp_precise_s442 = (fxo_tmp_expr_s441.wwww * fxo_tmp_expr_s441.wwww);
                        uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));
                        r3.y = fxo_tmp_ssa_s443.y;
                    }
                    r3.y = asuint((asfloat(((asfloat(r3.wwww) >= asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).y;
                    r0.x = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).xxxx >= asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).x;
                    r0.x = ((r0.xxxx & r3.yyyy)).x;
                    if (asuint((r0.xxxx).x) != 0u) {
                        if (asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                            r0.x = asuint(((1.0f / asfloat(r3.zzzz)))).x;
                            if (UseParticleSize == true) {
                                precise float4 fxo_tmp_precise_s160 = saturate((asfloat(r0.xxxx) * asfloat(r3.xxxx)));
                                uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                                r0.x = fxo_tmp_ssa_s161.x;
                                precise float4 fxo_tmp_precise_s162 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                                uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                                r0.x = fxo_tmp_ssa_s163.x;
                            }
                            else {
                                precise float4 fxo_tmp_precise_s444 = saturate((asfloat(r0.xxxx) * asfloat(r3.xxxx)));
                                uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));
                                r0.x = fxo_tmp_ssa_s445.x;
                                precise float4 fxo_tmp_precise_s446 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                                uint4 fxo_tmp_ssa_s447 = asuint((fxo_tmp_precise_s446));
                                r0.x = fxo_tmp_ssa_s447.x;
                            }
                            r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                            r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                            r3.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                            r3.x = asuint((asfloat(((asfloat(r3.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                            if (UseParticleSize == true) {
                                r3.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xzwx))).xyz;
                            }
                            else {
                                r3.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xyzx))).xyz;
                            }
                            r3.w = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).w;
                            if (UseParticleSize == true) {
                                uint fxo_atomic_previous_1414;
                                g_sensorCounters.InterlockedAdd(asuint(r3.wwww).x, asuint((1u).xxxx).x, fxo_atomic_previous_1414);
                                r5.x = (fxo_atomic_previous_1414.xxxx).x;
                            }
                            else {
                                uint fxo_atomic_previous_1379;
                                g_sensorCounters.InterlockedAdd(asuint(r3.wwww).x, asuint((1u).xxxx).x, fxo_atomic_previous_1379);
                                r5.x = (fxo_atomic_previous_1379.xxxx).x;
                            }
                            r3.w = (r5.xxxx << ((5u).xxxx & 31u)).w;
                            if (UseParticleSize == true) {
                                r5.x = (asint((r3.wwww + (32u).xxxx))).x;
                                r5.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                                r5.z = asuint((rsqrt(asfloat(r5.yyyy)))).z;
                                precise float4 fxo_tmp_precise_s164 = (asfloat(r3.xyzx) * asfloat(r5.zzzz));
                                uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                                r3.xyz = fxo_tmp_ssa_s165.xyz;
                                precise float4 fxo_tmp_precise_s166 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                                r3.xyz = fxo_tmp_ssa_s167.xyz;
                            }
                            else {
                                r4.w = (asint((r3.wwww + (32u).xxxx))).w;
                                r5.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r5.y = asuint((rsqrt(asfloat(r5.xxxx)))).y;
                                precise float4 fxo_tmp_precise_s448 = (asfloat(r3.xyzx) * asfloat(r5.yyyy));
                                uint4 fxo_tmp_ssa_s449 = asuint((fxo_tmp_precise_s448));
                                r3.xyz = fxo_tmp_ssa_s449.xyz;
                                precise float4 fxo_tmp_precise_s450 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s451 = asuint((fxo_tmp_precise_s450));
                                r3.xyz = fxo_tmp_ssa_s451.xyz;
                            }
                            r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                            r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                            r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                            r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                            r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                            r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                            if (UseParticleSize == true) {
                                g_sensorData.Store(asuint(r5.xxxx).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r5.xxxx).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r5.xxxx).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r5.xxxx).x + 12u, asuint(r1.xyzw).w);
                                r3.x = (asint((r5.xxxx + (16u).xxxx))).x;
                                r5.x = asuint((sqrt(asfloat(r5.yyyy)))).x;
                                r3.y = asuint((asfloat(uint4(f32tof16(asfloat(r4.yyyy).x), f32tof16(asfloat(r4.yyyy).y), f32tof16(asfloat(r4.yyyy).z), f32tof16(asfloat(r4.yyyy).w))))).y;
                            }
                            else {
                                g_sensorData.Store(asuint(r4.wwww).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r4.wwww).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r4.wwww).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r4.wwww).x + 12u, asuint(r1.xyzw).w);
                                r3.x = (asint((r4.wwww + (16u).xxxx))).x;
                                r5.x = asuint((sqrt(asfloat(r5.xxxx)))).x;
                                r3.y = asuint((asfloat(uint4(f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.x), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.y), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.z), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.w))))).y;
                            }
                            r0.x = asuint((asfloat(uint4(f32tof16(asfloat(r0.xxxx).x), f32tof16(asfloat(r0.xxxx).y), f32tof16(asfloat(r0.xxxx).z), f32tof16(asfloat(r0.xxxx).w))))).x;
                            r5.w = (((r0.xxxx * (65536u).xxxx) + r3.yyyy)).w;
                            r5.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
                            g_sensorData.Store(asuint(r3.xxxx).x + 0u, asuint(r5.xyzw).x);
                            g_sensorData.Store(asuint(r3.xxxx).x + 4u, asuint(r5.xyzw).y);
                            g_sensorData.Store(asuint(r3.xxxx).x + 8u, asuint(r5.xyzw).z);
                            g_sensorData.Store(asuint(r3.xxxx).x + 12u, asuint(r5.xyzw).w);
                        }
                        else {
                            r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                            r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                            r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                            r0.x = asuint((asfloat(((asfloat(r0.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                            if (UseParticleSize == true) {
                                r3.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xzwx))).xyz;
                            }
                            else {
                                r3.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xyzx))).xyz;
                            }
                            r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).x;
                            if (UseParticleSize == true) {
                                uint fxo_atomic_previous_1625;
                                g_sensorCounters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_1625);
                                r4.x = (fxo_atomic_previous_1625.xxxx).x;
                            }
                            else {
                                uint fxo_atomic_previous_1591;
                                g_sensorCounters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_1591);
                                r4.x = (fxo_atomic_previous_1591.xxxx).x;
                            }
                            r0.x = (r4.xxxx << ((5u).xxxx & 31u)).x;
                            r0.x = (asint((r0.xxxx + (32u).xxxx))).x;
                            r3.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                            r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                            if (UseParticleSize == true) {
                                precise float4 fxo_tmp_precise_s168 = (asfloat(r3.wwww) * asfloat(r3.xyzx));
                                uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                                r3.xyz = fxo_tmp_ssa_s169.xyz;
                                precise float4 fxo_tmp_precise_s170 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                                r3.xyz = fxo_tmp_ssa_s171.xyz;
                            }
                            else {
                                precise float4 fxo_tmp_precise_s452 = (asfloat(r3.wwww) * asfloat(r3.xyzx));
                                uint4 fxo_tmp_ssa_s453 = asuint((fxo_tmp_precise_s452));
                                r3.xyz = fxo_tmp_ssa_s453.xyz;
                                precise float4 fxo_tmp_precise_s454 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s455 = asuint((fxo_tmp_precise_s454));
                                r3.xyz = fxo_tmp_ssa_s455.xyz;
                            }
                            r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                            r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                            r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                            r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                            r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                            r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                            g_sensorData.Store(asuint(r0.xxxx).x + 0u, asuint(r1.xyzw).x);
                            g_sensorData.Store(asuint(r0.xxxx).x + 4u, asuint(r1.xyzw).y);
                            g_sensorData.Store(asuint(r0.xxxx).x + 8u, asuint(r1.xyzw).z);
                            g_sensorData.Store(asuint(r0.xxxx).x + 12u, asuint(r1.xyzw).w);
                        }
                    }
                }
            }
        }
    }
    else {
        precise float4 fxo_tmp_precise_s180 = (asfloat(uint4(fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.y, fxo_tmp_expr_s25.x, fxo_tmp_expr_s25.x)) / asfloat(uint4(fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z, fxo_tmp_expr_s25.z)));
        uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
        r4.xy = asuint(fxo_tmp_ssa_s181).xy;
        r4.zw = asuint(asfloat(((float4(0.0f, 0.0f, -1.0f, -1.0f) < asfloat(uint4(asuint(fxo_tmp_ssa_s181).x, asuint(fxo_tmp_ssa_s181).x, asuint(fxo_tmp_ssa_s181).x, asuint(fxo_tmp_ssa_s181).y)))) ? 0xffffffffu : 0u)).zw;
        r5.xy = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s181).x, asuint(fxo_tmp_ssa_s181).y, asuint(fxo_tmp_ssa_s181).x, asuint(fxo_tmp_ssa_s181).x)) < float4(1.0f, 1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xy;
        r4.zw = ((r4.zzzw & r5.xxxy)).zw;
        r3.z = ((r4.wwww & r4.zzzz)).z;
        if (asuint((r3.zzzz).x) != 0u) {
            precise float4 fxo_tmp_precise_s182 = (asfloat(r1.yyyy) * float4(g_viewMat[1][0], g_viewMat[1][1], g_viewMat[1][2], g_viewMat[1][3]).zzzz);
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            r3.z = fxo_tmp_ssa_s183.z;
            precise float4 fxo_tmp_precise_s184 = mad(asfloat(r1.xxxx), float4(g_viewMat[0][0], g_viewMat[0][1], g_viewMat[0][2], g_viewMat[0][3]).zzzz, asfloat(r3.zzzz));
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            r3.z = fxo_tmp_ssa_s185.z;
            precise float4 fxo_tmp_precise_s186 = mad(asfloat(r1.zzzz), float4(g_viewMat[2][0], g_viewMat[2][1], g_viewMat[2][2], g_viewMat[2][3]).zzzz, asfloat(r3.zzzz));
            uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
            r3.z = fxo_tmp_ssa_s187.z;
            precise float4 fxo_tmp_precise_s188 = (asfloat(r3.zzzz) + float4(g_viewMat[3][0], g_viewMat[3][1], g_viewMat[3][2], g_viewMat[3][3]).zzzz);
            uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
            r3.z = fxo_tmp_ssa_s189.z;
            if (UseParticleSize == true) {
                r4.z = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).z;
                r4.w = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz))).w;
                r4.w = asuint((asfloat(g_particles.Load4(asuint(r4.wwww).x)).xxxx)).w;
                r4.z = asuint((asuint(asfloat(r4.zzzz)) != 0u ? asfloat(r4.wwww) : float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy)).z;
            }
            else {
            }
            precise float4 fxo_tmp_precise_s190 = mad(asfloat(r4.xyxx), float4(0.5f, -0.5f, 0.0f, 0.0f), float4(0.5f, 0.5f, 0.0f, 0.0f));
            uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
            r4.xy = fxo_tmp_ssa_s191.xy;
            if (UseParticleSize == true) {
                precise float4 fxo_tmp_precise_s192 = (asfloat(r4.xyxx) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xyxx);
                uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
                r5.xy = fxo_tmp_ssa_s193.xy;
                r5.xy = asuint((asfloat(uint4(asfloat(r5.xyxx))))).xy;
            }
            else {
                precise float4 fxo_tmp_precise_s456 = (asfloat(r4.xxxy) * float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).xxxy);
                uint4 fxo_tmp_ssa_s457 = asuint((fxo_tmp_precise_s456));
                r4.zw = fxo_tmp_ssa_s457.zw;
                r5.xy = asuint((asfloat(uint4(asfloat(r4.zwzz))))).xy;
            }
            r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
            if (UseParticleSize == true) {
                r4.w = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yzwx)).w;
            }
            else {
                r4.z = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).yzxw)).z;
            }
            precise float4 fxo_expr_3 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            if (UseParticleSize == true) {
                precise float4 fxo_precise_387 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_387_0 = asuint((fxo_precise_387));
                r5.z = fxo_ssa_387_0.z;
                precise float4 fxo_tmp_precise_s197 = ((-asfloat(r4.wwww)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
                r5.w = fxo_tmp_ssa_s198.w;
            }
            else {
                precise float4 fxo_precise_349 = (fxo_expr_3.xxxx * fxo_expr_3.zzzz);
                uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
                r4.w = fxo_ssa_349_0.w;
                precise float4 fxo_tmp_precise_s458 = ((-asfloat(r4.zzzz)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s459 = asuint((fxo_tmp_precise_s458));
                r5.z = fxo_tmp_ssa_s459.z;
            }
            precise float4 fxo_expr_4 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
            if (UseParticleSize == true) {
                precise float4 fxo_precise_404 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_404_0 = asuint((fxo_precise_404));
                r6.x = fxo_ssa_404_0.x;
                precise float4 fxo_tmp_precise_s201 = mad(asfloat(r5.wwww), asfloat(r6.xxxx), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
                r5.w = fxo_tmp_ssa_s202.w;
                precise float4 fxo_tmp_precise_s203 = (asfloat(r5.zzzz) / asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
                r5.z = fxo_tmp_ssa_s204.z;
                precise float4 fxo_tmp_precise_s205 = (asfloat(r3.zzzz) + asfloat(r4.zzzz));
                uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
                r5.w = fxo_tmp_ssa_s206.w;
                r5.w = asuint((asfloat(((asfloat(r5.zzzz) < asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
                precise float4 fxo_tmp_precise_s207 = (asfloat(r3.zzzz) + (-asfloat(r4.zzzz)));
                uint4 fxo_tmp_ssa_s208 = asuint((fxo_tmp_precise_s207));
                r3.z = fxo_tmp_ssa_s208.z;
                precise float4 fxo_tmp_precise_s209 = (asfloat(r5.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                r5.z = fxo_tmp_ssa_s210.z;
                r3.z = asuint((asfloat(((asfloat(r3.zzzz) < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).z;
                r3.z = ((r3.zzzz & r5.wwww)).z;
            }
            else {
                precise float4 fxo_precise_366 = ((-fxo_expr_4.xxxx) + fxo_expr_4.zzzz);
                uint4 fxo_ssa_366_0 = asuint((fxo_precise_366));
                r5.w = fxo_ssa_366_0.w;
                precise float4 fxo_tmp_precise_s460 = mad(asfloat(r5.zzzz), asfloat(r5.wwww), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).xxxx);
                uint4 fxo_tmp_ssa_s461 = asuint((fxo_tmp_precise_s460));
                r5.z = fxo_tmp_ssa_s461.z;
                precise float4 fxo_tmp_precise_s462 = (asfloat(r4.wwww) / asfloat(r5.zzzz));
                uint4 fxo_tmp_ssa_s463 = asuint((fxo_tmp_precise_s462));
                r4.w = fxo_tmp_ssa_s463.w;
                precise float4 fxo_tmp_precise_s464 = (asfloat(r3.zzzz) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy);
                uint4 fxo_tmp_ssa_s465 = asuint((fxo_tmp_precise_s464));
                r5.z = fxo_tmp_ssa_s465.z;
                r5.z = asuint((asfloat(((asfloat(r4.wwww) < asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).z;
                precise float4 fxo_tmp_precise_s466 = (asfloat(r3.zzzz) + (-float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy));
                uint4 fxo_tmp_ssa_s467 = asuint((fxo_tmp_precise_s466));
                r3.z = fxo_tmp_ssa_s467.z;
                precise float4 fxo_tmp_precise_s468 = (asfloat(r4.wwww) + float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).zzzz);
                uint4 fxo_tmp_ssa_s469 = asuint((fxo_tmp_precise_s468));
                r4.w = fxo_tmp_ssa_s469.w;
                r3.z = asuint((asfloat(((asfloat(r3.zzzz) < asfloat(r4.wwww))) ? 0xffffffffu : 0u))).z;
                r3.z = ((r3.zzzz & r5.zzzz)).z;
            }
            if (asuint((r3.zzzz).x) != 0u) {
                if (UseParticleSize == true) {
                    precise float4 fxo_tmp_expr_s211 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s212 = ((-fxo_tmp_expr_s211.zzzz) + fxo_tmp_expr_s211.xxxx);
                    uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
                    r3.z = fxo_tmp_ssa_s213.z;
                    precise float4 fxo_tmp_precise_s214 = mad(asfloat(r4.wwww), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                    r4.w = fxo_tmp_ssa_s215.w;
                    precise float4 fxo_tmp_precise_s216 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                    r4.w = fxo_tmp_ssa_s217.w;
                }
                else {
                    precise float4 fxo_tmp_expr_s470 = float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w);
                    precise float4 fxo_tmp_precise_s471 = ((-fxo_tmp_expr_s470.zzzz) + fxo_tmp_expr_s470.xxxx);
                    uint4 fxo_tmp_ssa_s472 = asuint((fxo_tmp_precise_s471));
                    r3.z = fxo_tmp_ssa_s472.z;
                    precise float4 fxo_tmp_precise_s473 = mad(asfloat(r4.zzzz), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s474 = asuint((fxo_tmp_precise_s473));
                    r4.z = fxo_tmp_ssa_s474.z;
                    precise float4 fxo_tmp_precise_s475 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s476 = asuint((fxo_tmp_precise_s475));
                    r4.z = fxo_tmp_ssa_s476.z;
                }
                r5.xyzw = (asint((r5.xyxy + uint4(0u, 4294967295u, 1u, 0u)))).xyzw;
                r6.xy = r5.zwzz.xy;
                r6.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                if (UseParticleSize == true) {
                    r6.x = asuint((g_collisionDepthMap.Load(asint(r6.xyzw).xyz).xyzw)).x;
                }
                else {
                    r4.w = asuint((g_collisionDepthMap.Load(asint(r6.xyzw).xyz).yzwx)).w;
                }
                r5.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
                r5.x = asuint((g_collisionDepthMap.Load(asint(r5.xyzw).xyz).xyzw)).x;
                if (UseParticleSize == true) {
                    precise float4 fxo_tmp_precise_s218 = mad(asfloat(r6.xxxx), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                    r5.y = fxo_tmp_ssa_s219.y;
                    precise float4 fxo_tmp_precise_s220 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r5.yyyy));
                    uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                    r5.y = fxo_tmp_ssa_s221.y;
                    precise float4 fxo_tmp_precise_s222 = mad(asfloat(r5.xxxx), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                    r3.z = fxo_tmp_ssa_s223.z;
                    precise float4 fxo_tmp_precise_s224 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                    r3.z = fxo_tmp_ssa_s225.z;
                    precise float4 fxo_tmp_precise_s226 = (asfloat(r4.xxyx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xxyx));
                    uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                    r5.xz = fxo_tmp_ssa_s227.xz;
                    precise float4 fxo_tmp_precise_s228 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
                    r4.w = fxo_tmp_ssa_s229.w;
                    precise float4 fxo_tmp_precise_s230 = (asfloat(r5.zzzz) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s230)).xyzw;
                    precise float4 fxo_tmp_precise_s231 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s231)).xyzw;
                    precise float4 fxo_precise_628 = mad(asfloat(r4.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_precise_628)).xyzw;
                    precise float4 fxo_precise_638 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_precise_638)).xyzw;
                    precise float4 fxo_tmp_precise_s234 = (asfloat(r6.xxyz) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    r5.xzw = fxo_tmp_ssa_s235.xzw;
                    precise float4 fxo_tmp_precise_s236 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                    r6.xy = fxo_tmp_ssa_s237.xy;
                    precise float4 fxo_tmp_precise_s238 = (asfloat(r6.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                    r6.xy = fxo_tmp_ssa_s239.xy;
                    precise float4 fxo_tmp_precise_s240 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r5.yyyy));
                    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                    r4.w = fxo_tmp_ssa_s241.w;
                    precise float4 fxo_tmp_precise_s242 = (asfloat(r6.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s242)).xyzw;
                    precise float4 fxo_tmp_precise_s243 = mad(asfloat(r6.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r6.xyzw = asuint((fxo_tmp_precise_s243)).xyzw;
                    precise float4 fxo_precise_703 = mad(asfloat(r4.wwww), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_precise_703)).xyzw;
                    precise float4 fxo_precise_713 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_precise_713)).xyzw;
                    precise float4 fxo_tmp_precise_s244 = (asfloat(r6.yzxy) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                    r6.xyz = fxo_tmp_ssa_s245.xyz;
                    precise float4 fxo_tmp_precise_s246 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                    r4.xy = fxo_tmp_ssa_s247.xy;
                    precise float4 fxo_tmp_precise_s248 = (asfloat(r4.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s249 = asuint((fxo_tmp_precise_s248));
                    r4.xy = fxo_tmp_ssa_s249.xy;
                    precise float4 fxo_tmp_precise_s250 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s251 = asuint((fxo_tmp_precise_s250));
                    r3.z = fxo_tmp_ssa_s251.z;
                    precise float4 fxo_tmp_precise_s252 = (asfloat(r4.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s252)).xyzw;
                    precise float4 fxo_tmp_precise_s253 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r7.xyzw = asuint((fxo_tmp_precise_s253)).xyzw;
                    precise float4 fxo_tmp_precise_s254 = mad(asfloat(r3.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r7));
                    r7.xyzw = asuint((fxo_tmp_precise_s254)).xyzw;
                    precise float4 fxo_tmp_precise_s255 = (asfloat(r7) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s255)).xyzw;
                    precise float4 fxo_tmp_precise_s256 = (asfloat(r7.zxzy) / asfloat(r7.wwww));
                    uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
                    r4.xyw = fxo_tmp_ssa_s257.xyw;
                    precise float4 fxo_tmp_precise_s258 = ((-asfloat(r5.wxwz)) + asfloat(r4.xyxw));
                    uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                    r4.xyw = fxo_tmp_ssa_s259.xyw;
                    precise float4 fxo_tmp_precise_s260 = ((-asfloat(r5.zwxz)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s261 = asuint((fxo_tmp_precise_s260));
                    r6.xyz = fxo_tmp_ssa_s261.xyz;
                    precise float4 fxo_tmp_precise_s262 = (asfloat(r4.xywx) * asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s263 = asuint((fxo_tmp_precise_s262));
                    r7.xyz = fxo_tmp_ssa_s263.xyz;
                    precise float4 fxo_tmp_precise_s264 = mad(asfloat(r4.wxwy), asfloat(r6.yzyx), (-asfloat(r7.xyxz)));
                    uint4 fxo_tmp_ssa_s265 = asuint((fxo_tmp_precise_s264));
                    r4.xyw = fxo_tmp_ssa_s265.xyw;
                    r3.z = asuint((dot(asfloat(r4.xywx).xyz, asfloat(r4.xywx).xyz).xxxx)).z;
                }
                else {
                    precise float4 fxo_tmp_precise_s477 = mad(asfloat(r4.wwww), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s478 = asuint((fxo_tmp_precise_s477));
                    r4.w = fxo_tmp_ssa_s478.w;
                    precise float4 fxo_tmp_precise_s479 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s480 = asuint((fxo_tmp_precise_s479));
                    r4.w = fxo_tmp_ssa_s480.w;
                    precise float4 fxo_tmp_precise_s481 = mad(asfloat(r5.xxxx), asfloat(r3.zzzz), float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz);
                    uint4 fxo_tmp_ssa_s482 = asuint((fxo_tmp_precise_s481));
                    r3.z = fxo_tmp_ssa_s482.z;
                    precise float4 fxo_tmp_precise_s483 = (float4(g_farNearPlane.x, g_farNearPlane.y, g_farNearPlane.z, g_farNearPlane.w).zzzz / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s484 = asuint((fxo_tmp_precise_s483));
                    r3.z = fxo_tmp_ssa_s484.z;
                    precise float4 fxo_precise_555 = (asfloat(r4.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_ssa_555_0 = asuint((fxo_precise_555));
                    r5.xy = fxo_ssa_555_0.xy;
                    precise float4 fxo_tmp_precise_s487 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s488 = asuint((fxo_tmp_precise_s487));
                    r4.z = fxo_tmp_ssa_s488.z;
                    precise float4 fxo_tmp_precise_s489 = (asfloat(r5.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s489)).xyzw;
                    precise float4 fxo_tmp_precise_s490 = mad(asfloat(r5.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r6));
                    r5.xyzw = asuint((fxo_tmp_precise_s490)).xyzw;
                    precise float4 fxo_tmp_precise_s491 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r5));
                    r5.xyzw = asuint((fxo_tmp_precise_s491)).xyzw;
                    precise float4 fxo_tmp_precise_s492 = (asfloat(r5) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r5.xyzw = asuint((fxo_tmp_precise_s492)).xyzw;
                    precise float4 fxo_tmp_precise_s493 = (asfloat(r5.xyzx) / asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s494 = asuint((fxo_tmp_precise_s493));
                    r5.xyz = fxo_tmp_ssa_s494.xyz;
                    precise float4 fxo_tmp_precise_s495 = mad(float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz, float4(1.0f, 0.0f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s496 = asuint((fxo_tmp_precise_s495));
                    r6.xy = fxo_tmp_ssa_s496.xy;
                    precise float4 fxo_tmp_precise_s497 = (asfloat(r6.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_tmp_ssa_s498 = asuint((fxo_tmp_precise_s497));
                    r6.xy = fxo_tmp_ssa_s498.xy;
                    precise float4 fxo_tmp_precise_s499 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s500 = asuint((fxo_tmp_precise_s499));
                    r4.z = fxo_tmp_ssa_s500.z;
                    precise float4 fxo_tmp_precise_s501 = (asfloat(r6.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s501)).xyzw;
                    precise float4 fxo_tmp_precise_s502 = mad(asfloat(r6.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r6.xyzw = asuint((fxo_tmp_precise_s502)).xyzw;
                    precise float4 fxo_tmp_precise_s503 = mad(asfloat(r4.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r6));
                    r6.xyzw = asuint((fxo_tmp_precise_s503)).xyzw;
                    precise float4 fxo_tmp_precise_s504 = (asfloat(r6) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r6.xyzw = asuint((fxo_tmp_precise_s504)).xyzw;
                    precise float4 fxo_tmp_precise_s505 = (asfloat(r6.yzxy) / asfloat(r6.wwww));
                    uint4 fxo_tmp_ssa_s506 = asuint((fxo_tmp_precise_s505));
                    r6.xyz = fxo_tmp_ssa_s506.xyz;
                    precise float4 fxo_tmp_precise_s507 = mad((-float4(g_screen.x, g_screen.y, g_screen.z, g_screen.w).zwzz), float4(0.0f, 1.0f, 0.0f, 0.0f), asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s508 = asuint((fxo_tmp_precise_s507));
                    r4.xy = fxo_tmp_ssa_s508.xy;
                    precise float4 fxo_precise_706 = (asfloat(r4.xyxx) + (-float4(g_TAAParams.x, g_TAAParams.y, g_TAAParams.z, g_TAAParams.w).xyxx));
                    uint4 fxo_ssa_706_0 = asuint((fxo_precise_706));
                    r4.xy = fxo_ssa_706_0.xy;
                    precise float4 fxo_tmp_precise_s509 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r3.zzzz));
                    uint4 fxo_tmp_ssa_s510 = asuint((fxo_tmp_precise_s509));
                    r3.z = fxo_tmp_ssa_s510.z;
                    precise float4 fxo_tmp_precise_s511 = (asfloat(r4.yyyy) * float4(g_worldReconstructionMat[1][0], g_worldReconstructionMat[1][1], g_worldReconstructionMat[1][2], g_worldReconstructionMat[1][3]));
                    r7.xyzw = asuint((fxo_tmp_precise_s511)).xyzw;
                    precise float4 fxo_tmp_precise_s512 = mad(asfloat(r4.xxxx), float4(g_worldReconstructionMat[0][0], g_worldReconstructionMat[0][1], g_worldReconstructionMat[0][2], g_worldReconstructionMat[0][3]), asfloat(r7));
                    r4.xyzw = asuint((fxo_tmp_precise_s512)).xyzw;
                    precise float4 fxo_tmp_precise_s513 = mad(asfloat(r3.zzzz), float4(g_worldReconstructionMat[2][0], g_worldReconstructionMat[2][1], g_worldReconstructionMat[2][2], g_worldReconstructionMat[2][3]), asfloat(r4));
                    r4.xyzw = asuint((fxo_tmp_precise_s513)).xyzw;
                    precise float4 fxo_tmp_precise_s514 = (asfloat(r4) + float4(g_worldReconstructionMat[3][0], g_worldReconstructionMat[3][1], g_worldReconstructionMat[3][2], g_worldReconstructionMat[3][3]));
                    r4.xyzw = asuint((fxo_tmp_precise_s514)).xyzw;
                    precise float4 fxo_tmp_precise_s515 = (asfloat(r4.zxyz) / asfloat(r4.wwww));
                    uint4 fxo_tmp_ssa_s516 = asuint((fxo_tmp_precise_s515));
                    r4.xyz = fxo_tmp_ssa_s516.xyz;
                    precise float4 fxo_tmp_precise_s517 = ((-asfloat(r5.zxyz)) + asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s518 = asuint((fxo_tmp_precise_s517));
                    r4.xyz = fxo_tmp_ssa_s518.xyz;
                    precise float4 fxo_tmp_precise_s519 = ((-asfloat(r5.yzxy)) + asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s520 = asuint((fxo_tmp_precise_s519));
                    r6.xyz = fxo_tmp_ssa_s520.xyz;
                    precise float4 fxo_tmp_precise_s521 = (asfloat(r4.xyzx) * asfloat(r6.xyzx));
                    uint4 fxo_tmp_ssa_s522 = asuint((fxo_tmp_precise_s521));
                    r7.xyz = fxo_tmp_ssa_s522.xyz;
                    precise float4 fxo_tmp_precise_s523 = mad(asfloat(r4.zxyz), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
                    uint4 fxo_tmp_ssa_s524 = asuint((fxo_tmp_precise_s523));
                    r4.xyz = fxo_tmp_ssa_s524.xyz;
                    r3.z = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
                }
                r3.z = asuint((rsqrt(asfloat(r3.zzzz)))).z;
                if (UseParticleSize == true) {
                    precise float4 fxo_tmp_precise_s266 = (asfloat(r3.zzzz) * asfloat(r4.xyxw));
                    uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
                    r4.xyw = fxo_tmp_ssa_s267.xyw;
                    r3.z = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r4.xywx).xyz).xxxx)).z;
                    r5.y = asuint((asfloat(((asfloat(r3.zzzz) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
                    if (asuint((r5.yyyy).x) != 0u) {
                        r5.y = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).y;
                        precise float4 fxo_tmp_precise_s268 = (asfloat(r3.zzzz) + asfloat(r3.zzzz));
                        uint4 fxo_tmp_ssa_s269 = asuint((fxo_tmp_precise_s268));
                        r6.x = fxo_tmp_ssa_s269.x;
                        precise float4 fxo_tmp_precise_s270 = mad(asfloat(r4.xywx), (-asfloat(r6.xxxx)), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s271 = asuint((fxo_tmp_precise_s270));
                        r6.xyz = fxo_tmp_ssa_s271.xyz;
                        precise float4 fxo_tmp_precise_s272 = (asfloat(r6.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                        r7.xyz = fxo_tmp_ssa_s273.xyz;
                        r6.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r7.w = (r6.wwww >> ((28u).xxxx & 31u)).w;
                        r7.w = (asint((r7.wwww + (4u).xxxx))).w;
                        r7.w = (r6.wwww >> (r7.wwww & 31u)).w;
                        r6.w = ((uint4)((asuint(r6.wwww) ^ asuint(r7.wwww)))).w;
                        r6.w = ((r6.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r7.w = (r6.wwww >> ((22u).xxxx & 31u)).w;
                        r6.w = ((uint4)((asuint(r6.wwww) ^ asuint(r7.wwww)))).w;
                        r6.w = (r6.wwww >> ((9u).xxxx & 31u)).w;
                        r6.w = (asint((r6.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s274 = (asfloat(r6.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                        r6.w = fxo_tmp_ssa_s275.w;
                        precise float4 fxo_tmp_expr_s276 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s277 = ((-fxo_tmp_expr_s276.xxxx) + fxo_tmp_expr_s276.yyyy);
                        uint4 fxo_tmp_ssa_s278 = asuint((fxo_tmp_precise_s277));
                        r7.w = fxo_tmp_ssa_s278.w;
                        precise float4 fxo_tmp_precise_s279 = mad(asfloat(r6.wwww), asfloat(r7.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s280 = asuint((fxo_tmp_precise_s279));
                        r6.w = fxo_tmp_ssa_s280.w;
                        precise float4 fxo_tmp_precise_s281 = (asfloat(r6.wwww) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
                        r7.w = fxo_tmp_ssa_s282.w;
                        r8.x = asuint((asfloat((((0.0f).xxxx < asfloat(r6.wwww))) ? 0xffffffffu : 0u))).x;
                        r6.w = asuint((asfloat(((asfloat(r6.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r6.w = (asint(((0u - r8.xxxx) + r6.wwww))).w;
                        r6.w = asuint((float4(asint(r6.wwww)))).w;
                        precise float4 fxo_tmp_precise_s283 = (asfloat(r6.wwww) * asfloat(r7.wwww));
                        uint4 fxo_tmp_ssa_s284 = asuint((fxo_tmp_precise_s283));
                        r6.w = fxo_tmp_ssa_s284.w;
                        r6.w = asuint((asfloat(((asfloat(r5.yyyy) >= asfloat(r6.wwww))) ? 0xffffffffu : 0u))).w;
                        r7.w = asuint((max(asfloat(r5.yyyy), (0.001f).xxxx))).w;
                        r7.w = asuint((rsqrt(asfloat(r7.wwww)))).w;
                        precise float4 fxo_tmp_precise_s285 = (asfloat(r7.wwww) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s286 = asuint((fxo_tmp_precise_s285));
                        r7.w = fxo_tmp_ssa_s286.w;
                        precise float4 fxo_tmp_precise_s287 = (asfloat(r2.yzwy) * asfloat(r7.wwww));
                        uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                        r8.xyz = fxo_tmp_ssa_s288.xyz;
                        r7.xyz = asuint((asuint(asfloat(r6.wwww)) != 0u ? asfloat(r7.xyzx) : asfloat(r8.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s289 = (asfloat(r4.zzzz) * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
                        r6.w = fxo_tmp_ssa_s290.w;
                        precise float4 fxo_tmp_precise_s291 = ((-asfloat(r1.xyzx)) + asfloat(r5.xzwx));
                        uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
                        r8.xyz = fxo_tmp_ssa_s292.xyz;
                        r7.w = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                        r7.w = asuint((rsqrt(asfloat(r7.wwww)))).w;
                        precise float4 fxo_tmp_precise_s293 = (asfloat(r7.wwww) * asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
                        r8.xyz = fxo_tmp_ssa_s294.xyz;
                        precise float4 fxo_tmp_precise_s295 = mad(asfloat(r6.wwww), asfloat(r8.xxyz), asfloat(r5.xxzw));
                        uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
                        r5.xzw = fxo_tmp_ssa_s296.xzw;
                        precise float4 fxo_tmp_precise_s297 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
                        r6.w = fxo_tmp_ssa_s298.w;
                        r3.z = asuint((saturate(asfloat(r3.zzzz)))).z;
                        precise float4 fxo_precise_1145 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1145_0 = asuint((fxo_precise_1145));
                        r3.z = fxo_ssa_1145_0.z;
                        precise float4 fxo_tmp_precise_s301 = (asfloat(r3.zzzz) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
                        r3.z = fxo_tmp_ssa_s302.z;
                        precise float4 fxo_tmp_precise_s303 = mad(asfloat(r6.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.yzwy)));
                        uint4 fxo_tmp_ssa_s304 = asuint((fxo_tmp_precise_s303));
                        r6.xyz = fxo_tmp_ssa_s304.xyz;
                        precise float4 fxo_tmp_precise_s305 = mad(asfloat(r6.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
                        r6.xyz = fxo_tmp_ssa_s306.xyz;
                        r3.z = asuint((min(abs(asfloat(r3.zzzz)), (1.0f).xxxx))).z;
                        precise float4 fxo_precise_1191 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1191_0 = asuint((fxo_precise_1191));
                        r3.z = fxo_ssa_1191_0.z;
                        precise float4 fxo_tmp_precise_s307 = (asfloat(r3.zzzz) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
                        r6.xyz = fxo_tmp_ssa_s308.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r5.xzwx) : asfloat(r1.xyzx))).xyz;
                        r2.yzw = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r6.xxyz) : asfloat(r7.xxyz))).yzw;
                        precise float4 fxo_tmp_precise_s309 = (asfloat(r3.xxxx) * (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s310 = asuint((fxo_tmp_precise_s309));
                        r3.x = fxo_tmp_ssa_s310.x;
                        r3.x = asuint((asfloat(uint4(asfloat(r3.xxxx))))).x;
                        r2.x = ((uint4)((asuint(r2.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                        r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                        r3.x = (r0.xxxx >> ((28u).xxxx & 31u)).x;
                        r3.x = (asint((r3.xxxx + (4u).xxxx))).x;
                        r3.x = (r0.xxxx >> (r3.xxxx & 31u)).x;
                        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.xxxx)))).x;
                        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
                        r3.x = (r0.xxxx >> ((22u).xxxx & 31u)).x;
                        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.xxxx)))).x;
                        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
                        precise float4 fxo_tmp_precise_s311 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s312 = asuint((fxo_tmp_precise_s311));
                        r0.x = fxo_tmp_ssa_s312.x;
                        precise float4 fxo_tmp_expr_s313 = float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold);
                        precise float4 fxo_tmp_precise_s314 = (fxo_tmp_expr_s313.wwww * fxo_tmp_expr_s313.wwww);
                        uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
                        r3.x = fxo_tmp_ssa_s315.x;
                        r3.x = asuint((asfloat(((asfloat(r5.yyyy) >= asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
                        r0.x = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).xxxx >= asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).x;
                        r0.x = ((r0.xxxx & r3.xxxx)).x;
                        if (asuint((r0.xxxx).x) != 0u) {
                            if (asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                                r0.x = asuint(((1.0f / asfloat(r3.wwww)))).x;
                                precise float4 fxo_tmp_precise_s316 = saturate((asfloat(r0.xxxx) * asfloat(r3.yyyy)));
                                uint4 fxo_tmp_ssa_s317 = asuint((fxo_tmp_precise_s316));
                                r0.x = fxo_tmp_ssa_s317.x;
                                precise float4 fxo_tmp_precise_s318 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                                uint4 fxo_tmp_ssa_s319 = asuint((fxo_tmp_precise_s318));
                                r0.x = fxo_tmp_ssa_s319.x;
                                r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                                r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                                r3.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r3.x = asuint((asfloat(((asfloat(r3.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                                r3.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xywx))).xyz;
                                r3.w = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).w;
                                uint fxo_atomic_previous_1438;
                                g_sensorCounters.InterlockedAdd(asuint(r3.wwww).x, asuint((1u).xxxx).x, fxo_atomic_previous_1438);
                                r5.x = (fxo_atomic_previous_1438.xxxx).x;
                                r3.w = (r5.xxxx << ((5u).xxxx & 31u)).w;
                                r5.x = (asint((r3.wwww + (32u).xxxx))).x;
                                r5.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                                r5.z = asuint((rsqrt(asfloat(r5.yyyy)))).z;
                                precise float4 fxo_tmp_precise_s320 = (asfloat(r3.xyzx) * asfloat(r5.zzzz));
                                uint4 fxo_tmp_ssa_s321 = asuint((fxo_tmp_precise_s320));
                                r3.xyz = fxo_tmp_ssa_s321.xyz;
                                precise float4 fxo_tmp_precise_s322 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s323 = asuint((fxo_tmp_precise_s322));
                                r3.xyz = fxo_tmp_ssa_s323.xyz;
                                r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                                r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                                r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                                r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                                r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                                r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                                g_sensorData.Store(asuint(r5.xxxx).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r5.xxxx).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r5.xxxx).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r5.xxxx).x + 12u, asuint(r1.xyzw).w);
                                r3.x = (asint((r5.xxxx + (16u).xxxx))).x;
                                r5.x = asuint((sqrt(asfloat(r5.yyyy)))).x;
                                r3.y = asuint((asfloat(uint4(f32tof16(asfloat(r4.zzzz).x), f32tof16(asfloat(r4.zzzz).y), f32tof16(asfloat(r4.zzzz).z), f32tof16(asfloat(r4.zzzz).w))))).y;
                                r0.x = asuint((asfloat(uint4(f32tof16(asfloat(r0.xxxx).x), f32tof16(asfloat(r0.xxxx).y), f32tof16(asfloat(r0.xxxx).z), f32tof16(asfloat(r0.xxxx).w))))).x;
                                r5.w = (((r0.xxxx * (65536u).xxxx) + r3.yyyy)).w;
                                r5.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
                                g_sensorData.Store(asuint(r3.xxxx).x + 0u, asuint(r5.xyzw).x);
                                g_sensorData.Store(asuint(r3.xxxx).x + 4u, asuint(r5.xyzw).y);
                                g_sensorData.Store(asuint(r3.xxxx).x + 8u, asuint(r5.xyzw).z);
                                g_sensorData.Store(asuint(r3.xxxx).x + 12u, asuint(r5.xyzw).w);
                            }
                            else {
                                r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                                r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                                r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r0.x = asuint((asfloat(((asfloat(r0.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                                r3.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xywx))).xyz;
                                r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).x;
                                uint fxo_atomic_previous_1649;
                                g_sensorCounters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_1649);
                                r4.x = (fxo_atomic_previous_1649.xxxx).x;
                                r0.x = (r4.xxxx << ((5u).xxxx & 31u)).x;
                                r0.x = (asint((r0.xxxx + (32u).xxxx))).x;
                                r3.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                                r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                                precise float4 fxo_tmp_precise_s324 = (asfloat(r3.wwww) * asfloat(r3.xyzx));
                                uint4 fxo_tmp_ssa_s325 = asuint((fxo_tmp_precise_s324));
                                r3.xyz = fxo_tmp_ssa_s325.xyz;
                                precise float4 fxo_tmp_precise_s326 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s327 = asuint((fxo_tmp_precise_s326));
                                r3.xyz = fxo_tmp_ssa_s327.xyz;
                                r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                                r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                                r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                                r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                                r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                                r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                                g_sensorData.Store(asuint(r0.xxxx).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r0.xxxx).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r0.xxxx).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r0.xxxx).x + 12u, asuint(r1.xyzw).w);
                            }
                        }
                    }
                }
                else {
                    precise float4 fxo_tmp_precise_s525 = (asfloat(r3.zzzz) * asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s526 = asuint((fxo_tmp_precise_s525));
                    r4.xyz = fxo_tmp_ssa_s526.xyz;
                    r3.z = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r4.xyzx).xyz).xxxx)).z;
                    r4.w = asuint((asfloat(((asfloat(r3.zzzz) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                    if (asuint((r4.wwww).x) != 0u) {
                        r4.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                        precise float4 fxo_tmp_precise_s527 = (asfloat(r3.zzzz) + asfloat(r3.zzzz));
                        uint4 fxo_tmp_ssa_s528 = asuint((fxo_tmp_precise_s527));
                        r5.w = fxo_tmp_ssa_s528.w;
                        precise float4 fxo_tmp_precise_s529 = mad(asfloat(r4.xyzx), (-asfloat(r5.wwww)), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s530 = asuint((fxo_tmp_precise_s529));
                        r6.xyz = fxo_tmp_ssa_s530.xyz;
                        precise float4 fxo_tmp_precise_s531 = (asfloat(r6.xyzx) * float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx);
                        uint4 fxo_tmp_ssa_s532 = asuint((fxo_tmp_precise_s531));
                        r7.xyz = fxo_tmp_ssa_s532.xyz;
                        r5.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                        r6.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
                        r6.w = (asint((r6.wwww + (4u).xxxx))).w;
                        r6.w = (r5.wwww >> (r6.wwww & 31u)).w;
                        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
                        r5.w = ((r5.wwww * asuint((5.638329e-29f).xxxx))).w;
                        r6.w = (r5.wwww >> ((22u).xxxx & 31u)).w;
                        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
                        r5.w = (r5.wwww >> ((9u).xxxx & 31u)).w;
                        r5.w = (asint((r5.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s533 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s534 = asuint((fxo_tmp_precise_s533));
                        r5.w = fxo_tmp_ssa_s534.w;
                        precise float4 fxo_tmp_expr_s535 = float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w);
                        precise float4 fxo_tmp_precise_s536 = ((-fxo_tmp_expr_s535.xxxx) + fxo_tmp_expr_s535.yyyy);
                        uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
                        r6.w = fxo_tmp_ssa_s537.w;
                        precise float4 fxo_tmp_precise_s538 = mad(asfloat(r5.wwww), asfloat(r6.wwww), float4(g_speedThreshold.x, g_speedThreshold.y, g_speedThreshold.z, g_speedThreshold.w).xxxx);
                        uint4 fxo_tmp_ssa_s539 = asuint((fxo_tmp_precise_s538));
                        r5.w = fxo_tmp_ssa_s539.w;
                        precise float4 fxo_tmp_precise_s540 = (asfloat(r5.wwww) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s541 = asuint((fxo_tmp_precise_s540));
                        r6.w = fxo_tmp_ssa_s541.w;
                        r7.w = asuint((asfloat((((0.0f).xxxx < asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
                        r5.w = asuint((asfloat(((asfloat(r5.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                        r5.w = (asint(((0u - r7.wwww) + r5.wwww))).w;
                        r5.w = asuint((float4(asint(r5.wwww)))).w;
                        precise float4 fxo_tmp_precise_s542 = (asfloat(r5.wwww) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s543 = asuint((fxo_tmp_precise_s542));
                        r5.w = fxo_tmp_ssa_s543.w;
                        r5.w = asuint((asfloat(((asfloat(r4.wwww) >= asfloat(r5.wwww))) ? 0xffffffffu : 0u))).w;
                        r6.w = asuint((max(asfloat(r4.wwww), (0.001f).xxxx))).w;
                        r6.w = asuint((rsqrt(asfloat(r6.wwww)))).w;
                        precise float4 fxo_tmp_precise_s544 = (asfloat(r6.wwww) * (0.001f).xxxx);
                        uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
                        r6.w = fxo_tmp_ssa_s545.w;
                        precise float4 fxo_tmp_precise_s546 = (asfloat(r2.yzwy) * asfloat(r6.wwww));
                        uint4 fxo_tmp_ssa_s547 = asuint((fxo_tmp_precise_s546));
                        r8.xyz = fxo_tmp_ssa_s547.xyz;
                        r7.xyz = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r7.xyzx) : asfloat(r8.xyzx))).xyz;
                        precise float4 fxo_tmp_precise_s548 = (float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy * (0.5f).xxxx);
                        uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
                        r5.w = fxo_tmp_ssa_s549.w;
                        precise float4 fxo_tmp_precise_s550 = ((-asfloat(r1.xyzx)) + asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s551 = asuint((fxo_tmp_precise_s550));
                        r8.xyz = fxo_tmp_ssa_s551.xyz;
                        r6.w = asuint((dot(asfloat(r8.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx)).w;
                        r6.w = asuint((rsqrt(asfloat(r6.wwww)))).w;
                        precise float4 fxo_tmp_precise_s552 = (asfloat(r6.wwww) * asfloat(r8.xyzx));
                        uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
                        r8.xyz = fxo_tmp_ssa_s553.xyz;
                        precise float4 fxo_tmp_precise_s554 = mad(asfloat(r5.wwww), asfloat(r8.xyzx), asfloat(r5.xyzx));
                        uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
                        r5.xyz = fxo_tmp_ssa_s555.xyz;
                        precise float4 fxo_tmp_precise_s556 = (float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww + float4(g_time.x, g_time.y, g_time.z, g_time.w).wwww);
                        uint4 fxo_tmp_ssa_s557 = asuint((fxo_tmp_precise_s556));
                        r5.w = fxo_tmp_ssa_s557.w;
                        r3.z = asuint((saturate(asfloat(r3.zzzz)))).z;
                        precise float4 fxo_precise_1110 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1110_0 = asuint((fxo_precise_1110));
                        r3.z = fxo_ssa_1110_0.z;
                        precise float4 fxo_tmp_precise_s560 = (asfloat(r3.zzzz) * asfloat(r5.wwww));
                        uint4 fxo_tmp_ssa_s561 = asuint((fxo_tmp_precise_s560));
                        r3.z = fxo_tmp_ssa_s561.z;
                        precise float4 fxo_tmp_precise_s562 = mad(asfloat(r6.xyzx), float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).xxxx, (-asfloat(r2.yzwy)));
                        uint4 fxo_tmp_ssa_s563 = asuint((fxo_tmp_precise_s562));
                        r6.xyz = fxo_tmp_ssa_s563.xyz;
                        precise float4 fxo_tmp_precise_s564 = mad(asfloat(r6.xyzx), float4(0.05f, 0.05f, 0.05f, 0.0f), asfloat(r2.yzwy));
                        uint4 fxo_tmp_ssa_s565 = asuint((fxo_tmp_precise_s564));
                        r6.xyz = fxo_tmp_ssa_s565.xyz;
                        r3.z = asuint((min(abs(asfloat(r3.zzzz)), (1.0f).xxxx))).z;
                        precise float4 fxo_precise_1156 = ((-asfloat(r3.zzzz)) + (1.0f).xxxx);
                        uint4 fxo_ssa_1156_0 = asuint((fxo_precise_1156));
                        r3.z = fxo_ssa_1156_0.z;
                        precise float4 fxo_tmp_precise_s566 = (asfloat(r3.zzzz) * asfloat(r6.xyzx));
                        uint4 fxo_tmp_ssa_s567 = asuint((fxo_tmp_precise_s566));
                        r6.xyz = fxo_tmp_ssa_s567.xyz;
                        r1.xyz = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r5.xyzx) : asfloat(r1.xyzx))).xyz;
                        r2.yzw = asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r6.xxyz) : asfloat(r7.xxyz))).yzw;
                        precise float4 fxo_tmp_precise_s568 = (asfloat(r3.xxxx) * (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s569 = asuint((fxo_tmp_precise_s568));
                        r3.x = fxo_tmp_ssa_s569.x;
                        r3.x = asuint((asfloat(uint4(asfloat(r3.xxxx))))).x;
                        r2.x = ((uint4)((asuint(r2.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                        r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                        r3.x = (r0.xxxx >> ((28u).xxxx & 31u)).x;
                        r3.x = (asint((r3.xxxx + (4u).xxxx))).x;
                        r3.x = (r0.xxxx >> (r3.xxxx & 31u)).x;
                        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.xxxx)))).x;
                        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
                        r3.x = (r0.xxxx >> ((22u).xxxx & 31u)).x;
                        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.xxxx)))).x;
                        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
                        precise float4 fxo_tmp_precise_s570 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s571 = asuint((fxo_tmp_precise_s570));
                        r0.x = fxo_tmp_ssa_s571.x;
                        precise float4 fxo_tmp_expr_s572 = float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold);
                        precise float4 fxo_tmp_precise_s573 = (fxo_tmp_expr_s572.wwww * fxo_tmp_expr_s572.wwww);
                        uint4 fxo_tmp_ssa_s574 = asuint((fxo_tmp_precise_s573));
                        r3.x = fxo_tmp_ssa_s574.x;
                        r3.x = asuint((asfloat(((asfloat(r4.wwww) >= asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).x;
                        r0.x = asuint((asfloat(((float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).xxxx >= asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).x;
                        r0.x = ((r0.xxxx & r3.xxxx)).x;
                        if (asuint((r0.xxxx).x) != 0u) {
                            if (asuint((asuint(float4(g_eventProbability, asfloat((g_disableBounce) ? 0xffffffffu : 0u), g_immuneTime, asfloat((g_extendedEvents) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
                                r0.x = asuint(((1.0f / asfloat(r3.wwww)))).x;
                                precise float4 fxo_tmp_precise_s575 = saturate((asfloat(r0.xxxx) * asfloat(r3.yyyy)));
                                uint4 fxo_tmp_ssa_s576 = asuint((fxo_tmp_precise_s575));
                                r0.x = fxo_tmp_ssa_s576.x;
                                precise float4 fxo_tmp_precise_s577 = ((-asfloat(r0.xxxx)) + (1.0f).xxxx);
                                uint4 fxo_tmp_ssa_s578 = asuint((fxo_tmp_precise_s577));
                                r0.x = fxo_tmp_ssa_s578.x;
                                r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                                r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                                r3.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r3.x = asuint((asfloat(((asfloat(r3.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                                r3.xyz = asuint((asuint(asfloat(r3.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xyzx))).xyz;
                                r3.w = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).w;
                                uint fxo_atomic_previous_1403;
                                g_sensorCounters.InterlockedAdd(asuint(r3.wwww).x, asuint((1u).xxxx).x, fxo_atomic_previous_1403);
                                r5.x = (fxo_atomic_previous_1403.xxxx).x;
                                r3.w = (r5.xxxx << ((5u).xxxx & 31u)).w;
                                r4.w = (asint((r3.wwww + (32u).xxxx))).w;
                                r5.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r5.y = asuint((rsqrt(asfloat(r5.xxxx)))).y;
                                precise float4 fxo_tmp_precise_s579 = (asfloat(r3.xyzx) * asfloat(r5.yyyy));
                                uint4 fxo_tmp_ssa_s580 = asuint((fxo_tmp_precise_s579));
                                r3.xyz = fxo_tmp_ssa_s580.xyz;
                                precise float4 fxo_tmp_precise_s581 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s582 = asuint((fxo_tmp_precise_s581));
                                r3.xyz = fxo_tmp_ssa_s582.xyz;
                                r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                                r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                                r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                                r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                                r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                                r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                                g_sensorData.Store(asuint(r4.wwww).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r4.wwww).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r4.wwww).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r4.wwww).x + 12u, asuint(r1.xyzw).w);
                                r3.x = (asint((r4.wwww + (16u).xxxx))).x;
                                r5.x = asuint((sqrt(asfloat(r5.xxxx)))).x;
                                r3.y = asuint((asfloat(uint4(f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.x), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.y), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.z), f32tof16(float4(g_bounce, g_particleSize, g_particleThickness, g_collisionEventSpeedThreshold).yyyy.w))))).y;
                                r0.x = asuint((asfloat(uint4(f32tof16(asfloat(r0.xxxx).x), f32tof16(asfloat(r0.xxxx).y), f32tof16(asfloat(r0.xxxx).z), f32tof16(asfloat(r0.xxxx).w))))).x;
                                r5.w = (((r0.xxxx * (65536u).xxxx) + r3.yyyy)).w;
                                r5.yz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yz;
                                g_sensorData.Store(asuint(r3.xxxx).x + 0u, asuint(r5.xyzw).x);
                                g_sensorData.Store(asuint(r3.xxxx).x + 4u, asuint(r5.xyzw).y);
                                g_sensorData.Store(asuint(r3.xxxx).x + 8u, asuint(r5.xyzw).z);
                                g_sensorData.Store(asuint(r3.xxxx).x + 12u, asuint(r5.xyzw).w);
                            }
                            else {
                                r3.xyz = asuint((asfloat(((float4(0.001f, 0.001f, 0.001f, 0.0f) < asfloat(r2.yzwy))) ? 0xffffffffu : 0u))).xyz;
                                r3.xyz = ((r3.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
                                r0.x = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).x;
                                r0.x = asuint((asfloat(((asfloat(r0.xxxx) != (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                                r3.xyz = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r2.yzwy) : asfloat(r4.xyzx))).xyz;
                                r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).x;
                                uint fxo_atomic_previous_1615;
                                g_sensorCounters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_1615);
                                r4.x = (fxo_atomic_previous_1615.xxxx).x;
                                r0.x = (r4.xxxx << ((5u).xxxx & 31u)).x;
                                r0.x = (asint((r0.xxxx + (32u).xxxx))).x;
                                r3.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).w;
                                r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
                                precise float4 fxo_tmp_precise_s583 = (asfloat(r3.wwww) * asfloat(r3.xyzx));
                                uint4 fxo_tmp_ssa_s584 = asuint((fxo_tmp_precise_s583));
                                r3.xyz = fxo_tmp_ssa_s584.xyz;
                                precise float4 fxo_tmp_precise_s585 = mad(asfloat(r3.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
                                uint4 fxo_tmp_ssa_s586 = asuint((fxo_tmp_precise_s585));
                                r3.xyz = fxo_tmp_ssa_s586.xyz;
                                r3.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r3.xyzx).x), f32tof16(asfloat(r3.xyzx).y), f32tof16(asfloat(r3.xyzx).z), f32tof16(asfloat(r3.xyzx).w))))).xyz;
                                r3.xy = (r3.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
                                r3.y = ((r3.yyyy & (2096128u).xxxx)).y;
                                r3.z = ((uint4)((asuint(r3.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
                                r3.x = ((uint4)((asuint(r3.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r3.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
                                r1.w = (asint((r3.xxxx + r3.zzzz))).w;
                                g_sensorData.Store(asuint(r0.xxxx).x + 0u, asuint(r1.xyzw).x);
                                g_sensorData.Store(asuint(r0.xxxx).x + 4u, asuint(r1.xyzw).y);
                                g_sensorData.Store(asuint(r0.xxxx).x + 8u, asuint(r1.xyzw).z);
                                g_sensorData.Store(asuint(r0.xxxx).x + 12u, asuint(r1.xyzw).w);
                            }
                        }
                    }
                }
            }
        }
    }
    g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r1.xyzx).x);
    g_particles.Store(asuint(r0.yyyy).x + 4u, asuint(r1.xyzx).y);
    g_particles.Store(asuint(r0.yyyy).x + 8u, asuint(r1.xyzx).z);
    g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r2.xxxx).x);
    g_particles.Store(asuint(r0.wwww).x + 0u, asuint(r2.yzwy).x);
    g_particles.Store(asuint(r0.wwww).x + 4u, asuint(r2.yzwy).y);
    g_particles.Store(asuint(r0.wwww).x + 8u, asuint(r2.yzwy).z);
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 2; int dispatchOrderAttribute = 20; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_dieOnCollision, g_useParticleSize);
    }
}

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 7; int sensor = 1; int externalAttributes = 2; int dispatchOrderAttribute = 21; >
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_dieOnCollision, g_useParticleSize);
    }
}

