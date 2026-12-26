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

ubuffer IndirectInitParams
{
    uint g_activeSystemId;
    uint g_maxParticles;
    uint g_vertexCount;
    uint g_indexCount;
    uint g_systemFlags;
    uint g_systemCount;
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
StructuredBuffer g_lastAliveList;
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
RWBuffer g_sensorIndirectArgs;

[numthreads(1, 1, 1)]
void fxo_entry0()
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;

    r0.xy = (asuint(float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).xxxx) << (uint4(3u, 5u, 0u, 0u) & 31u)).xy;
    g_indirectArgs[asuint(r0.xxxx).x] = (uint4(0u, 0u, 0u, 0u)).x;
    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint(uint4(1u, 2u, 3u, 4u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(29u, 29u, 29u, 29u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(29u, 29u, 29u, 29u)), 32u) != 0u))) << (asuint(uint4(3u, 3u, 3u, 3u)) & 31u))) | ((asuint(asuint(float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).xxxx)) << (asuint(uint4(3u, 3u, 3u, 3u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(29u, 29u, 29u, 29u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(29u, 29u, 29u, 29u)), 32u) != 0u))) << (asuint(uint4(3u, 3u, 3u, 3u)) & 31u)))));
    g_indirectArgs[asuint(fxo_tmp_ssa_s1.xyzw.xxxx).x] = (uint4(0u, 0u, 0u, 0u)).x;
    g_indirectArgs[asuint(fxo_tmp_ssa_s1.xyzw.yyyy).x] = (uint4(0u, 0u, 0u, 0u)).x;
    g_indirectArgs[asuint(fxo_tmp_ssa_s1.xyzw.zzzz).x] = (uint4(0u, 0u, 0u, 0u)).x;
    g_indirectArgs[asuint(fxo_tmp_ssa_s1.xyzw.wwww).x] = (uint4(0u, 0u, 0u, 0u)).x;
    uint4 fxo_tmp_ssa_s2 = ((uint4)((asuint(uint4(5u, 6u, 7u, 16u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(29u, 29u, 29u, 27u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(29u, 29u, 29u, 27u)), 32u) != 0u))) << (asuint(uint4(3u, 3u, 3u, 5u)) & 31u))) | ((asuint(asuint(float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).xxxx)) << (asuint(uint4(3u, 3u, 3u, 5u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(29u, 29u, 29u, 27u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(29u, 29u, 29u, 27u)), 32u) != 0u))) << (asuint(uint4(3u, 3u, 3u, 5u)) & 31u)))));
    g_indirectArgs[asuint(fxo_tmp_ssa_s2.xyzw.xxxx).x] = (uint4(0u, 0u, 0u, 0u)).x;
    g_indirectArgs[asuint(fxo_tmp_ssa_s2.xyzw.yyyy).x] = (uint4(0u, 0u, 0u, 0u)).x;
    g_indirectArgs[asuint(fxo_tmp_ssa_s2.xyzw.zzzz).x] = (uint4(0u, 0u, 0u, 0u)).x;
    uint4 fxo_tmp_ssa_s3 = (asint((asuint(float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).yyyy) + (4294967295u).xxxx)));
    uint4 fxo_tmp_ssa_s4 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_ssa_s5 = asuint((float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).yyyy));
    g_counters.Store(asuint(r0.yyyy).x + 0u, asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s5.w)).x);
    g_counters.Store(asuint(r0.yyyy).x + 4u, asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s5.w)).y);
    g_counters.Store(asuint(r0.yyyy).x + 8u, asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s5.w)).z);
    g_counters.Store(asuint(r0.yyyy).x + 12u, asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s5.w)).w);
    uint4 fxo_tmp_ssa_s6 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((float4(asfloat(g_activeSystemId), asfloat(g_maxParticles), asfloat(g_vertexCount), asfloat(g_indexCount)).zzwz));
    uint4 fxo_tmp_ssa_s8 = asuint((float4(asfloat(g_systemFlags), asfloat(g_systemCount), 0.0f, 0.0f).xxxx));
    g_counters.Store(asuint(fxo_tmp_ssa_s2.xyzw.wwww).x + 0u, asuint(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s8.w)).x);
    g_counters.Store(asuint(fxo_tmp_ssa_s2.xyzw.wwww).x + 4u, asuint(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s8.w)).y);
    g_counters.Store(asuint(fxo_tmp_ssa_s2.xyzw.wwww).x + 8u, asuint(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s8.w)).z);
    g_counters.Store(asuint(fxo_tmp_ssa_s2.xyzw.wwww).x + 12u, asuint(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s8.w)).w);
    r1.xyzw = fxo_tmp_ssa_s2.xyzw;
    r2.x = fxo_tmp_ssa_s6.x;
    r2.yz = fxo_tmp_ssa_s7.yz;
    r2.w = fxo_tmp_ssa_s8.w;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_systemFlags), asfloat(g_systemCount), 0.0f, 0.0f).yyyy)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    r0.xy = (uint4(dispatchThreadID, 0u).xxxx << (uint4(5u, 3u, 0u, 0u) & 31u)).xy;
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(32u, 32u, 32u, 8u)) + uint4(8u, 16u, 20u, 1u)).xyzw.xxxx).x)).xyxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_counters.Load4(asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(32u, 32u, 32u, 8u)) + uint4(8u, 16u, 20u, 1u)).xyzw.zzzz).x)).yxxz));
    r0.z = asuint(asint(((0u - uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)))).z;
    r1.xyzw = asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(32u, 32u, 32u, 8u)) + uint4(8u, 16u, 20u, 1u))).xyzw;
    r2.xy = fxo_tmp_ssa_s2.xy;
    r3.xy = fxo_tmp_ssa_s3.xy;
    r3.w = fxo_tmp_ssa_s3.w;
    r0.zw = (asint((r0.zzzz + uint4(0u, 0u, 4294967295u, 62u)))).zw;
    r1.xz = ((r3.wwww & uint4(128u, 0u, 8192u, 0u))).xz;
    uint4 fxo_ssa_112_0 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s5 = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : asfloat(r3.xxxx)));
    r2.z = fxo_ssa_112_0.z;
    r3.z = fxo_tmp_ssa_s5.z;
    r2.w = r0.zzzz.w;
    g_counters.Store(asuint(r0.xxxx).x + 0u, asuint(r2.zwxy).x);
    g_counters.Store(asuint(r0.xxxx).x + 4u, asuint(r2.zwxy).y);
    g_counters.Store(asuint(r0.xxxx).x + 8u, asuint(r2.zwxy).z);
    g_counters.Store(asuint(r0.xxxx).x + 12u, asuint(r2.zwxy).w);
    uint4 fxo_ssa_129_0 = asuint(((0.0f).xxxx));
    g_counters.Store(asuint(r1.yyyy).x + 0u, asuint(uint4(fxo_ssa_129_0.x, r3.y, r3.z, r3.w)).x);
    g_counters.Store(asuint(r1.yyyy).x + 4u, asuint(uint4(fxo_ssa_129_0.x, r3.y, r3.z, r3.w)).y);
    g_counters.Store(asuint(r1.yyyy).x + 8u, asuint(uint4(fxo_ssa_129_0.x, r3.y, r3.z, r3.w)).z);
    g_counters.Store(asuint(r1.yyyy).x + 12u, asuint(uint4(fxo_ssa_129_0.x, r3.y, r3.z, r3.w)).w);
    uint4 fxo_tmp_ssa_s6 = asuint(asfloat(((asuint((0u).xxxx) < asuint(uint4(r3.y, r3.y, r3.y, r3.y)))) ? 0xffffffffu : 0u));
    r0.x = fxo_tmp_ssa_s6.x;
    r3.x = fxo_ssa_129_0.x;
    r1.x = asuint((asfloat(((asint(r0.zzzz) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).x;
    r1.y = asuint((asfloat(((asint(r1.zzzz) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
    r1.x = ((r1.yyyy & r1.xxxx)).x;
    float4 fxo_tmp_swap_first_s7 = (asuint(asfloat(r0.xxxx)) != 0u) ? asfloat(r0.zzzz) : (asfloat(1u)).xxxx;
    float4 fxo_tmp_swap_second_s8 = (asuint(asfloat(r0.xxxx)) != 0u) ? (asfloat(1u)).xxxx : asfloat(r0.zzzz);
    uint4 fxo_tmp_ssa_s9 = ((asuint(asfloat(uint4(asuint((fxo_tmp_swap_second_s8)).x, asuint((fxo_tmp_swap_second_s8)).x, asuint((fxo_tmp_swap_second_s8)).x, asuint((fxo_tmp_swap_second_s8)).x))) * r3.zzzz));
    uint4 fxo_tmp_ssa_s10 = asuint((asuint(asfloat(r1.xxxx)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(asuint((fxo_tmp_swap_first_s7)).x, asuint((fxo_tmp_swap_first_s7)).x, fxo_tmp_ssa_s9.z, asuint((fxo_tmp_swap_first_s7)).x))));
    g_indirectArgs[(dispatchThreadID.x << (3u & 31u))] = (uint4(fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.z, fxo_tmp_ssa_s10.z)).x;
    g_indirectArgs[asuint(r1.wwww).x] = (uint4(fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x)).x;
    r0.x = fxo_tmp_ssa_s10.x;
    r0.z = fxo_tmp_ssa_s10.z;
    r1.yzw = asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 8u, 8u, 8u)) + uint4(0u, 5u, 6u, 7u))).yzw;
    r2.x = asuint((fxo_tmp_swap_second_s8)).x;
    r0.x = (r0.wwww >> ((6u).xxxx & 31u)).x;
    g_indirectArgs[asuint(r1.yyyy).x] = (r0.xxxx).x;
    g_indirectArgs[asuint(r1.zzzz).x] = (uint4(asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x)).x;
    g_indirectArgs[asuint(r1.wwww).x] = (uint4(asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x, asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x)).x;
    r0.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_systemFlags), asfloat(g_systemCount), 0.0f, 0.0f).yyyy)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * (32u).xxxx) + (16u).xxxx).x, ((uint4(dispatchThreadID, 0u).xxxx * (32u).xxxx) + (16u).xxxx).x, ((uint4(dispatchThreadID, 0u).xxxx * (32u).xxxx) + (16u).xxxx).x, ((uint4(dispatchThreadID, 0u).xxxx * (32u).xxxx) + (16u).xxxx).x)).x)).xyzw));
    r0.xyzw = fxo_tmp_ssa_s2.xyzw;
    r1.x = ((r0.wwww & (64u).xxxx)).x;
    if (asuint((r1.xxxx).x) == 0u) {
        return;
    }
    r0.w = ((r0.wwww & (128u).xxxx)).w;
    bool4 fxo_expr_0 = (asint(r0.wwww) != asint((0u).xxxx));
    float4 fxo_expr_1 = asfloat((fxo_expr_0) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s5 = uint4(r0.y, r0.y, r0.y, r0.y);
    bool4 fxo_tmp_expr_s6 = (asuint((0u).xxxx) < asuint(fxo_tmp_expr_s5));
    float4 fxo_tmp_expr_s7 = asfloat((fxo_tmp_expr_s6) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_84_0 = ((uint4)((asuint(uint4(asuint(fxo_expr_1).w, asuint(fxo_expr_1).w, asuint(fxo_expr_1).w, asuint(fxo_expr_1).w)) | asuint(uint4(asuint(fxo_tmp_expr_s7).y, asuint(fxo_tmp_expr_s7).y, asuint(fxo_tmp_expr_s7).y, asuint(fxo_tmp_expr_s7).y)))));
    bool4 fxo_expr_5 = (asint(r0.wwww) != asint((0u).xxxx));
    float4 fxo_expr_6 = asfloat((fxo_expr_5) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_100_0 = ((uint4)(~asuint(uint4(asuint(fxo_expr_6).w, asuint(fxo_expr_6).w, asuint(fxo_expr_6).w, asuint(fxo_expr_6).w))));
    uint4 fxo_tmp_ssa_s10 = asuint(asfloat(((asuint((0u).xxxx) < asuint(uint4(r0.y, r0.y, r0.y, r0.y)))) ? 0xffffffffu : 0u));
    uint4 fxo_ssa_1 = asuint((asuint(asfloat(uint4(fxo_ssa_84_0.x, fxo_ssa_84_0.x, fxo_ssa_84_0.x, fxo_ssa_84_0.x))) != 0u ? (asfloat(1u)).xxxx : asfloat(uint4(r0.x, r0.x, r0.x, r0.x))));
    r0.y = fxo_tmp_ssa_s10.y;
    r0.w = fxo_ssa_100_0.w;
    r1.x = fxo_ssa_1.x;
    r0.y = ((r0.wwww & r0.yyyy)).y;
    uint4 fxo_tmp_ssa_s12 = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.xxxx) : (asfloat(1u)).xxxx));
    r0.y = fxo_tmp_ssa_s12.y;
    r0.w = (uint4(dispatchThreadID, 0u).xxxx << ((3u).xxxx & 31u)).w;
    g_indirectArgs[(dispatchThreadID.x << (3u & 31u))] = (uint4(asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4((r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z)) : (0.0f).xxxx)).z, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4((r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z)) : (0.0f).xxxx)).z, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4((r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z)) : (0.0f).xxxx)).z, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4((r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z, (r0.zzzz * r1.xxxx).z)) : (0.0f).xxxx)).z)).x;
    g_indirectArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * (8u).xxxx) + (1u).xxxx).z, ((uint4(dispatchThreadID, 0u).xxxx * (8u).xxxx) + (1u).xxxx).z, ((uint4(dispatchThreadID, 0u).xxxx * (8u).xxxx) + (1u).xxxx).z, ((uint4(dispatchThreadID, 0u).xxxx * (8u).xxxx) + (1u).xxxx).z)).x] = (uint4(asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) : (0.0f).xxxx)).x)).x;
    uint4 fxo_tmp_ssa_s13 = asuint((asuint(asfloat(uint4(r0.x, r0.x, r0.x, r0.x))) != 0u ? asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) : (0.0f).xxxx));
    r0.x = fxo_tmp_ssa_s13.x;
    r0.z = asuint(((uint4(dispatchThreadID, 0u).xxxx * (8u).xxxx) + (1u).xxxx)).z;
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_systemFlags), asfloat(g_systemCount), 0.0f, 0.0f).yyyy)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    r0.x = (uint4(dispatchThreadID, 0u).xxxx << ((2u).xxxx & 31u)).x;
    uint fxo_atomic_previous_40;
    g_sensorCounters.InterlockedExchange(asuint(r0.xxxx).x, asuint((0u).xxxx).x, fxo_atomic_previous_40);
    g_sensorIndirectArgs[asuint(uint4((uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx)).y, (uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx)).y, (uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx)).y, (uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx)).y)).x] = (uint4((fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x)).x;
    uint4 fxo_ssa_77_0 = ((uint4)(min(asuint(uint4((fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x, (fxo_atomic_previous_40.xxxx).x)), asuint((1u).xxxx))));
    g_sensorIndirectArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).z)).x] = (uint4(fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x)).x;
    g_sensorIndirectArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u)).w)).x] = (uint4(fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x)).x;
    r0.x = fxo_ssa_77_0.x;
    r0.y = (uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx)).y;
    r0.zw = asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 0u, 3u, 3u)) + uint4(0u, 0u, 1u, 2u))).zw;
    return;
}

technique Init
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

technique Setup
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

technique SetupVisible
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique WriteSensorArgs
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

