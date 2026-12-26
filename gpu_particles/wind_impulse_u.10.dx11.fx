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
    float2 g_forceMultiplier < bool exposed = true; string groupName = "External force"; string xyName = "Force multiplier from/to"; > = float2(1.0, 1.0);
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
selection bool g_localSpaceParticles = false : [true, false];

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
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_emiterModelMatrices;
StructuredBuffer g_emiterInvModelMatrices;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D<int> g_windInputXRW;
RWTexture3D<int> g_windInputYRW;
RWTexture3D<int> g_windInputZRW;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool LocalSpaceParticles)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    if (LocalSpaceParticles == true) {
        uint4 r3 = 0u;
        uint4 r4 = 0u;
        uint4 r5 = 0u;

        uint4 fxo_tmp_ssa_s1 = (((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) * (32u).xxxx) + (4u).xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
        r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
        if (asuint((r0.xxxx).x) != 0u) {
            return;
        }
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzx)));
        uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxyz));
        uint4 fxo_tmp_ssa_s7 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).yyyy)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s8 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).yyyy)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y, fxo_tmp_ssa_s8.y)).x)).xxxx));
        r0.x = fxo_tmp_ssa_s3.x;
        r0.yzw = fxo_tmp_ssa_s6.yzw;
        r1.xyz = fxo_tmp_ssa_s5.xyz;
        r2.x = fxo_tmp_ssa_s7.x;
        r2.y = fxo_tmp_ssa_s9.y;
        r2.x = ((r2.yyyy & r2.xxxx)).x;
        uint4 fxo_tmp_ssa_s10 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4((r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4((r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4((r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4((r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y, (r2.xxxx * asuint((asfloat(3u)).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s11 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_emiterModelMatrices[asuint(uint4(((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y, ((uint4(r2.x, r2.x, r2.x, r2.x) * uint4(3u, 3u, 0u, 0u)) + uint4(1u, 2u, 0u, 0u)).y)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s13 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_expr_s14 = uint4(r1.x, r1.y, r1.z, fxo_tmp_ssa_s13.w);
        precise float4 fxo_tmp_expr_s15 = dot(asfloat(fxo_tmp_ssa_s10).xyzw, asfloat(fxo_tmp_expr_s14).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(asuint(fxo_tmp_expr_s15).x, asuint(dot(asfloat(fxo_tmp_ssa_s11).xyzw, asfloat(fxo_tmp_expr_s14).xyzw).xxxx).y, asuint(dot(asfloat(fxo_tmp_ssa_s12).xyzw, asfloat(fxo_tmp_expr_s14).xyzw).xxxx).z, asuint(fxo_tmp_expr_s15).x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
        uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
        precise float4 fxo_tmp_precise_s18 = (asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).z, asuint(fxo_tmp_ssa_s17).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
        uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
        precise float4 fxo_tmp_precise_s20 = (asfloat(uint4(asuint(fxo_tmp_ssa_s19).x, asuint(fxo_tmp_ssa_s19).y, asuint(fxo_tmp_ssa_s19).z, asuint(fxo_tmp_ssa_s19).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
        uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
        uint4 fxo_tmp_ssa_s22 = asuint((float4(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx))));
        precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(asuint(fxo_tmp_ssa_s21).x, asuint(fxo_tmp_ssa_s21).y, asuint(fxo_tmp_ssa_s21).z, asuint(fxo_tmp_ssa_s21).x)) * asfloat(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.z, fxo_tmp_ssa_s22.x)));
        uint4 fxo_tmp_ssa_s24 = asuint((fxo_tmp_precise_s23));
        uint4 fxo_tmp_ssa_s25 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s24).x, asuint(fxo_tmp_ssa_s24).y, asuint(fxo_tmp_ssa_s24).z, asuint(fxo_tmp_ssa_s24).x))))));
        r1.xyz = fxo_tmp_ssa_s25.xyz;
        r1.w = fxo_tmp_ssa_s13.w;
        r2.xyzw = fxo_tmp_ssa_s12.xyzw;
        r3.xyzw = fxo_tmp_ssa_s10.xyzw;
        r4.xyzw = fxo_tmp_ssa_s11.xyzw;
        r5.xyz = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.z, fxo_tmp_ssa_s25.x)) >= asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).xyz;
        r1.w = ((r5.yyyy & r5.xxxx)).w;
        r1.w = ((r5.zzzz & r1.wwww)).w;
        uint4 fxo_tmp_ssa_s26 = asuint((asfloat(((asint(r1.xyzx) < asint(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx)))) ? 0xffffffffu : 0u)));
        r5.xyz = fxo_tmp_ssa_s26.xyz;
        r2.w = ((r5.yyyy & r5.xxxx)).w;
        r2.w = ((r5.zzzz & r2.wwww)).w;
        r1.w = ((r1.wwww & r2.wwww)).w;
        if (asuint((r1.wwww).x) != 0u) {
            r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r1.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
            r1.w = (asint((r1.wwww + (4u).xxxx))).w;
            r1.w = (r0.xxxx >> (r1.wwww & 31u)).w;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.wwww)))).x;
            r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r1.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.wwww)))).x;
            r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
            r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s27 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            r0.x = fxo_tmp_ssa_s28.x;
            precise float4 fxo_tmp_expr_s29 = float4(g_forceMultiplier.x, g_forceMultiplier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_precise_s30 = ((-fxo_tmp_expr_s29.xxxx) + fxo_tmp_expr_s29.yyyy);
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            r1.w = fxo_tmp_ssa_s31.w;
            precise float4 fxo_tmp_precise_s32 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            r0.x = fxo_tmp_ssa_s33.x;
            precise float4 fxo_tmp_precise_s34 = (asfloat(r0.xxxx) + float4(g_forceMultiplier.x, g_forceMultiplier.y, 0.0f, 0.0f).xxxx);
            uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
            r0.x = fxo_tmp_ssa_s35.x;
            precise float4 fxo_tmp_precise_s36 = (asfloat(r0.xxxx) * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz);
            uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
            r0.x = fxo_tmp_ssa_s37.x;
            precise float4 fxo_tmp_precise_s38 = (asfloat(r0.xxxx) * asfloat(r0.yzwy));
            uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
            r0.xyz = fxo_tmp_ssa_s39.xyz;
            r0.w = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r1.w = asuint((dot(asfloat(r4.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
            r0.x = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).x;
            precise float4 fxo_tmp_precise_s40 = (asfloat(r0.xwxx) * float4(4096.0f, 4096.0f, 0.0f, 0.0f));
            uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
            r0.xy = fxo_tmp_ssa_s41.xy;
            r0.xy = asuint((asfloat(int4(asfloat(r0.xyxx))))).xy;
            InterlockedAdd(g_windInputXRW[asuint(r1.xyzx).xyz], asint(asuint(r0.yyyy)).x);
            precise float4 fxo_tmp_precise_s42 = (asfloat(r1.wwww) * (4096.0f).xxxx);
            uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
            r0.y = fxo_tmp_ssa_s43.y;
            r0.y = asuint((asfloat(int4(asfloat(r0.yyyy))))).y;
            InterlockedAdd(g_windInputYRW[asuint(r1.xyzx).xyz], asint(asuint(r0.yyyy)).x);
            InterlockedAdd(g_windInputZRW[asuint(r1.xyzx).xyz], asint(asuint(r0.xxxx)).x);
        }
    }
    else {
    }
    if (LocalSpaceParticles == true) {
    }
    else {

        uint4 fxo_tmp_ssa_s1 = (((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) * (32u).xxxx) + (4u).xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
        r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
        if (asuint((r0.xxxx).x) != 0u) {
            return;
        }
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzx)));
        uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxyz));
        precise float4 fxo_tmp_precise_s44 = (asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.x)) + (-float4(g_worldCorner.x, g_worldCorner.y, g_worldCorner.z, g_worldCorner.w).xyzx));
        uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
        precise float4 fxo_tmp_precise_s46 = (asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).z, asuint(fxo_tmp_ssa_s45).x)) + (-float4(g_worldCenter.x, g_worldCenter.y, g_worldCenter.z, g_worldCenter.w).xyzx));
        uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
        precise float4 fxo_tmp_precise_s48 = (asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).z, asuint(fxo_tmp_ssa_s47).x)) * float4(g_worldBoundsInv.x, g_worldBoundsInv.y, g_worldBoundsInv.z, g_worldBoundsInv.w).xyzx);
        uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
        uint4 fxo_tmp_ssa_s22 = asuint((float4(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx))));
        precise float4 fxo_tmp_precise_s50 = (asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x)) * asfloat(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.z, fxo_tmp_ssa_s22.x)));
        uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
        uint4 fxo_tmp_ssa_s52 = asuint((asfloat(int4(asfloat(uint4(asuint(fxo_tmp_ssa_s51).x, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).x))))));
        r0.x = fxo_tmp_ssa_s3.x;
        r0.yzw = fxo_tmp_ssa_s6.yzw;
        r1.xyz = fxo_tmp_ssa_s52.xyz;
        r2.xyz = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.y, fxo_tmp_ssa_s52.z, fxo_tmp_ssa_s52.x)) >= asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)).xyz;
        r1.w = ((r2.yyyy & r2.xxxx)).w;
        r1.w = ((r2.zzzz & r1.wwww)).w;
        uint4 fxo_tmp_ssa_s26 = asuint((asfloat(((asint(r1.xyzx) < asint(asuint(float4(asfloat(g_windMapDimensions.x), asfloat(g_windMapDimensions.y), asfloat(g_windMapDimensions.z), asfloat(g_windMapDimensions.w)).xyzx)))) ? 0xffffffffu : 0u)));
        r2.xyz = fxo_tmp_ssa_s26.xyz;
        r2.x = ((r2.yyyy & r2.xxxx)).x;
        r2.x = ((r2.zzzz & r2.xxxx)).x;
        r1.w = ((r1.wwww & r2.xxxx)).w;
        if (asuint((r1.wwww).x) != 0u) {
            r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r1.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
            r1.w = (asint((r1.wwww + (4u).xxxx))).w;
            r1.w = (r0.xxxx >> (r1.wwww & 31u)).w;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.wwww)))).x;
            r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r1.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.wwww)))).x;
            r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
            r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s53 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s54 = asuint((fxo_tmp_precise_s53));
            r0.x = fxo_tmp_ssa_s54.x;
            precise float4 fxo_tmp_expr_s55 = float4(g_forceMultiplier.x, g_forceMultiplier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_precise_s56 = ((-fxo_tmp_expr_s55.xxxx) + fxo_tmp_expr_s55.yyyy);
            uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
            r1.w = fxo_tmp_ssa_s57.w;
            precise float4 fxo_tmp_precise_s58 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
            r0.x = fxo_tmp_ssa_s59.x;
            precise float4 fxo_tmp_precise_s60 = (asfloat(r0.xxxx) + float4(g_forceMultiplier.x, g_forceMultiplier.y, 0.0f, 0.0f).xxxx);
            uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
            r0.x = fxo_tmp_ssa_s61.x;
            precise float4 fxo_tmp_precise_s62 = (asfloat(r0.xxxx) * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz);
            uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
            r0.x = fxo_tmp_ssa_s63.x;
            precise float4 fxo_tmp_precise_s64 = (asfloat(r0.xxxx) * asfloat(r0.yzwy));
            uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
            r0.xyz = fxo_tmp_ssa_s65.xyz;
            precise float4 fxo_tmp_precise_s66 = (asfloat(r0.xyzx) * float4(4096.0f, 4096.0f, 4096.0f, 0.0f));
            uint4 fxo_tmp_ssa_s67 = asuint((fxo_tmp_precise_s66));
            r0.xyz = fxo_tmp_ssa_s67.xyz;
            r0.xyz = asuint((asfloat(int4(asfloat(r0.xyzx))))).xyz;
            InterlockedAdd(g_windInputXRW[asuint(r1.xyzx).xyz], asint(asuint(r0.xxxx)).x);
            InterlockedAdd(g_windInputYRW[asuint(r1.xyzx).xyz], asint(asuint(r0.yyyy)).x);
            InterlockedAdd(g_windInputZRW[asuint(r1.xyzx).xyz], asint(asuint(r0.zzzz)).x);
        }
    }
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 16; int dispatchOrderAttribute = 16; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_localSpaceParticles);
    }
}

