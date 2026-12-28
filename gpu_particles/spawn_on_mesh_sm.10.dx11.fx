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
uint g_meshSamplesCapacity;
uint g_numStructs;
float g_normalizedEmitterAge;
bool g_useEmitterSpeedCurve < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use emitter speed curve"; string control = "CheckBox"; >;
bool g_useEmitterLifetimeCurve < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use emitter filetime curve"; string control = "CheckBox"; >;
bool g_useEmitterSizeCurve < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use emitter size curve"; string control = "CheckBox"; >;
bool g_useEmitterGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use emitter gradient"; string control = "CheckBox"; >;
float g_emitterSpeedCurve < string groupName = "Curves & gradients"; string name = "Emitter speed over lifetime"; bool curveSlice = true; string curveSwitch = "g_useEmitterSpeedCurve"; >;
float g_emitterLifetimeCurve < string groupName = "Curves & gradients"; string name = "Emitter lifetime over lifetime"; bool curveSlice = true; string curveSwitch = "g_useEmitterLifetimeCurve"; >;
float g_emitterSizeCurve < string groupName = "Curves & gradients"; string name = "Emitter size over lifetime"; bool curveSlice = true; string curveSwitch = "g_useEmitterSizeCurve"; >;
float g_emitterGradient < string groupName = "Curves & gradients"; string name = "Gradient: Emitter color over lifetime"; bool gradientSlice = true; >;
float4 g_behaviourFields[8];
uint g_behaviourFieldsCount;
uint g_particleEmitterSeed;
uint g_spawnLimit;
uint g_overrideRotation;
float3 g_emitterSizeModifier;
float g_fromAngleModifier;
float3 g_epicenterOffsetModifier;
float g_toAngleModifier;
float2 g_lifeTimeModifier;
float2 g_initialSpeedModifier;
float4 g_colorModifier;
float2 g_tangentModifier;
float4x4 g_emitterModel;
float4 g_inertiaTransform;
float4 g_emitterDeltaPosition;
uint g_emitterId;
float4 g_rotationParams0 < bool exposed = true; string groupName = "Rotation"; string xyzName = "Axis of rotation (in respect to billboard)"; > = float4(0.0, 1.0, 0.0, 0.0);
float4 g_rotationParams1 < bool exposed = true; string groupName = "Rotation"; string xyName = "Initial angle (from / to; in degrees)"; >;
bool g_randomAngle < bool exposed = true; string groupName = "Rotation"; string name = "Random angle"; string control = "CheckBox"; >;
bool g_randomAxis < bool exposed = true; string groupName = "Rotation"; string name = "Random axis"; string control = "CheckBox"; >;
float4 g_lifetime < bool exposed = true; string xyGroupName = "Lifetime"; string xyName = "Min / max particle lifetime"; > = float4(0.5, 1.5, 0.0, 0.0);
float4 g_directionParams0 < bool exposed = true; string groupName = "Initial direction mode.Epicenter"; string xyzwName = "Epicenter"; >;
float3 g_randomizeEpicenterPos < bool exposed = true; string groupName = "Initial direction mode.Epicenter"; string xyzName = "Epicenter variation power"; string xyzDesc = "Per emitter"; >;
float3 g_randomizeEpicenterDir < bool exposed = true; string groupName = "Initial direction mode.Epicenter"; string xyzName = "Direction variation power"; string xyzDesc = "Per particle"; >;
float4 g_directionParams1 < bool exposed = true; string groupName = "Initial direction mode"; string xyName = "Direction multiplier (from / to)"; string xyDesc = "The absolute value controls the initial speed, while the sign may reverse the vector"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 g_inertiaMultiplier < bool exposed = true; string xyGroupName = "Initial direction mode"; string xyName = "Inertia multiplier (from / to)"; >;
float4 g_survivability < bool exposed = true; string groupName = "Survivability"; string xyName = "Min speed condition"; string zName = "Enable"; string zControl = "CheckBox"; > = float4(0.0, 1.0, 0.0, 0.0);
float g_sensorSpawnChance < bool exposed = true; string groupName = "Material"; string name = "Sensor spawn chance"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float g_velocityDistributionCurve < string groupName = "Curves & gradients"; string name = "Velocity distribution"; bool curveSlice = true; string curveSwitch = "g_useVelocityCurve"; >;
float g_lifetimeDistributionCurve < string groupName = "Curves & gradients"; string name = "Lifetime distribution"; bool curveSlice = true; string curveSwitch = "g_useLifetimeCurve"; >;
float g_terrainOffset < bool exposed = true; string groupName = "Spawn positioning"; string name = "Terrain offset"; > = 0.01;
bool g_continuousPosition < bool exposed = true; string groupName = "Spawn positioning"; string name = "Continuous Position"; string control = "CheckBox"; >;
bool g_injectAlbedoColor < bool exposed = false; string groupName = "Material"; string name = "Inject albedo color"; >;
bool g_syncVelocityAndSize < bool exposed = true; string groupName = "Material"; string name = "Sync size and velocity"; string control = "CheckBox"; >;
bool g_syncLifetimeAndSize < bool exposed = true; string groupName = "Material"; string name = "Sync size and lifetime"; string control = "CheckBox"; >;
bool g_syncVelocityAndInertia < bool exposed = true; string groupName = "Material"; string name = "Sync inertia and velocity"; string control = "CheckBox"; >;
bool g_inheritSize < bool exposed = true; string groupName = "Material"; string name = "Inherit size"; string control = "CheckBox"; >;
bool g_extendedEvents < bool exposed = true; string groupName = "Material"; string name = "Extended events"; string desc = "Raise extended events with more parameters than the basic one"; string control = "CheckBox"; >;
bool g_useVelocityCurve < bool exposedRuntime = true; string groupName = "Material"; string name = "Use velocity distribution curve"; string control = "CheckBox"; >;
bool g_useLifetimeCurve < bool exposedRuntime = true; string groupName = "Material"; string name = "Use lifetime distribution curve"; string control = "CheckBox"; >;
bool g_useEmissionFieldsCurve;
bool g_asymmetryEnabled < bool exposed = true; string groupName = "Asymmetry"; string name = "Enabled"; >;
float4 g_asymmetryInfluence < bool exposed = true; string groupName = "Asymmetry"; string xyName = "Attraction from/to"; string zName = "Speed magnitude coeff"; string wName = "Min Noise speed"; > = float4(0.1, 0.1, 1.0, 1.0);
float4 g_noiseParameters0 < bool exposed = true; string groupName = "Noise parameters"; string yName = "Noise frequency"; string zName = "Noise persistence"; string wName = "Noise lacunarity"; > = float4(1.0, 0.5, 1.5, 1.513);
float4 g_noiseParameters1 < bool exposed = true; string groupName = "Noise parameters"; string xName = "Noise offset"; string zName = "Noise-position influence"; >;
uint g_octaves < bool exposed = true; string groupName = "Noise parameters"; string name = "Noise complexity"; string desc = "Implies a great impact on performance!"; > = 1;
float g_noiseSpeedInfluenceCurve < string groupName = "Curves & gradients"; string name = "Noise speed influence"; bool curveSlice = true; string curveSwitch = "g_useNoiseSpeedCurve"; >;
bool g_useNoiseSpeedCurve < bool exposedRuntime = true; string groupName = "Material"; string name = "Use noise speed influence curve"; string control = "CheckBox"; >;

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
selection bool g_localSpaceParticles = false : [true, false];
selection uint g_allowTinySpawn = 0 : [0, 1];
selection bool g_stickToTerrain < bool exposed = true; string groupName = "Spawn positioning"; string name = "Stick to terrain"; string control = "CheckBox"; > = false : [true, false];
selection int g_directionModes < bool exposed = true; string groupName = "Initial direction mode"; string name = "Direction mode"; string desc = "Choose initial directions for particles trajectories"; string control = "ComboBox"; string values = "
('Don't move', 0);
('Move from epicenter (in local coordinates)', 1);
('Move from epicenter (in world coordinates)', 2);
('Move towards random position', 3);
('Move along terrain normal', 4);
('Move along surface normal', 11);
('Move from epicenter area (in local coordinates)', 5);
('Move from epicenter area (in world coordinates)', 6);
"; > = 0 : [0, 1, 2, 3, 4, 11, 5, 6];

struct MeshSampleInfo
{
    float4 objPosition;
    float4 normal;
};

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
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
ByteAddressBuffer g_maxMeshSamplesCounterStatic;
ByteAddressBuffer g_meshSamplesCounterStatic;
StructuredBuffer<MeshSampleInfo> g_meshSamplesStatic;
StructuredBuffer g_emiterModelMatrices;
StructuredBuffer g_emiterInvModelMatrices;
StructuredBuffer g_debugDrawCommandsStatic;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer<uint> g_aliveList;
RWStructuredBuffer<uint> g_deadList;
RWBuffer g_indirectArgs;
RWByteAddressBuffer g_maxMeshSamplesCounter;
RWByteAddressBuffer g_meshSamplesCounter;
RWStructuredBuffer g_meshSamples;
RWBuffer g_gpuDebugIndirectArgs;
RWStructuredBuffer g_debugDrawCommands;

SamplerState SS_FILTER_AUTO_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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
SamplerState atlasTilesHMSamplerPoint_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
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

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID, uniform uint AllowTinySpawn,
    uniform int DirectionModes, uniform bool StickToTerrain)
{
    if (AllowTinySpawn == 0)
    {
        uint value = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value1 ^ value1 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value2 = (g_systemGpuId << 5) | 8u;
            uint previous;

            g_counters.InterlockedAdd(value2, 0xffffffffu, previous);

            if (g_particleBufferCapacity < previous || previous == 0u)
            {
                g_counters.InterlockedAdd(value2, 1u);
            }
            else
            {
                uint value3 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint deadList = g_deadList[previous + 0xffffffffu];
                uint value4 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value6 = (value4 ^ value4 >> (value4 >> 28u) + 4u) * 0x108ef2d9u;
                uint value7 = ((value6 ^ value6 >> 22u) + deadList) * 0x2c9277b5u + 0xac564b05u;
                uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
                uint value9 = value8 ^ value8 >> 22u;
                uint value10 = uint(float(uint(g_particleTime)) * 10024.0 + float(value9)) * 0x2c9277b5u + 0xac564b05u;
                uint value11 = (value10 ^ value10 >> (value10 >> 28u) + 4u) * 0x108ef2d9u;
                uint value12 = value11 >> 22u;
                uint value13 = uint(float(value3) * (asfloat(((value11 ^ value12) >> 9u) + 0x3f800000u) - 1.0));
                float3 objPosition = g_meshSamplesStatic[value13].objPosition.xyz;
                uint value14 = value9 * 0x2c9277b5u + 0xac564b05u;
                uint value15 = (value14 ^ value14 >> (value14 >> 28u) + 4u) * 0x108ef2d9u;
                uint value16 = value15 ^ value15 >> 22u;
                uint value109 = groupID.x << 5u;
                uint4 sensorDataStaticSample = g_sensorDataStatic.Load4(value109 + 32u);
                uint2 value110 = sensorDataStaticSample.w >> uint2(17u, 6u);
                float3 direction = normalize(float3(f16tof32(value110 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticSample.w & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value111 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 direction1 = normalize(value111.zxy * direction - direction.zxy * value111);
                float3 sum117 = direction * direction1 - direction.yzx * direction1.zxy;
                uint value145 = deadList * g_particleStride;
                uint3 value146 = value145 + g_fieldOffsets[0].xyz;
                bool condition1 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                float sum9, sum7, sum8;
                uint value26;
                uint3 value5;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value5 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value17 = value5.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value18 = value17.y * value17.z + value17.x;
                    uint value19 = value17.z * value18 + value17.y;
                    uint value20 = value18 * value19 + value17.z;
                    uint value21 = value19 >> 16u ^ value19;
                    uint value22 = value20 >> 16u ^ value20;
                    uint value23 = value21 * value22 + (value18 >> 16u ^ value18);
                    uint value24 = value22 * value23 + value21;
                    float sum1 = asfloat((value23 >> 9u) + 0x3f800000u) - 1.0;
                    float sum2 = asfloat((value24 >> 9u) + 0x3f800000u) - 1.0;
                    float sum3 = asfloat((value23 * value24 + value22 >> 9u) + 0x3f800000u) - 1.0;
                    uint value25 = (value17.w ^ value17.w >> (value17.w >> 28u) + 4u) * 0x108ef2d9u;

                    value26 = value25 ^ value25 >> 22u;

                    uint2 value27 = (value26 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value28 = value27.x * value27.y + (value26 * 0x19660du + 0x3c6ef35fu);
                    uint value29 = value27.y * value28 + value27.x;
                    uint value30 = value28 * value29 + value27.y;
                    uint value31 = value29 >> 16u ^ value29;
                    uint value32 = value30 >> 16u ^ value30;
                    uint value33 = value31 * value32 + (value28 >> 16u ^ value28);
                    uint value34 = value32 * value33 + value31;
                    float sum4 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.5;
                    float sum5 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.5;
                    float sum6 = asfloat((value33 * value34 + value32 >> 9u) + 0x3f800000u) - 1.5;

                    sum7 = sum1 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0))
                        + g_directionParams0.x;
                    sum8 = sum2 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                        + g_directionParams0.y;
                    sum9 = sum3 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                        + g_directionParams0.z;
                }

                float sum10, sum13, sum11, sum12, sum, sum14, sum15;
                float2 normal1;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value36 = (value16 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value35 = value16 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value37 = value36.x * value36.y + value35.x;
                    uint value38 = value36.y * value37 + value36.x;
                    uint value39 = value37 * value38 + value36.y;
                    uint value40 = value38 >> 16u ^ value38;
                    uint value41 = value39 >> 16u ^ value39;
                    uint value42 = value40 * value41 + (value37 >> 16u ^ value37);
                    uint value43 = value41 * value42 + value40;

                    sum10 = asfloat((value42 >> 9u) + 0x3f800000u) - 1.0;
                    sum11 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.0;
                    sum12 = asfloat((value42 * value43 + value41 >> 9u) + 0x3f800000u) - 1.0;

                    uint value44 = (value35.y ^ value35.y >> (value35.y >> 28u) + 4u) * 0x108ef2d9u;

                    value16 = value44 ^ value44 >> 22u;

                    if (DirectionModes == 3)
                    {
                        sum13 = sum10 * 2.0 - 1.0;
                        sum14 = sum11 * 2.0 - 1.0;
                        sum15 = sum12 * 2.0 - 1.0;
                    }
                }
                else if (DirectionModes == 11)
                {
                    normal1 = g_meshSamplesStatic[value13].normal.xy;
                    sum = 1.0 - dot(normal1, normal1);
                }

                float sum19, sum22, value55, sum20, sum21, sum23, sum24;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value46 = (value16 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value45 = value16 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value47 = value46.x * value46.y + value45.x;
                    uint value48 = value46.y * value47 + value46.x;
                    uint value49 = value47 * value48 + value46.y;
                    uint value50 = value48 >> 16u ^ value48;
                    uint value51 = value49 >> 16u ^ value49;
                    uint value52 = value50 * value51 + (value47 >> 16u ^ value47);
                    uint value53 = value51 * value52 + value50;
                    float sum16 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.5;
                    float sum17 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.5;
                    float sum18 = asfloat((value52 * value53 + value51 >> 9u) + 0x3f800000u) - 1.5;
                    uint value54 = (value45.y ^ value45.y >> (value45.y >> 28u) + 4u) * 0x108ef2d9u;

                    sum19 = sum10 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0)) + sum7;
                    sum20 = sum11 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum17 ? 1 : 0) + (sum17 < 0.0 ? -1 : 0)) + sum8;
                    sum21 = sum12 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum18 ? 1 : 0) + (sum18 < 0.0 ? -1 : 0)) + sum9;

                    if (DirectionModes == 1)
                    {
                        sum22 = objPosition.x - sum19;
                        sum23 = objPosition.y - sum20;
                        sum24 = objPosition.z - sum21;
                    }

                    value16 = value54 ^ value54 >> 22u;

                    if (DirectionModes == 1)
                    {
                        value55 = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value55 = dot(float3(sum13, sum14, sum15), float3(sum13, sum14, sum15));
                }

                float3 value56;

                if (DirectionModes == 1)
                {
                    value56 = normalize(float3(sum22, sum23, sum24));
                }
                else if (DirectionModes == 3)
                {
                    value56 = normalize(float3(sum13, sum14, sum15));
                }

                float3 value57;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value57 = value55 < 1e-07 ? 0.0 : value56;
                    normal1 = value57.xy;
                    sum = value57.z;
                }

                float product70, value107, product71;
                float3 value108;

                if (g_asymmetryEnabled)
                {
                    float value104, value106, value105;
                    uint value81, value63, value80, value65, value64;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value58 = value5 * 0x19660du + 0x3c6ef35fu;
                        uint value59 = value58.y * value58.z + value58.x;
                        uint value60 = value58.z * value59 + value58.y;
                        uint value61 = value59 * value60 + value58.z;
                        uint value62 = value60 >> 16u ^ value60;

                        value63 = value61 >> 16u ^ value61;
                        value64 = value62 * value63 + (value59 >> 16u ^ value59);
                        value65 = value63 * value64 + value62;
                    }
                    else
                    {
                        uint value74;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value66 = value26 * 0x2c9277b5u + 0xac564b05u;
                            uint value67 = (value66 ^ value66 >> (value66 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value68 = value67 ^ value67 >> 22u;
                            uint2 value69 = (value68 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value70 = value69.x * value69.y + (value68 * 0x19660du + 0x3c6ef35fu);
                            uint value71 = value69.y * value70 + value69.x;
                            uint value72 = value70 * value71 + value69.y;
                            uint value73 = value71 >> 16u ^ value71;

                            value74 = value72 >> 16u ^ value72;
                            value64 = value73 * value74 + (value70 >> 16u ^ value70);
                            value65 = value74 * value64 + value73;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value104 = value57.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value104 = normal1.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value104 = -sum19;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value105 = value57.y;
                        }
                        else if (DirectionModes == 11)
                        {
                            value105 = normal1.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value105 = -sum20;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value106 = value57.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value106 = sum;
                        }
                        else if (DirectionModes == 5)
                        {
                            value106 = -sum21;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                        {
                            uint3 value75 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value76 = value75.y * value75.z + value75.x;
                            uint value77 = value75.z * value76 + value75.y;
                            uint value78 = value76 * value77 + value75.z;
                            uint value79 = value77 >> 16u ^ value77;

                            value80 = value78 >> 16u ^ value78;
                            value81 = value79 * value80 + (value76 >> 16u ^ value76);
                            value65 = value80 * value81 + value79;
                        }
                        else
                        {
                            value81 = value64 * value65 + value74;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value81 = value64 * value65 + value63;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        value64 = value81 * value65 + value80;
                    }

                    float product = g_noiseParameters1.x * (asfloat((value81 >> 9u) + 0x3f800000u) - 1.0);
                    float sum25 = g_noiseParameters1.x * (asfloat((value65 >> 9u) + 0x3f800000u) - 1.0) + objPosition.y;
                    float product1 = g_noiseParameters1.x * (asfloat((value64 >> 9u) + 0x3f800000u) - 1.0);
                    float value82;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        value82 = product;
                    }
                    else
                    {
                        value82 = product1;
                        product1 = product;
                    }

                    float sum26 = value82 + objPosition.x;
                    float sum27 = product1 + objPosition.z;
                    float value83 = 1.0;
                    float value85 = 0.0;
                    float value87 = 0.0;
                    float value88 = g_noiseParameters0.y;
                    int index = 0;
                    float value86 = 0.0;
                    float value84 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product2 = sum26 * value88;
                        float product3 = sum25 * value88;
                        float product4 = sum27 * value88;
                        float product5 = sum26 * value88;
                        float product6 = sum25 * value88;
                        float product7 = sum27 * value88;
                        float sum29, sum33, product34, product17, sum38, sum70, product38, sum110, product65,
                            product67, sum113, product69, sum65, sum66, sum97, sum99, sum101, sum67, sum69, sum104,
                            sum107, sum74, sum71, sum112, product16, product64, product35, sum58, product66, sum115,
                            sum61, sum63, product36, product63, product37, sum72, product68, sum114;
                        float3 sum73, sum116;

                        if (DirectionModes == 0)
                        {
                            float value89 = floor(product2);
                            float value90 = floor(product3);
                            float value91 = floor(product4);
                            float sum28 = product5 - value89;

                            sum29 = product6 - value90;
                            sum74 = product7 - value91;

                            float sum75 = sum74 - 1.0;
                            float sum76 = value89 - floor(value89 * 0.014492754) * 69.0;
                            float sum77 = value90 - floor(value90 * 0.014492754) * 69.0;
                            float sum78 = value91 - floor(value91 * 0.014492754) * 69.0;
                            float sum79 = sum76 + 50.0;
                            float sum80 = sum77 + 161.0;
                            float sum81 = (67.5 >= sum76 ? 1.0 : 0.0) * (sum76 + 1.0) + 50.0;
                            float sum82 = (67.5 >= sum77 ? 1.0 : 0.0) * (sum77 + 1.0) + 161.0;
                            float product39 = sum79 * sum79;
                            float product40 = sum80 * sum80;
                            float product41 = sum81 * sum81;
                            float product42 = sum82 * sum82;
                            float product43 = product40 * product39;
                            float product44 = product40 * product41;
                            float product45 = product42 * product39;
                            float product46 = product42 * product41;
                            float3 ratio2 = rcp(sum78 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio3 = rcp((67.5 >= sum78 ? 1.0 : 0.0) * (sum78 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum83 = frac(ratio2 * product43) - 0.49999;
                            float3 sum84 = frac(ratio2 * product44) - 0.49999;
                            float3 sum85 = frac(ratio2 * product45) - 0.49999;
                            float3 sum86 = frac(ratio2 * product46) - 0.49999;
                            float3 sum87 = frac(ratio3 * product43) - 0.49999;
                            float3 sum88 = frac(ratio3 * product44) - 0.49999;
                            float3 sum89 = frac(ratio3 * product45) - 0.49999;
                            float3 sum90 = frac(ratio3 * product46) - 0.49999;
                            float2 product47 = sum83.xz * sum83.xz;
                            float2 product48 = sum84.xz * sum84.xz;
                            float2 product49 = sum85.xz * sum85.xz;
                            float2 product50 = sum86.xz * sum86.xz;
                            float2 product51 = sum87.xz * sum87.xz;
                            float2 product52 = sum88.xz * sum88.xz;
                            float2 product53 = sum89.xz * sum89.xz;
                            float2 product54 = sum90.xz * sum90.xz;
                            float3 product55 = sum83 * rsqrt(product47.y + (product47.x + sum83.y * sum83.y));
                            float3 product56 = sum84 * rsqrt(product48.y + (product48.x + sum84.y * sum84.y));
                            float3 product58 = sum86 * rsqrt(product50.y + (product50.x + sum86.y * sum86.y));
                            float3 product57 = sum85 * rsqrt(product49.y + (product49.x + sum85.y * sum85.y));
                            float3 product59 = sum87 * rsqrt(product51.y + (product51.x + sum87.y * sum87.y));
                            float3 product60 = sum88 * rsqrt(product52.y + (product52.x + sum88.y * sum88.y));
                            float3 product62 = sum90 * rsqrt(product54.y + (product54.x + sum90.y * sum90.y));
                            float3 product61 = sum89 * rsqrt(product53.y + (product53.x + sum89.y * sum89.y));
                            float sum91 = sum28 - 1.0;
                            float2 sum92 = sum29 + float2(0.0, -1.0);
                            float sum93 = sum74 * product55.z + (sum28 * product55.x + product55.y * sum92.x);
                            float sum94 = sum74 * product57.z + (sum28 * product57.x + product57.y * sum92.y);
                            float sum95 = sum75 * product59.z + (sum28 * product59.x + product59.y * sum92.x);
                            float sum96 = sum75 * product61.z + (sum28 * product61.x + product61.y * sum92.y);

                            sum97 = sum74 * product56.z + (sum91 * product56.x + product56.y * sum92.x) - sum93;

                            float3 sum98 = product56 - product55;

                            sum99 = sum94 - sum93;

                            float3 sum100 = product57 - product55;

                            sum101 = sum95 - sum93;

                            float3 sum102 = product59 - product55;
                            float3 sum103 = product58 - product57;

                            sum104 = sum74 * product58.z + (sum91 * product58.x + product58.y * sum92.y) - sum94
                                - sum97;

                            float3 sum105 = product60 - product59;
                            float sum106 = sum75 * product60.z + (sum91 * product60.x + product60.y * sum92.x) - sum95;

                            sum107 = sum106 - sum97;

                            float3 sum108 = sum105 - sum98;
                            float3 sum109 = product61 - product59;

                            sum110 = sum96 - sum95 - sum99;

                            float3 sum111 = product62 - product61 - sum105 - (sum103 - sum98);

                            sum112 = sum75 * product62.z + (sum91 * product62.x + product62.y * sum92.y) - sum96
                                - sum106 - sum104;
                            product63 = sum28 * sum28;
                            product64 = sum29 * sum29;
                            product65 = sum74 * sum74;
                            product66 = sum28 * product63 * (sum28 * (sum28 * 6.0 - 15.0) + 10.0);
                            product67 = sum29 * product64 * (sum29 * (sum29 * 6.0 - 15.0) + 10.0);
                            product68 = sum74 * product65 * (sum74 * (sum74 * 6.0 - 15.0) + 10.0);
                            sum113 = sum29 * 30.0 - 60.0;
                            sum114 = sum74 * 30.0 - 60.0;
                            sum115 = sum28 * (sum28 * 30.0 - 60.0) + 30.0;
                            sum116 = product68 * (product66 * (product67 * sum111 + sum108) + sum102)
                                + (product67 * lerp(sum100, sum109, product68)
                                + (product66 * lerp(sum98, sum103, product67) + product55));
                            product69 = sum112 * product66;
                        }
                        else
                        {
                            float value92 = floor(product5);
                            float sum30 = value92 - floor(value92 * 0.014492754) * 69.0;
                            float sum31 = sum30 + 50.0;
                            float sum32 = (67.5 >= sum30 ? 1.0 : 0.0) * (sum30 + 1.0) + 50.0;
                            float product8 = sum31 * sum31;
                            float product9 = sum32 * sum32;
                            float value93 = floor(product6);

                            sum33 = product3 - value93;

                            float sum34 = value93 - floor(value93 * 0.014492754) * 69.0;
                            float sum35 = sum34 + 161.0;
                            float sum36 = (67.5 >= sum34 ? 1.0 : 0.0) * (sum34 + 1.0) + 161.0;
                            float product10 = sum35 * sum35;
                            float product11 = sum36 * sum36;
                            float product12 = product10 * product8;
                            float product13 = product10 * product9;
                            float product14 = product11 * product8;
                            float product15 = product11 * product9;
                            float2 sum37 = sum33 + float2(0.0, -1.0);

                            product16 = sum33 * sum33;
                            product17 = sum33 * product16 * (sum33 * (sum33 * 6.0 - 15.0) + 10.0);
                            sum38 = sum33 * 30.0 - 60.0;

                            float value94 = floor(product7);
                            float sum39 = product4 - value94;
                            float sum40 = sum39 - 1.0;
                            float sum41 = value94 - floor(value94 * 0.014492754) * 69.0;
                            float3 ratio = rcp(sum41 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio1 = rcp((67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum42 = frac(ratio * product12) - 0.49999;
                            float3 sum43 = frac(ratio * product13) - 0.49999;
                            float3 sum44 = frac(ratio * product14) - 0.49999;
                            float3 sum45 = frac(ratio * product15) - 0.49999;
                            float3 sum46 = frac(ratio1 * product12) - 0.49999;
                            float3 sum47 = frac(ratio1 * product13) - 0.49999;
                            float3 sum48 = frac(ratio1 * product14) - 0.49999;
                            float3 sum49 = frac(ratio1 * product15) - 0.49999;
                            float2 product18 = sum42.xz * sum42.xz;
                            float2 product19 = sum43.xz * sum43.xz;
                            float2 product20 = sum44.xz * sum44.xz;
                            float2 product21 = sum45.xz * sum45.xz;
                            float2 product22 = sum46.xz * sum46.xz;
                            float2 product23 = sum47.xz * sum47.xz;
                            float2 product24 = sum48.xz * sum48.xz;
                            float2 product25 = sum49.xz * sum49.xz;
                            float3 product26 = sum42 * rsqrt(product18.y + (product18.x + sum42.y * sum42.y));
                            float3 product27 = sum43 * rsqrt(product19.y + (product19.x + sum43.y * sum43.y));
                            float3 product29 = sum45 * rsqrt(product21.y + (product21.x + sum45.y * sum45.y));
                            float3 product28 = sum44 * rsqrt(product20.y + (product20.x + sum44.y * sum44.y));
                            float3 product30 = sum46 * rsqrt(product22.y + (product22.x + sum46.y * sum46.y));
                            float3 product31 = sum47 * rsqrt(product23.y + (product23.x + sum47.y * sum47.y));
                            float3 product33 = sum49 * rsqrt(product25.y + (product25.x + sum49.y * sum49.y));
                            float3 product32 = sum48 * rsqrt(product24.y + (product24.x + sum48.y * sum48.y));
                            float3 sum50 = product27 - product26;
                            float3 sum51 = product28 - product26;
                            float3 sum52 = product30 - product26;
                            float3 sum53 = product29 - product28;
                            float3 sum54 = product31 - product30;
                            float3 sum55 = sum54 - sum50;
                            float3 sum56 = product32 - product30;
                            float3 sum57 = product33 - product32 - sum54 - (sum53 - sum50);

                            product34 = sum39 * sum39;
                            product35 = sum39 * product34 * (sum39 * (sum39 * 6.0 - 15.0) + 10.0);
                            sum58 = sum39 * (sum39 * 30.0 - 60.0) + 30.0;

                            float sum59 = product2 - value92;
                            float sum60 = sum59 - 1.0;

                            sum61 = sum39 * product26.z + (sum59 * product26.x + product26.y * sum37.x);

                            float sum62 = sum39 * product28.z + (sum59 * product28.x + product28.y * sum37.y);

                            sum63 = sum40 * product30.z + (sum59 * product30.x + product30.y * sum37.x);

                            float sum64 = sum40 * product32.z + (sum59 * product32.x + product32.y * sum37.y);

                            sum65 = sum39 * product27.z + (sum60 * product27.x + product27.y * sum37.x) - sum61;
                            sum66 = sum62 - sum61;
                            sum67 = sum39 * product29.z + (sum60 * product29.x + product29.y * sum37.y) - sum62 - sum65;

                            float sum68 = sum40 * product31.z + (sum60 * product31.x + product31.y * sum37.x) - sum63;

                            sum69 = sum68 - sum65;
                            sum70 = sum64 - sum63 - sum66;
                            sum71 = sum40 * product33.z + (sum60 * product33.x + product33.y * sum37.y) - sum64 - sum68
                                - sum67;
                            product36 = sum59 * sum59;
                            product37 = sum59 * product36 * (sum59 * (sum59 * 6.0 - 15.0) + 10.0);
                            sum72 = sum59 * (sum59 * 30.0 - 60.0) + 30.0;
                            sum73 = product35 * (product37 * (product17 * sum57 + sum55) + sum52)
                                + (product17 * lerp(sum51, sum56, product35)
                                + (product37 * lerp(sum50, sum53, product17) + product26));
                            product38 = sum71 * product37;
                        }

                        float value95;

                        if (DirectionModes == 0)
                        {
                            value95 = dot(float4(sum97, sum104 * product67, product68 * sum107, product68
                                * (sum112 * product67)), (sum115 * product63).xxxx) + sum116.x;
                        }
                        else
                        {
                            value95 = dot(float4(sum65, sum67 * product17, product35 * sum69, product35
                                * (sum71 * product17)), (product36 * sum72).xxxx) + sum73.x;
                        }

                        float value96;

                        if (DirectionModes == 0)
                        {
                            value96 = dot(float4(sum99, sum104 * product66, product68 * sum110, product68 * product69),
                                ((sum29 * sum113 + 30.0) * product64).xxxx) + sum116.y;
                        }
                        else
                        {
                            value96 = dot(float4(sum66, product37 * sum67, product35 * sum70, product35 * product38),
                                (product16 * (sum33 * sum38 + 30.0)).xxxx) + sum73.y;
                        }

                        float value97;

                        if (DirectionModes == 0)
                        {
                            value97 = dot(float4(sum101, sum107 * product66, product67 * sum110, product67
                                * product69), ((sum74 * sum114 + 30.0) * product65).xxxx) + sum116.z;
                        }
                        else
                        {
                            value97 = dot(float4(sum63 - sum61, product37 * sum69, product17 * sum70, product17
                                * product38), (product34 * sum58).xxxx) + sum73.z;
                        }

                        value85 += value83 * value96 * 1.1547005;
                        value87 += value83;
                        value88 *= g_noiseParameters0.w;
                        index += 1;
                        value86 += value83 * value97 * 1.1547005;
                        value84 += value83 * value95 * 1.1547005;
                        value83 *= g_noiseParameters0.z;
                    }

                    float ratio4 = value84 / value87;
                    float value98;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value98 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value98 = ratio4;
                    }

                    float value99;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value99 = ratio4;
                    }
                    else
                    {
                        value99 = g_asymmetryInfluence.y;
                    }

                    float ratio5 = value85 / value87;
                    float value100;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value100 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value100 = ratio5;
                    }

                    float value101;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value101 = ratio5;
                    }
                    else
                    {
                        value101 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value86 / value87;
                    float value102;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value102 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value102 = ratio6;
                    }

                    float value103;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value103 = ratio6;
                    }
                    else
                    {
                        value103 = g_asymmetryInfluence.y;
                    }

                    product70 = ratio4 * value98;
                    product71 = ratio5 * value100;
                    sum = ratio6 * value102;

                    float product74 = ratio4 * g_noiseParameters1.z;
                    float product75 = ratio5 * g_noiseParameters1.z;
                    float product76 = ratio6 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 5)
                    {
                        product70 += value104;
                        product71 += value105;
                        sum += value106;
                    }

                    float product72 = value99 * product70;
                    float product73 = value101 * product71;

                    value107 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value108 = float3(objPosition.x + (product72 * g_asymmetryInfluence.x + product74), objPosition.y
                        + (product73 * g_asymmetryInfluence.x + product75), objPosition.z
                        + (value103 * sum * g_asymmetryInfluence.x + product76));
                }
                else
                {
                    value107 = 1.0;

                    if (DirectionModes == 0)
                    {
                        sum = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum = -sum21;
                    }

                    if (DirectionModes == 0)
                    {
                        product70 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product70 = -sum19;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        product70 = normal1.x;
                    }

                    if (DirectionModes == 0)
                    {
                        product71 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product71 = -sum20;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        product71 = normal1.y;
                    }

                    value108 = objPosition;
                }

                float dotProduct = dot(float4(value108, 1.0),
                    float4(direction1.z, sum117.y, direction.x, asfloat(sensorDataStaticSample.x)));
                float dotProduct2 = dot(float4(value108, 1.0),
                    float4(direction1.y, sum117.x, direction.z, asfloat(sensorDataStaticSample.z)));
                uint previous2;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous2);
                g_aliveList[previous2] = deadList;

                float sum118, sum120;

                if (DirectionModes == 2)
                {
                    sum118 = dotProduct - sum19;
                    sum120 = dotProduct2 - sum21;
                }

                float dotProduct1;
                float3 value112, direction4;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    dotProduct1 = dot(float4(value108, 1.0),
                        float4(direction1.x, sum117.z, direction.y, asfloat(sensorDataStaticSample.y)));

                    if (DirectionModes == 2)
                    {
                        float sum119 = dotProduct1 - sum20;

                        value112 = dot(float3(sum118, sum119, sum120), float3(sum118, sum119, sum120)) < 1e-07 ? 0.0
                            : normalize(float3(sum118, sum119, sum120));
                        direction4 = normalize(value112);
                    }
                }

                float value118;
                float3 direction5;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    float dotProduct3 = dot(float3(product70, product71, sum),
                        float3(direction1.z, sum117.y, direction.x));
                    float dotProduct4 = dot(float3(product70, product71, sum),
                        float3(direction1.x, sum117.z, direction.y));
                    float dotProduct5 = dot(float3(product70, product71, sum),
                        float3(direction1.y, sum117.x, direction.z));

                    direction5 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                    value118 = dot(float3(dotProduct3, dotProduct4, dotProduct5),
                        float3(dotProduct3, dotProduct4, dotProduct5));
                }
                else if (DirectionModes == 2)
                {
                    value118 = dot(value112, value112);
                }
                else if (DirectionModes == 6)
                {
                    value118 = dot(float3(-sum19, -sum20, -sum21), float3(-sum19, -sum20, -sum21));
                }

                bool condition;
                float value120;
                float2 value121;

                if (DirectionModes != 4)
                {
                    condition = value118 < 1e-07;

                    float2 value119;
                    float3 direction3;

                    if (DirectionModes == 6)
                    {
                        direction3 = normalize(float3(-sum19, -sum20, -sum21));
                        value119 = direction3.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 5)
                        {
                            value119 = direction5.xy;
                        }
                        else
                        {
                            value119 = direction4.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 5)
                        {
                            value120 = direction5.z;
                        }
                        else
                        {
                            value120 = direction4.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value120 = direction3.x;
                    }

                    value121 = condition ? 0.0 : value119;
                }

                float product77, value117;
                float2 sum126;
                float3 direction2;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum121 = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum122 = min(max(dotProduct2, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float2 sum123 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                    float value113 = min(sum123.x, max(floor(sum121 * g_atlasDescHM.grid.x), 0.0));
                    float value114 = min(sum123.y, max(floor(sum122 * g_atlasDescHM.grid.y), 0.0));
                    float sum124 = sum121 * g_atlasDescHM.grid.x - value113;
                    float sum125 = sum122 * g_atlasDescHM.grid.y - value114;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value113 + 0.5) * g_atlasDescHM.grid.z, (value114 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value115 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value116 = floor(atlasIndirectHMSample.x - value115 / g_atlasDescHM.grid.z);
                    float blended = lerp((value116 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value116 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum124);
                    float blended1 = lerp((value115 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value115 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum125);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum126 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product77 = sum126.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction2 = normalize(float3(product77, 1.0, sum126.y));
                        }
                    }
                    else
                    {
                        atlasTilesHMX = tex2Dlod(atlasTilesHMSampler, float4(float2(blended, blended1), 0.0, 0.0)).x;
                    }

                    if (StickToTerrain)
                    {
                        if (DirectionModes == 4)
                        {
                            atlasTilesHMX = lerp(blended2.y, blended2.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                        }

                        dotProduct1 = atlasTilesHMX + g_terrainOffset;
                    }
                    else
                    {
                        value117 = rsqrt(dot(float3(-sum126.x, 1.0, sum126.y), float3(product77, 1.0, sum126.y)));
                    }
                }

                float value122;

                if (DirectionModes != 4)
                {
                    value122 = value121.y;
                }
                else if (StickToTerrain)
                {
                    value122 = direction2.y;
                }
                else
                {
                    value122 = value117 * 1.0;
                }

                float value123;

                if (DirectionModes != 4)
                {
                    value123 = value121.x;
                }
                else if (StickToTerrain)
                {
                    value123 = direction2.z;
                }
                else
                {
                    value123 = value117 * product77;
                }

                float value124;

                if (DirectionModes != 4)
                {
                    value124 = condition ? 0.0 : value120;
                }
                else if (StickToTerrain)
                {
                    value124 = direction2.x;
                }
                else
                {
                    value124 = value117 * sum126.y;
                }

                float product85, value125, value141, product87, product86;
                uint value134;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value109 + 48u);

                    value125 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value126 = value16 * 0x2c9277b5u + 0xac564b05u;
                    uint value127 = (value126 ^ value126 >> (value126 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value128 = value127 ^ value127 >> 22u;
                    float particleCurvesX = asfloat((value128 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended3 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended3 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value125 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product78 = value107 * blended3;
                    uint value129 = (g_syncVelocityAndInertia ? value16 : value128) * 0x2c9277b5u + 0xac564b05u;
                    uint value130 = (value129 ^ value129 >> (value129 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value131 = value130 >> 22u;
                    uint value132 = value128 * 0x2c9277b5u + 0xac564b05u;
                    uint value133 = (value132 ^ value132 >> (value132 >> 28u) + 4u) * 0x108ef2d9u;

                    value134 = value133 ^ value133 >> 22u;

                    float3 product79 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value130 ^ value131) >> 9u) + 0x3f800000u) - 1.0));
                    float product80 = value123 * product78;
                    float product81 = value122 * product78;
                    float value135;

                    if (DirectionModes != 6)
                    {
                        value135 = product81;
                    }
                    else
                    {
                        value135 = product80;
                    }

                    float product82 = value124 * product78;
                    float value136;

                    if (DirectionModes != 2 && DirectionModes != 6 && (DirectionModes != 4 || !StickToTerrain))
                    {
                        value136 = product80;
                    }
                    else
                    {
                        value136 = product82;

                        if (DirectionModes == 2 || DirectionModes == 4)
                        {
                            product82 = product80;
                        }
                        else
                        {
                            product82 = product81;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value137 = value134 * 0x2c9277b5u + 0xac564b05u;
                        uint value138 = (value137 ^ value137 >> (value137 >> 28u) + 4u) * 0x108ef2d9u;

                        value134 = value138 ^ value138 >> 22u;

                        float sum127 = asfloat((value134 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product83 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum127;

                        dotProduct += product83.x;
                        dotProduct2 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum127;
                        dotProduct1 += product83.y;
                    }

                    value141 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product85 = value136 + product79.x;
                    product87 = product82 + product79.z;
                    product86 = value135 + product79.y;
                }
                else
                {
                    uint value139 = value16 * 0x2c9277b5u + 0xac564b05u;
                    uint value140 = (value139 ^ value139 >> (value139 >> 28u) + 4u) * 0x108ef2d9u;

                    value134 = value140 ^ value140 >> 22u;

                    float particleCurvesX1 = asfloat((value134 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended4 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX1);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended4 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product84 = value107 * blended4;

                    product85 = product84 * value123;
                    product86 = product84 * value122;
                    product87 = product84 * value124;
                    value141 = 1.0;
                    value125 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        float next = product87;

                        if (DirectionModes == 2 || DirectionModes == 4)
                        {
                            product87 = product85;
                        }
                        else
                        {
                            product87 = product86;
                            product86 = product85;
                        }

                        product85 = next;
                    }
                }

                uint value142 = value134 * 0x2c9277b5u + 0xac564b05u;
                uint value143 = (value142 ^ value142 >> (value142 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value143 ^ value143 >> 22u;
                float particleCurvesX2 = asfloat((index1 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX2 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX2 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended5 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX2);

                if (g_useEmitterLifetimeCurve)
                {
                    blended5 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value125 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                uint value144 = uint(min(blended5, 100.0) * 40.95);

                g_particles.Store3(value146.x, uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                g_particles.Store3(value146.z, uint3(asuint(product85), asuint(product86), asuint(product87)));
                g_particles.Store(value146.y, (value144 << 20)
                    | (uint(min(float(value144) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                if (g_useEmitterSizeCurve)
                {
                    value141 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value125 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }

                uint value147 = g_syncVelocityAndSize ? value16 : value134;
                uint index2 = 0u;

                [loop]
                while (index2 < g_behaviourFieldsCount)
                {
                    uint value148 = uint(g_behaviourFields[index2].w);
                    bool condition2 = value148 == g_fieldOffsets[1].z;
                    uint value149 = (condition1 && condition2 ? value147 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value150 = (value149 ^ value149 >> (value149 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX3 = asfloat(((value150 ^ value150 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index2].z), 0.0).x;
                    }

                    g_particles.Store(value145 + value148,
                        asuint((condition2 ? value141 : 1.0)
                        * lerp(g_behaviourFields[index2].x, g_behaviourFields[index2].y, particleCurvesX3)));

                    uint value151 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value152 = (value151 ^ value151 >> (value151 >> 28u) + 4u) * 0x108ef2d9u;

                    index2 += 1u;
                    index1 = value152 ^ value152 >> 22u;
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value154 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value153 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value155 = value154.x * value154.y + value153.x;
                    uint value156 = value154.y * value155 + value154.x;
                    uint value157 = value155 * value156 + value154.y;
                    uint value158 = value156 >> 16u ^ value156;
                    uint value159 = value157 >> 16u ^ value157;
                    uint value160 = value158 * value159 + (value155 >> 16u ^ value155);
                    uint value161 = value159 * value160 + value158;
                    uint value162 = value160 >> 9u;
                    uint value163 = value161 >> 9u;
                    uint value164 = value160 * value161 + value159 >> 9u;
                    float3 value165 = g_randomAxis
                        ? float3(asfloat(value162 + 0x3f800000u) - 1.0, asfloat(value163 + 0x3f800000u) - 1.0,
                        asfloat(value164 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value166 = (value153.y ^ value153.y >> (value153.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value167 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value168 = (value166 ^ value166 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value169 = (value168 ^ value168 >> (value168 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum128 = asfloat(((value169 ^ value169 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum128);
                    uint3 value170 = f32tof16(dot(value165, value165) < 1e-07 ? 0.5 : normalize(value165) * 0.5 + 0.5);
                    uint2 value171 = value170.xy << uint2(17u, 6u);

                    g_particles.Store2(value145 + g_fieldOffsets[0].w,
                        uint2(((value171.y & 0x1ffc00u & 0x1fffffu) | (value171.x & 0xffe00000u))
                        + (value170.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended6 : lerp(value167.x, value167.y, sum128))));
                }

                float4 value174;

                if (g_fieldOffsets[2].z != 0u)
                {
                    float normal2 = g_meshSamplesStatic[value13].normal.w;

                    g_particles.Store3(value145 + g_fieldOffsets[2].z,
                        uint3(asuint(dot(float4(objPosition, 1.0),
                        float4(direction1.z, sum117.y, direction.x, asfloat(sensorDataStaticSample.x)))),
                        asuint(dot(float4(objPosition, 1.0),
                        float4(direction1.x, sum117.z, direction.y, asfloat(sensorDataStaticSample.y)))),
                        asuint(dot(float4(objPosition, 1.0),
                        float4(direction1.y, sum117.x, direction.z, asfloat(sensorDataStaticSample.z))))));

                    float product88 = float(asuint(normal2) >> 24u) * g_colorModifier.x;
                    float2 value172 = float2(asuint(normal2) >> uint2(16u, 8u) & 255u);
                    uint value173 = asuint(normal2) & 255u;

                    value174 = g_injectAlbedoColor
                        ? float4(product88 * 0.003921569, value172 * g_colorModifier.yz * 0.003921569, float(value173)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value174 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value145 + g_fieldOffsets[3].y,
                        uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                }

                if (g_useEmitterGradient)
                {
                    value174 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(value125, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value175 = uint4(value174 * 255.0);

                    g_particles.Store(value145 + g_fieldOffsets[2].w, (value175.w & 255u)
                        | (((value175.x << 24) | ((((value175.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value175.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value176 = f32tof16(normalize(float3(product85, product86, product87)) * 0.5 + 0.5);
                    uint2 value177 = value176.xy << uint2(17u, 6u);

                    g_particles.Store(value145 + g_fieldOffsets[3].z,
                        ((value177.y & 0x1ffc00u & 0x1fffffu) | (value177.x & 0xffe00000u))
                        + (value176.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value178 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value179 = (value178 ^ value178 >> (value178 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value179 ^ value179 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value180 = (g_systemGpuId << 5) | 8u;
            uint previous3;

            g_counters.InterlockedAdd(value180, 0xffffffffu, previous3);

            if (g_particleBufferCapacity < previous3 || previous3 == 0u)
            {
                g_counters.InterlockedAdd(value180, 1u);
            }
            else
            {
                uint value181 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint deadList1 = g_deadList[previous3 + 0xffffffffu];
                uint value182 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value184 = (value182 ^ value182 >> (value182 >> 28u) + 4u) * 0x108ef2d9u;
                uint value185 = ((value184 ^ value184 >> 22u) + deadList1) * 0x2c9277b5u + 0xac564b05u;
                uint value186 = (value185 ^ value185 >> (value185 >> 28u) + 4u) * 0x108ef2d9u;
                uint value187 = value186 ^ value186 >> 22u;
                uint value188 = uint(float(uint(g_particleTime)) * 10024.0 + float(value187)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value189 = (value188 ^ value188 >> (value188 >> 28u) + 4u) * 0x108ef2d9u;
                uint value190 = value189 >> 22u;
                uint value191 = uint(float(value181) * (asfloat(((value189 ^ value190) >> 9u) + 0x3f800000u) - 1.0));
                float3 objPosition1 = g_meshSamplesStatic[value191].objPosition.xyz;
                uint value192 = value187 * 0x2c9277b5u + 0xac564b05u;
                uint value193 = (value192 ^ value192 >> (value192 >> 28u) + 4u) * 0x108ef2d9u;
                uint value194 = value193 ^ value193 >> 22u;
                uint value287 = groupID.x << 5u;
                uint4 sensorDataStaticSample2 = g_sensorDataStatic.Load4(value287 + 32u);
                uint2 value288 = sensorDataStaticSample2.w >> uint2(17u, 6u);
                float3 direction6 = normalize(float3(f16tof32(value288 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticSample2.w & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value289 = abs(direction6.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 direction7 = normalize(value289.zxy * direction6 - direction6.zxy * value289);
                float3 sum246 = direction6 * direction7 - direction6.yzx * direction7.zxy;
                uint value323 = deadList1 * g_particleStride;
                uint3 value324 = value323 + g_fieldOffsets[0].xyz;
                bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                float sum136, sum137, sum138;
                uint value204;
                uint3 value183;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value183 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value195 = value183.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value196 = value195.y * value195.z + value195.x;
                    uint value197 = value195.z * value196 + value195.y;
                    uint value198 = value196 * value197 + value195.z;
                    uint value199 = value197 >> 16u ^ value197;
                    uint value200 = value198 >> 16u ^ value198;
                    uint value201 = value199 * value200 + (value196 >> 16u ^ value196);
                    uint value202 = value200 * value201 + value199;
                    float sum130 = asfloat((value201 >> 9u) + 0x3f800000u) - 1.0;
                    float sum131 = asfloat((value202 >> 9u) + 0x3f800000u) - 1.0;
                    float sum132 = asfloat((value201 * value202 + value200 >> 9u) + 0x3f800000u) - 1.0;
                    uint value203 = (value195.w ^ value195.w >> (value195.w >> 28u) + 4u) * 0x108ef2d9u;

                    value204 = value203 ^ value203 >> 22u;

                    uint2 value205 = (value204 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value206 = value205.x * value205.y + (value204 * 0x19660du + 0x3c6ef35fu);
                    uint value207 = value205.y * value206 + value205.x;
                    uint value208 = value206 * value207 + value205.y;
                    uint value209 = value207 >> 16u ^ value207;
                    uint value210 = value208 >> 16u ^ value208;
                    uint value211 = value209 * value210 + (value206 >> 16u ^ value206);
                    uint value212 = value210 * value211 + value209;
                    float sum133 = asfloat((value211 >> 9u) + 0x3f800000u) - 1.5;
                    float sum134 = asfloat((value212 >> 9u) + 0x3f800000u) - 1.5;
                    float sum135 = asfloat((value211 * value212 + value210 >> 9u) + 0x3f800000u) - 1.5;

                    sum136 = sum130 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum133 ? 1 : 0) + (sum133 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum137 = sum131 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum134 ? 1 : 0) + (sum134 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum138 = sum132 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum135 ? 1 : 0) + (sum135 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum139, sum142, sum140, sum141, sum129, sum143, sum144;
                float2 normal3;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value214 = (value194 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value213 = value194 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value215 = value214.x * value214.y + value213.x;
                    uint value216 = value214.y * value215 + value214.x;
                    uint value217 = value215 * value216 + value214.y;
                    uint value218 = value216 >> 16u ^ value216;
                    uint value219 = value217 >> 16u ^ value217;
                    uint value220 = value218 * value219 + (value215 >> 16u ^ value215);
                    uint value221 = value219 * value220 + value218;

                    sum139 = asfloat((value220 >> 9u) + 0x3f800000u) - 1.0;
                    sum140 = asfloat((value221 >> 9u) + 0x3f800000u) - 1.0;
                    sum141 = asfloat((value220 * value221 + value219 >> 9u) + 0x3f800000u) - 1.0;

                    uint value222 = (value213.y ^ value213.y >> (value213.y >> 28u) + 4u) * 0x108ef2d9u;

                    value194 = value222 ^ value222 >> 22u;

                    if (DirectionModes == 3)
                    {
                        sum142 = sum139 * 2.0 - 1.0;
                        sum143 = sum140 * 2.0 - 1.0;
                        sum144 = sum141 * 2.0 - 1.0;
                    }
                }
                else if (DirectionModes == 11)
                {
                    normal3 = g_meshSamplesStatic[value191].normal.xy;
                    sum129 = 1.0 - dot(normal3, normal3);
                }

                float sum148, sum151, value233, sum149, sum150, sum152, sum153;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value224 = (value194 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value223 = value194 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value225 = value224.x * value224.y + value223.x;
                    uint value226 = value224.y * value225 + value224.x;
                    uint value227 = value225 * value226 + value224.y;
                    uint value228 = value226 >> 16u ^ value226;
                    uint value229 = value227 >> 16u ^ value227;
                    uint value230 = value228 * value229 + (value225 >> 16u ^ value225);
                    uint value231 = value229 * value230 + value228;
                    float sum145 = asfloat((value230 >> 9u) + 0x3f800000u) - 1.5;
                    float sum146 = asfloat((value231 >> 9u) + 0x3f800000u) - 1.5;
                    float sum147 = asfloat((value230 * value231 + value229 >> 9u) + 0x3f800000u) - 1.5;
                    uint value232 = (value223.y ^ value223.y >> (value223.y >> 28u) + 4u) * 0x108ef2d9u;

                    sum148 = sum139 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum145 ? 1 : 0) + (sum145 < 0.0 ? -1 : 0)) + sum136;
                    sum149 = sum140 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum146 ? 1 : 0) + (sum146 < 0.0 ? -1 : 0)) + sum137;
                    sum150 = sum141 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum147 ? 1 : 0) + (sum147 < 0.0 ? -1 : 0)) + sum138;

                    if (DirectionModes == 1)
                    {
                        sum151 = objPosition1.x - sum148;
                        sum152 = objPosition1.y - sum149;
                        sum153 = objPosition1.z - sum150;
                    }

                    value194 = value232 ^ value232 >> 22u;

                    if (DirectionModes == 1)
                    {
                        value233 = dot(float3(sum151, sum152, sum153), float3(sum151, sum152, sum153));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value233 = dot(float3(sum142, sum143, sum144), float3(sum142, sum143, sum144));
                }

                float3 value234;

                if (DirectionModes == 1)
                {
                    value234 = normalize(float3(sum151, sum152, sum153));
                }
                else if (DirectionModes == 3)
                {
                    value234 = normalize(float3(sum142, sum143, sum144));
                }

                float3 value235;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value235 = value233 < 1e-07 ? 0.0 : value234;
                    normal3 = value235.xy;
                    sum129 = value235.z;
                }

                float product159, value285, product160;
                float3 value286;

                if (g_asymmetryEnabled)
                {
                    float value282, value284, value283;
                    uint value259, value241, value258, value243, value242;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value236 = value183 * 0x19660du + 0x3c6ef35fu;
                        uint value237 = value236.y * value236.z + value236.x;
                        uint value238 = value236.z * value237 + value236.y;
                        uint value239 = value237 * value238 + value236.z;
                        uint value240 = value238 >> 16u ^ value238;

                        value241 = value239 >> 16u ^ value239;
                        value242 = value240 * value241 + (value237 >> 16u ^ value237);
                        value243 = value241 * value242 + value240;
                    }
                    else
                    {
                        uint value252;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value244 = value204 * 0x2c9277b5u + 0xac564b05u;
                            uint value245 = (value244 ^ value244 >> (value244 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value246 = value245 ^ value245 >> 22u;
                            uint2 value247 = (value246 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value248 = value247.x * value247.y + (value246 * 0x19660du + 0x3c6ef35fu);
                            uint value249 = value247.y * value248 + value247.x;
                            uint value250 = value248 * value249 + value247.y;
                            uint value251 = value249 >> 16u ^ value249;

                            value252 = value250 >> 16u ^ value250;
                            value242 = value251 * value252 + (value248 >> 16u ^ value248);
                            value243 = value252 * value242 + value251;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value282 = value235.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value282 = normal3.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value282 = -sum148;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value283 = value235.y;
                        }
                        else if (DirectionModes == 11)
                        {
                            value283 = normal3.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value283 = -sum149;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value284 = value235.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value284 = sum129;
                        }
                        else if (DirectionModes == 5)
                        {
                            value284 = -sum150;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                        {
                            uint3 value253 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value254 = value253.y * value253.z + value253.x;
                            uint value255 = value253.z * value254 + value253.y;
                            uint value256 = value254 * value255 + value253.z;
                            uint value257 = value255 >> 16u ^ value255;

                            value258 = value256 >> 16u ^ value256;
                            value259 = value257 * value258 + (value254 >> 16u ^ value254);
                            value243 = value258 * value259 + value257;
                        }
                        else
                        {
                            value259 = value242 * value243 + value252;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value259 = value242 * value243 + value241;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        value242 = value259 * value243 + value258;
                    }

                    float product89 = g_noiseParameters1.x * (asfloat((value259 >> 9u) + 0x3f800000u) - 1.0);
                    float sum154 = g_noiseParameters1.x * (asfloat((value243 >> 9u) + 0x3f800000u) - 1.0)
                        + objPosition1.y;
                    float product90 = g_noiseParameters1.x * (asfloat((value242 >> 9u) + 0x3f800000u) - 1.0);
                    float value260;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        value260 = product89;
                    }
                    else
                    {
                        value260 = product90;
                        product90 = product89;
                    }

                    float sum155 = value260 + objPosition1.x;
                    float sum156 = product90 + objPosition1.z;
                    float value261 = 1.0;
                    float value262 = 0.0;
                    float value265 = 0.0;
                    float value266 = g_noiseParameters0.y;
                    int index3 = 0;
                    float value263 = 0.0;
                    float value264 = 0.0;

                    [loop]
                    while (index3 < int(g_octaves))
                    {
                        float product91 = sum155 * value266;
                        float product92 = sum154 * value266;
                        float product93 = sum156 * value266;
                        float product94 = sum155 * value266;
                        float product95 = sum154 * value266;
                        float product96 = sum156 * value266;
                        float sum158, sum162, product105, product106, sum167, sum190, sum192, sum199, product127,
                            sum239, product153, product156, sum242, product158, sum194, sum195, sum226, sum228, sum230,
                            sum196, sum198, sum233, sum236, sum200, sum241, product125, product152, product126, sum201,
                            product155, sum244, sum203, product123, product154, product124, sum187, product157, sum243;
                        float3 sum202, sum245;

                        if (DirectionModes == 0)
                        {
                            float value267 = floor(product91);
                            float value268 = floor(product92);
                            float value269 = floor(product93);
                            float sum157 = product94 - value267;

                            sum158 = product95 - value268;
                            sum203 = product96 - value269;

                            float sum204 = sum203 - 1.0;
                            float sum205 = value267 - floor(value267 * 0.014492754) * 69.0;
                            float sum206 = value268 - floor(value268 * 0.014492754) * 69.0;
                            float sum207 = value269 - floor(value269 * 0.014492754) * 69.0;
                            float sum208 = sum205 + 50.0;
                            float sum209 = sum206 + 161.0;
                            float sum210 = (67.5 >= sum205 ? 1.0 : 0.0) * (sum205 + 1.0) + 50.0;
                            float sum211 = (67.5 >= sum206 ? 1.0 : 0.0) * (sum206 + 1.0) + 161.0;
                            float product128 = sum208 * sum208;
                            float product129 = sum209 * sum209;
                            float product130 = sum210 * sum210;
                            float product131 = sum211 * sum211;
                            float product132 = product129 * product128;
                            float product133 = product129 * product130;
                            float product134 = product131 * product128;
                            float product135 = product131 * product130;
                            float3 ratio9 = rcp(sum207 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum207 ? 1.0 : 0.0) * (sum207 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum212 = frac(ratio9 * product132) - 0.49999;
                            float3 sum213 = frac(ratio9 * product133) - 0.49999;
                            float3 sum214 = frac(ratio9 * product134) - 0.49999;
                            float3 sum215 = frac(ratio9 * product135) - 0.49999;
                            float3 sum216 = frac(ratio10 * product132) - 0.49999;
                            float3 sum217 = frac(ratio10 * product133) - 0.49999;
                            float3 sum218 = frac(ratio10 * product134) - 0.49999;
                            float3 sum219 = frac(ratio10 * product135) - 0.49999;
                            float2 product136 = sum212.xz * sum212.xz;
                            float2 product137 = sum213.xz * sum213.xz;
                            float2 product138 = sum214.xz * sum214.xz;
                            float2 product139 = sum215.xz * sum215.xz;
                            float2 product140 = sum216.xz * sum216.xz;
                            float2 product141 = sum217.xz * sum217.xz;
                            float2 product142 = sum218.xz * sum218.xz;
                            float2 product143 = sum219.xz * sum219.xz;
                            float3 product144 = sum212 * rsqrt(product136.y + (product136.x + sum212.y * sum212.y));
                            float3 product145 = sum213 * rsqrt(product137.y + (product137.x + sum213.y * sum213.y));
                            float3 product147 = sum215 * rsqrt(product139.y + (product139.x + sum215.y * sum215.y));
                            float3 product146 = sum214 * rsqrt(product138.y + (product138.x + sum214.y * sum214.y));
                            float3 product148 = sum216 * rsqrt(product140.y + (product140.x + sum216.y * sum216.y));
                            float3 product149 = sum217 * rsqrt(product141.y + (product141.x + sum217.y * sum217.y));
                            float3 product151 = sum219 * rsqrt(product143.y + (product143.x + sum219.y * sum219.y));
                            float3 product150 = sum218 * rsqrt(product142.y + (product142.x + sum218.y * sum218.y));
                            float sum220 = sum157 - 1.0;
                            float2 sum221 = sum158 + float2(0.0, -1.0);
                            float sum222 = sum203 * product144.z + (sum157 * product144.x + product144.y * sum221.x);
                            float sum223 = sum203 * product146.z + (sum157 * product146.x + product146.y * sum221.y);
                            float sum224 = sum204 * product148.z + (sum157 * product148.x + product148.y * sum221.x);
                            float sum225 = sum204 * product150.z + (sum157 * product150.x + product150.y * sum221.y);

                            sum226 = sum203 * product145.z + (sum220 * product145.x + product145.y * sum221.x) - sum222;

                            float3 sum227 = product145 - product144;

                            sum228 = sum223 - sum222;

                            float3 sum229 = product146 - product144;

                            sum230 = sum224 - sum222;

                            float3 sum231 = product148 - product144;
                            float3 sum232 = product147 - product146;

                            sum233 = sum203 * product147.z + (sum220 * product147.x + product147.y * sum221.y) - sum223
                                - sum226;

                            float3 sum234 = product149 - product148;
                            float sum235 = sum204 * product149.z + (sum220 * product149.x + product149.y * sum221.x)
                                - sum224;

                            sum236 = sum235 - sum226;

                            float3 sum237 = sum234 - sum227;
                            float3 sum238 = product150 - product148;

                            sum239 = sum225 - sum224 - sum228;

                            float3 sum240 = product151 - product150 - sum234 - (sum232 - sum227);

                            sum241 = sum204 * product151.z + (sum220 * product151.x + product151.y * sum221.y) - sum225
                                - sum235 - sum233;
                            product152 = sum157 * sum157;
                            product153 = sum158 * sum158;
                            product154 = sum203 * sum203;
                            product155 = sum157 * product152 * (sum157 * (sum157 * 6.0 - 15.0) + 10.0);
                            product156 = sum158 * product153 * (sum158 * (sum158 * 6.0 - 15.0) + 10.0);
                            product157 = sum203 * product154 * (sum203 * (sum203 * 6.0 - 15.0) + 10.0);
                            sum242 = sum158 * 30.0 - 60.0;
                            sum243 = sum203 * 30.0 - 60.0;
                            sum244 = sum157 * (sum157 * 30.0 - 60.0) + 30.0;
                            sum245 = product157 * (product155 * (product156 * sum240 + sum237) + sum231)
                                + (product156 * lerp(sum229, sum238, product157)
                                + (product155 * lerp(sum227, sum232, product156) + product144));
                            product158 = sum241 * product155;
                        }
                        else
                        {
                            float value270 = floor(product94);
                            float sum159 = value270 - floor(value270 * 0.014492754) * 69.0;
                            float sum160 = sum159 + 50.0;
                            float sum161 = (67.5 >= sum159 ? 1.0 : 0.0) * (sum159 + 1.0) + 50.0;
                            float product97 = sum160 * sum160;
                            float product98 = sum161 * sum161;
                            float value271 = floor(product95);

                            sum162 = product92 - value271;

                            float sum163 = value271 - floor(value271 * 0.014492754) * 69.0;
                            float sum164 = sum163 + 161.0;
                            float sum165 = (67.5 >= sum163 ? 1.0 : 0.0) * (sum163 + 1.0) + 161.0;
                            float product99 = sum164 * sum164;
                            float product100 = sum165 * sum165;
                            float product101 = product99 * product97;
                            float product102 = product99 * product98;
                            float product103 = product100 * product97;
                            float product104 = product100 * product98;
                            float2 sum166 = sum162 + float2(0.0, -1.0);

                            product105 = sum162 * sum162;
                            product106 = sum162 * product105 * (sum162 * (sum162 * 6.0 - 15.0) + 10.0);
                            sum167 = sum162 * 30.0 - 60.0;

                            float value272 = floor(product96);
                            float sum168 = product93 - value272;
                            float sum169 = sum168 - 1.0;
                            float sum170 = value272 - floor(value272 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum170 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum170 ? 1.0 : 0.0) * (sum170 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum171 = frac(ratio7 * product101) - 0.49999;
                            float3 sum172 = frac(ratio7 * product102) - 0.49999;
                            float3 sum173 = frac(ratio7 * product103) - 0.49999;
                            float3 sum174 = frac(ratio7 * product104) - 0.49999;
                            float3 sum175 = frac(ratio8 * product101) - 0.49999;
                            float3 sum176 = frac(ratio8 * product102) - 0.49999;
                            float3 sum177 = frac(ratio8 * product103) - 0.49999;
                            float3 sum178 = frac(ratio8 * product104) - 0.49999;
                            float2 product107 = sum171.xz * sum171.xz;
                            float2 product108 = sum172.xz * sum172.xz;
                            float2 product109 = sum173.xz * sum173.xz;
                            float2 product110 = sum174.xz * sum174.xz;
                            float2 product111 = sum175.xz * sum175.xz;
                            float2 product112 = sum176.xz * sum176.xz;
                            float2 product113 = sum177.xz * sum177.xz;
                            float2 product114 = sum178.xz * sum178.xz;
                            float3 product115 = sum171 * rsqrt(product107.y + (product107.x + sum171.y * sum171.y));
                            float3 product116 = sum172 * rsqrt(product108.y + (product108.x + sum172.y * sum172.y));
                            float3 product118 = sum174 * rsqrt(product110.y + (product110.x + sum174.y * sum174.y));
                            float3 product117 = sum173 * rsqrt(product109.y + (product109.x + sum173.y * sum173.y));
                            float3 product119 = sum175 * rsqrt(product111.y + (product111.x + sum175.y * sum175.y));
                            float3 product120 = sum176 * rsqrt(product112.y + (product112.x + sum176.y * sum176.y));
                            float3 product122 = sum178 * rsqrt(product114.y + (product114.x + sum178.y * sum178.y));
                            float3 product121 = sum177 * rsqrt(product113.y + (product113.x + sum177.y * sum177.y));
                            float3 sum179 = product116 - product115;
                            float3 sum180 = product117 - product115;
                            float3 sum181 = product119 - product115;
                            float3 sum182 = product118 - product117;
                            float3 sum183 = product120 - product119;
                            float3 sum184 = sum183 - sum179;
                            float3 sum185 = product121 - product119;
                            float3 sum186 = product122 - product121 - sum183 - (sum182 - sum179);

                            product123 = sum168 * sum168;
                            product124 = sum168 * product123 * (sum168 * (sum168 * 6.0 - 15.0) + 10.0);
                            sum187 = sum168 * (sum168 * 30.0 - 60.0) + 30.0;

                            float sum188 = product91 - value270;
                            float sum189 = sum188 - 1.0;

                            sum190 = sum168 * product115.z + (sum188 * product115.x + product115.y * sum166.x);

                            float sum191 = sum168 * product117.z + (sum188 * product117.x + product117.y * sum166.y);

                            sum192 = sum169 * product119.z + (sum188 * product119.x + product119.y * sum166.x);

                            float sum193 = sum169 * product121.z + (sum188 * product121.x + product121.y * sum166.y);

                            sum194 = sum168 * product116.z + (sum189 * product116.x + product116.y * sum166.x) - sum190;
                            sum195 = sum191 - sum190;
                            sum196 = sum168 * product118.z + (sum189 * product118.x + product118.y * sum166.y) - sum191
                                - sum194;

                            float sum197 = sum169 * product120.z + (sum189 * product120.x + product120.y * sum166.x)
                                - sum192;

                            sum198 = sum197 - sum194;
                            sum199 = sum193 - sum192 - sum195;
                            sum200 = sum169 * product122.z + (sum189 * product122.x + product122.y * sum166.y) - sum193
                                - sum197 - sum196;
                            product125 = sum188 * sum188;
                            product126 = sum188 * product125 * (sum188 * (sum188 * 6.0 - 15.0) + 10.0);
                            sum201 = sum188 * (sum188 * 30.0 - 60.0) + 30.0;
                            sum202 = product124 * (product126 * (product106 * sum186 + sum184) + sum181)
                                + (product106 * lerp(sum180, sum185, product124)
                                + (product126 * lerp(sum179, sum182, product106) + product115));
                            product127 = sum200 * product126;
                        }

                        float value273;

                        if (DirectionModes == 0)
                        {
                            value273 = dot(float4(sum226, sum233 * product156, product157 * sum236, product157
                                * (sum241 * product156)), (sum244 * product152).xxxx) + sum245.x;
                        }
                        else
                        {
                            value273 = dot(float4(sum194, sum196 * product106, product124 * sum198, product124
                                * (sum200 * product106)), (product125 * sum201).xxxx) + sum202.x;
                        }

                        float value274;

                        if (DirectionModes == 0)
                        {
                            value274 = dot(float4(sum228, sum233 * product155, product157 * sum239, product157
                                * product158), ((sum158 * sum242 + 30.0) * product153).xxxx) + sum245.y;
                        }
                        else
                        {
                            value274 = dot(float4(sum195, product126 * sum196, product124 * sum199, product124
                                * product127), (product105 * (sum162 * sum167 + 30.0)).xxxx) + sum202.y;
                        }

                        float value275;

                        if (DirectionModes == 0)
                        {
                            value275 = dot(float4(sum230, sum236 * product155, product156 * sum239, product156
                                * product158), ((sum203 * sum243 + 30.0) * product154).xxxx) + sum245.z;
                        }
                        else
                        {
                            value275 = dot(float4(sum192 - sum190, product126 * sum198, product106 * sum199, product106
                                * product127), (product123 * sum187).xxxx) + sum202.z;
                        }

                        value262 += value261 * value273 * 1.1547005;
                        value265 += value261;
                        value266 *= g_noiseParameters0.w;
                        index3 += 1;
                        value263 += value261 * value274 * 1.1547005;
                        value264 += value261 * value275 * 1.1547005;
                        value261 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value262 / value265;
                    float value276;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value276 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value276 = ratio11;
                    }

                    float value277;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value277 = ratio11;
                    }
                    else
                    {
                        value277 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value263 / value265;
                    float value278;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value278 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value278 = ratio12;
                    }

                    float value279;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value279 = ratio12;
                    }
                    else
                    {
                        value279 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value264 / value265;
                    float value280;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value280 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value280 = ratio13;
                    }

                    float value281;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 5)
                    {
                        value281 = ratio13;
                    }
                    else
                    {
                        value281 = g_asymmetryInfluence.y;
                    }

                    product159 = ratio11 * value276;
                    product160 = ratio12 * value278;
                    sum129 = ratio13 * value280;

                    float product163 = ratio11 * g_noiseParameters1.z;
                    float product164 = ratio12 * g_noiseParameters1.z;
                    float product165 = ratio13 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 5)
                    {
                        product159 += value282;
                        product160 += value283;
                        sum129 += value284;
                    }

                    float product161 = value277 * product159;
                    float product162 = value279 * product160;

                    value285 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value286 = float3(objPosition1.x + (product161 * g_asymmetryInfluence.x + product163),
                        objPosition1.y + (product162 * g_asymmetryInfluence.x + product164), objPosition1.z
                        + (value281 * sum129 * g_asymmetryInfluence.x + product165));
                }
                else
                {
                    value285 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product159 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product159 = -sum148;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        product159 = normal3.x;
                    }

                    value286 = objPosition1;

                    if (DirectionModes == 0)
                    {
                        sum129 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum129 = -sum150;
                    }

                    if (DirectionModes == 0)
                    {
                        product160 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product160 = -sum149;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        product160 = normal3.y;
                    }
                }

                float dotProduct6 = dot(float4(value286, 1.0),
                    float4(direction7.z, sum246.y, direction6.x, asfloat(sensorDataStaticSample2.x)));
                float dotProduct8 = dot(float4(value286, 1.0),
                    float4(direction7.y, sum246.x, direction6.z, asfloat(sensorDataStaticSample2.z)));
                uint previous5;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous5);
                g_aliveList[previous5] = deadList1;

                float sum247, sum249;

                if (DirectionModes == 2)
                {
                    sum247 = dotProduct6 - sum148;
                    sum249 = dotProduct8 - sum150;
                }

                float dotProduct7;
                float3 value290, direction10;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    dotProduct7 = dot(float4(value286, 1.0),
                        float4(direction7.x, sum246.z, direction6.y, asfloat(sensorDataStaticSample2.y)));

                    if (DirectionModes == 2)
                    {
                        float sum248 = dotProduct7 - sum149;

                        value290 = dot(float3(sum247, sum248, sum249), float3(sum247, sum248, sum249)) < 1e-07 ? 0.0
                            : normalize(float3(sum247, sum248, sum249));
                        direction10 = normalize(value290);
                    }
                }

                float value296;
                float3 direction11;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    float dotProduct9 = dot(float3(product159, product160, sum129),
                        float3(direction7.z, sum246.y, direction6.x));
                    float dotProduct10 = dot(float3(product159, product160, sum129),
                        float3(direction7.x, sum246.z, direction6.y));
                    float dotProduct11 = dot(float3(product159, product160, sum129),
                        float3(direction7.y, sum246.x, direction6.z));

                    direction11 = normalize(float3(dotProduct9, dotProduct10, dotProduct11));
                    value296 = dot(float3(dotProduct9, dotProduct10, dotProduct11),
                        float3(dotProduct9, dotProduct10, dotProduct11));
                }
                else if (DirectionModes == 2)
                {
                    value296 = dot(value290, value290);
                }
                else if (DirectionModes == 6)
                {
                    value296 = dot(float3(-sum148, -sum149, -sum150), float3(-sum148, -sum149, -sum150));
                }

                bool condition3;
                float value298;
                float2 value299;

                if (DirectionModes != 4)
                {
                    condition3 = value296 < 1e-07;

                    float2 value297;
                    float3 direction9;

                    if (DirectionModes == 6)
                    {
                        direction9 = normalize(float3(-sum148, -sum149, -sum150));
                        value297 = direction9.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 5)
                        {
                            value297 = direction11.xy;
                        }
                        else
                        {
                            value297 = direction10.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 5)
                        {
                            value298 = direction11.z;
                        }
                        else
                        {
                            value298 = direction10.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value298 = direction9.x;
                    }

                    value299 = condition3 ? 0.0 : value297;
                }

                float product166, value295;
                float2 sum255;
                float3 direction8;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum250 = min(max(dotProduct6, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum251 = min(max(dotProduct8, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float2 sum252 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                    float value291 = min(sum252.x, max(floor(sum250 * g_atlasDescHM.grid.x), 0.0));
                    float value292 = min(sum252.y, max(floor(sum251 * g_atlasDescHM.grid.y), 0.0));
                    float sum253 = sum250 * g_atlasDescHM.grid.x - value291;
                    float sum254 = sum251 * g_atlasDescHM.grid.y - value292;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value291 + 0.5) * g_atlasDescHM.grid.z, (value292 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value293 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value294 = floor(atlasIndirectHMSample1.x - value293 / g_atlasDescHM.grid.z);
                    float blended7 = lerp((value294 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value294 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum253);
                    float blended8 = lerp((value293 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value293 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum254);
                    float atlasTilesHMX1;
                    float2 blended9;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended7, blended8));

                        sum255 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product166 = sum255.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended9 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended7 / g_atlasDescHM.tex.x + 0.5));
                            direction8 = normalize(float3(product166, 1.0, sum255.y));
                        }
                    }
                    else
                    {
                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler, float4(float2(blended7, blended8), 0.0, 0.0)).x;
                    }

                    if (StickToTerrain)
                    {
                        if (DirectionModes == 4)
                        {
                            atlasTilesHMX1 = lerp(blended9.y, blended9.x, frac(blended8 / g_atlasDescHM.tex.y + 0.5));
                        }

                        dotProduct7 = atlasTilesHMX1 + g_terrainOffset;
                    }
                    else
                    {
                        value295 = rsqrt(dot(float3(-sum255.x, 1.0, sum255.y), float3(product166, 1.0, sum255.y)));
                    }
                }

                float value300;

                if (DirectionModes != 4)
                {
                    value300 = value299.y;
                }
                else if (StickToTerrain)
                {
                    value300 = direction8.y;
                }
                else
                {
                    value300 = value295 * 1.0;
                }

                float value301;

                if (DirectionModes != 4)
                {
                    value301 = value299.x;
                }
                else if (StickToTerrain)
                {
                    value301 = direction8.z;
                }
                else
                {
                    value301 = value295 * product166;
                }

                float value302;

                if (DirectionModes != 4)
                {
                    value302 = condition3 ? 0.0 : value298;
                }
                else if (StickToTerrain)
                {
                    value302 = direction8.x;
                }
                else
                {
                    value302 = value295 * sum255.y;
                }

                float product174, value303, value319, product176, product175;
                uint value312;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value287 + 48u);

                    value303 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value304 = value194 * 0x2c9277b5u + 0xac564b05u;
                    uint value305 = (value304 ^ value304 >> (value304 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value306 = value305 ^ value305 >> 22u;
                    float particleCurvesX4 = asfloat((value306 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended10 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX4);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended10 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value303 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product167 = value285 * blended10;
                    uint value307 = (g_syncVelocityAndInertia ? value194 : value306) * 0x2c9277b5u + 0xac564b05u;
                    uint value308 = (value307 ^ value307 >> (value307 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value309 = value308 >> 22u;
                    uint value310 = value306 * 0x2c9277b5u + 0xac564b05u;
                    uint value311 = (value310 ^ value310 >> (value310 >> 28u) + 4u) * 0x108ef2d9u;

                    value312 = value311 ^ value311 >> 22u;

                    float3 product168 = direction6
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value308 ^ value309) >> 9u) + 0x3f800000u) - 1.0));
                    float product169 = value301 * product167;
                    float product170 = value300 * product167;
                    float value313;

                    if (DirectionModes != 6)
                    {
                        value313 = product170;
                    }
                    else
                    {
                        value313 = product169;
                    }

                    float product171 = value302 * product167;
                    float value314;

                    if (DirectionModes != 2 && DirectionModes != 6 && (DirectionModes != 4 || !StickToTerrain))
                    {
                        value314 = product169;
                    }
                    else
                    {
                        value314 = product171;

                        if (DirectionModes == 2 || DirectionModes == 4)
                        {
                            product171 = product169;
                        }
                        else
                        {
                            product171 = product170;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value315 = value312 * 0x2c9277b5u + 0xac564b05u;
                        uint value316 = (value315 ^ value315 >> (value315 >> 28u) + 4u) * 0x108ef2d9u;

                        value312 = value316 ^ value316 >> 22u;

                        float sum256 = asfloat((value312 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product172 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum256;

                        dotProduct6 += product172.x;
                        dotProduct8 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum256;
                        dotProduct7 += product172.y;
                    }

                    value319 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product174 = value314 + product168.x;
                    product176 = product171 + product168.z;
                    product175 = value313 + product168.y;
                }
                else
                {
                    uint value317 = value194 * 0x2c9277b5u + 0xac564b05u;
                    uint value318 = (value317 ^ value317 >> (value317 >> 28u) + 4u) * 0x108ef2d9u;

                    value312 = value318 ^ value318 >> 22u;

                    float particleCurvesX5 = asfloat((value312 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended11 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX5);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended11 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product173 = value285 * blended11;

                    product174 = product173 * value301;
                    product175 = product173 * value300;
                    product176 = product173 * value302;
                    value319 = 1.0;
                    value303 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        float next1 = product176;

                        if (DirectionModes == 2 || DirectionModes == 4)
                        {
                            product176 = product174;
                        }
                        else
                        {
                            product176 = product175;
                            product175 = product174;
                        }

                        product174 = next1;
                    }
                }

                uint value320 = value312 * 0x2c9277b5u + 0xac564b05u;
                uint value321 = (value320 ^ value320 >> (value320 >> 28u) + 4u) * 0x108ef2d9u;
                uint index4 = value321 ^ value321 >> 22u;
                float particleCurvesX6 = asfloat((index4 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended12 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX6);

                if (g_useEmitterLifetimeCurve)
                {
                    blended12 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value303 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                uint value322 = uint(min(blended12, 100.0) * 40.95);

                g_particles.Store3(value324.x, uint3(asuint(dotProduct6), asuint(dotProduct7), asuint(dotProduct8)));
                g_particles.Store3(value324.z, uint3(asuint(product174), asuint(product175), asuint(product176)));
                g_particles.Store(value324.y, (value322 << 20)
                    | (uint(min(float(value322) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                if (g_useEmitterSizeCurve)
                {
                    value319 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value303 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }

                uint value325 = g_syncVelocityAndSize ? value194 : value312;
                uint index5 = 0u;

                [loop]
                while (index5 < g_behaviourFieldsCount)
                {
                    uint value326 = uint(g_behaviourFields[index5].w);
                    bool condition5 = value326 == g_fieldOffsets[1].z;
                    uint value327 = (condition4 && condition5 ? value325 : index4) * 0x2c9277b5u + 0xac564b05u;
                    uint value328 = (value327 ^ value327 >> (value327 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX7 = asfloat(((value328 ^ value328 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index5].z), 0.0).x;
                    }

                    g_particles.Store(value323 + value326,
                        asuint((condition5 ? value319 : 1.0)
                        * lerp(g_behaviourFields[index5].x, g_behaviourFields[index5].y, particleCurvesX7)));

                    uint value329 = index4 * 0x2c9277b5u + 0xac564b05u;
                    uint value330 = (value329 ^ value329 >> (value329 >> 28u) + 4u) * 0x108ef2d9u;

                    index5 += 1u;
                    index4 = value330 ^ value330 >> 22u;
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value332 = (index4 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value331 = index4 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value333 = value332.x * value332.y + value331.x;
                    uint value334 = value332.y * value333 + value332.x;
                    uint value335 = value333 * value334 + value332.y;
                    uint value336 = value334 >> 16u ^ value334;
                    uint value337 = value335 >> 16u ^ value335;
                    uint value338 = value336 * value337 + (value333 >> 16u ^ value333);
                    uint value339 = value337 * value338 + value336;
                    uint value340 = value338 >> 9u;
                    uint value341 = value339 >> 9u;
                    uint value342 = value338 * value339 + value337 >> 9u;
                    float3 value343 = g_randomAxis
                        ? float3(asfloat(value340 + 0x3f800000u) - 1.0, asfloat(value341 + 0x3f800000u) - 1.0,
                        asfloat(value342 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value344 = (value331.y ^ value331.y >> (value331.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value345 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value346 = (value344 ^ value344 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value347 = (value346 ^ value346 >> (value346 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum257 = asfloat(((value347 ^ value347 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended13 = lerp(g_fromAngleModifier, g_toAngleModifier, sum257);
                    uint3 value348 = f32tof16(dot(value343, value343) < 1e-07 ? 0.5 : normalize(value343) * 0.5 + 0.5);
                    uint2 value349 = value348.xy << uint2(17u, 6u);

                    g_particles.Store2(value323 + g_fieldOffsets[0].w,
                        uint2(((value349.y & 0x1ffc00u & 0x1fffffu) | (value349.x & 0xffe00000u))
                        + (value348.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended13 : lerp(value345.x, value345.y, sum257))));
                }

                float4 value352;

                if (g_fieldOffsets[2].z != 0u)
                {
                    float normal4 = g_meshSamplesStatic[value191].normal.w;

                    g_particles.Store3(value323 + g_fieldOffsets[2].z,
                        uint3(asuint(dot(float4(objPosition1, 1.0),
                        float4(direction7.z, sum246.y, direction6.x, asfloat(sensorDataStaticSample2.x)))),
                        asuint(dot(float4(objPosition1, 1.0),
                        float4(direction7.x, sum246.z, direction6.y, asfloat(sensorDataStaticSample2.y)))),
                        asuint(dot(float4(objPosition1, 1.0),
                        float4(direction7.y, sum246.x, direction6.z, asfloat(sensorDataStaticSample2.z))))));

                    float product177 = float(asuint(normal4) >> 24u) * g_colorModifier.x;
                    float2 value350 = float2(asuint(normal4) >> uint2(16u, 8u) & 255u);
                    uint value351 = asuint(normal4) & 255u;

                    value352 = g_injectAlbedoColor
                        ? float4(product177 * 0.003921569, value350 * g_colorModifier.yz * 0.003921569, float(value351)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value352 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value323 + g_fieldOffsets[3].y,
                        uint3(asuint(dotProduct6), asuint(dotProduct7), asuint(dotProduct8)));
                }

                if (g_useEmitterGradient)
                {
                    value352 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(value303, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value353 = uint4(value352 * 255.0);

                    g_particles.Store(value323 + g_fieldOffsets[2].w, (value353.w & 255u)
                        | (((value353.x << 24) | ((((value353.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value353.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value354 = f32tof16(normalize(float3(product174, product175, product176)) * 0.5 + 0.5);
                    uint2 value355 = value354.xy << uint2(17u, 6u);

                    g_particles.Store(value323 + g_fieldOffsets[3].z,
                        ((value355.y & 0x1ffc00u & 0x1fffffu) | (value355.x & 0xffe00000u))
                        + (value354.z >> 5u & 1023u));
                }
            }
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform uint AllowTinySpawn, uniform int DirectionModes,
    uniform bool LocalSpaceParticles, uniform bool StickToTerrain)
{
    if (AllowTinySpawn == 0)
    {
        uint value = (g_systemGpuId << 5) | 8u;
        uint previous;

        g_counters.InterlockedAdd(value, 0xffffffffu, previous);

        if (g_particleBufferCapacity < previous || previous == 0u)
        {
            g_counters.InterlockedAdd(value, 1u);
        }
        else
        {
            uint value1 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
            uint deadList = g_deadList[previous + 0xffffffffu];
            uint value2 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value4 = (value2 ^ value2 >> (value2 >> 28u) + 4u) * 0x108ef2d9u;
            uint value5 = ((value4 ^ value4 >> 22u) + deadList) * 0x2c9277b5u + 0xac564b05u;
            uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
            uint value7 = value6 ^ value6 >> 22u;
            uint value8 = uint(float(uint(g_particleTime)) * 10024.0 + float(value7)) * 0x2c9277b5u + 0xac564b05u;
            uint value9 = (value8 ^ value8 >> (value8 >> 28u) + 4u) * 0x108ef2d9u;
            uint value10 = value9 >> 22u;
            uint value11 = uint(float(value1) * (asfloat(((value9 ^ value10) >> 9u) + 0x3f800000u) - 1.0));
            float3 objPosition = g_meshSamplesStatic[value11].objPosition.xyz;
            float normal2 = g_meshSamplesStatic[value11].normal.w;
            uint value12 = value7 * 0x2c9277b5u + 0xac564b05u;
            uint value13 = (value12 ^ value12 >> (value12 >> 28u) + 4u) * 0x108ef2d9u;
            uint value14 = value13 ^ value13 >> 22u;
            uint value34 = value14 * 0x2c9277b5u + 0xac564b05u;
            uint value42 = (value34 ^ value34 >> (value34 >> 28u) + 4u) * 0x108ef2d9u;
            uint value43 = value42 ^ value42 >> 22u;
            uint value45 = value43 * 0x2c9277b5u + 0xac564b05u;
            uint value53 = (value45 ^ value45 >> (value45 >> 28u) + 4u) * 0x108ef2d9u;
            uint value54 = value53 ^ value53 >> 22u;
            uint value121 = value54 * 0x2c9277b5u + 0xac564b05u;
            uint value122 = (value121 ^ value121 >> (value121 >> 28u) + 4u) * 0x108ef2d9u;
            uint value123 = value122 ^ value122 >> 22u;
            uint value124;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11)
            {
                value124 = g_syncVelocityAndInertia ? value14 : value43;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value124 = g_syncVelocityAndInertia ? value54 : value123;
            }
            else
            {
                value124 = g_syncVelocityAndInertia ? value43 : value54;
            }

            uint value125 = value124 * 0x2c9277b5u + 0xac564b05u;
            uint value126 = (value125 ^ value125 >> (value125 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product79 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value126 ^ value126 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value129 = value123 * 0x2c9277b5u + 0xac564b05u;
            uint value130 = (value129 ^ value129 >> (value129 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value130 ^ value130 >> 22u;
            uint value138 = deadList * g_particleStride;
            uint3 value139 = value138 + g_fieldOffsets[0].xyz;
            float particleCurvesX2;

            if (g_useEmitterSizeCurve)
            {
                particleCurvesX2 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
            }
            else
            {
                particleCurvesX2 = 1.0;
            }

            bool condition = g_syncLifetimeAndSize || g_syncVelocityAndSize;
            bool condition2 = 0u < g_fieldOffsets[2].w;
            float sum8, sum17, sum18, sum16, sum9, sum7;
            uint value24;
            uint3 value3;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value3 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value15 = value3.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value16 = value15.y * value15.z + value15.x;
                uint value17 = value15.z * value16 + value15.y;
                uint value18 = value16 * value17 + value15.z;
                uint value19 = value17 >> 16u ^ value17;
                uint value20 = value18 >> 16u ^ value18;
                uint value21 = value19 * value20 + (value16 >> 16u ^ value16);
                uint value22 = value20 * value21 + value19;
                float sum1 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
                float sum2 = asfloat((value22 >> 9u) + 0x3f800000u) - 1.0;
                float sum3 = asfloat((value21 * value22 + value20 >> 9u) + 0x3f800000u) - 1.0;
                uint value23 = (value15.w ^ value15.w >> (value15.w >> 28u) + 4u) * 0x108ef2d9u;

                value24 = value23 ^ value23 >> 22u;

                uint2 value25 = (value24 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value26 = value25.x * value25.y + (value24 * 0x19660du + 0x3c6ef35fu);
                uint value27 = value25.y * value26 + value25.x;
                uint value28 = value26 * value27 + value25.y;
                uint value29 = value27 >> 16u ^ value27;
                uint value30 = value28 >> 16u ^ value28;
                uint value31 = value29 * value30 + (value26 >> 16u ^ value26);
                uint value32 = value30 * value31 + value29;
                float sum4 = asfloat((value31 >> 9u) + 0x3f800000u) - 1.5;
                float sum5 = asfloat((value32 >> 9u) + 0x3f800000u) - 1.5;
                float sum6 = asfloat((value31 * value32 + value30 >> 9u) + 0x3f800000u) - 1.5;

                sum7 = sum1 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum8 = sum2 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum9 = sum3 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                uint2 value44 = (value43 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value46 = value44.x * value44.y + (value43 * 0x19660du + 0x3c6ef35fu);
                uint value47 = value44.y * value46 + value44.x;
                uint value48 = value46 * value47 + value44.y;
                uint value49 = value47 >> 16u ^ value47;
                uint value50 = value48 >> 16u ^ value48;
                uint value51 = value49 * value50 + (value46 >> 16u ^ value46);
                uint value52 = value50 * value51 + value49;

                sum16 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.5;
                sum17 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.5;
                sum18 = asfloat((value51 * value52 + value50 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum10, sum13, sum127, sum11, sum12, sum, sum14, sum15;
            float2 normal1;
            uint value133;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value33 = (value14 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value35 = value33.x * value33.y + (value14 * 0x19660du + 0x3c6ef35fu);
                uint value36 = value33.y * value35 + value33.x;
                uint value37 = value35 * value36 + value33.y;
                uint value38 = value36 >> 16u ^ value36;
                uint value39 = value37 >> 16u ^ value37;
                uint value40 = value38 * value39 + (value35 >> 16u ^ value35);
                uint value41 = value39 * value40 + value38;

                sum10 = asfloat((value40 >> 9u) + 0x3f800000u) - 1.0;
                sum11 = asfloat((value41 >> 9u) + 0x3f800000u) - 1.0;
                sum12 = asfloat((value40 * value41 + value39 >> 9u) + 0x3f800000u) - 1.0;

                uint value131 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value132 = (value131 ^ value131 >> (value131 >> 28u) + 4u) * 0x108ef2d9u;

                value133 = value132 ^ value132 >> 22u;
                sum127 = asfloat((value133 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum13 = sum10 * 2.0 - 1.0;
                    sum14 = sum11 * 2.0 - 1.0;
                    sum15 = sum12 * 2.0 - 1.0;
                }
            }
            else
            {
                value54 = value43;

                if (DirectionModes == 11)
                {
                    normal1 = g_meshSamplesStatic[value11].normal.xy;
                    sum = 1.0 - dot(normal1, normal1);
                }
            }

            float sum19, sum22, value55, sum123, sum20, sum21, sum23, sum24;

            if (DirectionModes != 3)
            {
                sum123 = asfloat((value123 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum19 = sum10 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0)) + sum7;
                    sum20 = sum11 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum17 ? 1 : 0) + (sum17 < 0.0 ? -1 : 0)) + sum8;
                    sum21 = sum12 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum18 ? 1 : 0) + (sum18 < 0.0 ? -1 : 0)) + sum9;

                    uint value134 = value133 * 0x2c9277b5u + 0xac564b05u;
                    uint value135 = (value134 ^ value134 >> (value134 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value135 ^ value135 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum22 = objPosition.x - sum19;
                        sum23 = objPosition.y - sum20;
                        sum24 = objPosition.z - sum21;
                        value55 = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
                    }
                }
            }
            else
            {
                value55 = dot(float3(sum13, sum14, sum15), float3(sum13, sum14, sum15));
            }

            float3 value56;

            if (DirectionModes == 1)
            {
                value56 = normalize(float3(sum22, sum23, sum24));
            }
            else if (DirectionModes == 3)
            {
                value56 = normalize(float3(sum13, sum14, sum15));
            }

            float3 value57;

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                value57 = value55 < 1e-07 ? 0.0 : value56;
                normal1 = value57.xy;
                sum = value57.z;
            }

            float product70, value107, product71;
            float3 value108;

            if (g_asymmetryEnabled)
            {
                float value104, value106, value105;
                uint value81, value63, value80, value65, value64;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value58 = value3 * 0x19660du + 0x3c6ef35fu;
                    uint value59 = value58.y * value58.z + value58.x;
                    uint value60 = value58.z * value59 + value58.y;
                    uint value61 = value59 * value60 + value58.z;
                    uint value62 = value60 >> 16u ^ value60;

                    value63 = value61 >> 16u ^ value61;
                    value64 = value62 * value63 + (value59 >> 16u ^ value59);
                    value65 = value63 * value64 + value62;
                }
                else
                {
                    uint value74;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value66 = value24 * 0x2c9277b5u + 0xac564b05u;
                        uint value67 = (value66 ^ value66 >> (value66 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value68 = value67 ^ value67 >> 22u;
                        uint2 value69 = (value68 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value70 = value69.x * value69.y + (value68 * 0x19660du + 0x3c6ef35fu);
                        uint value71 = value69.y * value70 + value69.x;
                        uint value72 = value70 * value71 + value69.y;
                        uint value73 = value71 >> 16u ^ value71;

                        value74 = value72 >> 16u ^ value72;
                        value64 = value73 * value74 + (value70 >> 16u ^ value70);
                        value65 = value74 * value64 + value73;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value104 = value57.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value104 = normal1.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value104 = -sum19;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value105 = value57.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        value105 = normal1.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value105 = -sum20;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value106 = value57.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value106 = sum;
                    }
                    else if (DirectionModes == 5)
                    {
                        value106 = -sum21;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        uint3 value75 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value76 = value75.y * value75.z + value75.x;
                        uint value77 = value75.z * value76 + value75.y;
                        uint value78 = value76 * value77 + value75.z;
                        uint value79 = value77 >> 16u ^ value77;

                        value80 = value78 >> 16u ^ value78;
                        value81 = value79 * value80 + (value76 >> 16u ^ value76);
                        value65 = value80 * value81 + value79;
                    }
                    else
                    {
                        value81 = value64 * value65 + value74;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value81 = value64 * value65 + value63;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                {
                    value64 = value81 * value65 + value80;
                }

                float product = g_noiseParameters1.x * (asfloat((value81 >> 9u) + 0x3f800000u) - 1.0);
                float sum25 = g_noiseParameters1.x * (asfloat((value65 >> 9u) + 0x3f800000u) - 1.0) + objPosition.y;
                float product1 = g_noiseParameters1.x * (asfloat((value64 >> 9u) + 0x3f800000u) - 1.0);
                float value82;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                {
                    value82 = product;
                }
                else
                {
                    value82 = product1;
                    product1 = product;
                }

                float sum26 = value82 + objPosition.x;
                float sum27 = product1 + objPosition.z;
                float value83 = 1.0;
                float value84 = 0.0;
                float value86 = 0.0;
                float value88 = g_noiseParameters0.y;
                int index = 0;
                float value87 = 0.0;
                float value85 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product2 = sum26 * value88;
                    float product3 = sum25 * value88;
                    float product4 = sum27 * value88;
                    float product5 = sum26 * value88;
                    float product6 = sum25 * value88;
                    float product7 = sum27 * value88;
                    float sum29, sum33, product36, product17, sum38, sum70, product38, sum110, product63, product67,
                        sum113, product69, sum65, sum66, sum97, sum99, sum101, sum67, sum69, sum104, sum107, sum71,
                        sum112, product16, product64, product37, sum72, product68, sum114, sum61, sum63, sum74,
                        product34, product65, product35, sum58, product66, sum115;
                    float3 sum73, sum116;

                    if (DirectionModes == 0)
                    {
                        float value89 = floor(product2);
                        float value90 = floor(product3);
                        float value91 = floor(product4);
                        float sum28 = product5 - value89;

                        sum29 = product6 - value90;
                        sum74 = product7 - value91;

                        float sum75 = sum74 - 1.0;
                        float sum76 = value89 - floor(value89 * 0.014492754) * 69.0;
                        float sum77 = value90 - floor(value90 * 0.014492754) * 69.0;
                        float sum78 = value91 - floor(value91 * 0.014492754) * 69.0;
                        float sum79 = sum76 + 50.0;
                        float sum80 = sum77 + 161.0;
                        float sum81 = (67.5 >= sum76 ? 1.0 : 0.0) * (sum76 + 1.0) + 50.0;
                        float sum82 = (67.5 >= sum77 ? 1.0 : 0.0) * (sum77 + 1.0) + 161.0;
                        float product39 = sum79 * sum79;
                        float product40 = sum80 * sum80;
                        float product41 = sum81 * sum81;
                        float product42 = sum82 * sum82;
                        float product43 = product40 * product39;
                        float product44 = product40 * product41;
                        float product45 = product42 * product39;
                        float product46 = product42 * product41;
                        float3 ratio2 = rcp(sum78 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio3 = rcp((67.5 >= sum78 ? 1.0 : 0.0) * (sum78 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum83 = frac(ratio2 * product43) - 0.49999;
                        float3 sum84 = frac(ratio2 * product44) - 0.49999;
                        float3 sum85 = frac(ratio2 * product45) - 0.49999;
                        float3 sum86 = frac(ratio2 * product46) - 0.49999;
                        float3 sum87 = frac(ratio3 * product43) - 0.49999;
                        float3 sum88 = frac(ratio3 * product44) - 0.49999;
                        float3 sum89 = frac(ratio3 * product45) - 0.49999;
                        float3 sum90 = frac(ratio3 * product46) - 0.49999;
                        float2 product47 = sum83.xz * sum83.xz;
                        float2 product48 = sum84.xz * sum84.xz;
                        float2 product49 = sum85.xz * sum85.xz;
                        float2 product50 = sum86.xz * sum86.xz;
                        float2 product51 = sum87.xz * sum87.xz;
                        float2 product52 = sum88.xz * sum88.xz;
                        float2 product53 = sum89.xz * sum89.xz;
                        float2 product54 = sum90.xz * sum90.xz;
                        float3 product55 = sum83 * rsqrt(product47.y + (product47.x + sum83.y * sum83.y));
                        float3 product56 = sum84 * rsqrt(product48.y + (product48.x + sum84.y * sum84.y));
                        float3 product58 = sum86 * rsqrt(product50.y + (product50.x + sum86.y * sum86.y));
                        float3 product57 = sum85 * rsqrt(product49.y + (product49.x + sum85.y * sum85.y));
                        float3 product59 = sum87 * rsqrt(product51.y + (product51.x + sum87.y * sum87.y));
                        float3 product60 = sum88 * rsqrt(product52.y + (product52.x + sum88.y * sum88.y));
                        float3 product62 = sum90 * rsqrt(product54.y + (product54.x + sum90.y * sum90.y));
                        float3 product61 = sum89 * rsqrt(product53.y + (product53.x + sum89.y * sum89.y));
                        float sum91 = sum28 - 1.0;
                        float2 sum92 = sum29 + float2(0.0, -1.0);
                        float sum93 = sum74 * product55.z + (sum28 * product55.x + product55.y * sum92.x);
                        float sum94 = sum74 * product57.z + (sum28 * product57.x + product57.y * sum92.y);
                        float sum95 = sum75 * product59.z + (sum28 * product59.x + product59.y * sum92.x);
                        float sum96 = sum75 * product61.z + (sum28 * product61.x + product61.y * sum92.y);

                        sum97 = sum74 * product56.z + (sum91 * product56.x + product56.y * sum92.x) - sum93;

                        float3 sum98 = product56 - product55;

                        sum99 = sum94 - sum93;

                        float3 sum100 = product57 - product55;

                        sum101 = sum95 - sum93;

                        float3 sum102 = product59 - product55;
                        float3 sum103 = product58 - product57;

                        sum104 = sum74 * product58.z + (sum91 * product58.x + product58.y * sum92.y) - sum94 - sum97;

                        float3 sum105 = product60 - product59;
                        float sum106 = sum75 * product60.z + (sum91 * product60.x + product60.y * sum92.x) - sum95;

                        sum107 = sum106 - sum97;

                        float3 sum108 = sum105 - sum98;
                        float3 sum109 = product61 - product59;

                        sum110 = sum96 - sum95 - sum99;

                        float3 sum111 = product62 - product61 - sum105 - (sum103 - sum98);

                        sum112 = sum75 * product62.z + (sum91 * product62.x + product62.y * sum92.y) - sum96 - sum106
                            - sum104;
                        product63 = sum28 * sum28;
                        product64 = sum29 * sum29;
                        product65 = sum74 * sum74;
                        product66 = sum28 * product63 * (sum28 * (sum28 * 6.0 - 15.0) + 10.0);
                        product67 = sum29 * product64 * (sum29 * (sum29 * 6.0 - 15.0) + 10.0);
                        product68 = sum74 * product65 * (sum74 * (sum74 * 6.0 - 15.0) + 10.0);
                        sum113 = sum29 * 30.0 - 60.0;
                        sum114 = sum74 * 30.0 - 60.0;
                        sum115 = sum28 * (sum28 * 30.0 - 60.0) + 30.0;
                        sum116 = product68 * (product66 * (product67 * sum111 + sum108) + sum102)
                            + (product67 * lerp(sum100, sum109, product68)
                            + (product66 * lerp(sum98, sum103, product67) + product55));
                        product69 = sum112 * product66;
                    }
                    else
                    {
                        float value92 = floor(product5);
                        float sum30 = value92 - floor(value92 * 0.014492754) * 69.0;
                        float sum31 = sum30 + 50.0;
                        float sum32 = (67.5 >= sum30 ? 1.0 : 0.0) * (sum30 + 1.0) + 50.0;
                        float product8 = sum31 * sum31;
                        float product9 = sum32 * sum32;
                        float value93 = floor(product6);

                        sum33 = product3 - value93;

                        float sum34 = value93 - floor(value93 * 0.014492754) * 69.0;
                        float sum35 = sum34 + 161.0;
                        float sum36 = (67.5 >= sum34 ? 1.0 : 0.0) * (sum34 + 1.0) + 161.0;
                        float product10 = sum35 * sum35;
                        float product11 = sum36 * sum36;
                        float product12 = product10 * product8;
                        float product13 = product10 * product9;
                        float product14 = product11 * product8;
                        float product15 = product11 * product9;
                        float2 sum37 = sum33 + float2(0.0, -1.0);

                        product16 = sum33 * sum33;
                        product17 = sum33 * product16 * (sum33 * (sum33 * 6.0 - 15.0) + 10.0);
                        sum38 = sum33 * 30.0 - 60.0;

                        float value94 = floor(product7);
                        float sum39 = product4 - value94;
                        float sum40 = sum39 - 1.0;
                        float sum41 = value94 - floor(value94 * 0.014492754) * 69.0;
                        float3 ratio = rcp(sum41 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio1 = rcp((67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum42 = frac(ratio * product12) - 0.49999;
                        float3 sum43 = frac(ratio * product13) - 0.49999;
                        float3 sum44 = frac(ratio * product14) - 0.49999;
                        float3 sum45 = frac(ratio * product15) - 0.49999;
                        float3 sum46 = frac(ratio1 * product12) - 0.49999;
                        float3 sum47 = frac(ratio1 * product13) - 0.49999;
                        float3 sum48 = frac(ratio1 * product14) - 0.49999;
                        float3 sum49 = frac(ratio1 * product15) - 0.49999;
                        float2 product18 = sum42.xz * sum42.xz;
                        float2 product19 = sum43.xz * sum43.xz;
                        float2 product20 = sum44.xz * sum44.xz;
                        float2 product21 = sum45.xz * sum45.xz;
                        float2 product22 = sum46.xz * sum46.xz;
                        float2 product23 = sum47.xz * sum47.xz;
                        float2 product24 = sum48.xz * sum48.xz;
                        float2 product25 = sum49.xz * sum49.xz;
                        float3 product26 = sum42 * rsqrt(product18.y + (product18.x + sum42.y * sum42.y));
                        float3 product27 = sum43 * rsqrt(product19.y + (product19.x + sum43.y * sum43.y));
                        float3 product29 = sum45 * rsqrt(product21.y + (product21.x + sum45.y * sum45.y));
                        float3 product28 = sum44 * rsqrt(product20.y + (product20.x + sum44.y * sum44.y));
                        float3 product30 = sum46 * rsqrt(product22.y + (product22.x + sum46.y * sum46.y));
                        float3 product31 = sum47 * rsqrt(product23.y + (product23.x + sum47.y * sum47.y));
                        float3 product33 = sum49 * rsqrt(product25.y + (product25.x + sum49.y * sum49.y));
                        float3 product32 = sum48 * rsqrt(product24.y + (product24.x + sum48.y * sum48.y));
                        float3 sum50 = product27 - product26;
                        float3 sum51 = product28 - product26;
                        float3 sum52 = product30 - product26;
                        float3 sum53 = product29 - product28;
                        float3 sum54 = product31 - product30;
                        float3 sum55 = sum54 - sum50;
                        float3 sum56 = product32 - product30;
                        float3 sum57 = product33 - product32 - sum54 - (sum53 - sum50);

                        product34 = sum39 * sum39;
                        product35 = sum39 * product34 * (sum39 * (sum39 * 6.0 - 15.0) + 10.0);
                        sum58 = sum39 * (sum39 * 30.0 - 60.0) + 30.0;

                        float sum59 = product2 - value92;
                        float sum60 = sum59 - 1.0;

                        sum61 = sum39 * product26.z + (sum59 * product26.x + product26.y * sum37.x);

                        float sum62 = sum39 * product28.z + (sum59 * product28.x + product28.y * sum37.y);

                        sum63 = sum40 * product30.z + (sum59 * product30.x + product30.y * sum37.x);

                        float sum64 = sum40 * product32.z + (sum59 * product32.x + product32.y * sum37.y);

                        sum65 = sum39 * product27.z + (sum60 * product27.x + product27.y * sum37.x) - sum61;
                        sum66 = sum62 - sum61;
                        sum67 = sum39 * product29.z + (sum60 * product29.x + product29.y * sum37.y) - sum62 - sum65;

                        float sum68 = sum40 * product31.z + (sum60 * product31.x + product31.y * sum37.x) - sum63;

                        sum69 = sum68 - sum65;
                        sum70 = sum64 - sum63 - sum66;
                        sum71 = sum40 * product33.z + (sum60 * product33.x + product33.y * sum37.y) - sum64 - sum68
                            - sum67;
                        product36 = sum59 * sum59;
                        product37 = sum59 * product36 * (sum59 * (sum59 * 6.0 - 15.0) + 10.0);
                        sum72 = sum59 * (sum59 * 30.0 - 60.0) + 30.0;
                        sum73 = product35 * (product37 * (product17 * sum57 + sum55) + sum52)
                            + (product17 * lerp(sum51, sum56, product35)
                            + (product37 * lerp(sum50, sum53, product17) + product26));
                        product38 = sum71 * product37;
                    }

                    float value95;

                    if (DirectionModes == 0)
                    {
                        value95 = dot(float4(sum97, sum104 * product67, product68 * sum107, product68
                            * (sum112 * product67)), (product63 * sum115).xxxx) + sum116.x;
                    }
                    else
                    {
                        value95 = sum73.x + dot(float4(sum65, sum67 * product17, product35 * sum69, product35
                            * (sum71 * product17)), (sum72 * product36).xxxx);
                    }

                    float value96;

                    if (DirectionModes == 0)
                    {
                        value96 = dot(float4(sum99, product66 * sum104, product68 * sum110, product68 * product69),
                            (product64 * (sum29 * sum113 + 30.0)).xxxx) + sum116.y;
                    }
                    else
                    {
                        value96 = dot(float4(sum66, sum67 * product37, product35 * sum70, product35 * product38),
                            ((sum33 * sum38 + 30.0) * product16).xxxx) + sum73.y;
                    }

                    float value97;

                    if (DirectionModes == 0)
                    {
                        value97 = dot(float4(sum101, product66 * sum107, product67 * sum110, product67 * product69),
                            (product65 * (sum74 * sum114 + 30.0)).xxxx) + sum116.z;
                    }
                    else
                    {
                        value97 = dot(float4(sum63 - sum61, product37 * sum69, product17 * sum70, product17
                            * product38), (sum58 * product34).xxxx) + sum73.z;
                    }

                    value84 += value83;
                    value86 += value83 * value96 * 1.1547005;
                    value88 *= g_noiseParameters0.w;
                    index += 1;
                    value87 += value83 * value97 * 1.1547005;
                    value85 += value83 * value95 * 1.1547005;
                    value83 *= g_noiseParameters0.z;
                }

                float ratio4 = value85 / value84;
                float value98;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value98 = g_asymmetryInfluence.y;
                }
                else
                {
                    value98 = ratio4;
                }

                float value99;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value99 = ratio4;
                }
                else
                {
                    value99 = g_asymmetryInfluence.y;
                }

                float ratio5 = value86 / value84;
                float value100;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value100 = g_asymmetryInfluence.y;
                }
                else
                {
                    value100 = ratio5;
                }

                float value101;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value101 = ratio5;
                }
                else
                {
                    value101 = g_asymmetryInfluence.y;
                }

                float ratio6 = value87 / value84;
                float value102;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value102 = g_asymmetryInfluence.y;
                }
                else
                {
                    value102 = ratio6;
                }

                float value103;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value103 = ratio6;
                }
                else
                {
                    value103 = g_asymmetryInfluence.y;
                }

                product70 = ratio4 * value98;
                product71 = ratio5 * value100;
                sum = ratio6 * value102;

                float product74 = ratio4 * g_noiseParameters1.z;
                float product75 = ratio5 * g_noiseParameters1.z;
                float product76 = ratio6 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 5)
                {
                    product70 += value104;
                    product71 += value105;
                    sum += value106;
                }

                float product72 = value99 * product70;
                float product73 = value101 * product71;

                value107 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value108 = float3(objPosition.x + (product72 * g_asymmetryInfluence.x + product74), objPosition.y
                    + (product73 * g_asymmetryInfluence.x + product75), objPosition.z
                    + (value103 * sum * g_asymmetryInfluence.x + product76));
            }
            else
            {
                value107 = 1.0;

                if (DirectionModes == 0)
                {
                    sum = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum = -sum21;
                }

                if (DirectionModes == 0)
                {
                    product70 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product70 = -sum19;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product70 = normal1.x;
                }

                if (DirectionModes == 0)
                {
                    product71 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product71 = -sum20;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product71 = normal1.y;
                }

                value108 = objPosition;
            }

            float2 transformed = mul(float4(value108, 1.0), g_emitterModel).xz;
            float particleCurvesX;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
            {
                particleCurvesX = asfloat((value54 >> 9u) + 0x3f800000u) - 1.0;
            }
            else
            {
                particleCurvesX = sum123;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended3 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX);

            if (g_useEmitterSpeedCurve)
            {
                blended3 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product78 = value107 * blended3;
            float particleCurvesX1 = asfloat((index1 >> 9u) + 0x3f800000u) - 1.0;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                sum123 = sum127;
            }
            else if (DirectionModes == 3)
            {
                sum123 = particleCurvesX1;
                particleCurvesX1 = sum127;
            }

            float3 value136 = g_continuousPosition ? sum123 * g_emitterDeltaPosition.xyz : 0.0;
            float2 sum128 = transformed + value136.xz;

            if (g_useLifetimeCurve)
            {
                particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended4 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX1);

            if (g_useEmitterLifetimeCurve)
            {
                blended4 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            uint value137 = uint(min(blended4, 100.0) * 40.95);
            uint previous2;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous2);
            g_aliveList[previous2] = deadList;

            float sum117, sum119;
            uint value140;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11)
            {
                value140 = g_syncVelocityAndSize ? value14 : value123;
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value140 = g_syncVelocityAndSize ? value54 : value133;
                }
                else
                {
                    value140 = g_syncVelocityAndSize ? value43 : index1;
                }

                if (DirectionModes == 2)
                {
                    sum117 = transformed.x - sum19;
                    sum119 = transformed.y - sum21;
                }
            }

            float transformed1;
            float3 value109;

            if (DirectionModes == 2 || !StickToTerrain)
            {
                transformed1 = mul(float4(value108, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    float sum118 = transformed1 - sum20;

                    value109 = dot(float3(sum117, sum118, sum119), float3(sum117, sum118, sum119)) < 1e-07 ? 0.0
                        : normalize(float3(sum117, sum118, sum119));
                }
            }

            float value115;
            float3 transformed2;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                transformed2 = mul(float3(product70, product71, sum), (float3x3)g_emitterModel);
                value115 = dot(transformed2, transformed2);
            }
            else if (DirectionModes == 2)
            {
                value115 = dot(value109, value109);
            }
            else if (DirectionModes == 6)
            {
                value115 = dot(float3(-sum19, -sum20, -sum21), float3(-sum19, -sum20, -sum21));
            }

            float3 value116;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                value116 = normalize(transformed2);
            }
            else if (DirectionModes == 2)
            {
                value116 = normalize(value109).zyx;
            }
            else if (DirectionModes == 6)
            {
                value116 = normalize(float3(-sum19, -sum20, -sum21)).yzx;
            }

            float3 value117;

            if (DirectionModes != 4)
            {
                value117 = value115 < 1e-07 ? 0.0 : value116;
            }

            float product77, value114;
            float2 sum122, direction;

            if (DirectionModes == 4 || StickToTerrain)
            {
                float2 sum120 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value110 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum120 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum121 = sum120 * g_atlasDescHM.grid.xy - value110;
                float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                    float4((value110 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value111 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                float value112 = floor(atlasIndirectHMSample.x - value111 / g_atlasDescHM.grid.z);
                float blended = lerp((value112 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                    * g_atlasDescHM.tex.x, ((value112 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                    * g_atlasDescHM.tex.x, sum121.x);
                float blended1 = lerp((value111 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                    * g_atlasDescHM.tex.y, ((value111 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                    * g_atlasDescHM.tex.y, sum121.y);
                float atlasTilesHMX;
                float2 blended2;

                if (DirectionModes == 4)
                {
                    float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended, blended1));

                    sum122 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                    product77 = sum122.x * -1.0;

                    float value113;

                    if (StickToTerrain)
                    {
                        value113 = product77;
                    }
                    else
                    {
                        value113 = -sum122.x;
                    }

                    value114 = rsqrt(dot(float3(value113, 1.0, sum122.y), float3(product77, 1.0, sum122.y)));

                    if (StickToTerrain)
                    {
                        blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                            frac(blended / g_atlasDescHM.tex.x + 0.5));
                        direction = normalize(float3(product77, 1.0, sum122.y)).xz;
                    }
                }
                else
                {
                    atlasTilesHMX = tex2Dlod(atlasTilesHMSampler, float4(float2(blended, blended1), 0.0, 0.0)).x;
                }

                if (StickToTerrain)
                {
                    if (DirectionModes == 4)
                    {
                        atlasTilesHMX = lerp(blended2.y, blended2.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed1 = atlasTilesHMX + g_terrainOffset;
                }
            }

            float value118;

            if (DirectionModes != 4)
            {
                value118 = value117.x;
            }
            else if (StickToTerrain)
            {
                value118 = direction.y;
            }
            else
            {
                value118 = value114 * sum122.y;
            }

            float value119;

            if (DirectionModes != 4)
            {
                value119 = value117.y;
            }
            else if (StickToTerrain)
            {
                value119 = value114;
            }
            else
            {
                value119 = value114 * 1.0;
            }

            float value120;

            if (DirectionModes != 4)
            {
                value120 = value117.z;
            }
            else if (StickToTerrain)
            {
                value120 = direction.x;
            }
            else
            {
                value120 = value114 * product77;
            }

            float product80 = value118 * product78;
            float product81 = value119 * product78;
            float value127;

            if (DirectionModes != 6)
            {
                value127 = product81;
            }
            else
            {
                value127 = product80;
            }

            float sum124 = value127 + product79.y;
            float product82 = value120 * product78;
            float value128;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                value128 = product80;
            }
            else
            {
                value128 = product82;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product82 = product80;
                }
                else
                {
                    product82 = product81;
                }
            }

            float sum125 = value128 + product79.x;
            float sum126 = product82 + product79.z;
            float sum129 = transformed1 + value136.y;

            g_particles.Store3(value139.x, uint3(asuint(sum128.x), asuint(sum129), asuint(sum128.y)));
            g_particles.Store3(value139.z, uint3(asuint(sum125), asuint(sum124), asuint(sum126)));
            g_particles.Store(value139.y, (value137 << 20)
                | (uint(min(float(value137) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

            uint index2 = 0u;

            if (DirectionModes == 3)
            {
                index1 = value133;
            }

            [loop]
            while (index2 < g_behaviourFieldsCount)
            {
                uint value141 = uint(g_behaviourFields[index2].w);
                bool condition1 = value141 == g_fieldOffsets[1].z;
                uint value142 = (condition && condition1 ? value140 : index1) * 0x2c9277b5u + 0xac564b05u;
                uint value143 = (value142 ^ value142 >> (value142 >> 28u) + 4u) * 0x108ef2d9u;
                float particleCurvesX3 = asfloat(((value143 ^ value143 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                if (g_useEmissionFieldsCurve)
                {
                    particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index2].z), 0.0).x;
                }

                g_particles.Store(value138 + value141,
                    asuint((condition1 ? particleCurvesX2 : 1.0)
                    * lerp(g_behaviourFields[index2].x, g_behaviourFields[index2].y, particleCurvesX3)));

                uint value144 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value145 = (value144 ^ value144 >> (value144 >> 28u) + 4u) * 0x108ef2d9u;

                index2 += 1u;
                index1 = value145 ^ value145 >> 22u;
            }

            if (LocalSpaceParticles)
            {
                g_particles.Store(value138 + g_fieldOffsets[2].y, g_emitterId);
            }

            if (g_fieldOffsets[0].w != 0u)
            {
                uint2 value147 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value146 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value148 = value147.x * value147.y + value146.x;
                uint value149 = value147.y * value148 + value147.x;
                uint value150 = value148 * value149 + value147.y;
                uint value151 = value149 >> 16u ^ value149;
                uint value152 = value150 >> 16u ^ value150;
                uint value153 = value151 * value152 + (value148 >> 16u ^ value148);
                uint value154 = value152 * value153 + value151;
                uint value155 = value153 >> 9u;
                uint value156 = value154 >> 9u;
                uint value157 = value153 * value154 + value152 >> 9u;
                float3 value158 = g_randomAxis
                    ? float3(asfloat(value155 + 0x3f800000u) - 1.0, asfloat(value156 + 0x3f800000u) - 1.0,
                    asfloat(value157 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                uint value159 = (value146.y ^ value146.y >> (value146.y >> 28u) + 4u) * 0x108ef2d9u;
                float2 value160 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                    : g_rotationParams1.xy * 0.017453292;
                uint value161 = (value159 ^ value159 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value162 = (value161 ^ value161 >> (value161 >> 28u) + 4u) * 0x108ef2d9u;
                float sum130 = asfloat(((value162 ^ value162 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                float blended5 = lerp(g_fromAngleModifier, g_toAngleModifier, sum130);
                uint3 value163 = f32tof16(dot(value158, value158) < 1e-07 ? 0.5 : normalize(value158) * 0.5 + 0.5);
                uint2 value164 = value163.xy << uint2(17u, 6u);

                g_particles.Store2(value138 + g_fieldOffsets[0].w,
                    uint2(((value164.y & 0x1ffc00u & 0x1fffffu) | (value164.x & 0xffe00000u))
                    + (value163.z >> 5u & 1023u),
                    asuint(g_randomAngle ? blended5 : lerp(value160.x, value160.y, sum130))));
            }

            float4 value165;

            if (g_fieldOffsets[2].z != 0u)
            {
                g_particles.Store3(value138 + g_fieldOffsets[2].z,
                    asuint(mul(float4(objPosition, 1.0), g_emitterModel).xyz));

                float product83 = float(asuint(normal2) >> 24u) * g_colorModifier.x;
                float2 product84 = float2(asuint(normal2) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                value165 = g_injectAlbedoColor
                    ? float4(product83 * 0.003921569, product84 * 0.003921569, float(asuint(normal2) & 255u)
                    * g_colorModifier.w * 0.003921569) : g_colorModifier;
            }
            else
            {
                value165 = g_colorModifier;
            }

            if (g_fieldOffsets[3].y != 0u)
            {
                g_particles.Store3(value138 + g_fieldOffsets[3].y,
                    uint3(asuint(sum128.x), asuint(sum129), asuint(sum128.y)));
            }

            if (g_useEmitterGradient)
            {
                value165 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
            }

            if (g_fieldOffsets[2].w != 0u)
            {
                uint4 value166 = uint4(value165 * 255.0);

                g_particles.Store(value138 + g_fieldOffsets[2].w, (value166.w & 255u)
                    | (((value166.x << 24) | ((((value166.y & 255u) << 16) | 0u) & 0xffffffu))
                    + (((value166.z & 255u) << 8) | 0u) & 0xffffff00u));
            }

            if (g_fieldOffsets[3].z != 0u)
            {
                uint3 value167 = f32tof16(normalize(float3(sum125, sum124, sum126)) * 0.5 + 0.5);
                uint2 value168 = value167.xy << uint2(17u, 6u);

                g_particles.Store(value138 + g_fieldOffsets[3].z,
                    ((value168.y & 0x1ffc00u & 0x1fffffu) | (value168.x & 0xffe00000u)) + (value167.z >> 5u & 1023u));
            }

            if (0u >= g_fieldOffsets[2].z)
            {
                if (condition2 && g_injectAlbedoColor)
                {
                    g_particles.Store(value138 + g_fieldOffsets[2].w, asuint(normal2));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value169 = (g_systemGpuId << 5) | 8u;
        uint previous3;

        g_counters.InterlockedAdd(value169, 0xffffffffu, previous3);

        if (g_particleBufferCapacity < previous3 || previous3 == 0u)
        {
            g_counters.InterlockedAdd(value169, 1u);
        }
        else
        {
            uint value170 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
            uint deadList1 = g_deadList[previous3 + 0xffffffffu];
            uint value171 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value173 = (value171 ^ value171 >> (value171 >> 28u) + 4u) * 0x108ef2d9u;
            uint value174 = ((value173 ^ value173 >> 22u) + deadList1) * 0x2c9277b5u + 0xac564b05u;
            uint value175 = (value174 ^ value174 >> (value174 >> 28u) + 4u) * 0x108ef2d9u;
            uint value176 = value175 ^ value175 >> 22u;
            uint value177 = uint(float(uint(g_particleTime)) * 10024.0 + float(value176)) * 0x2c9277b5u + 0xac564b05u;
            uint value178 = (value177 ^ value177 >> (value177 >> 28u) + 4u) * 0x108ef2d9u;
            uint value179 = value178 >> 22u;
            uint value180 = uint(float(value170) * (asfloat(((value178 ^ value179) >> 9u) + 0x3f800000u) - 1.0));
            float3 objPosition1 = g_meshSamplesStatic[value180].objPosition.xyz;
            float normal4 = g_meshSamplesStatic[value180].normal.w;
            uint value181 = value176 * 0x2c9277b5u + 0xac564b05u;
            uint value182 = (value181 ^ value181 >> (value181 >> 28u) + 4u) * 0x108ef2d9u;
            uint value183 = value182 ^ value182 >> 22u;
            uint value203 = value183 * 0x2c9277b5u + 0xac564b05u;
            uint value211 = (value203 ^ value203 >> (value203 >> 28u) + 4u) * 0x108ef2d9u;
            uint value212 = value211 ^ value211 >> 22u;
            uint value214 = value212 * 0x2c9277b5u + 0xac564b05u;
            uint value222 = (value214 ^ value214 >> (value214 >> 28u) + 4u) * 0x108ef2d9u;
            uint value223 = value222 ^ value222 >> 22u;
            uint value290 = value223 * 0x2c9277b5u + 0xac564b05u;
            uint value291 = (value290 ^ value290 >> (value290 >> 28u) + 4u) * 0x108ef2d9u;
            uint value292 = value291 ^ value291 >> 22u;
            uint value293;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11)
            {
                value293 = g_syncVelocityAndInertia ? value183 : value212;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value293 = g_syncVelocityAndInertia ? value223 : value292;
            }
            else
            {
                value293 = g_syncVelocityAndInertia ? value212 : value223;
            }

            uint value294 = value293 * 0x2c9277b5u + 0xac564b05u;
            uint value295 = (value294 ^ value294 >> (value294 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product164 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value295 ^ value295 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value298 = value292 * 0x2c9277b5u + 0xac564b05u;
            uint value299 = (value298 ^ value298 >> (value298 >> 28u) + 4u) * 0x108ef2d9u;
            uint index4 = value299 ^ value299 >> 22u;
            uint value307 = deadList1 * g_particleStride;
            uint3 value308 = value307 + g_fieldOffsets[0].xyz;
            float particleCurvesX6;

            if (g_useEmitterSizeCurve)
            {
                particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
            }
            else
            {
                particleCurvesX6 = 1.0;
            }

            bool condition3 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
            bool condition5 = 0u < g_fieldOffsets[2].w;
            float sum140, sum147, sum148, sum149, sum138, sum139;
            uint value193;
            uint3 value172;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value172 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value184 = value172.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value185 = value184.y * value184.z + value184.x;
                uint value186 = value184.z * value185 + value184.y;
                uint value187 = value185 * value186 + value184.z;
                uint value188 = value186 >> 16u ^ value186;
                uint value189 = value187 >> 16u ^ value187;
                uint value190 = value188 * value189 + (value185 >> 16u ^ value185);
                uint value191 = value189 * value190 + value188;
                float sum132 = asfloat((value190 >> 9u) + 0x3f800000u) - 1.0;
                float sum133 = asfloat((value191 >> 9u) + 0x3f800000u) - 1.0;
                float sum134 = asfloat((value190 * value191 + value189 >> 9u) + 0x3f800000u) - 1.0;
                uint value192 = (value184.w ^ value184.w >> (value184.w >> 28u) + 4u) * 0x108ef2d9u;

                value193 = value192 ^ value192 >> 22u;

                uint2 value194 = (value193 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value195 = value194.x * value194.y + (value193 * 0x19660du + 0x3c6ef35fu);
                uint value196 = value194.y * value195 + value194.x;
                uint value197 = value195 * value196 + value194.y;
                uint value198 = value196 >> 16u ^ value196;
                uint value199 = value197 >> 16u ^ value197;
                uint value200 = value198 * value199 + (value195 >> 16u ^ value195);
                uint value201 = value199 * value200 + value198;
                float sum135 = asfloat((value200 >> 9u) + 0x3f800000u) - 1.5;
                float sum136 = asfloat((value201 >> 9u) + 0x3f800000u) - 1.5;
                float sum137 = asfloat((value200 * value201 + value199 >> 9u) + 0x3f800000u) - 1.5;

                sum138 = sum132 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum135 ? 1 : 0) + (sum135 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum139 = sum133 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum136 ? 1 : 0) + (sum136 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum140 = sum134 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum137 ? 1 : 0) + (sum137 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                uint2 value213 = (value212 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value215 = value213.x * value213.y + (value212 * 0x19660du + 0x3c6ef35fu);
                uint value216 = value213.y * value215 + value213.x;
                uint value217 = value215 * value216 + value213.y;
                uint value218 = value216 >> 16u ^ value216;
                uint value219 = value217 >> 16u ^ value217;
                uint value220 = value218 * value219 + (value215 >> 16u ^ value215);
                uint value221 = value219 * value220 + value218;

                sum147 = asfloat((value220 >> 9u) + 0x3f800000u) - 1.5;
                sum148 = asfloat((value221 >> 9u) + 0x3f800000u) - 1.5;
                sum149 = asfloat((value220 * value221 + value219 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum141, sum144, sum258, sum142, sum143, sum131, sum145, sum146;
            float2 normal3;
            uint value302;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value202 = (value183 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value204 = value202.x * value202.y + (value183 * 0x19660du + 0x3c6ef35fu);
                uint value205 = value202.y * value204 + value202.x;
                uint value206 = value204 * value205 + value202.y;
                uint value207 = value205 >> 16u ^ value205;
                uint value208 = value206 >> 16u ^ value206;
                uint value209 = value207 * value208 + (value204 >> 16u ^ value204);
                uint value210 = value208 * value209 + value207;

                sum141 = asfloat((value209 >> 9u) + 0x3f800000u) - 1.0;
                sum142 = asfloat((value210 >> 9u) + 0x3f800000u) - 1.0;
                sum143 = asfloat((value209 * value210 + value208 >> 9u) + 0x3f800000u) - 1.0;

                uint value300 = index4 * 0x2c9277b5u + 0xac564b05u;
                uint value301 = (value300 ^ value300 >> (value300 >> 28u) + 4u) * 0x108ef2d9u;

                value302 = value301 ^ value301 >> 22u;
                sum258 = asfloat((value302 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum144 = sum141 * 2.0 - 1.0;
                    sum145 = sum142 * 2.0 - 1.0;
                    sum146 = sum143 * 2.0 - 1.0;
                }
            }
            else
            {
                value223 = value212;

                if (DirectionModes == 11)
                {
                    normal3 = g_meshSamplesStatic[value180].normal.xy;
                    sum131 = 1.0 - dot(normal3, normal3);
                }
            }

            float sum150, sum153, value224, sum254, sum151, sum152, sum154, sum155;

            if (DirectionModes != 3)
            {
                sum254 = asfloat((value292 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum150 = sum141 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum147 ? 1 : 0) + (sum147 < 0.0 ? -1 : 0)) + sum138;
                    sum151 = sum142 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum148 ? 1 : 0) + (sum148 < 0.0 ? -1 : 0)) + sum139;
                    sum152 = sum143 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum149 ? 1 : 0) + (sum149 < 0.0 ? -1 : 0)) + sum140;

                    uint value303 = value302 * 0x2c9277b5u + 0xac564b05u;
                    uint value304 = (value303 ^ value303 >> (value303 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 = value304 ^ value304 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum153 = objPosition1.x - sum150;
                        sum154 = objPosition1.y - sum151;
                        sum155 = objPosition1.z - sum152;
                        value224 = dot(float3(sum153, sum154, sum155), float3(sum153, sum154, sum155));
                    }
                }
            }
            else
            {
                value224 = dot(float3(sum144, sum145, sum146), float3(sum144, sum145, sum146));
            }

            float3 value225;

            if (DirectionModes == 1)
            {
                value225 = normalize(float3(sum153, sum154, sum155));
            }
            else if (DirectionModes == 3)
            {
                value225 = normalize(float3(sum144, sum145, sum146));
            }

            float3 value226;

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                value226 = value224 < 1e-07 ? 0.0 : value225;
                normal3 = value226.xy;
                sum131 = value226.z;
            }

            float product155, value276, product156;
            float3 value277;

            if (g_asymmetryEnabled)
            {
                float value273, value275, value274;
                uint value250, value232, value249, value234, value233;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value227 = value172 * 0x19660du + 0x3c6ef35fu;
                    uint value228 = value227.y * value227.z + value227.x;
                    uint value229 = value227.z * value228 + value227.y;
                    uint value230 = value228 * value229 + value227.z;
                    uint value231 = value229 >> 16u ^ value229;

                    value232 = value230 >> 16u ^ value230;
                    value233 = value231 * value232 + (value228 >> 16u ^ value228);
                    value234 = value232 * value233 + value231;
                }
                else
                {
                    uint value243;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value235 = value193 * 0x2c9277b5u + 0xac564b05u;
                        uint value236 = (value235 ^ value235 >> (value235 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value237 = value236 ^ value236 >> 22u;
                        uint2 value238 = (value237 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value239 = value238.x * value238.y + (value237 * 0x19660du + 0x3c6ef35fu);
                        uint value240 = value238.y * value239 + value238.x;
                        uint value241 = value239 * value240 + value238.y;
                        uint value242 = value240 >> 16u ^ value240;

                        value243 = value241 >> 16u ^ value241;
                        value233 = value242 * value243 + (value239 >> 16u ^ value239);
                        value234 = value243 * value233 + value242;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value273 = value226.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value273 = normal3.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value273 = -sum150;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value274 = value226.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        value274 = normal3.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value274 = -sum151;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value275 = value226.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value275 = sum131;
                    }
                    else if (DirectionModes == 5)
                    {
                        value275 = -sum152;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                    {
                        uint3 value244 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value245 = value244.y * value244.z + value244.x;
                        uint value246 = value244.z * value245 + value244.y;
                        uint value247 = value245 * value246 + value244.z;
                        uint value248 = value246 >> 16u ^ value246;

                        value249 = value247 >> 16u ^ value247;
                        value250 = value248 * value249 + (value245 >> 16u ^ value245);
                        value234 = value249 * value250 + value248;
                    }
                    else
                    {
                        value250 = value233 * value234 + value243;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value250 = value233 * value234 + value232;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                {
                    value233 = value250 * value234 + value249;
                }

                float product85 = g_noiseParameters1.x * (asfloat((value250 >> 9u) + 0x3f800000u) - 1.0);
                float sum156 = g_noiseParameters1.x * (asfloat((value234 >> 9u) + 0x3f800000u) - 1.0) + objPosition1.y;
                float product86 = g_noiseParameters1.x * (asfloat((value233 >> 9u) + 0x3f800000u) - 1.0);
                float value251;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
                {
                    value251 = product85;
                }
                else
                {
                    value251 = product86;
                    product86 = product85;
                }

                float sum157 = value251 + objPosition1.x;
                float sum158 = product86 + objPosition1.z;
                float value252 = 1.0;
                float value253 = 0.0;
                float value254 = 0.0;
                float value257 = g_noiseParameters0.y;
                int index3 = 0;
                float value255 = 0.0;
                float value256 = 0.0;

                [loop]
                while (index3 < int(g_octaves))
                {
                    float product87 = sum157 * value257;
                    float product88 = sum156 * value257;
                    float product89 = sum158 * value257;
                    float product90 = sum157 * value257;
                    float product91 = sum156 * value257;
                    float product92 = sum158 * value257;
                    float sum160, sum164, product101, product102, sum169, sum192, sum194, sum201, product123, sum241,
                        product149, product152, sum244, product154, sum196, sum197, sum228, sum230, sum232, sum198,
                        sum200, sum235, sum238, sum202, sum243, product121, product148, product122, sum203, product151,
                        sum246, sum205, product119, product150, product120, sum189, product153, sum245;
                    float3 sum204, sum247;

                    if (DirectionModes == 0)
                    {
                        float value258 = floor(product87);
                        float value259 = floor(product88);
                        float value260 = floor(product89);
                        float sum159 = product90 - value258;

                        sum160 = product91 - value259;
                        sum205 = product92 - value260;

                        float sum206 = sum205 - 1.0;
                        float sum207 = value258 - floor(value258 * 0.014492754) * 69.0;
                        float sum208 = value259 - floor(value259 * 0.014492754) * 69.0;
                        float sum209 = value260 - floor(value260 * 0.014492754) * 69.0;
                        float sum210 = sum207 + 50.0;
                        float sum211 = sum208 + 161.0;
                        float sum212 = (67.5 >= sum207 ? 1.0 : 0.0) * (sum207 + 1.0) + 50.0;
                        float sum213 = (67.5 >= sum208 ? 1.0 : 0.0) * (sum208 + 1.0) + 161.0;
                        float product124 = sum210 * sum210;
                        float product125 = sum211 * sum211;
                        float product126 = sum212 * sum212;
                        float product127 = sum213 * sum213;
                        float product128 = product125 * product124;
                        float product129 = product125 * product126;
                        float product130 = product127 * product124;
                        float product131 = product127 * product126;
                        float3 ratio9 = rcp(sum209 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum209 ? 1.0 : 0.0) * (sum209 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum214 = frac(ratio9 * product128) - 0.49999;
                        float3 sum215 = frac(ratio9 * product129) - 0.49999;
                        float3 sum216 = frac(ratio9 * product130) - 0.49999;
                        float3 sum217 = frac(ratio9 * product131) - 0.49999;
                        float3 sum218 = frac(ratio10 * product128) - 0.49999;
                        float3 sum219 = frac(ratio10 * product129) - 0.49999;
                        float3 sum220 = frac(ratio10 * product130) - 0.49999;
                        float3 sum221 = frac(ratio10 * product131) - 0.49999;
                        float2 product132 = sum214.xz * sum214.xz;
                        float2 product133 = sum215.xz * sum215.xz;
                        float2 product134 = sum216.xz * sum216.xz;
                        float2 product135 = sum217.xz * sum217.xz;
                        float2 product136 = sum218.xz * sum218.xz;
                        float2 product137 = sum219.xz * sum219.xz;
                        float2 product138 = sum220.xz * sum220.xz;
                        float2 product139 = sum221.xz * sum221.xz;
                        float3 product140 = sum214 * rsqrt(product132.y + (product132.x + sum214.y * sum214.y));
                        float3 product141 = sum215 * rsqrt(product133.y + (product133.x + sum215.y * sum215.y));
                        float3 product143 = sum217 * rsqrt(product135.y + (product135.x + sum217.y * sum217.y));
                        float3 product142 = sum216 * rsqrt(product134.y + (product134.x + sum216.y * sum216.y));
                        float3 product144 = sum218 * rsqrt(product136.y + (product136.x + sum218.y * sum218.y));
                        float3 product145 = sum219 * rsqrt(product137.y + (product137.x + sum219.y * sum219.y));
                        float3 product147 = sum221 * rsqrt(product139.y + (product139.x + sum221.y * sum221.y));
                        float3 product146 = sum220 * rsqrt(product138.y + (product138.x + sum220.y * sum220.y));
                        float sum222 = sum159 - 1.0;
                        float2 sum223 = sum160 + float2(0.0, -1.0);
                        float sum224 = sum205 * product140.z + (sum159 * product140.x + product140.y * sum223.x);
                        float sum225 = sum205 * product142.z + (sum159 * product142.x + product142.y * sum223.y);
                        float sum226 = sum206 * product144.z + (sum159 * product144.x + product144.y * sum223.x);
                        float sum227 = sum206 * product146.z + (sum159 * product146.x + product146.y * sum223.y);

                        sum228 = sum205 * product141.z + (sum222 * product141.x + product141.y * sum223.x) - sum224;

                        float3 sum229 = product141 - product140;

                        sum230 = sum225 - sum224;

                        float3 sum231 = product142 - product140;

                        sum232 = sum226 - sum224;

                        float3 sum233 = product144 - product140;
                        float3 sum234 = product143 - product142;

                        sum235 = sum205 * product143.z + (sum222 * product143.x + product143.y * sum223.y) - sum225
                            - sum228;

                        float3 sum236 = product145 - product144;
                        float sum237 = sum206 * product145.z + (sum222 * product145.x + product145.y * sum223.x)
                            - sum226;

                        sum238 = sum237 - sum228;

                        float3 sum239 = sum236 - sum229;
                        float3 sum240 = product146 - product144;

                        sum241 = sum227 - sum226 - sum230;

                        float3 sum242 = product147 - product146 - sum236 - (sum234 - sum229);

                        sum243 = sum206 * product147.z + (sum222 * product147.x + product147.y * sum223.y) - sum227
                            - sum237 - sum235;
                        product148 = sum159 * sum159;
                        product149 = sum160 * sum160;
                        product150 = sum205 * sum205;
                        product151 = sum159 * product148 * (sum159 * (sum159 * 6.0 - 15.0) + 10.0);
                        product152 = sum160 * product149 * (sum160 * (sum160 * 6.0 - 15.0) + 10.0);
                        product153 = sum205 * product150 * (sum205 * (sum205 * 6.0 - 15.0) + 10.0);
                        sum244 = sum160 * 30.0 - 60.0;
                        sum245 = sum205 * 30.0 - 60.0;
                        sum246 = sum159 * (sum159 * 30.0 - 60.0) + 30.0;
                        sum247 = product153 * (product151 * (product152 * sum242 + sum239) + sum233)
                            + (product152 * lerp(sum231, sum240, product153)
                            + (product151 * lerp(sum229, sum234, product152) + product140));
                        product154 = sum243 * product151;
                    }
                    else
                    {
                        float value261 = floor(product90);
                        float sum161 = value261 - floor(value261 * 0.014492754) * 69.0;
                        float sum162 = sum161 + 50.0;
                        float sum163 = (67.5 >= sum161 ? 1.0 : 0.0) * (sum161 + 1.0) + 50.0;
                        float product93 = sum162 * sum162;
                        float product94 = sum163 * sum163;
                        float value262 = floor(product91);

                        sum164 = product88 - value262;

                        float sum165 = value262 - floor(value262 * 0.014492754) * 69.0;
                        float sum166 = sum165 + 161.0;
                        float sum167 = (67.5 >= sum165 ? 1.0 : 0.0) * (sum165 + 1.0) + 161.0;
                        float product95 = sum166 * sum166;
                        float product96 = sum167 * sum167;
                        float product97 = product95 * product93;
                        float product98 = product95 * product94;
                        float product99 = product96 * product93;
                        float product100 = product96 * product94;
                        float2 sum168 = sum164 + float2(0.0, -1.0);

                        product101 = sum164 * sum164;
                        product102 = sum164 * product101 * (sum164 * (sum164 * 6.0 - 15.0) + 10.0);
                        sum169 = sum164 * 30.0 - 60.0;

                        float value263 = floor(product92);
                        float sum170 = product89 - value263;
                        float sum171 = sum170 - 1.0;
                        float sum172 = value263 - floor(value263 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum172 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum172 ? 1.0 : 0.0) * (sum172 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum173 = frac(ratio7 * product97) - 0.49999;
                        float3 sum174 = frac(ratio7 * product98) - 0.49999;
                        float3 sum175 = frac(ratio7 * product99) - 0.49999;
                        float3 sum176 = frac(ratio7 * product100) - 0.49999;
                        float3 sum177 = frac(ratio8 * product97) - 0.49999;
                        float3 sum178 = frac(ratio8 * product98) - 0.49999;
                        float3 sum179 = frac(ratio8 * product99) - 0.49999;
                        float3 sum180 = frac(ratio8 * product100) - 0.49999;
                        float2 product103 = sum173.xz * sum173.xz;
                        float2 product104 = sum174.xz * sum174.xz;
                        float2 product105 = sum175.xz * sum175.xz;
                        float2 product106 = sum176.xz * sum176.xz;
                        float2 product107 = sum177.xz * sum177.xz;
                        float2 product108 = sum178.xz * sum178.xz;
                        float2 product109 = sum179.xz * sum179.xz;
                        float2 product110 = sum180.xz * sum180.xz;
                        float3 product111 = sum173 * rsqrt(product103.y + (product103.x + sum173.y * sum173.y));
                        float3 product112 = sum174 * rsqrt(product104.y + (product104.x + sum174.y * sum174.y));
                        float3 product114 = sum176 * rsqrt(product106.y + (product106.x + sum176.y * sum176.y));
                        float3 product113 = sum175 * rsqrt(product105.y + (product105.x + sum175.y * sum175.y));
                        float3 product115 = sum177 * rsqrt(product107.y + (product107.x + sum177.y * sum177.y));
                        float3 product116 = sum178 * rsqrt(product108.y + (product108.x + sum178.y * sum178.y));
                        float3 product118 = sum180 * rsqrt(product110.y + (product110.x + sum180.y * sum180.y));
                        float3 product117 = sum179 * rsqrt(product109.y + (product109.x + sum179.y * sum179.y));
                        float3 sum181 = product112 - product111;
                        float3 sum182 = product113 - product111;
                        float3 sum183 = product115 - product111;
                        float3 sum184 = product114 - product113;
                        float3 sum185 = product116 - product115;
                        float3 sum186 = sum185 - sum181;
                        float3 sum187 = product117 - product115;
                        float3 sum188 = product118 - product117 - sum185 - (sum184 - sum181);

                        product119 = sum170 * sum170;
                        product120 = sum170 * product119 * (sum170 * (sum170 * 6.0 - 15.0) + 10.0);
                        sum189 = sum170 * (sum170 * 30.0 - 60.0) + 30.0;

                        float sum190 = product87 - value261;
                        float sum191 = sum190 - 1.0;

                        sum192 = sum170 * product111.z + (sum190 * product111.x + product111.y * sum168.x);

                        float sum193 = sum170 * product113.z + (sum190 * product113.x + product113.y * sum168.y);

                        sum194 = sum171 * product115.z + (sum190 * product115.x + product115.y * sum168.x);

                        float sum195 = sum171 * product117.z + (sum190 * product117.x + product117.y * sum168.y);

                        sum196 = sum170 * product112.z + (sum191 * product112.x + product112.y * sum168.x) - sum192;
                        sum197 = sum193 - sum192;
                        sum198 = sum170 * product114.z + (sum191 * product114.x + product114.y * sum168.y) - sum193
                            - sum196;

                        float sum199 = sum171 * product116.z + (sum191 * product116.x + product116.y * sum168.x)
                            - sum194;

                        sum200 = sum199 - sum196;
                        sum201 = sum195 - sum194 - sum197;
                        sum202 = sum171 * product118.z + (sum191 * product118.x + product118.y * sum168.y) - sum195
                            - sum199 - sum198;
                        product121 = sum190 * sum190;
                        product122 = sum190 * product121 * (sum190 * (sum190 * 6.0 - 15.0) + 10.0);
                        sum203 = sum190 * (sum190 * 30.0 - 60.0) + 30.0;
                        sum204 = product120 * (product122 * (product102 * sum188 + sum186) + sum183)
                            + (product102 * lerp(sum182, sum187, product120)
                            + (product122 * lerp(sum181, sum184, product102) + product111));
                        product123 = sum202 * product122;
                    }

                    float value264;

                    if (DirectionModes == 0)
                    {
                        value264 = dot(float4(sum228, sum235 * product152, product153 * sum238, product153
                            * (sum243 * product152)), (product148 * sum246).xxxx) + sum247.x;
                    }
                    else
                    {
                        value264 = sum204.x + dot(float4(sum196, sum198 * product102, product120 * sum200, product120
                            * (sum202 * product102)), (sum203 * product121).xxxx);
                    }

                    float value265;

                    if (DirectionModes == 0)
                    {
                        value265 = dot(float4(sum230, product151 * sum235, product153 * sum241, product153
                            * product154), (product149 * (sum160 * sum244 + 30.0)).xxxx) + sum247.y;
                    }
                    else
                    {
                        value265 = dot(float4(sum197, sum198 * product122, product120 * sum201, product120
                            * product123), ((sum164 * sum169 + 30.0) * product101).xxxx) + sum204.y;
                    }

                    float value266;

                    if (DirectionModes == 0)
                    {
                        value266 = dot(float4(sum232, product151 * sum238, product152 * sum241, product152
                            * product154), (product150 * (sum205 * sum245 + 30.0)).xxxx) + sum247.z;
                    }
                    else
                    {
                        value266 = dot(float4(sum194 - sum192, product122 * sum200, product102 * sum201, product102
                            * product123), (sum189 * product119).xxxx) + sum204.z;
                    }

                    value253 += value252;
                    value254 += value252 * value264 * 1.1547005;
                    value257 *= g_noiseParameters0.w;
                    index3 += 1;
                    value255 += value252 * value265 * 1.1547005;
                    value256 += value252 * value266 * 1.1547005;
                    value252 *= g_noiseParameters0.z;
                }

                float ratio11 = value254 / value253;
                float value267;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value267 = g_asymmetryInfluence.y;
                }
                else
                {
                    value267 = ratio11;
                }

                float value268;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value268 = ratio11;
                }
                else
                {
                    value268 = g_asymmetryInfluence.y;
                }

                float ratio12 = value255 / value253;
                float value269;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value269 = g_asymmetryInfluence.y;
                }
                else
                {
                    value269 = ratio12;
                }

                float value270;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value270 = ratio12;
                }
                else
                {
                    value270 = g_asymmetryInfluence.y;
                }

                float ratio13 = value256 / value253;
                float value271;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value271 = g_asymmetryInfluence.y;
                }
                else
                {
                    value271 = ratio13;
                }

                float value272;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5)
                {
                    value272 = ratio13;
                }
                else
                {
                    value272 = g_asymmetryInfluence.y;
                }

                product155 = ratio11 * value267;
                product156 = ratio12 * value269;
                sum131 = ratio13 * value271;

                float product159 = ratio11 * g_noiseParameters1.z;
                float product160 = ratio12 * g_noiseParameters1.z;
                float product161 = ratio13 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 5)
                {
                    product155 += value273;
                    product156 += value274;
                    sum131 += value275;
                }

                float product157 = value268 * product155;
                float product158 = value270 * product156;

                value276 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value277 = float3(objPosition1.x + (product157 * g_asymmetryInfluence.x + product159), objPosition1.y
                    + (product158 * g_asymmetryInfluence.x + product160), objPosition1.z
                    + (value272 * sum131 * g_asymmetryInfluence.x + product161));
            }
            else
            {
                value276 = 1.0;
                value277 = objPosition1;

                if (DirectionModes == 0)
                {
                    product155 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product155 = -sum150;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product155 = normal3.x;
                }

                if (DirectionModes == 0)
                {
                    sum131 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum131 = -sum152;
                }

                if (DirectionModes == 0)
                {
                    product156 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product156 = -sum151;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product156 = normal3.y;
                }
            }

            float2 transformed3 = mul(float4(value277, 1.0), g_emitterModel).xz;
            float particleCurvesX4;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11)
            {
                particleCurvesX4 = asfloat((value223 >> 9u) + 0x3f800000u) - 1.0;
            }
            else
            {
                particleCurvesX4 = sum254;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended9 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX4);

            if (g_useEmitterSpeedCurve)
            {
                blended9 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product163 = value276 * blended9;
            float particleCurvesX5 = asfloat((index4 >> 9u) + 0x3f800000u) - 1.0;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                sum254 = sum258;
            }
            else if (DirectionModes == 3)
            {
                sum254 = particleCurvesX5;
                particleCurvesX5 = sum258;
            }

            float3 value305 = g_continuousPosition ? sum254 * g_emitterDeltaPosition.xyz : 0.0;
            float2 sum259 = transformed3 + value305.xz;

            if (g_useLifetimeCurve)
            {
                particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended10 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX5);

            if (g_useEmitterLifetimeCurve)
            {
                blended10 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            uint value306 = uint(min(blended10, 100.0) * 40.95);
            uint previous5;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous5);
            g_aliveList[previous5] = deadList1;

            float sum248, sum250;
            uint value309;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11)
            {
                value309 = g_syncVelocityAndSize ? value183 : value292;
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value309 = g_syncVelocityAndSize ? value223 : value302;
                }
                else
                {
                    value309 = g_syncVelocityAndSize ? value212 : index4;
                }

                if (DirectionModes == 2)
                {
                    sum248 = transformed3.x - sum150;
                    sum250 = transformed3.y - sum152;
                }
            }

            float transformed4;
            float3 value278;

            if (DirectionModes == 2 || !StickToTerrain)
            {
                transformed4 = mul(float4(value277, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    float sum249 = transformed4 - sum151;

                    value278 = dot(float3(sum248, sum249, sum250), float3(sum248, sum249, sum250)) < 1e-07 ? 0.0
                        : normalize(float3(sum248, sum249, sum250));
                }
            }

            float value284;
            float3 transformed5;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                transformed5 = mul(float3(product155, product156, sum131), (float3x3)g_emitterModel);
                value284 = dot(transformed5, transformed5);
            }
            else if (DirectionModes == 2)
            {
                value284 = dot(value278, value278);
            }
            else if (DirectionModes == 6)
            {
                value284 = dot(float3(-sum150, -sum151, -sum152), float3(-sum150, -sum151, -sum152));
            }

            float3 value285;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                value285 = normalize(transformed5);
            }
            else if (DirectionModes == 2)
            {
                value285 = normalize(value278).zyx;
            }
            else if (DirectionModes == 6)
            {
                value285 = normalize(float3(-sum150, -sum151, -sum152)).yzx;
            }

            float3 value286;

            if (DirectionModes != 4)
            {
                value286 = value284 < 1e-07 ? 0.0 : value285;
            }

            float product162, value283;
            float2 sum253, direction1;

            if (DirectionModes == 4 || StickToTerrain)
            {
                float2 sum251 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value279 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum251 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum252 = sum251 * g_atlasDescHM.grid.xy - value279;
                float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                    float4((value279 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value280 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                float value281 = floor(atlasIndirectHMSample1.x - value280 / g_atlasDescHM.grid.z);
                float blended6 = lerp((value281 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                    * g_atlasDescHM.tex.x, ((value281 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                    * g_atlasDescHM.tex.x, sum252.x);
                float blended7 = lerp((value280 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                    * g_atlasDescHM.tex.y, ((value280 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                    * g_atlasDescHM.tex.y, sum252.y);
                float atlasTilesHMX1;
                float2 blended8;

                if (DirectionModes == 4)
                {
                    float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended6, blended7));

                    sum253 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                    product162 = sum253.x * -1.0;

                    float value282;

                    if (StickToTerrain)
                    {
                        value282 = product162;
                    }
                    else
                    {
                        value282 = -sum253.x;
                    }

                    value283 = rsqrt(dot(float3(value282, 1.0, sum253.y), float3(product162, 1.0, sum253.y)));

                    if (StickToTerrain)
                    {
                        blended8 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                            frac(blended6 / g_atlasDescHM.tex.x + 0.5));
                        direction1 = normalize(float3(product162, 1.0, sum253.y)).xz;
                    }
                }
                else
                {
                    atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler, float4(float2(blended6, blended7), 0.0, 0.0)).x;
                }

                if (StickToTerrain)
                {
                    if (DirectionModes == 4)
                    {
                        atlasTilesHMX1 = lerp(blended8.y, blended8.x, frac(blended7 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed4 = atlasTilesHMX1 + g_terrainOffset;
                }
            }

            float value287;

            if (DirectionModes != 4)
            {
                value287 = value286.x;
            }
            else if (StickToTerrain)
            {
                value287 = direction1.y;
            }
            else
            {
                value287 = value283 * sum253.y;
            }

            float value288;

            if (DirectionModes != 4)
            {
                value288 = value286.y;
            }
            else if (StickToTerrain)
            {
                value288 = value283;
            }
            else
            {
                value288 = value283 * 1.0;
            }

            float value289;

            if (DirectionModes != 4)
            {
                value289 = value286.z;
            }
            else if (StickToTerrain)
            {
                value289 = direction1.x;
            }
            else
            {
                value289 = value283 * product162;
            }

            float product165 = value287 * product163;
            float product166 = value288 * product163;
            float value296;

            if (DirectionModes != 6)
            {
                value296 = product166;
            }
            else
            {
                value296 = product165;
            }

            float sum255 = value296 + product164.y;
            float product167 = value289 * product163;
            float value297;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5)
            {
                value297 = product165;
            }
            else
            {
                value297 = product167;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product167 = product165;
                }
                else
                {
                    product167 = product166;
                }
            }

            float sum256 = value297 + product164.x;
            float sum257 = product167 + product164.z;
            float sum260 = transformed4 + value305.y;

            g_particles.Store3(value308.x, uint3(asuint(sum259.x), asuint(sum260), asuint(sum259.y)));
            g_particles.Store3(value308.z, uint3(asuint(sum256), asuint(sum255), asuint(sum257)));
            g_particles.Store(value308.y, (value306 << 20)
                | (uint(min(float(value306) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

            uint index5 = 0u;

            if (DirectionModes == 3)
            {
                index4 = value302;
            }

            [loop]
            while (index5 < g_behaviourFieldsCount)
            {
                uint value310 = uint(g_behaviourFields[index5].w);
                bool condition4 = value310 == g_fieldOffsets[1].z;
                uint value311 = (condition3 && condition4 ? value309 : index4) * 0x2c9277b5u + 0xac564b05u;
                uint value312 = (value311 ^ value311 >> (value311 >> 28u) + 4u) * 0x108ef2d9u;
                float particleCurvesX7 = asfloat(((value312 ^ value312 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                if (g_useEmissionFieldsCurve)
                {
                    particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index5].z), 0.0).x;
                }

                g_particles.Store(value307 + value310,
                    asuint((condition4 ? particleCurvesX6 : 1.0)
                    * lerp(g_behaviourFields[index5].x, g_behaviourFields[index5].y, particleCurvesX7)));

                uint value313 = index4 * 0x2c9277b5u + 0xac564b05u;
                uint value314 = (value313 ^ value313 >> (value313 >> 28u) + 4u) * 0x108ef2d9u;

                index5 += 1u;
                index4 = value314 ^ value314 >> 22u;
            }

            if (LocalSpaceParticles)
            {
                g_particles.Store(value307 + g_fieldOffsets[2].y, g_emitterId);
            }

            if (g_fieldOffsets[0].w != 0u)
            {
                uint2 value316 = (index4 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value315 = index4 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value317 = value316.x * value316.y + value315.x;
                uint value318 = value316.y * value317 + value316.x;
                uint value319 = value317 * value318 + value316.y;
                uint value320 = value318 >> 16u ^ value318;
                uint value321 = value319 >> 16u ^ value319;
                uint value322 = value320 * value321 + (value317 >> 16u ^ value317);
                uint value323 = value321 * value322 + value320;
                uint value324 = value322 >> 9u;
                uint value325 = value323 >> 9u;
                uint value326 = value322 * value323 + value321 >> 9u;
                float3 value327 = g_randomAxis
                    ? float3(asfloat(value324 + 0x3f800000u) - 1.0, asfloat(value325 + 0x3f800000u) - 1.0,
                    asfloat(value326 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                uint value328 = (value315.y ^ value315.y >> (value315.y >> 28u) + 4u) * 0x108ef2d9u;
                float2 value329 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                    : g_rotationParams1.xy * 0.017453292;
                uint value330 = (value328 ^ value328 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value331 = (value330 ^ value330 >> (value330 >> 28u) + 4u) * 0x108ef2d9u;
                float sum261 = asfloat(((value331 ^ value331 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                float blended11 = lerp(g_fromAngleModifier, g_toAngleModifier, sum261);
                uint3 value332 = f32tof16(dot(value327, value327) < 1e-07 ? 0.5 : normalize(value327) * 0.5 + 0.5);
                uint2 value333 = value332.xy << uint2(17u, 6u);

                g_particles.Store2(value307 + g_fieldOffsets[0].w,
                    uint2(((value333.y & 0x1ffc00u & 0x1fffffu) | (value333.x & 0xffe00000u))
                    + (value332.z >> 5u & 1023u),
                    asuint(g_randomAngle ? blended11 : lerp(value329.x, value329.y, sum261))));
            }

            float4 value334;

            if (g_fieldOffsets[2].z != 0u)
            {
                g_particles.Store3(value307 + g_fieldOffsets[2].z,
                    asuint(mul(float4(objPosition1, 1.0), g_emitterModel).xyz));

                float product168 = float(asuint(normal4) >> 24u) * g_colorModifier.x;
                float2 product169 = float2(asuint(normal4) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                value334 = g_injectAlbedoColor
                    ? float4(product168 * 0.003921569, product169 * 0.003921569, float(asuint(normal4) & 255u)
                    * g_colorModifier.w * 0.003921569) : g_colorModifier;
            }
            else
            {
                value334 = g_colorModifier;
            }

            if (g_fieldOffsets[3].y != 0u)
            {
                g_particles.Store3(value307 + g_fieldOffsets[3].y,
                    uint3(asuint(sum259.x), asuint(sum260), asuint(sum259.y)));
            }

            if (g_useEmitterGradient)
            {
                value334 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
            }

            if (g_fieldOffsets[2].w != 0u)
            {
                uint4 value335 = uint4(value334 * 255.0);

                g_particles.Store(value307 + g_fieldOffsets[2].w, (value335.w & 255u)
                    | (((value335.x << 24) | ((((value335.y & 255u) << 16) | 0u) & 0xffffffu))
                    + (((value335.z & 255u) << 8) | 0u) & 0xffffff00u));
            }

            if (g_fieldOffsets[3].z != 0u)
            {
                uint3 value336 = f32tof16(normalize(float3(sum256, sum255, sum257)) * 0.5 + 0.5);
                uint2 value337 = value336.xy << uint2(17u, 6u);

                g_particles.Store(value307 + g_fieldOffsets[3].z,
                    ((value337.y & 0x1ffc00u & 0x1fffffu) | (value337.x & 0xffe00000u)) + (value336.z >> 5u & 1023u));
            }

            if (0u >= g_fieldOffsets[2].z)
            {
                if (condition5 && g_injectAlbedoColor)
                {
                    g_particles.Store(value307 + g_fieldOffsets[2].w, asuint(normal4));
                }
            }
        }
    }
}

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 7; int sensor = 1; int externalAttributes = 0; int dispatchOrderAttribute = 24; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_allowTinySpawn, g_directionModes, g_stickToTerrain);
    }
}

technique PARTICLE_SPAWN_KERNEL < int fieldsMask = 7; int externalAttributes = 0; int dispatchOrderAttribute = 24; >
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_allowTinySpawn, g_directionModes, g_localSpaceParticles, g_stickToTerrain);
    }
}

