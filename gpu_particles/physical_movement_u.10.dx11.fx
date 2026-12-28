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
    float g_airDensity < bool exposed = false; string groupName = "Environment physical parameters"; string name = "Air density"; > = 1.2;
    float g_waterDensity < bool exposed = false; string groupName = "Environment physical parameters"; string name = "Water density"; > = 1000.0;
    float g_actionFieldInfluence < bool exposed = true; string groupName = "Environment physical parameters"; string name = "Action field influence(Direction)"; >;
    float g_globalWindInfluence < bool exposed = true; string groupName = "Environment physical parameters"; string name = "Global wind influence(Direction)"; >;
    float g_magicActionFieldInfluence < bool exposed = true; string groupName = "Environment physical parameters"; string name = "Action field influence(Position)"; >;
    float g_magicGlobalWindInfluence < bool exposed = true; string groupName = "Environment physical parameters"; string name = "Global wind influence(Position)"; >;
    float g_dragCoefficient < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Drag force coefficient"; string desc = "Environment resistance is directly proportional to this coefficient"; > = 1.0;
    float g_particleDensity < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Particle density"; > = 1000.0;
    float g_impactDampCoefficient < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Impact damping coefficient"; string desc = "The energy loss on impact is proportional to this coefficient"; > = 1.0;
    float g_collisionEventSpeedThreshold < bool exposed = true; string name = "Speed Threshold"; string groupName = "Collision Event"; > = 1.0;
    float g_eventProbability < bool exposed = true; string name = "Event Probability"; string groupName = "Collision Event"; > = 1.0;
    bool g_dieOnWaterCollision < bool exposed = true; string name = "Die on water collision"; string groupName = "Common"; >;
    bool g_useDragTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for drag"; string control = "CheckBox"; >;
    float g_dragOverLifetime < string groupName = "Curves & gradients"; string name = "Drag coefficient"; bool curveSlice = true; string curveSwitch = "g_useDragTimeline"; >;
    float g_dragCurveOffset < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Max drag curve offset"; >;
    float g_waterOffset < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Water offset"; >;
    float g_windHardImmuneTime < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Wind hard immune time"; >;
    float g_windSoftImmuneTime < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Wind soft immune time"; >;
    bool g_overrideSize < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Override size"; string control = "CheckBox"; >;
    float4 g_sizeParametrization < bool exposed = true; string groupName = "Particle physical parameters"; string xyname = "Particle size range"; string zwname = "Physical size range"; >;
    float4 g_dragParametrization < bool exposed = true; string groupName = "Particle physical parameters"; string xyname = "Particle drag range"; > = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_eventParams < bool exposed = true; string xName = "Sensor Event Probability"; string yzName = "Event period (from/to)"; string groupName = "Sensor"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_eventTimings < bool exposed = true; string xyName = "Start delay (from/to)"; string zwName = "Event duration (from/to)"; string groupName = "Sensor"; > = float4(0.0, 0.0, 10.0, 10.0);
    float4 g_distanceEventParams < bool exposed = true; string xyName = "Event distance (from/to)"; string groupName = "Sensor"; > = float4(0.0, 1.0, 0.0, 0.0);
    bool g_extendedEvents < bool exposed = true; string groupName = "Sensor"; string name = "Extended events"; string desc = "Raise extended events with more parameters than the basic one"; string control = "CheckBox"; >;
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
selection bool g_localSpaceParticles = false : [true, false];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_densityPreset < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Density presets"; string control = "ComboBox"; string values = "
('Custom', 0);
('Helium', 1);
('Wood', 2);
('Ice', 3);
('Sand', 4);
('Concrete', 5);
('Glass', 6);
('Aluminium', 7);
('Iron', 8);
('Copper', 9);
"; > = 2 : [0, 1, 2, 3, 4, 5, 6, 7, 8, 9];
selection int g_formPreset < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Drag force coefficient presets"; string control = "ComboBox"; string values = "
('Custom', 0);
('Sphere', 1);
('Cube', 2);
('Streamlined body', 3);
"; > = 1 : [0, 1, 2, 3];
selection int g_sensorEventType < bool exposed = true; string groupName = "Sensor"; string name = "Event type"; string control = "ComboBox"; string values = "
('On spawn', 0);
('On death', 1);
('Every Nth seconds', 2);
('Every Nth meter', 3);
('Water collision', 4);
"; > = 4 : [0, 1, 2, 3, 4];
selection int g_applyTerminalVelocity < bool exposed = true; string groupName = "Particle physical parameters"; string name = "Apply terminal velocity"; string control = "CheckBox"; > = 0 : [0, 1];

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
StructuredBuffer<float4> g_emiterModelMatrices;
StructuredBuffer<float4> g_emiterInvModelMatrices;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_waterDepthMap;
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture3D g_windMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer<uint> g_aliveList;
RWStructuredBuffer<uint> g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int ApplyTerminalVelocity,
    uniform int DensityPreset, uniform int FormPreset, uniform bool LocalSpaceParticles)
{
    uint countersValue = g_counters.Load((g_systemGpuId << 5) | 4u);

    if (dispatchThreadID.x < countersValue)
    {
        uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
        uint value = lastAliveList * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint3 particlesValue1 = g_particles.Load3(value1.z);
        uint particlesValue2 = g_particles.Load(value1.y);
        uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[1].z);
        float value2 = float(particlesValue2 & 0xfffffu);

        if (0.0 < value2)
        {
            float product = value2 * 0.000095367526;
            float value3 = float(particlesValue2 >> 20u);
            float sum = value3 * 0.024420027 - product;
            float factor = saturate((sum - g_windHardImmuneTime)
                / max(g_windSoftImmuneTime - g_windHardImmuneTime, 0.00001));
            float factor1 = saturate((asfloat(particlesValue3) - g_sizeParametrization.x)
                / (g_sizeParametrization.y - g_sizeParametrization.x));
            float value4 = g_overrideSize ? lerp(g_sizeParametrization.z, g_sizeParametrization.w, factor1)
                : asfloat(particlesValue3);
            float factor2 = saturate(g_airDensity / g_waterDensity * g_impactDampCoefficient);
            float value8 = g_overrideSize ? lerp(g_dragParametrization.x, g_dragParametrization.y, factor1) : 1.0;
            float ratio = rcp(value3 * 0.024420027);
            float2 sum1 = g_spaceBounds.zw - g_spaceBounds.xy;
            float2 sum2 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
            float product1 = value4 * value4;
            float product2 = value4 * product1;

            if (FormPreset != 2)
            {
                product1 *= 0.7853982;
            }

            float2 product6 = g_windParams.p0.xy * g_windParams.p1.x;
            bool condition = 0.1 < sum;
            float product7 = g_physicsTickTime * g_magicActionFieldInfluence;
            float product8 = g_physicsTickTime * g_magicGlobalWindInfluence;
            uint value34 = particlesValue2 & 0xfff00000u;
            float4 emiterModelMatrices, emiterModelMatrices1, emiterModelMatrices2, emiterInvModelMatrices,
                emiterInvModelMatrices1, emiterInvModelMatrices2;

            if (LocalSpaceParticles)
            {
                uint value5 = 0u < g_fieldOffsets[2].y ? g_particlesStatic.Load(value + g_fieldOffsets[2].y) : 0u;
                uint value6 = value5 * 3u;

                emiterModelMatrices = g_emiterModelMatrices[value6];

                uint2 value7 = value5 * 3u + uint2(1u, 2u);

                emiterModelMatrices1 = g_emiterModelMatrices[value7.x];
                emiterModelMatrices2 = g_emiterModelMatrices[value7.y];
                emiterInvModelMatrices = g_emiterInvModelMatrices[value6];
                emiterInvModelMatrices1 = g_emiterInvModelMatrices[value7.x];
                emiterInvModelMatrices2 = g_emiterInvModelMatrices[value7.y];
            }

            float product3;

            if (DensityPreset == 1 && FormPreset != 2 || DensityPreset != 1 && FormPreset == 2
                || ApplyTerminalVelocity == 1 && (DensityPreset != 0 || FormPreset == 2))
            {
                product3 = product2 * (DensityPreset == 0 ? g_particleDensity : DensityPreset == 2 && FormPreset == 2
                    ? 700.0 : DensityPreset == 3 && FormPreset == 2 ? 916.7 : DensityPreset == 4 && FormPreset == 2
                    ? 1600.0 : DensityPreset == 5 && FormPreset == 2 ? 2400.0 : DensityPreset == 6 && FormPreset == 2
                    ? 2500.0 : DensityPreset == 7 && FormPreset == 2 ? 2700.0 : DensityPreset == 8 && FormPreset == 2
                    ? 7870.0 : DensityPreset == 9 && FormPreset == 2 ? 8940.0 : FormPreset == 2 ? 3.5119803
                    : DensityPreset == 1 ? 0.093724184 : DensityPreset == 2 ? 7191.106 : DensityPreset == 3 ? 9417.268
                    : DensityPreset == 4 ? 16436.814 : DensityPreset == 5 ? 24655.22 : DensityPreset == 6 ? 25682.521
                    : DensityPreset == 7 ? 27737.123 : DensityPreset == 8 ? 80848.58 : 91840.695);
            }

            float product4;

            if (DensityPreset != 0 && FormPreset != 2 && (ApplyTerminalVelocity == 1 || DensityPreset != 1))
            {
                product4 = product2 * (DensityPreset == 2 ? 366.51917 : DensityPreset == 3 ? 479.98303
                    : DensityPreset == 4 ? 837.75806 : DensityPreset == 5 ? 1256.6371 : DensityPreset == 6 ? 1308.997
                    : DensityPreset == 7 ? 1413.7167 : DensityPreset == 8 ? 4120.7227 : DensityPreset == 9 ? 4680.973
                    : 1.8388686);
            }

            float product5, value9;

            if (DensityPreset == 1 || ApplyTerminalVelocity == 1 && DensityPreset >= 2 || FormPreset != 2)
            {
                product5 = product2 * (FormPreset != 2 ? 0.5235988 : DensityPreset == 1 ? 0.179 : DensityPreset == 2
                    ? 13734.001 : DensityPreset == 3 ? 17985.654 : DensityPreset == 4 ? 31392.002 : DensityPreset == 5
                    ? 47088.004 : DensityPreset == 6 ? 49050.004 : DensityPreset == 7 ? 52974.004 : DensityPreset == 8
                    ? 154409.4 : 175402.81);

                if (DensityPreset == 0)
                {
                    product3 = product5 * g_particleDensity;
                }
                else if (DensityPreset >= 2 && FormPreset != 2)
                {
                    value9 = product4;
                }
                else if (DensityPreset == 1 && FormPreset == 2)
                {
                    value9 = product5;
                }
            }

            if (FormPreset == 2 && DensityPreset != 1 || FormPreset != 2 && DensityPreset <= 1)
            {
                value9 = product3;

                if (ApplyTerminalVelocity == 1)
                {
                    if (DensityPreset == 0)
                    {
                        product3 *= 19.62;
                    }
                    else if (FormPreset != 2)
                    {
                        product3 = product4;
                    }
                    else
                    {
                        product3 = product5;
                    }
                }
            }

            float value10;

            if (LocalSpaceParticles)
            {
                value10 = dot(emiterModelMatrices, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value10 = asfloat(particlesValue.x);
            }

            float value13;

            if (LocalSpaceParticles)
            {
                value13 = dot(emiterModelMatrices.xyz, asfloat(particlesValue1));
            }
            else
            {
                value13 = asfloat(particlesValue1.x);
            }

            float value16 = 0.0;
            uint index = 0u;
            float value11;

            if (LocalSpaceParticles)
            {
                value11 = dot(emiterModelMatrices1, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value11 = asfloat(particlesValue.y);
            }

            float value12;

            if (LocalSpaceParticles)
            {
                value12 = dot(emiterModelMatrices2, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value12 = asfloat(particlesValue.z);
            }

            float value14;

            if (LocalSpaceParticles)
            {
                value14 = dot(emiterModelMatrices1.xyz, asfloat(particlesValue1));
            }
            else
            {
                value14 = asfloat(particlesValue1.y);
            }

            float value15;

            if (LocalSpaceParticles)
            {
                value15 = dot(emiterModelMatrices2.xyz, asfloat(particlesValue1));
            }
            else
            {
                value15 = asfloat(particlesValue1.z);
            }

            [loop]
            while (index < g_physicsSimulationCount)
            {
                float particleCurvesX;

                if (g_useDragTimeline)
                {
                    particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3((1.0 - saturate(ratio * product)) * 0.984375 + 0.0078125, 0.5, g_dragOverLifetime),
                        0.0).x;
                }
                else
                {
                    particleCurvesX = 1.0;
                }

                float product9 = value8 * particleCurvesX;
                float sum3 = value12 - g_spaceBounds.y;
                float ratio1 = (value10 - g_spaceBounds.x) / sum1.x;
                float sum4 = tex2Dlod(g_waterDepthMapSampler,
                    float4(float2(saturate(ratio1), 1.0 - saturate(sum3 / sum1.y)), 0.0, 0.0)).x + g_waterOffset;
                float sum5 = min(max(value10, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z) - g_atlasDescHM.bound.x;
                float sum6 = min(max(value12, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w) - g_atlasDescHM.bound.y;
                float value17 = min(sum2.x, max(floor(sum5 * g_atlasDescHM.grid.x), 0.0));
                float value18 = min(sum2.y, max(floor(sum6 * g_atlasDescHM.grid.y), 0.0));
                float sum7 = sum5 * g_atlasDescHM.grid.x - value17;
                float sum8 = sum6 * g_atlasDescHM.grid.y - value18;
                float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                    float4(float2((value17 + 0.5) * g_atlasDescHM.grid.z, (value18 + 0.5) * g_atlasDescHM.grid.w), 0.0,
                    0.0));
                float value19 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                float value20 = floor(atlasIndirectHMSample.x - value19 / g_atlasDescHM.grid.z);
                float product11 = (value20 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
                float product12 = (value19 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
                float sum9 = (value20 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                float sum10 = (value19 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                float sum11 = value11 - asfloat(particlesValue3) * 0.5;
                bool condition1 = tex2Dlod(atlasTilesHMSampler,
                    float4(float2(lerp(product11, (sum9 - 0.5) * g_atlasDescHM.tex.x, sum7),
                    lerp(product12, (sum10 - 0.5) * g_atlasDescHM.tex.y, sum8)), 0.0, 0.0)).x < sum4;
                bool condition2 = condition1 && sum11 < sum4;
                float value21 = condition2 ? g_waterDensity : g_airDensity;
                float value22 = min(value4, max(sum4 - sum11, 0.0));
                float value23;

                if (FormPreset != 2)
                {
                    value23 = condition2 ? (value4 * 1.5 - value22) * (value22 * value22 * 1.0471976) : product5;
                }
                else
                {
                    value23 = condition2 ? product1 * value22 : product2;
                }

                float product13 = (value10 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
                float product14 = (value11 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
                float product15 = (value12 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
                bool condition3 = 1.0 >= product15 && 1.0 >= product14 && 1.0 >= product13;
                bool condition4 = product15 >= 0.0;
                bool condition5 = product14 >= 0.0 && product13 >= 0.0;
                float3 product16 = factor
                    * ((condition4 && condition5 && condition3 ? 1.0 : 0.0)
                    * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product13, product14, product15), 0.0).xyz);
                float value24 = condition2 ? 0.0 : 1.0;
                float3 product17 = product16 * g_actionFieldInfluence;
                float sum13 = value24 * (0.0 * g_globalWindInfluence + product17.y) - value14;
                float2 product18 = value24 * (product6 * g_globalWindInfluence + product17.xz);
                float sum12 = product18.x - value13;
                float sum14 = product18.y - value15;
                float dotProduct = dot(float3(sum12, sum13, sum14), float3(sum12, sum13, sum14));
                float3 value25 = dotProduct < 1e-07 ? 0.0 : normalize(float3(sum12, sum13, sum14));
                float product20 = (condition && !condition2
                    && 0.001 >= dot(float3(value13, value14, value15), float3(value13, value14, value15)) ? 0.1 : 1.0)
                    * g_physicsTickTime;
                float3 product26 = product16 * product7;
                float2 product27 = product6 * product8;
                float product10, product22;

                if (ApplyTerminalVelocity == 1 || FormPreset == 0)
                {
                    product10 = product9 * (FormPreset == 0 ? g_dragCoefficient : FormPreset == 1 ? 0.47
                        : FormPreset == 2 ? 1.05 : 0.04);

                    if (ApplyTerminalVelocity == 1)
                    {
                        product22 = product1 * (product10 * value21);
                    }
                }

                if (FormPreset != 0)
                {
                    product10 = product9;
                }

                float product19 = dotProduct * (value21 * (product1 * product10));
                float3 product21 = ((1.0 - value23 * value21 / value9) * float3(0.0, -9.81, 0.0) + product19
                    * (FormPreset == 0 ? 0.5 : FormPreset == 1 ? 0.235 : FormPreset == 2 ? 0.525 : 0.02) / value9
                    * value25) * product20;
                float sum15 = product21.x + value13;
                float sum16 = product21.y + value14;
                float sum17 = product21.z + value15;
                float dotProduct1 = dot(float3(sum15, sum16, sum17), float3(sum15, sum16, sum17));

                if (ApplyTerminalVelocity == 1)
                {
                    float value26 = min(sqrt(max(abs(product3 / product22), 0.001)) * rsqrt(max(dotProduct1, 0.001)),
                        1.0);

                    sum15 *= value26;
                    sum16 *= value26;
                    sum17 *= value26;
                    dotProduct1 = dot(float3(sum15, sum16, sum17), float3(sum15, sum16, sum17));
                }

                float value27 = dotProduct1 >= 1e-07 ? 1.0 : 0.0;
                float product23 = value27 * sum15;
                float product24 = value27 * sum16;
                float product25 = value27 * sum17;
                float sum18 = product24 * g_physicsTickTime + value11;
                float value28 = condition1 && !condition2 && sum18 - asfloat(particlesValue3) * 0.5 < sum4 ? 1.0 : 0.0;

                if (DensityPreset == 0 && ApplyTerminalVelocity == 1 || DensityPreset != 0 && FormPreset != 2
                    || !LocalSpaceParticles)
                {
                    value16 = max(value16, value28);
                }
                else
                {
                    value16 = max(value28, value16);
                }

                float value29 = 0.5 < value16 ? factor2 : 1.0;

                product -= g_physicsTickTime;
                value10 = product27.x + (product26.x + (product23 * g_physicsTickTime + value10));
                value13 = value29 * product23;
                index += 1u;
                value11 = 0.0 * product8 + (product26.y + sum18);
                value12 = product27.y + (product26.z + (product25 * g_physicsTickTime + value12));
                value14 = value29 * product24;
                value15 = value29 * product25;
            }

            float value30;

            if (LocalSpaceParticles)
            {
                value30 = dot(emiterInvModelMatrices, float4(value10, value11, value12, 1.0));
            }
            else
            {
                value30 = value10;
            }

            float value31;

            if (LocalSpaceParticles)
            {
                value31 = dot(emiterInvModelMatrices1, float4(value10, value11, value12, 1.0));
            }
            else
            {
                value31 = value11;
            }

            float value32;

            if (LocalSpaceParticles)
            {
                value12 = dot(emiterInvModelMatrices2, float4(value10, value11, value12, 1.0));
                value32 = dot(emiterInvModelMatrices.xyz, float3(value13, value14, value15));
            }
            else
            {
                value32 = value13;
            }

            float value33;

            if (LocalSpaceParticles)
            {
                value33 = dot(emiterInvModelMatrices1.xyz, float3(value13, value14, value15));
            }
            else
            {
                value33 = value14;
            }

            if (LocalSpaceParticles)
            {
                value15 = dot(emiterInvModelMatrices2.xyz, float3(value13, value14, value15));
            }

            uint previous;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous);
            g_aliveList[previous] = lastAliveList;
            g_particles.Store3(value1.x, uint3(asuint(value30), asuint(value31), asuint(value12)));
            g_particles.Store3(value1.z, uint3(asuint(value32), asuint(value33), asuint(value15)));
            g_particles.Store(value1.y,
                (0.5 < value16 && g_dieOnWaterCollision ? 0u : uint(max(product, 0.0) * 10485.75)) | value34);
        }
        else
        {
            uint previous1;

            g_counters.InterlockedAdd((g_systemGpuId << 5) | 8u, 1u, previous1);
            g_deadList[previous1] = lastAliveList;
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int ApplyTerminalVelocity,
    uniform int DensityPreset, uniform int FormPreset, uniform bool LocalSpaceParticles, uniform int SensorEventType)
{
    uint countersValue = g_counters.Load((g_systemGpuId << 5) | 4u);

    if (dispatchThreadID.x < countersValue)
    {
        uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
        uint value = lastAliveList * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint3 particlesValue1 = g_particles.Load3(value1.z);
        uint particlesValue2 = g_particles.Load(value1.y);
        uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[1].z);
        float value2 = float(particlesValue2 & 0xfffffu);
        bool condition, condition1, condition2;
        float sum, sum1, product;

        if (SensorEventType == 0 || SensorEventType == 2 || SensorEventType == 3)
        {
            product = value2 * 0.000095367526;
            condition = 0.0 < g_particleDeltaTime;

            if (SensorEventType == 0 || SensorEventType == 2)
            {
                uint value4 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                uint value5 = (value4 ^ value4 >> (value4 >> 28u) + 4u) * 0x108ef2d9u;

                condition2 = g_eventParams.x >= asfloat(((value5 ^ value5 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                if (SensorEventType == 2)
                {
                    uint value6 = (particlesValue2 + 1u) * 0x19660du + 0x3c6ef35fu;
                    uint value7 = value6 * 0x19660du + (particlesValue2 * 0x19660du + 0x3c6ef35fu);
                    uint value8 = value7 * 0x19660du + value6;
                    uint value9 = value8 >> 16u ^ value8;
                    uint value10 = value9 * 0x19660du + (value7 >> 16u ^ value7);

                    sum = asfloat(((value10 >> 16u ^ value10) >> 9u) + 0x3f800000u) - 1.0;

                    float blended = lerp(g_eventParams.y, g_eventParams.z, sum);
                    float ratio = product / blended;
                    float value11 = frac(abs(ratio));

                    condition1 = blended * (ratio >= -ratio ? value11 : -value11) < g_particleDeltaTime && condition;

                    uint value12 = value10 * 0x19660du + value9;

                    sum1 = asfloat(((value12 >> 16u ^ value12) >> 9u) + 0x3f800000u) - 1.0;
                }
            }
        }

        float product1, value3, sum2;

        if (SensorEventType != 4)
        {
            value3 = float(particlesValue2 >> 20u);
            product1 = value3 * 0.024420027;

            if (SensorEventType == 0 || SensorEventType == 2)
            {
                sum2 = value3 * 0.024420027 - product;

                if (SensorEventType == 0)
                {
                    if (condition2 && sum2 < 0.001 && condition)
                    {
                        if (g_extendedEvents)
                        {
                            float factor = saturate(product * rcp(product1));
                            uint previous;

                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous);

                            uint value13 = (previous << 5u) + 32u;
                            uint3 value14 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                            uint2 value15 = value14.xy << uint2(17u, 6u);

                            g_sensorData.Store4(value13,
                                uint4(particlesValue, ((value15.y & 0x1ffc00u & 0x1fffffu) | (value15.x & 0xffe00000u))
                                + (value14.z >> 5u & 1023u)));
                            g_sensorData.Store4(value13 + 16u,
                                uint4(asuint(length(asfloat(particlesValue1))), 0u, 0u, f32tof16(1.0 - factor)
                                * 0x10000u + f32tof16(asfloat(particlesValue3))));
                        }
                        else
                        {
                            uint previous1;

                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous1);

                            uint3 value16 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                            uint2 value17 = value16.xy << uint2(17u, 6u);

                            g_sensorData.Store4((previous1 << 5u) + 32u,
                                uint4(particlesValue, ((value17.y & 0x1ffc00u & 0x1fffffu) | (value17.x & 0xffe00000u))
                                + (value16.z >> 5u & 1023u)));
                        }
                    }
                }
                else if (condition1 && sum2 >= lerp(g_eventTimings.x, g_eventTimings.y, sum1)
                    && lerp(g_eventTimings.z, g_eventTimings.w, sum) >= sum2 && condition2)
                {
                    if (g_extendedEvents)
                    {
                        float factor1 = saturate(rcp(product1) * product);
                        uint previous2;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous2);

                        uint value18 = (previous2 << 5u) + 32u;
                        uint3 value19 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                        uint2 value20 = value19.xy << uint2(17u, 6u);

                        g_sensorData.Store4(value18,
                            uint4(particlesValue, ((value20.y & 0x1ffc00u & 0x1fffffu) | (value20.x & 0xffe00000u))
                            + (value19.z >> 5u & 1023u)));
                        g_sensorData.Store4(value18 + 16u,
                            uint4(asuint(length(asfloat(particlesValue1))), 0u, 0u, f32tof16(1.0 - factor1) * 0x10000u
                            + f32tof16(asfloat(particlesValue3))));
                    }
                    else
                    {
                        uint previous3;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous3);

                        uint3 value21 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                        uint2 value22 = value21.xy << uint2(17u, 6u);

                        g_sensorData.Store4((previous3 << 5u) + 32u,
                            uint4(particlesValue, ((value22.y & 0x1ffc00u & 0x1fffffu) | (value22.x & 0xffe00000u))
                            + (value21.z >> 5u & 1023u)));
                    }
                }
            }
            else if (SensorEventType == 3)
            {
                if (condition)
                {
                    uint value23 = (asuint(product1) + 1u) * 0x19660du + 0x3c6ef35fu;
                    uint value24 = value23 * 0x19660du + (asuint(product1) * 0x19660du + 0x3c6ef35fu);
                    uint value25 = value24 * 0x19660du + value23;
                    uint value26 = value25 >> 16u ^ value25;
                    uint value27 = value26 * 0x19660du + (value24 >> 16u ^ value24);
                    uint value28 = value27 * 0x19660du + value26;
                    float sum3 = asfloat(((value28 >> 16u ^ value28) >> 9u) + 0x3f800000u) - 1.0;
                    float sum4 = value3 * 0.024420027 - product;

                    if (lerp(g_eventTimings.z, g_eventTimings.w,
                        asfloat(((value27 >> 16u ^ value27) >> 9u) + 0x3f800000u) - 1.0) >= sum4)
                    {
                        float blended1 = lerp(g_eventTimings.x, g_eventTimings.y, sum3);

                        if (sum4 - g_particleDeltaTime < blended1)
                        {
                            if (0.0 < blended1 && sum4 >= blended1)
                            {
                                g_particles.Store3(value + g_fieldOffsets[3].y, particlesValue);
                            }
                        }
                        else
                        {
                            uint value29 = value + g_fieldOffsets[3].y;
                            uint3 particlesValue4 = g_particles.Load3(value29);

                            if (g_fieldOffsets[3].y != 0u)
                            {
                                float3 sum5 = asfloat(particlesValue) - asfloat(particlesValue4);
                                uint value30 = (asuint(product1)
                                    + asuint(asfloat(particlesValue4.x) * 1024.0 + asfloat(particlesValue4.z)))
                                    * 0x2c9277b5u + 0xac564b05u;
                                uint value31 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;
                                uint value32 = value31 ^ value31 >> 22u;
                                float blended2 = lerp(g_distanceEventParams.x, g_distanceEventParams.y,
                                    asfloat((value32 >> 9u) + 0x3f800000u) - 1.0);

                                if (dot(sum5, sum5) >= blended2 * blended2)
                                {
                                    uint value33 = value32 * 0x2c9277b5u + 0xac564b05u;
                                    uint value34 = (value33 ^ value33 >> (value33 >> 28u) + 4u) * 0x108ef2d9u;

                                    if (g_eventParams.x >= asfloat(((value34 ^ value34 >> 22u) >> 9u) + 0x3f800000u)
                                        - 1.0)
                                    {
                                        g_particles.Store3(value29, particlesValue);

                                        if (g_extendedEvents)
                                        {
                                            float sum6 = 1.0 - saturate(product * rcp(product1));
                                            uint previous4;

                                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous4);

                                            uint value35 = (previous4 << 5u) + 32u;
                                            uint3 value36 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                                            uint2 value37 = value36.xy << uint2(17u, 6u);

                                            g_sensorData.Store4(value35,
                                                uint4(particlesValue, ((value37.y & 0x1ffc00u & 0x1fffffu)
                                                | (value37.x & 0xffe00000u)) + (value36.z >> 5u & 1023u)));

                                            float3 sum7 = asfloat(particlesValue4) - asfloat(particlesValue);
                                            uint value38 = value35 + 16u;
                                            float vectorLength = length(asfloat(particlesValue1));
                                            uint3 value39 = f32tof16(normalize(sum7) * 0.5 + 0.5);
                                            uint2 value40 = value39.xy << uint2(17u, 6u);
                                            uint value41 = value40.y & 0x1ffc00u;
                                            uint value42 = value39.z >> 5u & 1023u;

                                            g_sensorData.Store4(value38,
                                                uint4(asuint(vectorLength),
                                                ((value41 & 0x1fffffu) | (value40.x & 0xffe00000u)) + value42,
                                                asuint(length(sum7)), f32tof16(sum6) * 0x10000u
                                                + f32tof16(asfloat(particlesValue3))));
                                        }
                                        else
                                        {
                                            uint previous5;

                                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous5);

                                            uint3 value43 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                                            uint2 value44 = value43.xy << uint2(17u, 6u);

                                            g_sensorData.Store4((previous5 << 5u) + 32u,
                                                uint4(particlesValue, ((value44.y & 0x1ffc00u & 0x1fffffu)
                                                | (value44.x & 0xffe00000u)) + (value43.z >> 5u & 1023u)));
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        if (0.0 < value2)
        {
            float factor2 = saturate((asfloat(particlesValue3) - g_sizeParametrization.x)
                / (g_sizeParametrization.y - g_sizeParametrization.x));
            float value45 = g_overrideSize ? lerp(g_sizeParametrization.z, g_sizeParametrization.w, factor2)
                : asfloat(particlesValue3);
            float factor3 = saturate(g_airDensity / g_waterDensity * g_impactDampCoefficient);
            float value49 = g_overrideSize ? lerp(g_dragParametrization.x, g_dragParametrization.y, factor2) : 1.0;
            float2 sum8 = g_spaceBounds.zw - g_spaceBounds.xy;
            float2 sum9 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
            float product2 = value45 * value45;
            float product3 = value45 * product2;

            if (FormPreset != 2)
            {
                product2 *= 0.7853982;
            }

            float2 product7 = g_windParams.p0.xy * g_windParams.p1.x;
            float product8 = g_physicsTickTime * g_magicActionFieldInfluence;
            float product9 = g_physicsTickTime * g_magicGlobalWindInfluence;
            uint value54;

            if (SensorEventType == 1 || SensorEventType == 4)
            {
                product = value2 * 0.000095367526;

                if (SensorEventType == 4)
                {
                    value3 = float(particlesValue2 >> 20u);

                    uint value52 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                    uint value53 = (value52 ^ value52 >> (value52 >> 28u) + 4u) * 0x108ef2d9u;

                    value54 = (value53 ^ value53 >> 22u) >> 9u;
                }
            }

            float4 emiterModelMatrices, emiterModelMatrices1, emiterModelMatrices2, emiterInvModelMatrices,
                emiterInvModelMatrices1, emiterInvModelMatrices2;

            if (LocalSpaceParticles)
            {
                uint value46 = 0u < g_fieldOffsets[2].y ? g_particlesStatic.Load(value + g_fieldOffsets[2].y) : 0u;
                uint value47 = value46 * 3u;

                emiterModelMatrices = g_emiterModelMatrices[value47];

                uint2 value48 = value46 * 3u + uint2(1u, 2u);

                emiterModelMatrices1 = g_emiterModelMatrices[value48.x];
                emiterModelMatrices2 = g_emiterModelMatrices[value48.y];
                emiterInvModelMatrices = g_emiterInvModelMatrices[value47];
                emiterInvModelMatrices1 = g_emiterInvModelMatrices[value48.x];
                emiterInvModelMatrices2 = g_emiterInvModelMatrices[value48.y];
            }

            float value50;

            if (SensorEventType != 4)
            {
                value50 = rcp(product1);
            }
            else
            {
                value50 = rcp(value3 * 0.024420027);
            }

            if (SensorEventType == 1 || SensorEventType == 3 || SensorEventType == 4)
            {
                sum2 = value3 * 0.024420027 - product;
            }

            float factor4 = saturate((sum2 - g_windHardImmuneTime)
                / max(g_windSoftImmuneTime - g_windHardImmuneTime, 0.00001));
            bool condition3 = 0.1 < sum2;
            float product4;

            if (DensityPreset == 0 && FormPreset == 2 || DensityPreset != 0
                && (ApplyTerminalVelocity == 1 || DensityPreset != 1))
            {
                product4 = product3 * (DensityPreset == 0 ? g_particleDensity : DensityPreset == 2 && FormPreset == 2
                    ? 700.0 : DensityPreset == 3 && FormPreset == 2 ? 916.7 : DensityPreset == 4 && FormPreset == 2
                    ? 1600.0 : DensityPreset == 5 && FormPreset == 2 ? 2400.0 : DensityPreset == 6 && FormPreset == 2
                    ? 2500.0 : DensityPreset == 7 && FormPreset == 2 ? 2700.0 : DensityPreset == 8 && FormPreset == 2
                    ? 7870.0 : DensityPreset == 9 && FormPreset == 2 ? 8940.0 : FormPreset == 2 ? 3.5119803
                    : DensityPreset == 2 ? 366.51917 : DensityPreset == 3 ? 479.98303 : DensityPreset == 4 ? 837.75806
                    : DensityPreset == 5 ? 1256.6371 : DensityPreset == 6 ? 1308.997 : DensityPreset == 7 ? 1413.7167
                    : DensityPreset == 8 ? 4120.7227 : DensityPreset == 9 ? 4680.973 : 1.8388686);
            }

            float product5;

            if (DensityPreset != 0 && FormPreset != 2 && (ApplyTerminalVelocity == 1 || DensityPreset <= 1))
            {
                product5 = product3 * (DensityPreset == 1 ? 0.093724184 : DensityPreset == 2 ? 7191.106
                    : DensityPreset == 3 ? 9417.268 : DensityPreset == 4 ? 16436.814 : DensityPreset == 5 ? 24655.22
                    : DensityPreset == 6 ? 25682.521 : DensityPreset == 7 ? 27737.123 : DensityPreset == 8 ? 80848.58
                    : 91840.695);
            }

            float product6, value51;

            if (DensityPreset == 1 || ApplyTerminalVelocity == 1 && DensityPreset >= 2 || FormPreset != 2)
            {
                product6 = product3 * (FormPreset != 2 ? 0.5235988 : DensityPreset == 1 ? 0.179 : DensityPreset == 2
                    ? 13734.001 : DensityPreset == 3 ? 17985.654 : DensityPreset == 4 ? 31392.002 : DensityPreset == 5
                    ? 47088.004 : DensityPreset == 6 ? 49050.004 : DensityPreset == 7 ? 52974.004 : DensityPreset == 8
                    ? 154409.4 : 175402.81);

                if (DensityPreset == 0)
                {
                    product4 = product6 * g_particleDensity;
                }
                else if (DensityPreset == 1)
                {
                    if (FormPreset != 2)
                    {
                        value51 = product5;
                    }
                    else
                    {
                        value51 = product6;
                    }
                }
            }

            if (DensityPreset != 1)
            {
                value51 = product4;

                if (ApplyTerminalVelocity == 1)
                {
                    if (DensityPreset == 0)
                    {
                        product4 *= 19.62;
                    }
                    else if (FormPreset != 2)
                    {
                        product4 = product5;
                    }
                    else
                    {
                        product4 = product6;
                    }
                }
            }

            float value55;

            if (LocalSpaceParticles)
            {
                value55 = dot(emiterModelMatrices, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value55 = asfloat(particlesValue.x);
            }

            float value58;

            if (LocalSpaceParticles)
            {
                value58 = dot(emiterModelMatrices.xyz, asfloat(particlesValue1));
            }
            else
            {
                value58 = asfloat(particlesValue1.x);
            }

            float value61 = 0.0;
            float dotProduct;

            if (SensorEventType == 4)
            {
                dotProduct = 0.0;
            }

            uint index = 0u;
            float value56;

            if (LocalSpaceParticles)
            {
                value56 = dot(emiterModelMatrices1, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value56 = asfloat(particlesValue.y);
            }

            float value57;

            if (LocalSpaceParticles)
            {
                value57 = dot(emiterModelMatrices2, float4(asfloat(particlesValue), 1.0));
            }
            else
            {
                value57 = asfloat(particlesValue.z);
            }

            float value59;

            if (LocalSpaceParticles)
            {
                value59 = dot(emiterModelMatrices1.xyz, asfloat(particlesValue1));
            }
            else
            {
                value59 = asfloat(particlesValue1.y);
            }

            float value60;

            if (LocalSpaceParticles)
            {
                value60 = dot(emiterModelMatrices2.xyz, asfloat(particlesValue1));
            }
            else
            {
                value60 = asfloat(particlesValue1.z);
            }

            [loop]
            while (index < g_physicsSimulationCount)
            {
                float particleCurvesX;

                if (g_useDragTimeline)
                {
                    particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3((1.0 - saturate(value50 * product)) * 0.984375 + 0.0078125, 0.5, g_dragOverLifetime),
                        0.0).x;
                }
                else
                {
                    particleCurvesX = 1.0;
                }

                float product10 = value49 * particleCurvesX;
                float sum10 = value57 - g_spaceBounds.y;
                float ratio1 = (value55 - g_spaceBounds.x) / sum8.x;
                float sum11 = tex2Dlod(g_waterDepthMapSampler,
                    float4(float2(saturate(ratio1), 1.0 - saturate(sum10 / sum8.y)), 0.0, 0.0)).x + g_waterOffset;
                float sum12 = min(max(value55, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z) - g_atlasDescHM.bound.x;
                float sum13 = min(max(value57, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w) - g_atlasDescHM.bound.y;
                float value62 = min(sum9.x, max(floor(sum12 * g_atlasDescHM.grid.x), 0.0));
                float value63 = min(sum9.y, max(floor(sum13 * g_atlasDescHM.grid.y), 0.0));
                float sum14 = sum12 * g_atlasDescHM.grid.x - value62;
                float sum15 = sum13 * g_atlasDescHM.grid.y - value63;
                float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                    float4(float2((value62 + 0.5) * g_atlasDescHM.grid.z, (value63 + 0.5) * g_atlasDescHM.grid.w), 0.0,
                    0.0));
                float value64 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                float value65 = floor(atlasIndirectHMSample.x - value64 / g_atlasDescHM.grid.z);
                float product12 = (value65 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
                float product13 = (value64 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
                float sum16 = (value65 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                float sum17 = (value64 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                float sum18 = value56 - asfloat(particlesValue3) * 0.5;
                bool condition4 = tex2Dlod(atlasTilesHMSampler,
                    float4(float2(lerp(product12, (sum16 - 0.5) * g_atlasDescHM.tex.x, sum14),
                    lerp(product13, (sum17 - 0.5) * g_atlasDescHM.tex.y, sum15)), 0.0, 0.0)).x < sum11;
                bool condition5 = condition4 && sum18 < sum11;
                float value66 = condition5 ? g_waterDensity : g_airDensity;
                float value67 = min(value45, max(sum11 - sum18, 0.0));
                float value68;

                if (FormPreset != 2)
                {
                    value68 = condition5 ? (value45 * 1.5 - value67) * (value67 * value67 * 1.0471976) : product6;
                }
                else
                {
                    value68 = condition5 ? product2 * value67 : product3;
                }

                float product14 = (value55 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
                float product15 = (value56 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
                float product16 = (value57 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
                bool condition6 = 1.0 >= product16 && 1.0 >= product15 && 1.0 >= product14;
                bool condition7 = product16 >= 0.0;
                bool condition8 = product15 >= 0.0 && product14 >= 0.0;
                float3 product17 = factor4
                    * ((condition7 && condition8 && condition6 ? 1.0 : 0.0)
                    * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product14, product15, product16), 0.0).xyz);
                float value69 = condition5 ? 0.0 : 1.0;
                float3 product18 = product17 * g_actionFieldInfluence;
                float sum20 = value69 * (0.0 * g_globalWindInfluence + product18.y) - value59;
                float2 product19 = value69 * (product7 * g_globalWindInfluence + product18.xz);
                float sum19 = product19.x - value58;
                float sum21 = product19.y - value60;
                float dotProduct1 = dot(float3(sum19, sum20, sum21), float3(sum19, sum20, sum21));
                float3 value70 = dotProduct1 < 1e-07 ? 0.0 : normalize(float3(sum19, sum20, sum21));
                float product21 = (condition3 && !condition5
                    && 0.001 >= dot(float3(value58, value59, value60), float3(value58, value59, value60)) ? 0.1 : 1.0)
                    * g_physicsTickTime;
                float3 product27 = product17 * product8;
                float2 product28 = product7 * product9;
                float product11, product23;

                if (ApplyTerminalVelocity == 1 || FormPreset == 0)
                {
                    product11 = product10 * (FormPreset == 0 ? g_dragCoefficient : FormPreset == 1 ? 0.47
                        : FormPreset == 2 ? 1.05 : 0.04);

                    if (ApplyTerminalVelocity == 1)
                    {
                        product23 = product2 * (product11 * value66);
                    }
                }

                if (FormPreset != 0)
                {
                    product11 = product10;
                }

                float product20 = dotProduct1 * (value66 * (product2 * product11));
                float3 product22 = ((1.0 - value68 * value66 / value51) * float3(0.0, -9.81, 0.0) + product20
                    * (FormPreset == 0 ? 0.5 : FormPreset == 1 ? 0.235 : FormPreset == 2 ? 0.525 : 0.02) / value51
                    * value70) * product21;
                float sum22 = product22.x + value58;
                float sum23 = product22.y + value59;
                float sum24 = product22.z + value60;

                dotProduct = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));

                if (ApplyTerminalVelocity == 1)
                {
                    float value71 = min(sqrt(max(abs(product4 / product23), 0.001)) * rsqrt(max(dotProduct, 0.001)),
                        1.0);

                    sum22 *= value71;
                    sum23 *= value71;
                    sum24 *= value71;
                    dotProduct = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
                }

                float value72 = dotProduct >= 1e-07 ? 1.0 : 0.0;
                float product24 = value72 * sum22;
                float product25 = value72 * sum23;
                float product26 = value72 * sum24;
                float sum25 = product25 * g_physicsTickTime + value56;
                float value73 = condition4 && !condition5 && sum25 - asfloat(particlesValue3) * 0.5 < sum11 ? 1.0 : 0.0;

                if (LocalSpaceParticles && (SensorEventType == 1 || DensityPreset == 0 && ApplyTerminalVelocity == 1
                    || DensityPreset != 0 && FormPreset != 2) || !LocalSpaceParticles
                    && (ApplyTerminalVelocity == 1 || SensorEventType != 1))
                {
                    value61 = max(value61, value73);
                }
                else
                {
                    value61 = max(value73, value61);
                }

                float value74 = 0.5 < value61 ? factor3 : 1.0;

                product -= g_physicsTickTime;
                value55 = product28.x + (product27.x + (product24 * g_physicsTickTime + value55));
                value58 = value74 * product24;
                index += 1u;
                value56 = 0.0 * product9 + (product27.y + sum25);
                value57 = product28.y + (product27.z + (product26 * g_physicsTickTime + value57));
                value59 = value74 * product25;
                value60 = value74 * product26;
            }

            float value75;

            if (LocalSpaceParticles)
            {
                value75 = dot(emiterInvModelMatrices, float4(value55, value56, value57, 1.0));
            }
            else
            {
                value75 = value55;
            }

            float value76;

            if (LocalSpaceParticles)
            {
                value76 = dot(emiterInvModelMatrices1, float4(value55, value56, value57, 1.0));
            }
            else
            {
                value76 = value56;
            }

            float value77;

            if (LocalSpaceParticles)
            {
                value77 = dot(emiterInvModelMatrices2, float4(value55, value56, value57, 1.0));
            }
            else
            {
                value77 = value57;
            }

            float value78;

            if (LocalSpaceParticles)
            {
                value78 = dot(emiterInvModelMatrices.xyz, float3(value58, value59, value60));
            }
            else
            {
                value78 = value58;
            }

            float value79;

            if (LocalSpaceParticles)
            {
                value79 = dot(emiterInvModelMatrices1.xyz, float3(value58, value59, value60));
            }
            else
            {
                value79 = value59;
            }

            float value80;

            if (LocalSpaceParticles)
            {
                value80 = dot(emiterInvModelMatrices2.xyz, float3(value58, value59, value60));
            }
            else
            {
                value80 = value60;
            }

            bool condition9 = 0.5 < value61;

            if (SensorEventType == 4)
            {
                if (g_eventProbability >= asfloat(value54 + 0x3f800000u) - 1.0
                    && dotProduct >= g_collisionEventSpeedThreshold * g_collisionEventSpeedThreshold && condition9)
                {
                    uint previous6;

                    g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous6);

                    uint3 value81 = f32tof16(normalize(float3(value58, value59, value60)) * 0.5 + 0.5);
                    uint2 value82 = value81.xy << uint2(17u, 6u);

                    g_sensorData.Store4((previous6 << 5u) + 32u,
                        uint4(asuint(value55), asuint(value56), asuint(value57),
                        ((value82.y & 0x1ffc00u & 0x1fffffu) | (value82.x & 0xffe00000u)) + (value81.z >> 5u & 1023u)));
                    product = g_dieOnWaterCollision ? 0.0 : product;
                }
            }

            uint previous7;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous7);
            g_aliveList[previous7] = lastAliveList;
            g_particles.Store3(value1.x, uint3(asuint(value75), asuint(value76), asuint(value77)));
            g_particles.Store3(value1.z, uint3(asuint(value78), asuint(value79), asuint(value80)));
            g_particles.Store(value1.y, (condition9 && g_dieOnWaterCollision ? 0u : uint(max(product, 0.0) * 10485.75))
                | particlesValue2 & 0xfff00000u);
        }
        else
        {
            if (SensorEventType == 1)
            {
                uint value83 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                uint value84 = (value83 ^ value83 >> (value83 >> 28u) + 4u) * 0x108ef2d9u;
                bool condition10 = g_eventParams.x >= asfloat(((value84 ^ value84 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                uint value85 = (particlesValue2 + 1u) * 0x19660du + 0x3c6ef35fu;
                uint value86 = value85 * 0x19660du + (particlesValue2 * 0x19660du + 0x3c6ef35fu);
                uint value87 = value86 * 0x19660du + value85;
                uint value88 = value87 >> 16u ^ value87;
                uint value89 = value88 * 0x19660du + (value86 >> 16u ^ value86);
                uint value90 = value89 * 0x19660du + value88;
                uint value91 = ((value89 >> 16u ^ value89) >> 9u) + 0x3f800000u;
                float sum26 = asfloat(((value90 >> 16u ^ value90) >> 9u) + 0x3f800000u) - 1.0;

                if (lerp(g_eventTimings.z, g_eventTimings.w, asfloat(value91) - 1.0) >= product1
                    && product1 >= lerp(g_eventTimings.x, g_eventTimings.y, sum26) && condition10)
                {
                    if (g_extendedEvents)
                    {
                        uint previous8;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous8);

                        uint value92 = (previous8 << 5u) + 32u;
                        uint3 value93 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                        uint2 value94 = value93.xy << uint2(17u, 6u);

                        g_sensorData.Store4(value92,
                            uint4(particlesValue, ((value94.y & 0x1ffc00u & 0x1fffffu) | (value94.x & 0xffe00000u))
                            + (value93.z >> 5u & 1023u)));
                        g_sensorData.Store4(value92 + 16u,
                            uint4(asuint(length(asfloat(particlesValue1))), 0u, 0u, f32tof16(asfloat(particlesValue3))
                            + 0x3c000000u));
                    }
                    else
                    {
                        uint previous9;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous9);

                        uint3 value95 = f32tof16(normalize(asfloat(particlesValue1)) * 0.5 + 0.5);
                        uint2 value96 = value95.xy << uint2(17u, 6u);

                        g_sensorData.Store4((previous9 << 5u) + 32u,
                            uint4(particlesValue, ((value96.y & 0x1ffc00u & 0x1fffffu) | (value96.x & 0xffe00000u))
                            + (value95.z >> 5u & 1023u)));
                    }
                }
            }

            uint previous10;

            g_counters.InterlockedAdd((g_systemGpuId << 5) | 8u, 1u, previous10);
            g_deadList[previous10] = lastAliveList;
        }
    }
}

technique PARTICLE_KERNEL < int fieldsMask = 71; int externalAttributes = 172; int dispatchOrderAttribute = 1; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_applyTerminalVelocity, g_densityPreset, g_formPreset, g_localSpaceParticles);
    }
}

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 71; int sensor = 1; int externalAttributes = 172; int dispatchOrderAttribute = 2; >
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_applyTerminalVelocity, g_densityPreset, g_formPreset, g_localSpaceParticles, g_sensorEventType);
    }
}

