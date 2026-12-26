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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer GPUParticlesPerInstance
{
    float2 g_requiredWindForce < bool exposed = true; string xyName = "Wind force condition range"; > = float2(1.0, 5.0);
    float2 g_cooldown < bool exposed = true; string xyName = "Wind cooldown"; > = float2(1.0, 1.0);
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
Texture3D g_windMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer<uint> g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

SamplerState g_windMapSampler_shared {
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

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((5u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxxy)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xxxx));
    uint fxo_atomic_previous_108;
    g_counters.InterlockedAdd(asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x, asuint((1u).xxxx).x, fxo_atomic_previous_108);
    g_aliveList[asuint(uint4((fxo_atomic_previous_108.xxxx).x, (fxo_atomic_previous_108.xxxx).x, (fxo_atomic_previous_108.xxxx).x, (fxo_atomic_previous_108.xxxx).x)).x] = asuint(uint4(fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y)).x;
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x + 0u, asuint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.x)).x);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x + 4u, asuint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.x)).y);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x + 8u, asuint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.x)).z);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x + 0u, asuint(uint4(fxo_tmp_ssa_s6.w, fxo_tmp_ssa_s6.w, fxo_tmp_ssa_s6.w, fxo_tmp_ssa_s6.w)).x);
    r0.y = fxo_tmp_ssa_s3.y;
    r0.zw = fxo_tmp_ssa_s4.zw;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r1.w = fxo_tmp_ssa_s6.w;
    r2.x = (fxo_atomic_previous_108.xxxx).x;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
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
    r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((5u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxxy)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.w)).x)).xxxx));
    precise float4 fxo_tmp_precise_s7 = (asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
    uint4 fxo_tmp_ssa_s8 = asuint((fxo_tmp_precise_s7));
    precise float4 fxo_tmp_precise_s9 = (asfloat(uint4(asuint(fxo_tmp_ssa_s8).x, asuint(fxo_tmp_ssa_s8).y, asuint(fxo_tmp_ssa_s8).z, asuint(fxo_tmp_ssa_s8).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    precise float4 fxo_tmp_precise_s11 = (asfloat(uint4(asuint(fxo_tmp_ssa_s10).x, asuint(fxo_tmp_ssa_s10).y, asuint(fxo_tmp_ssa_s10).z, asuint(fxo_tmp_ssa_s10).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
    uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
    r0.y = fxo_tmp_ssa_s3.y;
    r0.z = fxo_tmp_ssa_s6.z;
    r0.w = fxo_tmp_ssa_s4.w;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r2.xyz = asuint(fxo_tmp_ssa_s12).xyz;
    r3.xyz = asuint(asfloat(((float4(1.0f, 1.0f, 1.0f, 0.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s12).x, asuint(fxo_tmp_ssa_s12).y, asuint(fxo_tmp_ssa_s12).z, asuint(fxo_tmp_ssa_s12).x)))) ? 0xffffffffu : 0u)).xyz;
    r2.w = ((r3.yyyy & r3.xxxx)).w;
    r2.w = ((r3.zzzz & r2.wwww)).w;
    r3.xyz = asuint(asfloat(((asfloat(r2.xyzx) >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).xyz;
    r3.x = ((r3.yyyy & r3.xxxx)).x;
    r3.x = ((r3.zzzz & r3.xxxx)).x;
    r2.w = ((r2.wwww & r3.xxxx)).w;
    r2.w = ((r2.wwww & (1065353216u).xxxx)).w;
    uint4 fxo_tmp_ssa_s13 = asuint((g_windMap.SampleLevel(g_windMapSampler_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw));
    precise float4 fxo_tmp_precise_s14 = (asfloat(uint4(fxo_tmp_ssa_s13.x, fxo_tmp_ssa_s13.y, fxo_tmp_ssa_s13.z, fxo_tmp_ssa_s13.x)) * asfloat(uint4(r2.w, r2.w, r2.w, r2.w)));
    uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
    uint4 fxo_tmp_expr_s16 = asuint(fxo_tmp_ssa_s15);
    uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16.x, fxo_tmp_expr_s16.y, fxo_tmp_expr_s16.z, fxo_tmp_expr_s16.x);
    float4 fxo_tmp_expr_s18 = asfloat(fxo_tmp_expr_s17);
    float4 fxo_tmp_expr_s19 = dot(fxo_tmp_expr_s18.xyz, fxo_tmp_expr_s18.xyz).xxxx;
    uint4 fxo_tmp_ssa_s20 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s19).w, asuint(fxo_tmp_expr_s19).w, asuint(fxo_tmp_expr_s19).w, asuint(fxo_tmp_expr_s19).w)))));
    r2.xyz = asuint(fxo_tmp_ssa_s15).xyz;
    r2.w = asuint(dot(asfloat(fxo_tmp_expr_s17).xyz, asfloat(fxo_tmp_expr_s17).xyz).xxxx).w;
    r3.x = fxo_tmp_ssa_s20.x;
    r3.y = ((r0.zzzz & (1048575u).xxxx)).y;
    uint4 fxo_tmp_ssa_s21 = asuint((float4(r3.yyyy)));
    precise float4 fxo_tmp_precise_s22 = saturate(mad(asfloat(uint4(fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y, fxo_tmp_ssa_s21.y)), (9.5367526e-05f).xxxx, (-float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz)));
    uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
    uint fxo_tmp_expr_s24 = asuint(fxo_tmp_ssa_s23).y;
    precise float4 fxo_tmp_precise_s25 = (asfloat(uint4(fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24, fxo_tmp_expr_s24)) * (10485.75f).xxxx);
    uint4 fxo_tmp_ssa_s26 = asuint((fxo_tmp_precise_s25));
    uint fxo_tmp_expr_s27 = asuint(fxo_tmp_ssa_s26).z;
    uint4 fxo_tmp_ssa_s28 = asuint((asfloat(uint4(asfloat(uint4(fxo_tmp_expr_s27, fxo_tmp_expr_s27, fxo_tmp_expr_s27, fxo_tmp_expr_s27))))));
    uint4 fxo_tmp_ssa_s29 = ((uint4)((asuint(r0.zzzz) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s28.z, fxo_tmp_ssa_s28.z, fxo_tmp_ssa_s28.z, fxo_tmp_ssa_s28.z)) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    r0.z = fxo_tmp_ssa_s29.z;
    r3.y = asuint(fxo_tmp_ssa_s23).y;
    r3.z = asuint(((uint4(fxo_tmp_ssa_s29.z, fxo_tmp_ssa_s29.z, fxo_tmp_ssa_s29.z, fxo_tmp_ssa_s29.z) * (747796405u).xxxx) + (2891336453u).xxxx)).z;
    r3.w = (r3.zzzz >> ((28u).xxxx & 31u)).w;
    r3.w = (asint((r3.wwww + (4u).xxxx))).w;
    r3.w = (r3.zzzz >> (r3.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s30 = (asuint(r3.zzzz) ^ asuint(r3.wwww));
    r3.z = (uint4(fxo_tmp_expr_s30.z, fxo_tmp_expr_s30.z, fxo_tmp_expr_s30.z, fxo_tmp_expr_s30.z) * asuint((5.638329e-29f).xxxx)).z;
    r3.w = (r3.zzzz >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s31 = (asuint(r3.zzzz) ^ asuint(r3.wwww));
    r3.z = fxo_tmp_ssa_s31.z;
    r3.z = (r3.zzzz >> ((9u).xxxx & 31u)).z;
    r3.z = (asint((r3.zzzz + (1065353216u).xxxx))).z;
    precise float4 fxo_tmp_precise_s32 = (asfloat(r3.zzzz) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
    precise float4 fxo_tmp_expr_s34 = float4(g_requiredWindForce.x, g_requiredWindForce.y, g_cooldown.x, g_cooldown.y);
    precise float4 fxo_tmp_precise_s35 = ((-fxo_tmp_expr_s34.xxxx) + fxo_tmp_expr_s34.yyyy);
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    uint fxo_tmp_expr_s37 = asuint(fxo_tmp_ssa_s33).z;
    uint fxo_tmp_expr_s38 = asuint(fxo_tmp_ssa_s36).w;
    precise float4 fxo_tmp_precise_s39 = mad(asfloat(uint4(fxo_tmp_expr_s37, fxo_tmp_expr_s37, fxo_tmp_expr_s37, fxo_tmp_expr_s37)), asfloat(uint4(fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38)), float4(g_requiredWindForce.x, g_requiredWindForce.y, g_cooldown.x, g_cooldown.y).xxxx);
    uint4 fxo_tmp_ssa_s40 = asuint((fxo_tmp_precise_s39));
    uint4 fxo_tmp_ssa_s41 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w, asuint(fxo_tmp_ssa_s40).w)) < asfloat(uint4(r3.x, r3.x, r3.x, r3.x)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s42 = asuint(asfloat((((0.0f).xxxx >= asfloat(uint4(r3.y, r3.y, r3.y, r3.y)))) ? 0xffffffffu : 0u));
    r3.x = fxo_tmp_ssa_s41.x;
    r3.z = asuint(fxo_tmp_ssa_s33).z;
    r3.w = fxo_tmp_ssa_s42.w;
    r3.x = ((r3.wwww & r3.xxxx)).x;
    if (asuint((r3.xxxx).x) != 0u) {
        r3.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((2u).xxxx & 31u)).x;
        uint fxo_atomic_previous_431;
        g_sensorCounters.InterlockedAdd(asuint(r3.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_431);
        r4.x = (fxo_atomic_previous_431.xxxx).x;
        r3.x = (r4.xxxx << ((5u).xxxx & 31u)).x;
        r3.x = (asint((r3.xxxx + (32u).xxxx))).x;
        r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
        precise float4 fxo_tmp_precise_s47 = (asfloat(r2.wwww) * asfloat(r2.xyzx));
        uint4 fxo_tmp_ssa_s48 = asuint((fxo_tmp_precise_s47));
        r2.xyz = fxo_tmp_ssa_s48.xyz;
        precise float4 fxo_tmp_precise_s49 = mad(asfloat(r2.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s50 = asuint((fxo_tmp_precise_s49));
        r2.xyz = fxo_tmp_ssa_s50.xyz;
        r2.xyz = asuint((asfloat(uint4(f32tof16(asfloat(r2.xyzx).x), f32tof16(asfloat(r2.xyzx).y), f32tof16(asfloat(r2.xyzx).z), f32tof16(asfloat(r2.xyzx).w))))).xyz;
        r2.xy = (r2.xyxx << (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
        r2.y = ((r2.yyyy & (2096128u).xxxx)).y;
        r2.z = ((uint4)((asuint(r2.zzzz) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).z;
        r2.x = ((uint4)((asuint(r2.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r1.w = (asint((r2.xxxx + r2.zzzz))).w;
        g_sensorData.Store(asuint(r3.xxxx).x + 0u, asuint(r1.xyzw).x);
        g_sensorData.Store(asuint(r3.xxxx).x + 4u, asuint(r1.xyzw).y);
        g_sensorData.Store(asuint(r3.xxxx).x + 8u, asuint(r1.xyzw).z);
        g_sensorData.Store(asuint(r3.xxxx).x + 12u, asuint(r1.xyzw).w);
        precise float4 fxo_tmp_expr_s51 = float4(g_requiredWindForce.x, g_requiredWindForce.y, g_cooldown.x, g_cooldown.y);
        precise float4 fxo_tmp_precise_s52 = ((-fxo_tmp_expr_s51.zzzz) + fxo_tmp_expr_s51.wwww);
        uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
        r1.x = fxo_tmp_ssa_s53.x;
        precise float4 fxo_tmp_precise_s54 = mad(asfloat(r3.zzzz), asfloat(r1.xxxx), float4(g_requiredWindForce.x, g_requiredWindForce.y, g_cooldown.x, g_cooldown.y).zzzz);
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        r1.x = fxo_tmp_ssa_s55.x;
        r1.x = asuint((min(asfloat(r1.xxxx), (100.0f).xxxx))).x;
        precise float4 fxo_tmp_precise_s56 = (asfloat(r1.xxxx) * (40.95f).xxxx);
        uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
        r1.x = fxo_tmp_ssa_s57.x;
        r1.x = asuint((asfloat(uint4(asfloat(r1.xxxx))))).x;
        r1.y = asuint((float4(r1.xxxx))).y;
        precise float4 fxo_tmp_precise_s58 = (asfloat(r1.yyyy) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
        r1.y = fxo_tmp_ssa_s59.y;
        r1.y = asuint((min(asfloat(r1.yyyy), (100.0f).xxxx))).y;
        precise float4 fxo_tmp_precise_s60 = (asfloat(r1.yyyy) * (10485.75f).xxxx);
        uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
        r1.y = fxo_tmp_ssa_s61.y;
        r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
        r1.x = ((uint4)((asuint(r1.yyyy) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(r1.xxxx) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))))).x;
        r3.y = asuint((float4(r1.xxxx))).y;
    }
    precise float4 fxo_tmp_precise_s43 = (asfloat(r3.yyyy) * (10485.75f).xxxx);
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    uint4 fxo_tmp_ssa_s45 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).x))))));
    r1.x = fxo_tmp_ssa_s45.x;
    r0.z = ((r0.zzzz & (4293918720u).xxxx)).z;
    uint fxo_atomic_previous_650;
    g_counters.InterlockedAdd(asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x, asuint((1u).xxxx).x, fxo_atomic_previous_650);
    g_aliveList[asuint(uint4((fxo_atomic_previous_650.xxxx).x, (fxo_atomic_previous_650.xxxx).x, (fxo_atomic_previous_650.xxxx).x, (fxo_atomic_previous_650.xxxx).x)).x] = asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x;
    g_particles.Store(asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x + 0u, asuint(uint4((asuint(r0.zzzz) | asuint(r1.xxxx)).z, (asuint(r0.zzzz) | asuint(r1.xxxx)).z, (asuint(r0.zzzz) | asuint(r1.xxxx)).z, (asuint(r0.zzzz) | asuint(r1.xxxx)).z)).x);
    uint4 fxo_tmp_ssa_s46 = (asuint(r0.zzzz) | asuint(r1.xxxx));
    r0.z = fxo_tmp_ssa_s46.z;
    r1.x = (fxo_atomic_previous_650.xxxx).x;
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 3; int externalAttributes = 8; int dispatchOrderAttribute = 1; >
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

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 3; int sensor = 1; int externalAttributes = 40; int dispatchOrderAttribute = 2; >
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

