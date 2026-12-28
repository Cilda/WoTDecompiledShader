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
float4 g_pointParams0 < bool exposed = true; string groupName = "Point parameters"; string xyzName = "Center"; >;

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
"; > = 0 : [0, 1, 2, 3, 4];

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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID, uint3 groupThreadID
    : SV_GroupThreadID, uniform uint AllowTinySpawn, uniform int DirectionModes, uniform bool StickToTerrain)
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
                uint deadListValue = g_deadList[previous + 0xffffffffu];
                uint value3 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value5 = (value3 ^ value3 >> (value3 >> 28u) + 4u) * 0x108ef2d9u;
                uint value6 = ((value5 ^ value5 >> 22u) + deadListValue) * 0x2c9277b5u + 0xac564b05u;
                uint value7 = (value6 ^ value6 >> (value6 >> 28u) + 4u) * 0x108ef2d9u;
                uint value8 = value7 ^ value7 >> 22u;
                bool condition = g_fieldOffsets[2].z != 0u;
                float value16;
                float3 value17;

                if (condition)
                {
                    uint value9 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value10 = uint(float(uint(g_particleTime)) * 10024.0 + float(value8)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value11 = (value10 ^ value10 >> (value10 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value12 = value11 >> 22u;
                    uint value13 = uint(float(value9) * (asfloat(((value11 ^ value12) >> 9u) + 0x3f800000u) - 1.0));
                    uint value14 = value8 * 0x2c9277b5u + 0xac564b05u;
                    uint value15 = (value14 ^ value14 >> (value14 >> 28u) + 4u) * 0x108ef2d9u;

                    value8 = value15 ^ value15 >> 22u;
                    value16 = g_meshSamplesStatic[value13].normal.w;
                    value17 = mul(float4(g_meshSamplesStatic[value13].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value16 = 0.0;
                    value17 = 0.0;
                }

                float3 sum = g_epicenterOffsetModifier + g_pointParams0.xyz;
                uint value106 = groupID.x << 5u;
                uint value107 = value106 + 32u;
                float sum9, sum7, sum8;
                uint value27;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value18 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value19 = value18.y * value18.z + value18.x;
                    uint value20 = value18.z * value19 + value18.y;
                    uint value21 = value19 * value20 + value18.z;
                    uint value22 = value20 >> 16u ^ value20;
                    uint value23 = value21 >> 16u ^ value21;
                    uint value24 = value22 * value23 + (value19 >> 16u ^ value19);
                    uint value25 = value23 * value24 + value22;
                    float sum1 = asfloat((value24 >> 9u) + 0x3f800000u) - 1.0;
                    float sum2 = asfloat((value25 >> 9u) + 0x3f800000u) - 1.0;
                    float sum3 = asfloat((value24 * value25 + value23 >> 9u) + 0x3f800000u) - 1.0;
                    uint value26 = (value18.w ^ value18.w >> (value18.w >> 28u) + 4u) * 0x108ef2d9u;

                    value27 = value26 ^ value26 >> 22u;

                    uint2 value28 = (value27 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value29 = value28.x * value28.y + (value27 * 0x19660du + 0x3c6ef35fu);
                    uint value30 = value28.y * value29 + value28.x;
                    uint value31 = value29 * value30 + value28.y;
                    uint value32 = value30 >> 16u ^ value30;
                    uint value33 = value31 >> 16u ^ value31;
                    uint value34 = value32 * value33 + (value29 >> 16u ^ value29);
                    uint value35 = value33 * value34 + value32;
                    float sum4 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.5;
                    float sum5 = asfloat((value35 >> 9u) + 0x3f800000u) - 1.5;
                    float sum6 = asfloat((value34 * value35 + value33 >> 9u) + 0x3f800000u) - 1.5;

                    sum7 = sum1 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0))
                        + g_directionParams0.x;
                    sum8 = sum2 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                        + g_directionParams0.y;
                    sum9 = sum3 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                        + g_directionParams0.z;
                }

                float sum19, sum20, sum21;
                float3 value58;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3)
                {
                    uint2 value37 = (value8 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value36 = value8 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value38 = value37.x * value37.y + value36.x;
                    uint value39 = value37.y * value38 + value37.x;
                    uint value40 = value38 * value39 + value37.y;
                    uint value41 = value39 >> 16u ^ value39;
                    uint value42 = value40 >> 16u ^ value40;
                    uint value43 = value41 * value42 + (value38 >> 16u ^ value38);
                    uint value44 = value42 * value43 + value41;
                    float sum10 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.0;
                    float sum11 = asfloat((value44 >> 9u) + 0x3f800000u) - 1.0;
                    float sum12 = asfloat((value43 * value44 + value42 >> 9u) + 0x3f800000u) - 1.0;
                    uint value45 = (value36.y ^ value36.y >> (value36.y >> 28u) + 4u) * 0x108ef2d9u;

                    value8 = value45 ^ value45 >> 22u;

                    float sum13, sum22, value56, sum14, sum15, sum23, sum24;

                    if (DirectionModes == 3)
                    {
                        sum13 = sum10 * 2.0 - 1.0;
                        sum14 = sum11 * 2.0 - 1.0;
                        sum15 = sum12 * 2.0 - 1.0;
                    }
                    else
                    {
                        uint2 value47 = (value8 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value46 = value8 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value48 = value47.x * value47.y + value46.x;
                        uint value49 = value47.y * value48 + value47.x;
                        uint value50 = value48 * value49 + value47.y;
                        uint value51 = value49 >> 16u ^ value49;
                        uint value52 = value50 >> 16u ^ value50;
                        uint value53 = value51 * value52 + (value48 >> 16u ^ value48);
                        uint value54 = value52 * value53 + value51;
                        float sum16 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.5;
                        float sum17 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.5;
                        float sum18 = asfloat((value53 * value54 + value52 >> 9u) + 0x3f800000u) - 1.5;
                        uint value55 = (value46.y ^ value46.y >> (value46.y >> 28u) + 4u) * 0x108ef2d9u;

                        sum19 = sum10 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0)) + sum7;
                        sum20 = sum11 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum17 ? 1 : 0) + (sum17 < 0.0 ? -1 : 0)) + sum8;
                        sum21 = sum12 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum18 ? 1 : 0) + (sum18 < 0.0 ? -1 : 0)) + sum9;

                        if (DirectionModes == 1)
                        {
                            sum22 = sum.x - sum19;
                            sum23 = sum.y - sum20;
                            sum24 = sum.z - sum21;
                        }

                        value8 = value55 ^ value55 >> 22u;

                        if (DirectionModes == 1)
                        {
                            value56 = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
                        }
                    }

                    float3 value57;

                    if (DirectionModes == 3)
                    {
                        value56 = dot(float3(sum13, sum14, sum15), float3(sum13, sum14, sum15));
                    }
                    else if (DirectionModes == 1)
                    {
                        value57 = normalize(float3(sum22, sum23, sum24));
                    }

                    if (DirectionModes == 3)
                    {
                        value57 = normalize(float3(sum13, sum14, sum15));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value58 = value56 < 1e-07 ? 0.0 : value57;
                    }
                }

                float product71, value105, product72, product70;

                if (g_asymmetryEnabled)
                {
                    uint value82, value64, value81, value66, value65;

                    if (DirectionModes == 2)
                    {
                        uint3 value59 = value4 * 0x19660du + 0x3c6ef35fu;
                        uint value60 = value59.y * value59.z + value59.x;
                        uint value61 = value59.z * value60 + value59.y;
                        uint value62 = value60 * value61 + value59.z;
                        uint value63 = value61 >> 16u ^ value61;

                        value64 = value62 >> 16u ^ value62;
                        value65 = value63 * value64 + (value60 >> 16u ^ value60);
                        value66 = value64 * value65 + value63;
                    }
                    else
                    {
                        uint value75;

                        if (DirectionModes == 1)
                        {
                            uint value67 = value27 * 0x2c9277b5u + 0xac564b05u;
                            uint value68 = (value67 ^ value67 >> (value67 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value69 = value68 ^ value68 >> 22u;
                            uint2 value70 = (value69 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value71 = value70.x * value70.y + (value69 * 0x19660du + 0x3c6ef35fu);
                            uint value72 = value70.y * value71 + value70.x;
                            uint value73 = value71 * value72 + value70.y;
                            uint value74 = value72 >> 16u ^ value72;

                            value75 = value73 >> 16u ^ value73;
                            value65 = value74 * value75 + (value71 >> 16u ^ value71);
                            value66 = value75 * value65 + value74;
                        }
                        else
                        {
                            uint3 value76 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value77 = value76.y * value76.z + value76.x;
                            uint value78 = value76.z * value77 + value76.y;
                            uint value79 = value77 * value78 + value76.z;
                            uint value80 = value78 >> 16u ^ value78;

                            value81 = value79 >> 16u ^ value79;
                            value82 = value80 * value81 + (value77 >> 16u ^ value77);
                            value66 = value81 * value82 + value80;
                        }

                        if (DirectionModes == 1)
                        {
                            value82 = value65 * value66 + value75;
                        }
                    }

                    if (DirectionModes == 2)
                    {
                        value82 = value65 * value66 + value64;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4)
                    {
                        value65 = value82 * value66 + value81;
                    }

                    float product = g_noiseParameters1.x * (asfloat((value82 >> 9u) + 0x3f800000u) - 1.0);
                    float sum25 = g_noiseParameters1.x * (asfloat((value66 >> 9u) + 0x3f800000u) - 1.0) + sum.y;
                    float product1 = g_noiseParameters1.x * (asfloat((value65 >> 9u) + 0x3f800000u) - 1.0);
                    float value83;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4)
                    {
                        value83 = product;
                    }
                    else
                    {
                        value83 = product1;
                        product1 = product;
                    }

                    float sum26 = value83 + sum.x;
                    float sum27 = product1 + sum.z;
                    float value84 = 1.0;
                    float value85 = 0.0;
                    float value87 = 0.0;
                    float value89 = g_noiseParameters0.y;
                    int index = 0;
                    float value88 = 0.0;
                    float value86 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product2 = sum26 * value89;
                        float product3 = sum25 * value89;
                        float product4 = sum27 * value89;
                        float product5 = sum26 * value89;
                        float product6 = sum25 * value89;
                        float product7 = sum27 * value89;
                        float sum29, sum33, product36, product17, sum38, sum70, product38, sum110, product63,
                            product67, sum113, product69, sum65, sum66, sum97, sum99, sum101, sum67, sum69, sum104,
                            sum107, sum71, sum112, product16, product64, product37, sum72, product68, sum114, sum61,
                            sum63, sum74, product34, product65, product35, sum58, product66, sum115;
                        float3 sum73, sum116;

                        if (DirectionModes == 0)
                        {
                            float value90 = floor(product2);
                            float value91 = floor(product3);
                            float value92 = floor(product4);
                            float sum28 = product5 - value90;

                            sum29 = product6 - value91;
                            sum74 = product7 - value92;

                            float sum75 = sum74 - 1.0;
                            float sum76 = value90 - floor(value90 * 0.014492754) * 69.0;
                            float sum77 = value91 - floor(value91 * 0.014492754) * 69.0;
                            float sum78 = value92 - floor(value92 * 0.014492754) * 69.0;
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
                            float value93 = floor(product5);
                            float sum30 = value93 - floor(value93 * 0.014492754) * 69.0;
                            float sum31 = sum30 + 50.0;
                            float sum32 = (67.5 >= sum30 ? 1.0 : 0.0) * (sum30 + 1.0) + 50.0;
                            float product8 = sum31 * sum31;
                            float product9 = sum32 * sum32;
                            float value94 = floor(product6);

                            sum33 = product3 - value94;

                            float sum34 = value94 - floor(value94 * 0.014492754) * 69.0;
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

                            float value95 = floor(product7);
                            float sum39 = product4 - value95;
                            float sum40 = sum39 - 1.0;
                            float sum41 = value95 - floor(value95 * 0.014492754) * 69.0;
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

                            float sum59 = product2 - value93;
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

                        float value96;

                        if (DirectionModes == 0)
                        {
                            value96 = dot(float4(sum97, sum104 * product67, product68 * sum107, product68
                                * (sum112 * product67)), (product63 * sum115).xxxx) + sum116.x;
                        }
                        else
                        {
                            value96 = sum73.x + dot(float4(sum65, sum67 * product17, product35 * sum69, product35
                                * (sum71 * product17)), (sum72 * product36).xxxx);
                        }

                        float value97;

                        if (DirectionModes == 0)
                        {
                            value97 = dot(float4(sum99, product66 * sum104, product68 * sum110, product68 * product69),
                                (product64 * (sum29 * sum113 + 30.0)).xxxx) + sum116.y;
                        }
                        else
                        {
                            value97 = dot(float4(sum66, sum67 * product37, product35 * sum70, product35 * product38),
                                ((sum33 * sum38 + 30.0) * product16).xxxx) + sum73.y;
                        }

                        float value98;

                        if (DirectionModes == 0)
                        {
                            value98 = dot(float4(sum101, product66 * sum107, product67 * sum110, product67
                                * product69), (product65 * (sum74 * sum114 + 30.0)).xxxx) + sum116.z;
                        }
                        else
                        {
                            value98 = dot(float4(sum63 - sum61, product37 * sum69, product17 * sum70, product17
                                * product38), (sum58 * product34).xxxx) + sum73.z;
                        }

                        value85 += value84;
                        value87 += value84 * value97 * 1.1547005;
                        value89 *= g_noiseParameters0.w;
                        index += 1;
                        value88 += value84 * value98 * 1.1547005;
                        value86 += value84 * value96 * 1.1547005;
                        value84 *= g_noiseParameters0.z;
                    }

                    float ratio4 = value86 / value85;
                    float value99;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value99 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value99 = ratio4;
                    }

                    float value100;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value100 = ratio4;
                    }
                    else
                    {
                        value100 = g_asymmetryInfluence.y;
                    }

                    float ratio5 = value87 / value85;
                    float value101;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value101 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value101 = ratio5;
                    }

                    float value102;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value102 = ratio5;
                    }
                    else
                    {
                        value102 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value88 / value85;
                    float value103;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value103 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value103 = ratio6;
                    }

                    float value104;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value104 = ratio6;
                    }
                    else
                    {
                        value104 = g_asymmetryInfluence.y;
                    }

                    product70 = ratio4 * value99;
                    product71 = ratio5 * value101;
                    product72 = ratio6 * value103;

                    float product75 = ratio4 * g_noiseParameters1.z;
                    float product76 = ratio5 * g_noiseParameters1.z;
                    float product77 = ratio6 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product70 += value58.x;
                        product71 += value58.y;
                        product72 += value58.z;
                    }

                    float product73 = value100 * product70;
                    float product74 = value102 * product71;

                    value105 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum = float3(sum.x + (product73 * g_asymmetryInfluence.x + product75), sum.y
                        + (product74 * g_asymmetryInfluence.x + product76), sum.z
                        + (value104 * product72 * g_asymmetryInfluence.x + product77));
                }
                else
                {
                    value105 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product71 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product71 = value58.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product72 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product72 = value58.z;
                    }

                    if (DirectionModes == 0)
                    {
                        product70 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product70 = value58.x;
                    }
                }

                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value107);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value107);
                }

                uint2 sensorDataStaticXy;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value107 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value108 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction = normalize(float3(f16tof32(value108 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value109 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum117 = value109 * direction.yzx - direction * value109.yzx;
                float3 direction1;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    direction1 = normalize(sum117.xzy);
                }

                float2 sum126;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum126 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value110;
                float2 product79;
                float3 direction2;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    direction2 = normalize(sum117.zxy);
                    product79 = direction.xz * direction2.xz;
                    value110 = direction2.y;
                }
                else
                {
                    value110 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product78 = direction * direction2.yzx;
                float sum118 = direction.y * value110 - product78.z;
                float value111;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    value111 = product79.x;
                }
                else
                {
                    value111 = product78.x;
                }

                float sum120 = value111 - product78.y;
                float dotProduct = dot(float4(sum, 1.0),
                    float4(direction2.z, sum118, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct2 = dot(float4(sum, 1.0),
                    float4(value110, sum120, direction.z, asfloat(sensorDataStaticXy.x)));
                float dotProduct1;
                float3 value120;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    float sum119 = product79.y - product78.x;
                    float sum121, sum123;

                    if (DirectionModes == 2)
                    {
                        sum121 = dotProduct - sum19;
                        sum123 = dotProduct2 - sum21;
                    }

                    float3 value112;

                    if (DirectionModes == 2 || DirectionModes == 4 || !StickToTerrain)
                    {
                        dotProduct1 = dot(float4(sum, 1.0),
                            float4(direction2.x, sum119, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum122 = dotProduct1 - sum20;

                            value112 = dot(float3(sum121, sum122, sum123), float3(sum121, sum122, sum123)) < 1e-07
                                ? 0.0 : normalize(float3(sum121, sum122, sum123));
                        }
                    }

                    float dotProduct3, dotProduct4, dotProduct5, value118;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        dotProduct3 = dot(float3(product70, product71, product72),
                            float3(direction2.z, sum118, direction.x));
                        dotProduct4 = dot(float3(product70, product71, product72),
                            float3(direction2.x, sum119, direction.y));
                        dotProduct5 = dot(float3(product70, product71, product72),
                            float3(direction2.y, sum120, direction.z));
                        value118 = dot(float3(dotProduct3, dotProduct4, dotProduct5),
                            float3(dotProduct3, dotProduct4, dotProduct5));
                    }
                    else if (DirectionModes == 2)
                    {
                        value118 = dot(value112, value112);
                    }

                    float3 value119;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value119 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                    }
                    else if (DirectionModes == 2)
                    {
                        value119 = normalize(value112).zyx;
                    }

                    if (DirectionModes != 4)
                    {
                        value120 = value118 < 1e-07 ? 0.0 : value119;
                    }
                }

                float product80, value117;
                float2 sum129;
                float3 direction3;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum124 = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum125 = min(max(dotProduct2, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value113 = min(sum126.x, max(floor(sum124 * g_atlasDescHM.grid.x), 0.0));
                    float value114 = min(sum126.y, max(floor(sum125 * g_atlasDescHM.grid.y), 0.0));
                    float sum127 = sum124 * g_atlasDescHM.grid.x - value113;
                    float sum128 = sum125 * g_atlasDescHM.grid.y - value114;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value113 + 0.5) * g_atlasDescHM.grid.z, (value114 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value115 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value116 = floor(atlasIndirectHMSample.x - value115 / g_atlasDescHM.grid.z);
                    float blended = lerp((value116 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value116 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum127);
                    float blended1 = lerp((value115 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value115 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum128);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum129 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product80 = sum129.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product80, 1.0, sum129.y));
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
                        value117 = rsqrt(dot(float3(-sum129.x, 1.0, sum129.y), float3(product80, 1.0, sum129.y)));
                    }
                }

                float value121;

                if (DirectionModes != 4)
                {
                    value121 = value120.x;
                }
                else if (StickToTerrain)
                {
                    value121 = direction3.z;
                }
                else
                {
                    value121 = value117 * sum129.y;
                }

                float value122;

                if (DirectionModes != 4)
                {
                    value122 = value120.y;
                }
                else if (StickToTerrain)
                {
                    value122 = direction3.y;
                }
                else
                {
                    value122 = value117 * 1.0;
                }

                float value123;

                if (DirectionModes != 4)
                {
                    value123 = value120.z;
                }
                else if (StickToTerrain)
                {
                    value123 = direction3.x;
                }
                else
                {
                    value123 = value117 * product80;
                }

                float value140, value124, value139, product87, product88;
                uint value133;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value106 + 48u);

                    value124 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value125 = value8 * 0x2c9277b5u + 0xac564b05u;
                    uint value126 = (value125 ^ value125 >> (value125 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value127 = value126 ^ value126 >> 22u;
                    float particleCurvesX = asfloat((value127 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value124 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product81 = value105 * blended3;
                    uint value128 = (g_syncVelocityAndInertia ? value8 : value127) * 0x2c9277b5u + 0xac564b05u;
                    uint value129 = (value128 ^ value128 >> (value128 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value130 = value129 >> 22u;
                    uint value131 = value127 * 0x2c9277b5u + 0xac564b05u;
                    uint value132 = (value131 ^ value131 >> (value131 >> 28u) + 4u) * 0x108ef2d9u;

                    value133 = value132 ^ value132 >> 22u;

                    float3 product82 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value129 ^ value130) >> 9u) + 0x3f800000u) - 1.0));
                    float product83 = value121 * product81;
                    float product84 = value123 * product81;
                    float value134;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value134 = product83;
                    }
                    else
                    {
                        value134 = product84;
                        product84 = product83;
                    }

                    if (g_continuousPosition)
                    {
                        uint value135 = value133 * 0x2c9277b5u + 0xac564b05u;
                        uint value136 = (value135 ^ value135 >> (value135 >> 28u) + 4u) * 0x108ef2d9u;

                        value133 = value136 ^ value136 >> 22u;

                        float sum130 = asfloat((value133 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product85 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum130;

                        dotProduct += product85.x;
                        dotProduct2 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum130;
                        dotProduct1 += product85.y;
                    }

                    value139 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    value140 = value122 * product81 + product82.y;
                    product87 = value134 + product82.x;
                    product88 = product84 + product82.z;
                }
                else
                {
                    uint value137 = value8 * 0x2c9277b5u + 0xac564b05u;
                    uint value138 = (value137 ^ value137 >> (value137 >> 28u) + 4u) * 0x108ef2d9u;

                    value133 = value138 ^ value138 >> 22u;

                    float particleCurvesX1 = asfloat((value133 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product86 = value105 * blended4;

                    product87 = product86 * value121;
                    product88 = product86 * value123;
                    value139 = 1.0;
                    value140 = product86 * value122;
                    value124 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4)
                    {
                        float next = product88;

                        product88 = product87;
                        product87 = next;
                    }
                }

                uint value141 = value133 * 0x2c9277b5u + 0xac564b05u;
                uint value142 = (value141 ^ value141 >> (value141 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value142 ^ value142 >> 22u;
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
                        float3(value124 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct6 = dot(float3(product87, value140, product88), float3(product87, value140, product88));

                if (0.5 < g_survivability.z)
                {
                    uint value143 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value144 = (value143 ^ value143 >> (value143 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value144 ^ value144 >> 22u;
                    float blended6 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct6 < blended6 * blended6)
                    {
                        uint previous2;

                        g_counters.InterlockedAdd(value2, 1u, previous2);
                        g_deadList[previous2] = deadListValue;
                    }
                    else
                    {
                        uint value145 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value146 = deadListValue * g_particleStride;
                        uint3 value147 = value146 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value147.x,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        g_particles.Store3(value147.z, uint3(asuint(product87), asuint(value140), asuint(product88)));
                        g_particles.Store(value147.y, (value145 << 20)
                            | (uint(min(float(value145) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value139 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value124 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition1 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value148 = g_syncVelocityAndSize ? value8 : value133;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value149 = uint(g_behaviourFields[index3].w);
                            bool condition2 = value149 == g_fieldOffsets[1].z;
                            uint value150 = (condition1 && condition2 ? value148 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value151 = (value150 ^ value150 >> (value150 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value151 ^ value151 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value146 + value149,
                                asuint((condition2 ? value139 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value152 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value153 = (value152 ^ value152 >> (value152 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value153 ^ value153 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value155 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value154 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value156 = value155.x * value155.y + value154.x;
                            uint value157 = value155.y * value156 + value155.x;
                            uint value158 = value156 * value157 + value155.y;
                            uint value159 = value157 >> 16u ^ value157;
                            uint value160 = value158 >> 16u ^ value158;
                            uint value161 = value159 * value160 + (value156 >> 16u ^ value156);
                            uint value162 = value160 * value161 + value159;
                            uint value163 = value161 >> 9u;
                            uint value164 = value162 >> 9u;
                            uint value165 = value161 * value162 + value160 >> 9u;
                            float3 value166 = g_randomAxis
                                ? float3(asfloat(value163 + 0x3f800000u) - 1.0, asfloat(value164 + 0x3f800000u) - 1.0,
                                asfloat(value165 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value167 = (value154.y ^ value154.y >> (value154.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value168 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value169 = (value167 ^ value167 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value170 = (value169 ^ value169 >> (value169 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum131 = asfloat(((value170 ^ value170 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum131);
                            uint3 value171 = f32tof16(dot(value166, value166) < 1e-07 ? 0.5 : normalize(value166) * 0.5
                                + 0.5);
                            uint2 value172 = value171.xy << uint2(17u, 6u);

                            g_particles.Store2(value146 + g_fieldOffsets[0].w,
                                uint2(((value172.y & 0x1ffc00u & 0x1fffffu) | (value172.x & 0xffe00000u))
                                + (value171.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value168.x, value168.y, sum131))));
                        }

                        float4 value173;

                        if (condition)
                        {
                            g_particles.Store3(value146 + g_fieldOffsets[2].z, asuint(value17));

                            float product89 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product90 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value173 = g_injectAlbedoColor
                                ? float4(product89 * 0.003921569, product90 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value173 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value146 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value173 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value124, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value174 = uint4(value173 * 255.0);

                            g_particles.Store(value146 + g_fieldOffsets[2].w, (value174.w & 255u)
                                | (((value174.x << 24) | ((((value174.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value174.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value175 = f32tof16(normalize(float3(product87, value140, product88)) * 0.5 + 0.5);
                            uint2 value176 = value175.xy << uint2(17u, 6u);

                            g_particles.Store(value146 + g_fieldOffsets[3].z,
                                ((value176.y & 0x1ffc00u & 0x1fffffu) | (value176.x & 0xffe00000u))
                                + (value175.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value177 = uint(min(blended5, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value178 = deadListValue * g_particleStride;
                    uint3 value179 = value178 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value179.x, uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    g_particles.Store3(value179.z, uint3(asuint(product87), asuint(value140), asuint(product88)));
                    g_particles.Store(value179.y, (value177 << 20)
                        | (uint(min(float(value177) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value139 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value124 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition3 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value180 = g_syncVelocityAndSize ? value8 : value133;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value181 = uint(g_behaviourFields[index4].w);
                        bool condition4 = value181 == g_fieldOffsets[1].z;
                        uint value182 = (condition3 && condition4 ? value180 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value183 = (value182 ^ value182 >> (value182 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value183 ^ value183 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value178 + value181,
                            asuint((condition4 ? value139 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value184 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value185 = (value184 ^ value184 >> (value184 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value185 ^ value185 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value187 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value186 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value188 = value187.x * value187.y + value186.x;
                        uint value189 = value187.y * value188 + value187.x;
                        uint value190 = value188 * value189 + value187.y;
                        uint value191 = value189 >> 16u ^ value189;
                        uint value192 = value190 >> 16u ^ value190;
                        uint value193 = value191 * value192 + (value188 >> 16u ^ value188);
                        uint value194 = value192 * value193 + value191;
                        uint value195 = value193 >> 9u;
                        uint value196 = value194 >> 9u;
                        uint value197 = value193 * value194 + value192 >> 9u;
                        float3 value198 = g_randomAxis
                            ? float3(asfloat(value195 + 0x3f800000u) - 1.0, asfloat(value196 + 0x3f800000u) - 1.0,
                            asfloat(value197 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value199 = (value186.y ^ value186.y >> (value186.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value200 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value201 = (value199 ^ value199 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value202 = (value201 ^ value201 >> (value201 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum132 = asfloat(((value202 ^ value202 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum132);
                        uint3 value203 = f32tof16(dot(value198, value198) < 1e-07 ? 0.5 : normalize(value198) * 0.5
                            + 0.5);
                        uint2 value204 = value203.xy << uint2(17u, 6u);

                        g_particles.Store2(value178 + g_fieldOffsets[0].w,
                            uint2(((value204.y & 0x1ffc00u & 0x1fffffu) | (value204.x & 0xffe00000u))
                            + (value203.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value200.x, value200.y, sum132))));
                    }

                    float4 value205;

                    if (condition)
                    {
                        g_particles.Store3(value178 + g_fieldOffsets[2].z, asuint(value17));

                        float product91 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product92 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value205 = g_injectAlbedoColor
                            ? float4(product91 * 0.003921569, product92 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value205 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value178 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value205 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value124, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value206 = uint4(value205 * 255.0);

                        g_particles.Store(value178 + g_fieldOffsets[2].w, (value206.w & 255u)
                            | (((value206.x << 24) | ((((value206.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value206.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value207 = f32tof16(normalize(float3(product87, value140, product88)) * 0.5 + 0.5);
                        uint2 value208 = value207.xy << uint2(17u, 6u);

                        g_particles.Store(value178 + g_fieldOffsets[3].z,
                            ((value208.y & 0x1ffc00u & 0x1fffffu) | (value208.x & 0xffe00000u))
                            + (value207.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value209 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value210 = (value209 ^ value209 >> (value209 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value210 ^ value210 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value211 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value211, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value211, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value212 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value214 = (value212 ^ value212 >> (value212 >> 28u) + 4u) * 0x108ef2d9u;
                uint value215 = ((value214 ^ value214 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value216 = (value215 ^ value215 >> (value215 >> 28u) + 4u) * 0x108ef2d9u;
                uint value217 = value216 ^ value216 >> 22u;
                bool condition5 = g_fieldOffsets[2].z != 0u;
                float value225;
                float3 value226;

                if (condition5)
                {
                    uint value218 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value219 = uint(float(uint(g_particleTime)) * 10024.0 + float(value217)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value220 = (value219 ^ value219 >> (value219 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value221 = value220 >> 22u;
                    uint value222 = uint(float(value218)
                        * (asfloat(((value220 ^ value221) >> 9u) + 0x3f800000u) - 1.0));
                    uint value223 = value217 * 0x2c9277b5u + 0xac564b05u;
                    uint value224 = (value223 ^ value223 >> (value223 >> 28u) + 4u) * 0x108ef2d9u;

                    value217 = value224 ^ value224 >> 22u;
                    value225 = g_meshSamplesStatic[value222].normal.w;
                    value226 = mul(float4(g_meshSamplesStatic[value222].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value225 = 0.0;
                    value226 = 0.0;
                }

                float3 sum133 = g_epicenterOffsetModifier + g_pointParams0.xyz;
                uint value315 = groupID.x << 5u;
                uint value316 = value315 + 32u;
                float sum140, sum141, sum142;
                uint value236;
                uint3 value213;

                if (DirectionModes == 1 || DirectionModes == 2)
                {
                    value213 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value227 = value213.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value228 = value227.y * value227.z + value227.x;
                    uint value229 = value227.z * value228 + value227.y;
                    uint value230 = value228 * value229 + value227.z;
                    uint value231 = value229 >> 16u ^ value229;
                    uint value232 = value230 >> 16u ^ value230;
                    uint value233 = value231 * value232 + (value228 >> 16u ^ value228);
                    uint value234 = value232 * value233 + value231;
                    float sum134 = asfloat((value233 >> 9u) + 0x3f800000u) - 1.0;
                    float sum135 = asfloat((value234 >> 9u) + 0x3f800000u) - 1.0;
                    float sum136 = asfloat((value233 * value234 + value232 >> 9u) + 0x3f800000u) - 1.0;
                    uint value235 = (value227.w ^ value227.w >> (value227.w >> 28u) + 4u) * 0x108ef2d9u;

                    value236 = value235 ^ value235 >> 22u;

                    uint2 value237 = (value236 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value238 = value237.x * value237.y + (value236 * 0x19660du + 0x3c6ef35fu);
                    uint value239 = value237.y * value238 + value237.x;
                    uint value240 = value238 * value239 + value237.y;
                    uint value241 = value239 >> 16u ^ value239;
                    uint value242 = value240 >> 16u ^ value240;
                    uint value243 = value241 * value242 + (value238 >> 16u ^ value238);
                    uint value244 = value242 * value243 + value241;
                    float sum137 = asfloat((value243 >> 9u) + 0x3f800000u) - 1.5;
                    float sum138 = asfloat((value244 >> 9u) + 0x3f800000u) - 1.5;
                    float sum139 = asfloat((value243 * value244 + value242 >> 9u) + 0x3f800000u) - 1.5;

                    sum140 = sum134 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum137 ? 1 : 0) + (sum137 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum141 = sum135 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum138 ? 1 : 0) + (sum138 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum142 = sum136 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum139 ? 1 : 0) + (sum139 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum152, sum153, sum154;
                float3 value267;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3)
                {
                    uint2 value246 = (value217 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value245 = value217 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value247 = value246.x * value246.y + value245.x;
                    uint value248 = value246.y * value247 + value246.x;
                    uint value249 = value247 * value248 + value246.y;
                    uint value250 = value248 >> 16u ^ value248;
                    uint value251 = value249 >> 16u ^ value249;
                    uint value252 = value250 * value251 + (value247 >> 16u ^ value247);
                    uint value253 = value251 * value252 + value250;
                    float sum143 = asfloat((value252 >> 9u) + 0x3f800000u) - 1.0;
                    float sum144 = asfloat((value253 >> 9u) + 0x3f800000u) - 1.0;
                    float sum145 = asfloat((value252 * value253 + value251 >> 9u) + 0x3f800000u) - 1.0;
                    uint value254 = (value245.y ^ value245.y >> (value245.y >> 28u) + 4u) * 0x108ef2d9u;

                    value217 = value254 ^ value254 >> 22u;

                    float sum146, sum155, value265, sum147, sum148, sum156, sum157;

                    if (DirectionModes == 3)
                    {
                        sum146 = sum143 * 2.0 - 1.0;
                        sum147 = sum144 * 2.0 - 1.0;
                        sum148 = sum145 * 2.0 - 1.0;
                    }
                    else
                    {
                        uint2 value256 = (value217 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value255 = value217 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value257 = value256.x * value256.y + value255.x;
                        uint value258 = value256.y * value257 + value256.x;
                        uint value259 = value257 * value258 + value256.y;
                        uint value260 = value258 >> 16u ^ value258;
                        uint value261 = value259 >> 16u ^ value259;
                        uint value262 = value260 * value261 + (value257 >> 16u ^ value257);
                        uint value263 = value261 * value262 + value260;
                        float sum149 = asfloat((value262 >> 9u) + 0x3f800000u) - 1.5;
                        float sum150 = asfloat((value263 >> 9u) + 0x3f800000u) - 1.5;
                        float sum151 = asfloat((value262 * value263 + value261 >> 9u) + 0x3f800000u) - 1.5;
                        uint value264 = (value255.y ^ value255.y >> (value255.y >> 28u) + 4u) * 0x108ef2d9u;

                        sum152 = sum143 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum149 ? 1 : 0) + (sum149 < 0.0 ? -1 : 0)) + sum140;
                        sum153 = sum144 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum150 ? 1 : 0) + (sum150 < 0.0 ? -1 : 0)) + sum141;
                        sum154 = sum145 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum151 ? 1 : 0) + (sum151 < 0.0 ? -1 : 0)) + sum142;

                        if (DirectionModes == 1)
                        {
                            sum155 = sum133.x - sum152;
                            sum156 = sum133.y - sum153;
                            sum157 = sum133.z - sum154;
                        }

                        value217 = value264 ^ value264 >> 22u;

                        if (DirectionModes == 1)
                        {
                            value265 = dot(float3(sum155, sum156, sum157), float3(sum155, sum156, sum157));
                        }
                    }

                    float3 value266;

                    if (DirectionModes == 3)
                    {
                        value265 = dot(float3(sum146, sum147, sum148), float3(sum146, sum147, sum148));
                    }
                    else if (DirectionModes == 1)
                    {
                        value266 = normalize(float3(sum155, sum156, sum157));
                    }

                    if (DirectionModes == 3)
                    {
                        value266 = normalize(float3(sum146, sum147, sum148));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value267 = value265 < 1e-07 ? 0.0 : value266;
                    }
                }

                float product163, value314, product164, product165;

                if (g_asymmetryEnabled)
                {
                    uint value291, value273, value290, value275, value274;

                    if (DirectionModes == 2)
                    {
                        uint3 value268 = value213 * 0x19660du + 0x3c6ef35fu;
                        uint value269 = value268.y * value268.z + value268.x;
                        uint value270 = value268.z * value269 + value268.y;
                        uint value271 = value269 * value270 + value268.z;
                        uint value272 = value270 >> 16u ^ value270;

                        value273 = value271 >> 16u ^ value271;
                        value274 = value272 * value273 + (value269 >> 16u ^ value269);
                        value275 = value273 * value274 + value272;
                    }
                    else
                    {
                        uint value284;

                        if (DirectionModes == 1)
                        {
                            uint value276 = value236 * 0x2c9277b5u + 0xac564b05u;
                            uint value277 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value278 = value277 ^ value277 >> 22u;
                            uint2 value279 = (value278 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value280 = value279.x * value279.y + (value278 * 0x19660du + 0x3c6ef35fu);
                            uint value281 = value279.y * value280 + value279.x;
                            uint value282 = value280 * value281 + value279.y;
                            uint value283 = value281 >> 16u ^ value281;

                            value284 = value282 >> 16u ^ value282;
                            value274 = value283 * value284 + (value280 >> 16u ^ value280);
                            value275 = value284 * value274 + value283;
                        }
                        else
                        {
                            uint3 value285 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value286 = value285.y * value285.z + value285.x;
                            uint value287 = value285.z * value286 + value285.y;
                            uint value288 = value286 * value287 + value285.z;
                            uint value289 = value287 >> 16u ^ value287;

                            value290 = value288 >> 16u ^ value288;
                            value291 = value289 * value290 + (value286 >> 16u ^ value286);
                            value275 = value290 * value291 + value289;
                        }

                        if (DirectionModes == 1)
                        {
                            value291 = value274 * value275 + value284;
                        }
                    }

                    if (DirectionModes == 2)
                    {
                        value291 = value274 * value275 + value273;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4)
                    {
                        value274 = value291 * value275 + value290;
                    }

                    float product93 = g_noiseParameters1.x * (asfloat((value291 >> 9u) + 0x3f800000u) - 1.0);
                    float sum158 = g_noiseParameters1.x * (asfloat((value275 >> 9u) + 0x3f800000u) - 1.0) + sum133.y;
                    float product94 = g_noiseParameters1.x * (asfloat((value274 >> 9u) + 0x3f800000u) - 1.0);
                    float value292;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4)
                    {
                        value292 = product93;
                    }
                    else
                    {
                        value292 = product94;
                        product94 = product93;
                    }

                    float sum159 = value292 + sum133.x;
                    float sum160 = product94 + sum133.z;
                    float value293 = 1.0;
                    float value294 = 0.0;
                    float value295 = 0.0;
                    float value298 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value296 = 0.0;
                    float value297 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product95 = sum159 * value298;
                        float product96 = sum158 * value298;
                        float product97 = sum160 * value298;
                        float product98 = sum159 * value298;
                        float product99 = sum158 * value298;
                        float product100 = sum160 * value298;
                        float sum162, sum166, product109, product110, sum171, sum194, sum196, sum203, product131,
                            sum243, product157, product160, sum246, product162, sum198, sum199, sum230, sum232, sum234,
                            sum200, sum202, sum237, sum240, sum204, sum245, product129, product156, product130, sum205,
                            product159, sum248, sum207, product127, product158, product128, sum191, product161, sum247;
                        float3 sum206, sum249;

                        if (DirectionModes == 0)
                        {
                            float value299 = floor(product95);
                            float value300 = floor(product96);
                            float value301 = floor(product97);
                            float sum161 = product98 - value299;

                            sum162 = product99 - value300;
                            sum207 = product100 - value301;

                            float sum208 = sum207 - 1.0;
                            float sum209 = value299 - floor(value299 * 0.014492754) * 69.0;
                            float sum210 = value300 - floor(value300 * 0.014492754) * 69.0;
                            float sum211 = value301 - floor(value301 * 0.014492754) * 69.0;
                            float sum212 = sum209 + 50.0;
                            float sum213 = sum210 + 161.0;
                            float sum214 = (67.5 >= sum209 ? 1.0 : 0.0) * (sum209 + 1.0) + 50.0;
                            float sum215 = (67.5 >= sum210 ? 1.0 : 0.0) * (sum210 + 1.0) + 161.0;
                            float product132 = sum212 * sum212;
                            float product133 = sum213 * sum213;
                            float product134 = sum214 * sum214;
                            float product135 = sum215 * sum215;
                            float product136 = product133 * product132;
                            float product137 = product133 * product134;
                            float product138 = product135 * product132;
                            float product139 = product135 * product134;
                            float3 ratio9 = rcp(sum211 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum211 ? 1.0 : 0.0) * (sum211 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum216 = frac(ratio9 * product136) - 0.49999;
                            float3 sum217 = frac(ratio9 * product137) - 0.49999;
                            float3 sum218 = frac(ratio9 * product138) - 0.49999;
                            float3 sum219 = frac(ratio9 * product139) - 0.49999;
                            float3 sum220 = frac(ratio10 * product136) - 0.49999;
                            float3 sum221 = frac(ratio10 * product137) - 0.49999;
                            float3 sum222 = frac(ratio10 * product138) - 0.49999;
                            float3 sum223 = frac(ratio10 * product139) - 0.49999;
                            float2 product140 = sum216.xz * sum216.xz;
                            float2 product141 = sum217.xz * sum217.xz;
                            float2 product142 = sum218.xz * sum218.xz;
                            float2 product143 = sum219.xz * sum219.xz;
                            float2 product144 = sum220.xz * sum220.xz;
                            float2 product145 = sum221.xz * sum221.xz;
                            float2 product146 = sum222.xz * sum222.xz;
                            float2 product147 = sum223.xz * sum223.xz;
                            float3 product148 = sum216 * rsqrt(product140.y + (product140.x + sum216.y * sum216.y));
                            float3 product149 = sum217 * rsqrt(product141.y + (product141.x + sum217.y * sum217.y));
                            float3 product151 = sum219 * rsqrt(product143.y + (product143.x + sum219.y * sum219.y));
                            float3 product150 = sum218 * rsqrt(product142.y + (product142.x + sum218.y * sum218.y));
                            float3 product152 = sum220 * rsqrt(product144.y + (product144.x + sum220.y * sum220.y));
                            float3 product153 = sum221 * rsqrt(product145.y + (product145.x + sum221.y * sum221.y));
                            float3 product155 = sum223 * rsqrt(product147.y + (product147.x + sum223.y * sum223.y));
                            float3 product154 = sum222 * rsqrt(product146.y + (product146.x + sum222.y * sum222.y));
                            float sum224 = sum161 - 1.0;
                            float2 sum225 = sum162 + float2(0.0, -1.0);
                            float sum226 = sum207 * product148.z + (sum161 * product148.x + product148.y * sum225.x);
                            float sum227 = sum207 * product150.z + (sum161 * product150.x + product150.y * sum225.y);
                            float sum228 = sum208 * product152.z + (sum161 * product152.x + product152.y * sum225.x);
                            float sum229 = sum208 * product154.z + (sum161 * product154.x + product154.y * sum225.y);

                            sum230 = sum207 * product149.z + (sum224 * product149.x + product149.y * sum225.x) - sum226;

                            float3 sum231 = product149 - product148;

                            sum232 = sum227 - sum226;

                            float3 sum233 = product150 - product148;

                            sum234 = sum228 - sum226;

                            float3 sum235 = product152 - product148;
                            float3 sum236 = product151 - product150;

                            sum237 = sum207 * product151.z + (sum224 * product151.x + product151.y * sum225.y) - sum227
                                - sum230;

                            float3 sum238 = product153 - product152;
                            float sum239 = sum208 * product153.z + (sum224 * product153.x + product153.y * sum225.x)
                                - sum228;

                            sum240 = sum239 - sum230;

                            float3 sum241 = sum238 - sum231;
                            float3 sum242 = product154 - product152;

                            sum243 = sum229 - sum228 - sum232;

                            float3 sum244 = product155 - product154 - sum238 - (sum236 - sum231);

                            sum245 = sum208 * product155.z + (sum224 * product155.x + product155.y * sum225.y) - sum229
                                - sum239 - sum237;
                            product156 = sum161 * sum161;
                            product157 = sum162 * sum162;
                            product158 = sum207 * sum207;
                            product159 = sum161 * product156 * (sum161 * (sum161 * 6.0 - 15.0) + 10.0);
                            product160 = sum162 * product157 * (sum162 * (sum162 * 6.0 - 15.0) + 10.0);
                            product161 = sum207 * product158 * (sum207 * (sum207 * 6.0 - 15.0) + 10.0);
                            sum246 = sum162 * 30.0 - 60.0;
                            sum247 = sum207 * 30.0 - 60.0;
                            sum248 = sum161 * (sum161 * 30.0 - 60.0) + 30.0;
                            sum249 = product161 * (product159 * (product160 * sum244 + sum241) + sum235)
                                + (product160 * lerp(sum233, sum242, product161)
                                + (product159 * lerp(sum231, sum236, product160) + product148));
                            product162 = sum245 * product159;
                        }
                        else
                        {
                            float value302 = floor(product98);
                            float sum163 = value302 - floor(value302 * 0.014492754) * 69.0;
                            float sum164 = sum163 + 50.0;
                            float sum165 = (67.5 >= sum163 ? 1.0 : 0.0) * (sum163 + 1.0) + 50.0;
                            float product101 = sum164 * sum164;
                            float product102 = sum165 * sum165;
                            float value303 = floor(product99);

                            sum166 = product96 - value303;

                            float sum167 = value303 - floor(value303 * 0.014492754) * 69.0;
                            float sum168 = sum167 + 161.0;
                            float sum169 = (67.5 >= sum167 ? 1.0 : 0.0) * (sum167 + 1.0) + 161.0;
                            float product103 = sum168 * sum168;
                            float product104 = sum169 * sum169;
                            float product105 = product103 * product101;
                            float product106 = product103 * product102;
                            float product107 = product104 * product101;
                            float product108 = product104 * product102;
                            float2 sum170 = sum166 + float2(0.0, -1.0);

                            product109 = sum166 * sum166;
                            product110 = sum166 * product109 * (sum166 * (sum166 * 6.0 - 15.0) + 10.0);
                            sum171 = sum166 * 30.0 - 60.0;

                            float value304 = floor(product100);
                            float sum172 = product97 - value304;
                            float sum173 = sum172 - 1.0;
                            float sum174 = value304 - floor(value304 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum174 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum174 ? 1.0 : 0.0) * (sum174 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum175 = frac(ratio7 * product105) - 0.49999;
                            float3 sum176 = frac(ratio7 * product106) - 0.49999;
                            float3 sum177 = frac(ratio7 * product107) - 0.49999;
                            float3 sum178 = frac(ratio7 * product108) - 0.49999;
                            float3 sum179 = frac(ratio8 * product105) - 0.49999;
                            float3 sum180 = frac(ratio8 * product106) - 0.49999;
                            float3 sum181 = frac(ratio8 * product107) - 0.49999;
                            float3 sum182 = frac(ratio8 * product108) - 0.49999;
                            float2 product111 = sum175.xz * sum175.xz;
                            float2 product112 = sum176.xz * sum176.xz;
                            float2 product113 = sum177.xz * sum177.xz;
                            float2 product114 = sum178.xz * sum178.xz;
                            float2 product115 = sum179.xz * sum179.xz;
                            float2 product116 = sum180.xz * sum180.xz;
                            float2 product117 = sum181.xz * sum181.xz;
                            float2 product118 = sum182.xz * sum182.xz;
                            float3 product119 = sum175 * rsqrt(product111.y + (product111.x + sum175.y * sum175.y));
                            float3 product120 = sum176 * rsqrt(product112.y + (product112.x + sum176.y * sum176.y));
                            float3 product122 = sum178 * rsqrt(product114.y + (product114.x + sum178.y * sum178.y));
                            float3 product121 = sum177 * rsqrt(product113.y + (product113.x + sum177.y * sum177.y));
                            float3 product123 = sum179 * rsqrt(product115.y + (product115.x + sum179.y * sum179.y));
                            float3 product124 = sum180 * rsqrt(product116.y + (product116.x + sum180.y * sum180.y));
                            float3 product126 = sum182 * rsqrt(product118.y + (product118.x + sum182.y * sum182.y));
                            float3 product125 = sum181 * rsqrt(product117.y + (product117.x + sum181.y * sum181.y));
                            float3 sum183 = product120 - product119;
                            float3 sum184 = product121 - product119;
                            float3 sum185 = product123 - product119;
                            float3 sum186 = product122 - product121;
                            float3 sum187 = product124 - product123;
                            float3 sum188 = sum187 - sum183;
                            float3 sum189 = product125 - product123;
                            float3 sum190 = product126 - product125 - sum187 - (sum186 - sum183);

                            product127 = sum172 * sum172;
                            product128 = sum172 * product127 * (sum172 * (sum172 * 6.0 - 15.0) + 10.0);
                            sum191 = sum172 * (sum172 * 30.0 - 60.0) + 30.0;

                            float sum192 = product95 - value302;
                            float sum193 = sum192 - 1.0;

                            sum194 = sum172 * product119.z + (sum192 * product119.x + product119.y * sum170.x);

                            float sum195 = sum172 * product121.z + (sum192 * product121.x + product121.y * sum170.y);

                            sum196 = sum173 * product123.z + (sum192 * product123.x + product123.y * sum170.x);

                            float sum197 = sum173 * product125.z + (sum192 * product125.x + product125.y * sum170.y);

                            sum198 = sum172 * product120.z + (sum193 * product120.x + product120.y * sum170.x) - sum194;
                            sum199 = sum195 - sum194;
                            sum200 = sum172 * product122.z + (sum193 * product122.x + product122.y * sum170.y) - sum195
                                - sum198;

                            float sum201 = sum173 * product124.z + (sum193 * product124.x + product124.y * sum170.x)
                                - sum196;

                            sum202 = sum201 - sum198;
                            sum203 = sum197 - sum196 - sum199;
                            sum204 = sum173 * product126.z + (sum193 * product126.x + product126.y * sum170.y) - sum197
                                - sum201 - sum200;
                            product129 = sum192 * sum192;
                            product130 = sum192 * product129 * (sum192 * (sum192 * 6.0 - 15.0) + 10.0);
                            sum205 = sum192 * (sum192 * 30.0 - 60.0) + 30.0;
                            sum206 = product128 * (product130 * (product110 * sum190 + sum188) + sum185)
                                + (product110 * lerp(sum184, sum189, product128)
                                + (product130 * lerp(sum183, sum186, product110) + product119));
                            product131 = sum204 * product130;
                        }

                        float value305;

                        if (DirectionModes == 0)
                        {
                            value305 = dot(float4(sum230, sum237 * product160, product161 * sum240, product161
                                * (sum245 * product160)), (product156 * sum248).xxxx) + sum249.x;
                        }
                        else
                        {
                            value305 = sum206.x + dot(float4(sum198, sum200 * product110, product128 * sum202,
                                product128 * (sum204 * product110)), (sum205 * product129).xxxx);
                        }

                        float value306;

                        if (DirectionModes == 0)
                        {
                            value306 = dot(float4(sum232, product159 * sum237, product161 * sum243, product161
                                * product162), (product157 * (sum162 * sum246 + 30.0)).xxxx) + sum249.y;
                        }
                        else
                        {
                            value306 = dot(float4(sum199, sum200 * product130, product128 * sum203, product128
                                * product131), ((sum166 * sum171 + 30.0) * product109).xxxx) + sum206.y;
                        }

                        float value307;

                        if (DirectionModes == 0)
                        {
                            value307 = dot(float4(sum234, product159 * sum240, product160 * sum243, product160
                                * product162), (product158 * (sum207 * sum247 + 30.0)).xxxx) + sum249.z;
                        }
                        else
                        {
                            value307 = dot(float4(sum196 - sum194, product130 * sum202, product110 * sum203, product110
                                * product131), (sum191 * product127).xxxx) + sum206.z;
                        }

                        value294 += value293;
                        value295 += value293 * value305 * 1.1547005;
                        value298 *= g_noiseParameters0.w;
                        index5 += 1;
                        value296 += value293 * value306 * 1.1547005;
                        value297 += value293 * value307 * 1.1547005;
                        value293 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value295 / value294;
                    float value308;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value308 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value308 = ratio11;
                    }

                    float value309;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value309 = ratio11;
                    }
                    else
                    {
                        value309 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value296 / value294;
                    float value310;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value310 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value310 = ratio12;
                    }

                    float value311;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value311 = ratio12;
                    }
                    else
                    {
                        value311 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value297 / value294;
                    float value312;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value312 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value312 = ratio13;
                    }

                    float value313;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value313 = ratio13;
                    }
                    else
                    {
                        value313 = g_asymmetryInfluence.y;
                    }

                    product163 = ratio11 * value308;
                    product164 = ratio12 * value310;
                    product165 = ratio13 * value312;

                    float product168 = ratio11 * g_noiseParameters1.z;
                    float product169 = ratio12 * g_noiseParameters1.z;
                    float product170 = ratio13 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product163 += value267.x;
                        product164 += value267.y;
                        product165 += value267.z;
                    }

                    float product166 = value309 * product163;
                    float product167 = value311 * product164;

                    value314 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum133 = float3(sum133.x + (product166 * g_asymmetryInfluence.x + product168), sum133.y
                        + (product167 * g_asymmetryInfluence.x + product169), sum133.z
                        + (value313 * product165 * g_asymmetryInfluence.x + product170));
                }
                else
                {
                    value314 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product163 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product163 = value267.x;
                    }

                    if (DirectionModes == 0)
                    {
                        product164 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product164 = value267.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product165 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        product165 = value267.z;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value316);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value316);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value316 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value317 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction4 = normalize(float3(f16tof32(value317 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value318 = abs(direction4.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum250 = value318 * direction4.yzx - direction4 * value318.yzx;
                float3 direction5;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    direction5 = normalize(sum250.xzy);
                }

                float2 sum259;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum259 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value319;
                float2 product172;
                float3 direction6;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    direction6 = normalize(sum250.zxy);
                    product172 = direction4.xz * direction6.xz;
                    value319 = direction6.y;
                }
                else
                {
                    value319 = direction5.x;
                    direction6 = direction5.yyz;
                }

                float3 product171 = direction4 * direction6.yzx;
                float sum251 = direction4.y * value319 - product171.z;
                float value320;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    value320 = product172.x;
                }
                else
                {
                    value320 = product171.x;
                }

                float sum253 = value320 - product171.y;
                float dotProduct7 = dot(float4(sum133, 1.0),
                    float4(direction6.z, sum251, direction4.x, asfloat(sensorDataStaticX1)));
                float dotProduct9 = dot(float4(sum133, 1.0),
                    float4(value319, sum253, direction4.z, asfloat(sensorDataStaticXy1.x)));
                float dotProduct8;
                float3 value329;

                if (DirectionModes != 4 || !StickToTerrain)
                {
                    float sum252 = product172.y - product171.x;
                    float sum254, sum256;

                    if (DirectionModes == 2)
                    {
                        sum254 = dotProduct7 - sum152;
                        sum256 = dotProduct9 - sum154;
                    }

                    float3 value321;

                    if (DirectionModes == 2 || DirectionModes == 4 || !StickToTerrain)
                    {
                        dotProduct8 = dot(float4(sum133, 1.0),
                            float4(direction6.x, sum252, direction4.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum255 = dotProduct8 - sum153;

                            value321 = dot(float3(sum254, sum255, sum256), float3(sum254, sum255, sum256)) < 1e-07
                                ? 0.0 : normalize(float3(sum254, sum255, sum256));
                        }
                    }

                    float dotProduct10, dotProduct11, dotProduct12, value327;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        dotProduct10 = dot(float3(product163, product164, product165),
                            float3(direction6.z, sum251, direction4.x));
                        dotProduct11 = dot(float3(product163, product164, product165),
                            float3(direction6.x, sum252, direction4.y));
                        dotProduct12 = dot(float3(product163, product164, product165),
                            float3(direction6.y, sum253, direction4.z));
                        value327 = dot(float3(dotProduct10, dotProduct11, dotProduct12),
                            float3(dotProduct10, dotProduct11, dotProduct12));
                    }
                    else if (DirectionModes == 2)
                    {
                        value327 = dot(value321, value321);
                    }

                    float3 value328;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value328 = normalize(float3(dotProduct10, dotProduct11, dotProduct12));
                    }
                    else if (DirectionModes == 2)
                    {
                        value328 = normalize(value321).zyx;
                    }

                    if (DirectionModes != 4)
                    {
                        value329 = value327 < 1e-07 ? 0.0 : value328;
                    }
                }

                float product173, value326;
                float2 sum262;
                float3 direction7;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum257 = min(max(dotProduct7, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum258 = min(max(dotProduct9, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value322 = min(sum259.x, max(floor(sum257 * g_atlasDescHM.grid.x), 0.0));
                    float value323 = min(sum259.y, max(floor(sum258 * g_atlasDescHM.grid.y), 0.0));
                    float sum260 = sum257 * g_atlasDescHM.grid.x - value322;
                    float sum261 = sum258 * g_atlasDescHM.grid.y - value323;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value322 + 0.5) * g_atlasDescHM.grid.z, (value323 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value324 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value325 = floor(atlasIndirectHMSample1.x - value324 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value325 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value325 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum260);
                    float blended10 = lerp((value324 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value324 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum261);
                    float atlasTilesHMX1;
                    float2 blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum262 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product173 = sum262.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction7 = normalize(float3(product173, 1.0, sum262.y));
                        }
                    }
                    else
                    {
                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler, float4(float2(blended9, blended10), 0.0, 0.0)).x;
                    }

                    if (StickToTerrain)
                    {
                        if (DirectionModes == 4)
                        {
                            atlasTilesHMX1 = lerp(blended11.y, blended11.x,
                                frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                        }

                        dotProduct8 = atlasTilesHMX1 + g_terrainOffset;
                    }
                    else
                    {
                        value326 = rsqrt(dot(float3(-sum262.x, 1.0, sum262.y), float3(product173, 1.0, sum262.y)));
                    }
                }

                float value330;

                if (DirectionModes != 4)
                {
                    value330 = value329.x;
                }
                else if (StickToTerrain)
                {
                    value330 = direction7.z;
                }
                else
                {
                    value330 = value326 * sum262.y;
                }

                float value331;

                if (DirectionModes != 4)
                {
                    value331 = value329.y;
                }
                else if (StickToTerrain)
                {
                    value331 = direction7.y;
                }
                else
                {
                    value331 = value326 * 1.0;
                }

                float value332;

                if (DirectionModes != 4)
                {
                    value332 = value329.z;
                }
                else if (StickToTerrain)
                {
                    value332 = direction7.x;
                }
                else
                {
                    value332 = value326 * product173;
                }

                float value349, value333, value348, product180, product181;
                uint value342;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value315 + 48u);

                    value333 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value334 = value217 * 0x2c9277b5u + 0xac564b05u;
                    uint value335 = (value334 ^ value334 >> (value334 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value336 = value335 ^ value335 >> 22u;
                    float particleCurvesX5 = asfloat((value336 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended12 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX5);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended12 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value333 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product174 = value314 * blended12;
                    uint value337 = (g_syncVelocityAndInertia ? value217 : value336) * 0x2c9277b5u + 0xac564b05u;
                    uint value338 = (value337 ^ value337 >> (value337 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value339 = value338 >> 22u;
                    uint value340 = value336 * 0x2c9277b5u + 0xac564b05u;
                    uint value341 = (value340 ^ value340 >> (value340 >> 28u) + 4u) * 0x108ef2d9u;

                    value342 = value341 ^ value341 >> 22u;

                    float3 product175 = direction4
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value338 ^ value339) >> 9u) + 0x3f800000u) - 1.0));
                    float product176 = value330 * product174;
                    float product177 = value332 * product174;
                    float value343;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        value343 = product176;
                    }
                    else
                    {
                        value343 = product177;
                        product177 = product176;
                    }

                    if (g_continuousPosition)
                    {
                        uint value344 = value342 * 0x2c9277b5u + 0xac564b05u;
                        uint value345 = (value344 ^ value344 >> (value344 >> 28u) + 4u) * 0x108ef2d9u;

                        value342 = value345 ^ value345 >> 22u;

                        float sum263 = asfloat((value342 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product178 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum263;

                        dotProduct7 += product178.x;
                        dotProduct9 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum263;
                        dotProduct8 += product178.y;
                    }

                    value348 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    value349 = value331 * product174 + product175.y;
                    product180 = value343 + product175.x;
                    product181 = product177 + product175.z;
                }
                else
                {
                    uint value346 = value217 * 0x2c9277b5u + 0xac564b05u;
                    uint value347 = (value346 ^ value346 >> (value346 >> 28u) + 4u) * 0x108ef2d9u;

                    value342 = value347 ^ value347 >> 22u;

                    float particleCurvesX6 = asfloat((value342 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended13 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX6);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended13 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product179 = value314 * blended13;

                    product180 = product179 * value330;
                    product181 = product179 * value332;
                    value348 = 1.0;
                    value349 = product179 * value331;
                    value333 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4)
                    {
                        float next1 = product181;

                        product181 = product180;
                        product180 = next1;
                    }
                }

                uint value350 = value342 * 0x2c9277b5u + 0xac564b05u;
                uint value351 = (value350 ^ value350 >> (value350 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value351 ^ value351 >> 22u;
                float particleCurvesX7 = asfloat((index6 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended14 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX7);

                if (g_useEmitterLifetimeCurve)
                {
                    blended14 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value333 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct13 = dot(float3(product180, value349, product181),
                    float3(product180, value349, product181));

                if (0.5 < g_survivability.z)
                {
                    uint value352 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value353 = (value352 ^ value352 >> (value352 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value353 ^ value353 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct13 < blended15 * blended15)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value211, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value354 = uint(min(blended14, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value355 = deadListValue1 * g_particleStride;
                        uint3 value356 = value355 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value356.x,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        g_particles.Store3(value356.z, uint3(asuint(product180), asuint(value349), asuint(product181)));
                        g_particles.Store(value356.y, (value354 << 20)
                            | (uint(min(float(value354) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value348 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value333 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition6 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value357 = g_syncVelocityAndSize ? value217 : value342;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value358 = uint(g_behaviourFields[index8].w);
                            bool condition7 = value358 == g_fieldOffsets[1].z;
                            uint value359 = (condition6 && condition7 ? value357 : index7) * 0x2c9277b5u + 0xac564b05u;
                            uint value360 = (value359 ^ value359 >> (value359 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value360 ^ value360 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value355 + value358,
                                asuint((condition7 ? value348 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value361 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value362 = (value361 ^ value361 >> (value361 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value362 ^ value362 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value364 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value363 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value365 = value364.x * value364.y + value363.x;
                            uint value366 = value364.y * value365 + value364.x;
                            uint value367 = value365 * value366 + value364.y;
                            uint value368 = value366 >> 16u ^ value366;
                            uint value369 = value367 >> 16u ^ value367;
                            uint value370 = value368 * value369 + (value365 >> 16u ^ value365);
                            uint value371 = value369 * value370 + value368;
                            uint value372 = value370 >> 9u;
                            uint value373 = value371 >> 9u;
                            uint value374 = value370 * value371 + value369 >> 9u;
                            float3 value375 = g_randomAxis
                                ? float3(asfloat(value372 + 0x3f800000u) - 1.0, asfloat(value373 + 0x3f800000u) - 1.0,
                                asfloat(value374 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value376 = (value363.y ^ value363.y >> (value363.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value377 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value378 = (value376 ^ value376 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value379 = (value378 ^ value378 >> (value378 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum264 = asfloat(((value379 ^ value379 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum264);
                            uint3 value380 = f32tof16(dot(value375, value375) < 1e-07 ? 0.5 : normalize(value375) * 0.5
                                + 0.5);
                            uint2 value381 = value380.xy << uint2(17u, 6u);

                            g_particles.Store2(value355 + g_fieldOffsets[0].w,
                                uint2(((value381.y & 0x1ffc00u & 0x1fffffu) | (value381.x & 0xffe00000u))
                                + (value380.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value377.x, value377.y, sum264))));
                        }

                        float4 value382;

                        if (condition5)
                        {
                            g_particles.Store3(value355 + g_fieldOffsets[2].z, asuint(value226));

                            float product182 = float(asuint(value225) >> 24u) * g_colorModifier.x;
                            float2 product183 = float2(asuint(value225) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value382 = g_injectAlbedoColor
                                ? float4(product182 * 0.003921569, product183 * 0.003921569,
                                float(asuint(value225) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value382 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value355 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value382 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value333, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value383 = uint4(value382 * 255.0);

                            g_particles.Store(value355 + g_fieldOffsets[2].w, (value383.w & 255u)
                                | (((value383.x << 24) | ((((value383.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value383.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value384 = f32tof16(normalize(float3(product180, value349, product181)) * 0.5 + 0.5);
                            uint2 value385 = value384.xy << uint2(17u, 6u);

                            g_particles.Store(value355 + g_fieldOffsets[3].z,
                                ((value385.y & 0x1ffc00u & 0x1fffffu) | (value385.x & 0xffe00000u))
                                + (value384.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value386 = uint(min(blended14, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value387 = deadListValue1 * g_particleStride;
                    uint3 value388 = value387 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value388.x,
                        uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    g_particles.Store3(value388.z, uint3(asuint(product180), asuint(value349), asuint(product181)));
                    g_particles.Store(value388.y, (value386 << 20)
                        | (uint(min(float(value386) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value348 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value333 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value389 = g_syncVelocityAndSize ? value217 : value342;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value390 = uint(g_behaviourFields[index9].w);
                        bool condition9 = value390 == g_fieldOffsets[1].z;
                        uint value391 = (condition8 && condition9 ? value389 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value392 = (value391 ^ value391 >> (value391 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value392 ^ value392 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value387 + value390,
                            asuint((condition9 ? value348 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value393 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value394 = (value393 ^ value393 >> (value393 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value394 ^ value394 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value396 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value395 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value397 = value396.x * value396.y + value395.x;
                        uint value398 = value396.y * value397 + value396.x;
                        uint value399 = value397 * value398 + value396.y;
                        uint value400 = value398 >> 16u ^ value398;
                        uint value401 = value399 >> 16u ^ value399;
                        uint value402 = value400 * value401 + (value397 >> 16u ^ value397);
                        uint value403 = value401 * value402 + value400;
                        uint value404 = value402 >> 9u;
                        uint value405 = value403 >> 9u;
                        uint value406 = value402 * value403 + value401 >> 9u;
                        float3 value407 = g_randomAxis
                            ? float3(asfloat(value404 + 0x3f800000u) - 1.0, asfloat(value405 + 0x3f800000u) - 1.0,
                            asfloat(value406 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value408 = (value395.y ^ value395.y >> (value395.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value409 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value410 = (value408 ^ value408 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value411 = (value410 ^ value410 >> (value410 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum265 = asfloat(((value411 ^ value411 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum265);
                        uint3 value412 = f32tof16(dot(value407, value407) < 1e-07 ? 0.5 : normalize(value407) * 0.5
                            + 0.5);
                        uint2 value413 = value412.xy << uint2(17u, 6u);

                        g_particles.Store2(value387 + g_fieldOffsets[0].w,
                            uint2(((value413.y & 0x1ffc00u & 0x1fffffu) | (value413.x & 0xffe00000u))
                            + (value412.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value409.x, value409.y, sum265))));
                    }

                    float4 value414;

                    if (condition5)
                    {
                        g_particles.Store3(value387 + g_fieldOffsets[2].z, asuint(value226));

                        float product184 = float(asuint(value225) >> 24u) * g_colorModifier.x;
                        float2 product185 = float2(asuint(value225) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value414 = g_injectAlbedoColor
                            ? float4(product184 * 0.003921569, product185 * 0.003921569, float(asuint(value225) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value414 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value387 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value414 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value333, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value415 = uint4(value414 * 255.0);

                        g_particles.Store(value387 + g_fieldOffsets[2].w, (value415.w & 255u)
                            | (((value415.x << 24) | ((((value415.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value415.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value416 = f32tof16(normalize(float3(product180, value349, product181)) * 0.5 + 0.5);
                        uint2 value417 = value416.xy << uint2(17u, 6u);

                        g_particles.Store(value387 + g_fieldOffsets[3].z,
                            ((value417.y & 0x1ffc00u & 0x1fffffu) | (value417.x & 0xffe00000u))
                            + (value416.z >> 5u & 1023u));
                    }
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
            uint deadListValue = g_deadList[previous + 0xffffffffu];
            uint value1 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value2 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
            uint value3 = value2 ^ value2 >> 22u;
            uint value4 = (value3 + deadListValue) * 0x2c9277b5u + 0xac564b05u;
            uint value5 = (value4 ^ value4 >> (value4 >> 28u) + 4u) * 0x108ef2d9u;
            uint value6 = value5 ^ value5 >> 22u;
            bool condition = g_fieldOffsets[2].z != 0u;
            float value14;
            float3 value15;

            if (condition)
            {
                uint value7 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value8 = uint(float(uint(g_particleTime)) * 10024.0 + float(value6)) * 0x2c9277b5u + 0xac564b05u;
                uint value9 = (value8 ^ value8 >> (value8 >> 28u) + 4u) * 0x108ef2d9u;
                uint value10 = value9 >> 22u;
                uint value11 = uint(float(value7) * (asfloat(((value9 ^ value10) >> 9u) + 0x3f800000u) - 1.0));
                uint value12 = value6 * 0x2c9277b5u + 0xac564b05u;
                uint value13 = (value12 ^ value12 >> (value12 >> 28u) + 4u) * 0x108ef2d9u;

                value6 = value13 ^ value13 >> 22u;
                value14 = g_meshSamplesStatic[value11].normal.w;
                value15 = mul(float4(g_meshSamplesStatic[value11].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value14 = 0.0;
                value15 = 0.0;
            }

            float3 sum = g_epicenterOffsetModifier + g_pointParams0.xyz;
            uint value33 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value41 = (value33 ^ value33 >> (value33 >> 28u) + 4u) * 0x108ef2d9u;
            uint value42 = value41 ^ value41 >> 22u;
            uint value44 = value42 * 0x2c9277b5u + 0xac564b05u;
            uint value52 = (value44 ^ value44 >> (value44 >> 28u) + 4u) * 0x108ef2d9u;
            uint value53 = value52 ^ value52 >> 22u;
            uint value109 = value53 * 0x2c9277b5u + 0xac564b05u;
            uint value110 = (value109 ^ value109 >> (value109 >> 28u) + 4u) * 0x108ef2d9u;
            uint value111 = value110 ^ value110 >> 22u;
            uint value112;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value112 = value42;
            }
            else if (DirectionModes == 1 || DirectionModes == 2)
            {
                value112 = value111;
            }
            else
            {
                value112 = value53;
            }

            float particleCurvesX = asfloat((value112 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useVelocityCurve)
            {
                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended2 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX);

            if (g_useEmitterSpeedCurve)
            {
                blended2 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            uint value113;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value113 = g_syncVelocityAndInertia ? value6 : value42;
            }
            else if (DirectionModes == 1 || DirectionModes == 2)
            {
                value113 = g_syncVelocityAndInertia ? value53 : value111;
            }
            else
            {
                value113 = g_syncVelocityAndInertia ? value42 : value53;
            }

            uint value114 = value113 * 0x2c9277b5u + 0xac564b05u;
            uint value115 = (value114 ^ value114 >> (value114 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product80 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value115 ^ value115 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value117 = value111 * 0x2c9277b5u + 0xac564b05u;
            uint value118 = (value117 ^ value117 >> (value117 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value118 ^ value118 >> 22u;
            float sum8, sum16, sum17, sum18, sum9, sum7;

            if (DirectionModes == 1 || DirectionModes == 2)
            {
                uint2 value16 = (g_particleEmitterSeed + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value17 = value16.x * value16.y + (g_particleEmitterSeed * 0x19660du + 0x3c6ef35fu);
                uint value18 = value16.y * value17 + value16.x;
                uint value19 = value17 * value18 + value16.y;
                uint value20 = value18 >> 16u ^ value18;
                uint value21 = value19 >> 16u ^ value19;
                uint value22 = value20 * value21 + (value17 >> 16u ^ value17);
                uint value23 = value21 * value22 + value20;
                float sum1 = asfloat((value22 >> 9u) + 0x3f800000u) - 1.0;
                float sum2 = asfloat((value23 >> 9u) + 0x3f800000u) - 1.0;
                float sum3 = asfloat((value22 * value23 + value21 >> 9u) + 0x3f800000u) - 1.0;
                uint2 value24 = (value3 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value25 = value24.x * value24.y + (value3 * 0x19660du + 0x3c6ef35fu);
                uint value26 = value24.y * value25 + value24.x;
                uint value27 = value25 * value26 + value24.y;
                uint value28 = value26 >> 16u ^ value26;
                uint value29 = value27 >> 16u ^ value27;
                uint value30 = value28 * value29 + (value25 >> 16u ^ value25);
                uint value31 = value29 * value30 + value28;
                float sum4 = asfloat((value30 >> 9u) + 0x3f800000u) - 1.5;
                float sum5 = asfloat((value31 >> 9u) + 0x3f800000u) - 1.5;
                float sum6 = asfloat((value30 * value31 + value29 >> 9u) + 0x3f800000u) - 1.5;

                sum7 = sum1 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum8 = sum2 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum9 = sum3 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                uint2 value43 = (value42 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value45 = value43.x * value43.y + (value42 * 0x19660du + 0x3c6ef35fu);
                uint value46 = value43.y * value45 + value43.x;
                uint value47 = value45 * value46 + value43.y;
                uint value48 = value46 >> 16u ^ value46;
                uint value49 = value47 >> 16u ^ value47;
                uint value50 = value48 * value49 + (value45 >> 16u ^ value45);
                uint value51 = value49 * value50 + value48;

                sum16 = asfloat((value50 >> 9u) + 0x3f800000u) - 1.5;
                sum17 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.5;
                sum18 = asfloat((value50 * value51 + value49 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum19, sum20, sum21;
            float3 value56;
            uint value121;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3)
            {
                uint2 value32 = (value6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value34 = value32.x * value32.y + (value6 * 0x19660du + 0x3c6ef35fu);
                uint value35 = value32.y * value34 + value32.x;
                uint value36 = value34 * value35 + value32.y;
                uint value37 = value35 >> 16u ^ value35;
                uint value38 = value36 >> 16u ^ value36;
                uint value39 = value37 * value38 + (value34 >> 16u ^ value34);
                uint value40 = value38 * value39 + value37;
                float sum10 = asfloat((value39 >> 9u) + 0x3f800000u) - 1.0;
                float sum11 = asfloat((value40 >> 9u) + 0x3f800000u) - 1.0;
                float sum12 = asfloat((value39 * value40 + value38 >> 9u) + 0x3f800000u) - 1.0;
                uint value119 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value120 = (value119 ^ value119 >> (value119 >> 28u) + 4u) * 0x108ef2d9u;

                value121 = value120 ^ value120 >> 22u;

                float sum13, sum14, sum15;

                if (DirectionModes == 3)
                {
                    sum13 = sum10 * 2.0 - 1.0;
                    sum14 = sum11 * 2.0 - 1.0;
                    sum15 = sum12 * 2.0 - 1.0;
                }
                else
                {
                    value111 = value121;
                }

                float sum22, value54, sum23, sum24;

                if (DirectionModes == 3)
                {
                    value111 = index1;
                }
                else
                {
                    sum19 = sum10 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0)) + sum7;
                    sum20 = sum11 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum17 ? 1 : 0) + (sum17 < 0.0 ? -1 : 0)) + sum8;
                    sum21 = sum12 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum18 ? 1 : 0) + (sum18 < 0.0 ? -1 : 0)) + sum9;

                    uint value122 = value121 * 0x2c9277b5u + 0xac564b05u;
                    uint value123 = (value122 ^ value122 >> (value122 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value123 ^ value123 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum22 = sum.x - sum19;
                        sum23 = sum.y - sum20;
                        sum24 = sum.z - sum21;
                        value54 = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
                    }
                }

                float3 value55;

                if (DirectionModes == 3)
                {
                    value54 = dot(float3(sum13, sum14, sum15), float3(sum13, sum14, sum15));
                }
                else if (DirectionModes == 1)
                {
                    value55 = normalize(float3(sum22, sum23, sum24));
                }

                if (DirectionModes == 3)
                {
                    value55 = normalize(float3(sum13, sum14, sum15));
                }

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value56 = value54 < 1e-07 ? 0.0 : value55;
                }
            }

            float product71, value97, product72, product70;

            if (g_asymmetryEnabled)
            {
                uint value74, value65, value73, value67, value66;

                if (DirectionModes == 1)
                {
                    uint value57 = value3 * 0x2c9277b5u + 0xac564b05u;
                    uint value58 = (value57 ^ value57 >> (value57 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value59 = value58 ^ value58 >> 22u;
                    uint2 value60 = (value59 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value61 = value60.x * value60.y + (value59 * 0x19660du + 0x3c6ef35fu);
                    uint value62 = value60.y * value61 + value60.x;
                    uint value63 = value61 * value62 + value60.y;
                    uint value64 = value62 >> 16u ^ value62;

                    value65 = value63 >> 16u ^ value63;
                    value66 = value64 * value65 + (value61 >> 16u ^ value61);
                    value67 = value65 * value66 + value64;
                }
                else
                {
                    uint2 value68 = (g_particleEmitterSeed + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value69 = value68.x * value68.y + (g_particleEmitterSeed * 0x19660du + 0x3c6ef35fu);
                    uint value70 = value68.y * value69 + value68.x;
                    uint value71 = value69 * value70 + value68.y;
                    uint value72 = value70 >> 16u ^ value70;

                    value73 = value71 >> 16u ^ value71;
                    value74 = value72 * value73 + (value69 >> 16u ^ value69);
                    value67 = value73 * value74 + value72;
                }

                if (DirectionModes == 1)
                {
                    value74 = value66 * value67 + value65;
                }
                else
                {
                    value66 = value74 * value67 + value73;
                }

                float product = g_noiseParameters1.x * (asfloat((value74 >> 9u) + 0x3f800000u) - 1.0);
                float sum25 = g_noiseParameters1.x * (asfloat((value67 >> 9u) + 0x3f800000u) - 1.0) + sum.y;
                float product1 = g_noiseParameters1.x * (asfloat((value66 >> 9u) + 0x3f800000u) - 1.0);
                float value75;

                if (DirectionModes != 1)
                {
                    value75 = product;
                }
                else
                {
                    value75 = product1;
                    product1 = product;
                }

                float sum26 = value75 + sum.x;
                float sum27 = product1 + sum.z;
                float value76 = 1.0;
                float value77 = 0.0;
                float value78 = g_noiseParameters0.y;
                float value80 = 0.0;
                int index = 0;
                float value81 = 0.0;
                float value79 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product2 = value78 * sum26;
                    float product3 = value78 * sum25;
                    float product4 = value78 * sum27;
                    float product5 = sum26 * value78;
                    float product6 = sum25 * value78;
                    float product7 = sum27 * value78;
                    float sum29, sum33, product34, product35, sum63, sum70, product38, sum110, product64, product68,
                        sum114, product69, sum65, sum66, sum97, sum99, sum101, sum67, sum69, sum104, sum107, sum74,
                        sum71, sum112, product16, product65, product17, sum38, sum58, product67, sum113, sum61,
                        product36, product63, product37, product66, sum115, sum72;
                    float3 sum73, sum116;

                    if (DirectionModes == 0)
                    {
                        float value82 = floor(product2);
                        float value83 = floor(product3);
                        float value84 = floor(product4);
                        float sum28 = product5 - value82;

                        sum29 = product6 - value83;
                        sum74 = product7 - value84;

                        float sum75 = sum74 - 1.0;
                        float sum76 = value82 - floor(value82 * 0.014492754) * 69.0;
                        float sum77 = value83 - floor(value83 * 0.014492754) * 69.0;
                        float sum78 = value84 - floor(value84 * 0.014492754) * 69.0;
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
                        float value85 = floor(product5);
                        float sum30 = value85 - floor(value85 * 0.014492754) * 69.0;
                        float sum31 = sum30 + 50.0;
                        float sum32 = (67.5 >= sum30 ? 1.0 : 0.0) * (sum30 + 1.0) + 50.0;
                        float product8 = sum31 * sum31;
                        float product9 = sum32 * sum32;
                        float value86 = floor(product6);

                        sum33 = product3 - value86;

                        float sum34 = value86 - floor(value86 * 0.014492754) * 69.0;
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

                        float value87 = floor(product7);
                        float sum39 = product4 - value87;
                        float sum40 = sum39 - 1.0;
                        float sum41 = value87 - floor(value87 * 0.014492754) * 69.0;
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

                        float sum59 = product2 - value85;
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

                    float value88;

                    if (DirectionModes == 0)
                    {
                        value88 = sum116.x + dot(float4(sum97, sum104 * product67, product68 * sum107, product68
                            * (sum112 * product67)), (sum115 * product63).xxxx);
                    }
                    else
                    {
                        value88 = dot(float4(sum65, sum67 * product17, product35 * sum69, product35
                            * (sum71 * product17)), (sum72 * product36).xxxx) + sum73.x;
                    }

                    float value89;

                    if (DirectionModes == 0)
                    {
                        value89 = dot(float4(sum99, sum104 * product66, product68 * sum110, product68 * product69),
                            ((sum29 * sum113 + 30.0) * product64).xxxx) + sum116.y;
                    }
                    else
                    {
                        value89 = dot(float4(sum66, sum67 * product37, product35 * sum70, product35 * product38),
                            ((sum33 * sum38 + 30.0) * product16).xxxx) + sum73.y;
                    }

                    float value90;

                    if (DirectionModes == 0)
                    {
                        value90 = dot(float4(sum101, product66 * sum107, product67 * sum110, product67 * product69),
                            ((sum74 * sum114 + 30.0) * product65).xxxx) + sum116.z;
                    }
                    else
                    {
                        value90 = dot(float4(sum63 - sum61, sum69 * product37, product17 * sum70, product17
                            * product38), (sum58 * product34).xxxx) + sum73.z;
                    }

                    value77 += value76;
                    value78 *= g_noiseParameters0.w;
                    value80 += value76 * value89 * 1.1547005;
                    index += 1;
                    value81 += value76 * value90 * 1.1547005;
                    value79 += value76 * value88 * 1.1547005;
                    value76 *= g_noiseParameters0.z;
                }

                float ratio4 = value79 / value77;
                float value91;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value91 = g_asymmetryInfluence.y;
                }
                else
                {
                    value91 = ratio4;
                }

                float value92;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value92 = ratio4;
                }
                else
                {
                    value92 = g_asymmetryInfluence.y;
                }

                float ratio5 = value80 / value77;
                float value93;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value93 = g_asymmetryInfluence.y;
                }
                else
                {
                    value93 = ratio5;
                }

                float value94;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value94 = ratio5;
                }
                else
                {
                    value94 = g_asymmetryInfluence.y;
                }

                float ratio6 = value81 / value77;
                float value95;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value95 = g_asymmetryInfluence.y;
                }
                else
                {
                    value95 = ratio6;
                }

                float value96;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value96 = ratio6;
                }
                else
                {
                    value96 = g_asymmetryInfluence.y;
                }

                product70 = ratio4 * value91;
                product71 = ratio5 * value93;
                product72 = ratio6 * value95;

                float product75 = ratio4 * g_noiseParameters1.z;
                float product76 = ratio5 * g_noiseParameters1.z;
                float product77 = ratio6 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product70 += value56.x;
                    product71 += value56.y;
                    product72 += value56.z;
                }

                float product73 = value92 * product70;
                float product74 = value94 * product71;

                value97 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum = float3(sum.x + (product73 * g_asymmetryInfluence.x + product75), sum.y
                    + (product74 * g_asymmetryInfluence.x + product76), sum.z
                    + (value96 * product72 * g_asymmetryInfluence.x + product77));
            }
            else
            {
                value97 = 1.0;

                if (DirectionModes == 0)
                {
                    product71 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product71 = value56.y;
                }

                if (DirectionModes == 0)
                {
                    product72 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product72 = value56.z;
                }

                if (DirectionModes == 0)
                {
                    product70 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product70 = value56.x;
                }
            }

            float product79 = value97 * blended2;
            uint value124;

            if (DirectionModes != 3)
            {
                value124 = index1;
            }
            else
            {
                value124 = value121;
            }

            float particleCurvesX1 = asfloat((value124 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended3 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX1);

            if (g_useEmitterLifetimeCurve)
            {
                blended3 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float transformed1, sum118;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(sum, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum118 = transformed1 - sum20;
                }
            }

            float blended1, product78, value101, value103, blended;
            float2 sum121, transformed;
            float3 value102, transformed2;
            float4 atlasTilesHMSample;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(sum, 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum117 = transformed.x - sum19;
                    float sum122 = transformed.y - sum21;

                    value102 = dot(float3(sum117, sum118, sum122), float3(sum117, sum118, sum122)) < 1e-07 ? 0.0
                        : normalize(float3(sum117, sum118, sum122));
                }
                else
                {
                    float2 sum119 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value98 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum119 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum120 = sum119 * g_atlasDescHM.grid.xy - value98;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4((value98 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value99 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value100 = floor(atlasIndirectHMSample.x - value99 / g_atlasDescHM.grid.z);

                    blended = lerp((value100 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value100 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum120.x);
                    blended1 = lerp((value99 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                        ((value99 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                        sum120.y);
                    atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended, blended1));
                    sum121 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                    product78 = sum121.x * -1.0;
                    value101 = rsqrt(dot(float3(-sum121.x, 1.0, sum121.y), float3(product78, 1.0, sum121.y)));
                }
            }
            else
            {
                transformed2 = mul(float3(product70, product71, product72), (float3x3)g_emitterModel);
                value103 = dot(transformed2, transformed2);
            }

            float3 value104;

            if (DirectionModes == 2)
            {
                value103 = dot(value102, value102);
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
            {
                value104 = normalize(transformed2);
            }

            if (DirectionModes == 2)
            {
                value104 = normalize(value102).zyx;
            }

            float value106;
            float3 value105;

            if (DirectionModes != 4)
            {
                value105 = value103 < 1e-07 ? 0.0 : value104;
                value106 = value105.x;
            }
            else
            {
                value106 = value101 * sum121.y;
            }

            float value107;

            if (DirectionModes != 4)
            {
                value107 = value105.y;
            }
            else
            {
                value107 = value101 * 1.0;
            }

            float value108;

            if (DirectionModes != 4)
            {
                value108 = value105.z;
            }
            else
            {
                value108 = value101 * product78;
            }

            float product81 = value106 * product79;
            float sum123 = value107 * product79 + product80.y;
            float product82 = value108 * product79;
            float value116;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
            {
                value116 = product81;
            }
            else
            {
                value116 = product82;
                product82 = product81;
            }

            float sum124 = value116 + product80.x;
            float sum125 = product82 + product80.z;
            float dotProduct = dot(float3(sum124, sum123, sum125), float3(sum124, sum123, sum125));

            if (0.5 < g_survivability.z)
            {
                uint value125 = value124 * 0x2c9277b5u + 0xac564b05u;
                uint value126 = (value125 ^ value125 >> (value125 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value126 ^ value126 >> 22u;
                float blended4 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct < blended4 * blended4)
                {
                    uint previous2;

                    g_counters.InterlockedAdd(value, 1u, previous2);
                    g_deadList[previous2] = deadListValue;
                }
                else
                {
                    float2 blended5;

                    if (DirectionModes == 4 && StickToTerrain)
                    {
                        blended5 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                            frac(blended / g_atlasDescHM.tex.x + 0.5));
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        transformed = mul(float4(sum, 1.0), g_emitterModel).xz;
                    }

                    float3 value130 = g_continuousPosition ? (asfloat((value111 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum130 = transformed + value130.xz;
                    uint value131 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value132 = deadListValue * g_particleStride;
                    uint3 value133 = value132 + g_fieldOffsets[0].xyz;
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

                    bool condition1 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value134;

                    if (DirectionModes == 0 || DirectionModes == 4)
                    {
                        value134 = g_syncVelocityAndSize ? value6 : value111;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2)
                    {
                        value134 = g_syncVelocityAndSize ? value53 : value121;
                    }
                    else
                    {
                        value134 = g_syncVelocityAndSize ? value42 : index1;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum126 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value127 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum126 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum127 = sum126 * g_atlasDescHM.grid.xy - value127;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value127 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value128 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value129 = floor(atlasIndirectHMSample1.x - value128 / g_atlasDescHM.grid.z);
                            float sum128 = value128 + 1.0;
                            float product83 = (value129 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product84 = (value128 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum129 = (value129 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product83, (sum129 - 0.5) * g_atlasDescHM.tex.x, sum127.x),
                                lerp(product84, (sum128 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum127.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX = lerp(blended5.y, blended5.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed1 = atlasTilesHMX + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        transformed1 = mul(float4(sum, 1.0), g_emitterModel).y;
                    }

                    float sum131 = transformed1 + value130.y;

                    g_particles.Store3(value133.x, uint3(asuint(sum130.x), asuint(sum131), asuint(sum130.y)));
                    g_particles.Store3(value133.z, uint3(asuint(sum124), asuint(sum123), asuint(sum125)));
                    g_particles.Store(value133.y, (value131 << 20)
                        | (uint(min(float(value131) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value135 = uint(g_behaviourFields[index3].w);
                        bool condition2 = value135 == g_fieldOffsets[1].z;
                        uint value136 = (condition1 && condition2 ? value134 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value137 = (value136 ^ value136 >> (value136 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value137 ^ value137 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value132 + value135,
                            asuint((condition2 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value138 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value139 = (value138 ^ value138 >> (value138 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value139 ^ value139 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value132 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value141 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value140 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value142 = value141.x * value141.y + value140.x;
                        uint value143 = value141.y * value142 + value141.x;
                        uint value144 = value142 * value143 + value141.y;
                        uint value145 = value143 >> 16u ^ value143;
                        uint value146 = value144 >> 16u ^ value144;
                        uint value147 = value145 * value146 + (value142 >> 16u ^ value142);
                        uint value148 = value146 * value147 + value145;
                        uint value149 = value147 >> 9u;
                        uint value150 = value148 >> 9u;
                        uint value151 = value147 * value148 + value146 >> 9u;
                        float3 value152 = g_randomAxis
                            ? float3(asfloat(value149 + 0x3f800000u) - 1.0, asfloat(value150 + 0x3f800000u) - 1.0,
                            asfloat(value151 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value153 = (value140.y ^ value140.y >> (value140.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value154 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value155 = (value153 ^ value153 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value156 = (value155 ^ value155 >> (value155 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum132 = asfloat(((value156 ^ value156 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum132);
                        uint3 value157 = f32tof16(dot(value152, value152) < 1e-07 ? 0.5 : normalize(value152) * 0.5
                            + 0.5);
                        uint2 value158 = value157.xy << uint2(17u, 6u);

                        g_particles.Store2(value132 + g_fieldOffsets[0].w,
                            uint2(((value158.y & 0x1ffc00u & 0x1fffffu) | (value158.x & 0xffe00000u))
                            + (value157.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value154.x, value154.y, sum132))));
                    }

                    float4 value159;

                    if (condition)
                    {
                        g_particles.Store3(value132 + g_fieldOffsets[2].z, asuint(value15));

                        float product85 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product86 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value159 = g_injectAlbedoColor
                            ? float4(product85 * 0.003921569, product86 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value159 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value132 + g_fieldOffsets[3].y,
                            uint3(asuint(sum130.x), asuint(sum131), asuint(sum130.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value159 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value160 = uint4(value159 * 255.0);

                        g_particles.Store(value132 + g_fieldOffsets[2].w, (value160.w & 255u)
                            | (((value160.x << 24) | ((((value160.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value160.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value161 = f32tof16(normalize(float3(sum124, sum123, sum125)) * 0.5 + 0.5);
                        uint2 value162 = value161.xy << uint2(17u, 6u);

                        g_particles.Store(value132 + g_fieldOffsets[3].z,
                            ((value162.y & 0x1ffc00u & 0x1fffffu) | (value162.x & 0xffe00000u))
                            + (value161.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 blended7;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    blended7 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                        frac(blended / g_atlasDescHM.tex.x + 0.5));
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    transformed = mul(float4(sum, 1.0), g_emitterModel).xz;
                }

                float3 value166 = g_continuousPosition ? (asfloat((value111 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum137 = transformed + value166.xz;
                uint value167 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value168 = deadListValue * g_particleStride;
                uint3 value169 = value168 + g_fieldOffsets[0].xyz;
                float particleCurvesX4;

                if (g_useEmitterSizeCurve)
                {
                    particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }
                else
                {
                    particleCurvesX4 = 1.0;
                }

                bool condition3 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value170;

                if (DirectionModes == 0 || DirectionModes == 4)
                {
                    value170 = g_syncVelocityAndSize ? value6 : value111;
                }
                else if (DirectionModes == 1 || DirectionModes == 2)
                {
                    value170 = g_syncVelocityAndSize ? value53 : value121;
                }
                else
                {
                    value170 = g_syncVelocityAndSize ? value42 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum133 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value163 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum133 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum134 = sum133 * g_atlasDescHM.grid.xy - value163;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value163 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value164 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value165 = floor(atlasIndirectHMSample2.x - value164 / g_atlasDescHM.grid.z);
                        float sum135 = value164 + 1.0;
                        float product87 = (value165 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product88 = (value164 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum136 = (value165 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product87, (sum136 - 0.5) * g_atlasDescHM.tex.x, sum134.x),
                            lerp(product88, (sum135 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum134.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX1 = lerp(blended7.y, blended7.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed1 = atlasTilesHMX1 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    transformed1 = mul(float4(sum, 1.0), g_emitterModel).y;
                }

                float sum138 = transformed1 + value166.y;

                g_particles.Store3(value169.x, uint3(asuint(sum137.x), asuint(sum138), asuint(sum137.y)));
                g_particles.Store3(value169.z, uint3(asuint(sum124), asuint(sum123), asuint(sum125)));
                g_particles.Store(value169.y, (value167 << 20)
                    | (uint(min(float(value167) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3)
                {
                    index1 = value121;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value171 = uint(g_behaviourFields[index4].w);
                    bool condition4 = value171 == g_fieldOffsets[1].z;
                    uint value172 = (condition3 && condition4 ? value170 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value173 = (value172 ^ value172 >> (value172 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value173 ^ value173 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value168 + value171,
                        asuint((condition4 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value174 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value175 = (value174 ^ value174 >> (value174 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value175 ^ value175 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value168 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value177 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value176 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value178 = value177.x * value177.y + value176.x;
                    uint value179 = value177.y * value178 + value177.x;
                    uint value180 = value178 * value179 + value177.y;
                    uint value181 = value179 >> 16u ^ value179;
                    uint value182 = value180 >> 16u ^ value180;
                    uint value183 = value181 * value182 + (value178 >> 16u ^ value178);
                    uint value184 = value182 * value183 + value181;
                    uint value185 = value183 >> 9u;
                    uint value186 = value184 >> 9u;
                    uint value187 = value183 * value184 + value182 >> 9u;
                    float3 value188 = g_randomAxis
                        ? float3(asfloat(value185 + 0x3f800000u) - 1.0, asfloat(value186 + 0x3f800000u) - 1.0,
                        asfloat(value187 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value189 = (value176.y ^ value176.y >> (value176.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value190 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value191 = (value189 ^ value189 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value192 = (value191 ^ value191 >> (value191 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum139 = asfloat(((value192 ^ value192 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum139);
                    uint3 value193 = f32tof16(dot(value188, value188) < 1e-07 ? 0.5 : normalize(value188) * 0.5 + 0.5);
                    uint2 value194 = value193.xy << uint2(17u, 6u);

                    g_particles.Store2(value168 + g_fieldOffsets[0].w,
                        uint2(((value194.y & 0x1ffc00u & 0x1fffffu) | (value194.x & 0xffe00000u))
                        + (value193.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value190.x, value190.y, sum139))));
                }

                float4 value195;

                if (condition)
                {
                    g_particles.Store3(value168 + g_fieldOffsets[2].z, asuint(value15));

                    float product89 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product90 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value195 = g_injectAlbedoColor
                        ? float4(product89 * 0.003921569, product90 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value195 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value168 + g_fieldOffsets[3].y,
                        uint3(asuint(sum137.x), asuint(sum138), asuint(sum137.y)));
                }

                if (g_useEmitterGradient)
                {
                    value195 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value196 = uint4(value195 * 255.0);

                    g_particles.Store(value168 + g_fieldOffsets[2].w, (value196.w & 255u)
                        | (((value196.x << 24) | ((((value196.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value196.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value197 = f32tof16(normalize(float3(sum124, sum123, sum125)) * 0.5 + 0.5);
                    uint2 value198 = value197.xy << uint2(17u, 6u);

                    g_particles.Store(value168 + g_fieldOffsets[3].z,
                        ((value198.y & 0x1ffc00u & 0x1fffffu) | (value198.x & 0xffe00000u))
                        + (value197.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value199 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value199, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value199, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value200 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value201 = (value200 ^ value200 >> (value200 >> 28u) + 4u) * 0x108ef2d9u;
            uint value202 = value201 ^ value201 >> 22u;
            uint value203 = (value202 + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value204 = (value203 ^ value203 >> (value203 >> 28u) + 4u) * 0x108ef2d9u;
            uint value205 = value204 ^ value204 >> 22u;
            bool condition5 = g_fieldOffsets[2].z != 0u;
            float value213;
            float3 value214;

            if (condition5)
            {
                uint value206 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value207 = uint(float(uint(g_particleTime)) * 10024.0 + float(value205)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value208 = (value207 ^ value207 >> (value207 >> 28u) + 4u) * 0x108ef2d9u;
                uint value209 = value208 >> 22u;
                uint value210 = uint(float(value206) * (asfloat(((value208 ^ value209) >> 9u) + 0x3f800000u) - 1.0));
                uint value211 = value205 * 0x2c9277b5u + 0xac564b05u;
                uint value212 = (value211 ^ value211 >> (value211 >> 28u) + 4u) * 0x108ef2d9u;

                value205 = value212 ^ value212 >> 22u;
                value213 = g_meshSamplesStatic[value210].normal.w;
                value214 = mul(float4(g_meshSamplesStatic[value210].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value213 = 0.0;
                value214 = 0.0;
            }

            float3 sum140 = g_epicenterOffsetModifier + g_pointParams0.xyz;
            uint value232 = value205 * 0x2c9277b5u + 0xac564b05u;
            uint value240 = (value232 ^ value232 >> (value232 >> 28u) + 4u) * 0x108ef2d9u;
            uint value241 = value240 ^ value240 >> 22u;
            uint value243 = value241 * 0x2c9277b5u + 0xac564b05u;
            uint value251 = (value243 ^ value243 >> (value243 >> 28u) + 4u) * 0x108ef2d9u;
            uint value252 = value251 ^ value251 >> 22u;
            uint value308 = value252 * 0x2c9277b5u + 0xac564b05u;
            uint value309 = (value308 ^ value308 >> (value308 >> 28u) + 4u) * 0x108ef2d9u;
            uint value310 = value309 ^ value309 >> 22u;
            uint value311;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value311 = value241;
            }
            else if (DirectionModes == 1 || DirectionModes == 2)
            {
                value311 = value310;
            }
            else
            {
                value311 = value252;
            }

            float particleCurvesX6 = asfloat((value311 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useVelocityCurve)
            {
                particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended11 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX6);

            if (g_useEmitterSpeedCurve)
            {
                blended11 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            uint value312;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value312 = g_syncVelocityAndInertia ? value205 : value241;
            }
            else if (DirectionModes == 1 || DirectionModes == 2)
            {
                value312 = g_syncVelocityAndInertia ? value252 : value310;
            }
            else
            {
                value312 = g_syncVelocityAndInertia ? value241 : value252;
            }

            uint value313 = value312 * 0x2c9277b5u + 0xac564b05u;
            uint value314 = (value313 ^ value313 >> (value313 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product171 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value314 ^ value314 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value316 = value310 * 0x2c9277b5u + 0xac564b05u;
            uint value317 = (value316 ^ value316 >> (value316 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value317 ^ value317 >> 22u;
            float sum147, sum156, sum157, sum158, sum148, sum149;

            if (DirectionModes == 1 || DirectionModes == 2)
            {
                uint2 value215 = (g_particleEmitterSeed + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value216 = value215.x * value215.y + (g_particleEmitterSeed * 0x19660du + 0x3c6ef35fu);
                uint value217 = value215.y * value216 + value215.x;
                uint value218 = value216 * value217 + value215.y;
                uint value219 = value217 >> 16u ^ value217;
                uint value220 = value218 >> 16u ^ value218;
                uint value221 = value219 * value220 + (value216 >> 16u ^ value216);
                uint value222 = value220 * value221 + value219;
                float sum141 = asfloat((value221 >> 9u) + 0x3f800000u) - 1.0;
                float sum142 = asfloat((value222 >> 9u) + 0x3f800000u) - 1.0;
                float sum143 = asfloat((value221 * value222 + value220 >> 9u) + 0x3f800000u) - 1.0;
                uint2 value223 = (value202 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value224 = value223.x * value223.y + (value202 * 0x19660du + 0x3c6ef35fu);
                uint value225 = value223.y * value224 + value223.x;
                uint value226 = value224 * value225 + value223.y;
                uint value227 = value225 >> 16u ^ value225;
                uint value228 = value226 >> 16u ^ value226;
                uint value229 = value227 * value228 + (value224 >> 16u ^ value224);
                uint value230 = value228 * value229 + value227;
                float sum144 = asfloat((value229 >> 9u) + 0x3f800000u) - 1.5;
                float sum145 = asfloat((value230 >> 9u) + 0x3f800000u) - 1.5;
                float sum146 = asfloat((value229 * value230 + value228 >> 9u) + 0x3f800000u) - 1.5;

                sum147 = sum141 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum144 ? 1 : 0) + (sum144 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum148 = sum142 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum145 ? 1 : 0) + (sum145 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum149 = sum143 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum146 ? 1 : 0) + (sum146 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                uint2 value242 = (value241 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value244 = value242.x * value242.y + (value241 * 0x19660du + 0x3c6ef35fu);
                uint value245 = value242.y * value244 + value242.x;
                uint value246 = value244 * value245 + value242.y;
                uint value247 = value245 >> 16u ^ value245;
                uint value248 = value246 >> 16u ^ value246;
                uint value249 = value247 * value248 + (value244 >> 16u ^ value244);
                uint value250 = value248 * value249 + value247;

                sum156 = asfloat((value249 >> 9u) + 0x3f800000u) - 1.5;
                sum157 = asfloat((value250 >> 9u) + 0x3f800000u) - 1.5;
                sum158 = asfloat((value249 * value250 + value248 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum159, sum160, sum161;
            float3 value255;
            uint value320;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3)
            {
                uint2 value231 = (value205 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value233 = value231.x * value231.y + (value205 * 0x19660du + 0x3c6ef35fu);
                uint value234 = value231.y * value233 + value231.x;
                uint value235 = value233 * value234 + value231.y;
                uint value236 = value234 >> 16u ^ value234;
                uint value237 = value235 >> 16u ^ value235;
                uint value238 = value236 * value237 + (value233 >> 16u ^ value233);
                uint value239 = value237 * value238 + value236;
                float sum150 = asfloat((value238 >> 9u) + 0x3f800000u) - 1.0;
                float sum151 = asfloat((value239 >> 9u) + 0x3f800000u) - 1.0;
                float sum152 = asfloat((value238 * value239 + value237 >> 9u) + 0x3f800000u) - 1.0;
                uint value318 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value319 = (value318 ^ value318 >> (value318 >> 28u) + 4u) * 0x108ef2d9u;

                value320 = value319 ^ value319 >> 22u;

                float sum153, sum154, sum155;

                if (DirectionModes == 3)
                {
                    sum153 = sum150 * 2.0 - 1.0;
                    sum154 = sum151 * 2.0 - 1.0;
                    sum155 = sum152 * 2.0 - 1.0;
                }
                else
                {
                    value310 = value320;
                }

                float sum162, value253, sum163, sum164;

                if (DirectionModes == 3)
                {
                    value310 = index6;
                }
                else
                {
                    sum159 = sum150 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum156 ? 1 : 0) + (sum156 < 0.0 ? -1 : 0)) + sum147;
                    sum160 = sum151 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum157 ? 1 : 0) + (sum157 < 0.0 ? -1 : 0)) + sum148;
                    sum161 = sum152 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum158 ? 1 : 0) + (sum158 < 0.0 ? -1 : 0)) + sum149;

                    uint value321 = value320 * 0x2c9277b5u + 0xac564b05u;
                    uint value322 = (value321 ^ value321 >> (value321 >> 28u) + 4u) * 0x108ef2d9u;

                    index6 = value322 ^ value322 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum162 = sum140.x - sum159;
                        sum163 = sum140.y - sum160;
                        sum164 = sum140.z - sum161;
                        value253 = dot(float3(sum162, sum163, sum164), float3(sum162, sum163, sum164));
                    }
                }

                float3 value254;

                if (DirectionModes == 3)
                {
                    value253 = dot(float3(sum153, sum154, sum155), float3(sum153, sum154, sum155));
                }
                else if (DirectionModes == 1)
                {
                    value254 = normalize(float3(sum162, sum163, sum164));
                }

                if (DirectionModes == 3)
                {
                    value254 = normalize(float3(sum153, sum154, sum155));
                }

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value255 = value253 < 1e-07 ? 0.0 : value254;
                }
            }

            float product161, value296, product162, product163;

            if (g_asymmetryEnabled)
            {
                uint value273, value264, value272, value266, value265;

                if (DirectionModes == 1)
                {
                    uint value256 = value202 * 0x2c9277b5u + 0xac564b05u;
                    uint value257 = (value256 ^ value256 >> (value256 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value258 = value257 ^ value257 >> 22u;
                    uint2 value259 = (value258 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value260 = value259.x * value259.y + (value258 * 0x19660du + 0x3c6ef35fu);
                    uint value261 = value259.y * value260 + value259.x;
                    uint value262 = value260 * value261 + value259.y;
                    uint value263 = value261 >> 16u ^ value261;

                    value264 = value262 >> 16u ^ value262;
                    value265 = value263 * value264 + (value260 >> 16u ^ value260);
                    value266 = value264 * value265 + value263;
                }
                else
                {
                    uint2 value267 = (g_particleEmitterSeed + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value268 = value267.x * value267.y + (g_particleEmitterSeed * 0x19660du + 0x3c6ef35fu);
                    uint value269 = value267.y * value268 + value267.x;
                    uint value270 = value268 * value269 + value267.y;
                    uint value271 = value269 >> 16u ^ value269;

                    value272 = value270 >> 16u ^ value270;
                    value273 = value271 * value272 + (value268 >> 16u ^ value268);
                    value266 = value272 * value273 + value271;
                }

                if (DirectionModes == 1)
                {
                    value273 = value265 * value266 + value264;
                }
                else
                {
                    value265 = value273 * value266 + value272;
                }

                float product91 = g_noiseParameters1.x * (asfloat((value273 >> 9u) + 0x3f800000u) - 1.0);
                float sum165 = g_noiseParameters1.x * (asfloat((value266 >> 9u) + 0x3f800000u) - 1.0) + sum140.y;
                float product92 = g_noiseParameters1.x * (asfloat((value265 >> 9u) + 0x3f800000u) - 1.0);
                float value274;

                if (DirectionModes != 1)
                {
                    value274 = product91;
                }
                else
                {
                    value274 = product92;
                    product92 = product91;
                }

                float sum166 = value274 + sum140.x;
                float sum167 = product92 + sum140.z;
                float value275 = 1.0;
                float value276 = 0.0;
                float value277 = g_noiseParameters0.y;
                float value278 = 0.0;
                int index5 = 0;
                float value279 = 0.0;
                float value280 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product93 = value277 * sum166;
                    float product94 = value277 * sum165;
                    float product95 = value277 * sum167;
                    float product96 = sum166 * value277;
                    float product97 = sum165 * value277;
                    float product98 = sum167 * value277;
                    float sum169, sum173, product107, product108, sum178, sum201, sum203, sum210, product129, sum250,
                        product155, product158, sum253, product160, sum205, sum206, sum237, sum239, sum241, sum207,
                        sum209, sum244, sum247, sum211, sum252, product127, product154, product128, sum212, product157,
                        sum255, sum214, product125, product156, product126, sum198, product159, sum254;
                    float3 sum213, sum256;

                    if (DirectionModes == 0)
                    {
                        float value281 = floor(product93);
                        float value282 = floor(product94);
                        float value283 = floor(product95);
                        float sum168 = product96 - value281;

                        sum169 = product97 - value282;
                        sum214 = product98 - value283;

                        float sum215 = sum214 - 1.0;
                        float sum216 = value281 - floor(value281 * 0.014492754) * 69.0;
                        float sum217 = value282 - floor(value282 * 0.014492754) * 69.0;
                        float sum218 = value283 - floor(value283 * 0.014492754) * 69.0;
                        float sum219 = sum216 + 50.0;
                        float sum220 = sum217 + 161.0;
                        float sum221 = (67.5 >= sum216 ? 1.0 : 0.0) * (sum216 + 1.0) + 50.0;
                        float sum222 = (67.5 >= sum217 ? 1.0 : 0.0) * (sum217 + 1.0) + 161.0;
                        float product130 = sum219 * sum219;
                        float product131 = sum220 * sum220;
                        float product132 = sum221 * sum221;
                        float product133 = sum222 * sum222;
                        float product134 = product131 * product130;
                        float product135 = product131 * product132;
                        float product136 = product133 * product130;
                        float product137 = product133 * product132;
                        float3 ratio9 = rcp(sum218 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum218 ? 1.0 : 0.0) * (sum218 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum223 = frac(ratio9 * product134) - 0.49999;
                        float3 sum224 = frac(ratio9 * product135) - 0.49999;
                        float3 sum225 = frac(ratio9 * product136) - 0.49999;
                        float3 sum226 = frac(ratio9 * product137) - 0.49999;
                        float3 sum227 = frac(ratio10 * product134) - 0.49999;
                        float3 sum228 = frac(ratio10 * product135) - 0.49999;
                        float3 sum229 = frac(ratio10 * product136) - 0.49999;
                        float3 sum230 = frac(ratio10 * product137) - 0.49999;
                        float2 product138 = sum223.xz * sum223.xz;
                        float2 product139 = sum224.xz * sum224.xz;
                        float2 product140 = sum225.xz * sum225.xz;
                        float2 product141 = sum226.xz * sum226.xz;
                        float2 product142 = sum227.xz * sum227.xz;
                        float2 product143 = sum228.xz * sum228.xz;
                        float2 product144 = sum229.xz * sum229.xz;
                        float2 product145 = sum230.xz * sum230.xz;
                        float3 product146 = sum223 * rsqrt(product138.y + (product138.x + sum223.y * sum223.y));
                        float3 product147 = sum224 * rsqrt(product139.y + (product139.x + sum224.y * sum224.y));
                        float3 product149 = sum226 * rsqrt(product141.y + (product141.x + sum226.y * sum226.y));
                        float3 product148 = sum225 * rsqrt(product140.y + (product140.x + sum225.y * sum225.y));
                        float3 product150 = sum227 * rsqrt(product142.y + (product142.x + sum227.y * sum227.y));
                        float3 product151 = sum228 * rsqrt(product143.y + (product143.x + sum228.y * sum228.y));
                        float3 product153 = sum230 * rsqrt(product145.y + (product145.x + sum230.y * sum230.y));
                        float3 product152 = sum229 * rsqrt(product144.y + (product144.x + sum229.y * sum229.y));
                        float sum231 = sum168 - 1.0;
                        float2 sum232 = sum169 + float2(0.0, -1.0);
                        float sum233 = sum214 * product146.z + (sum168 * product146.x + product146.y * sum232.x);
                        float sum234 = sum214 * product148.z + (sum168 * product148.x + product148.y * sum232.y);
                        float sum235 = sum215 * product150.z + (sum168 * product150.x + product150.y * sum232.x);
                        float sum236 = sum215 * product152.z + (sum168 * product152.x + product152.y * sum232.y);

                        sum237 = sum214 * product147.z + (sum231 * product147.x + product147.y * sum232.x) - sum233;

                        float3 sum238 = product147 - product146;

                        sum239 = sum234 - sum233;

                        float3 sum240 = product148 - product146;

                        sum241 = sum235 - sum233;

                        float3 sum242 = product150 - product146;
                        float3 sum243 = product149 - product148;

                        sum244 = sum214 * product149.z + (sum231 * product149.x + product149.y * sum232.y) - sum234
                            - sum237;

                        float3 sum245 = product151 - product150;
                        float sum246 = sum215 * product151.z + (sum231 * product151.x + product151.y * sum232.x)
                            - sum235;

                        sum247 = sum246 - sum237;

                        float3 sum248 = sum245 - sum238;
                        float3 sum249 = product152 - product150;

                        sum250 = sum236 - sum235 - sum239;

                        float3 sum251 = product153 - product152 - sum245 - (sum243 - sum238);

                        sum252 = sum215 * product153.z + (sum231 * product153.x + product153.y * sum232.y) - sum236
                            - sum246 - sum244;
                        product154 = sum168 * sum168;
                        product155 = sum169 * sum169;
                        product156 = sum214 * sum214;
                        product157 = sum168 * product154 * (sum168 * (sum168 * 6.0 - 15.0) + 10.0);
                        product158 = sum169 * product155 * (sum169 * (sum169 * 6.0 - 15.0) + 10.0);
                        product159 = sum214 * product156 * (sum214 * (sum214 * 6.0 - 15.0) + 10.0);
                        sum253 = sum169 * 30.0 - 60.0;
                        sum254 = sum214 * 30.0 - 60.0;
                        sum255 = sum168 * (sum168 * 30.0 - 60.0) + 30.0;
                        sum256 = product159 * (product157 * (product158 * sum251 + sum248) + sum242)
                            + (product158 * lerp(sum240, sum249, product159)
                            + (product157 * lerp(sum238, sum243, product158) + product146));
                        product160 = sum252 * product157;
                    }
                    else
                    {
                        float value284 = floor(product96);
                        float sum170 = value284 - floor(value284 * 0.014492754) * 69.0;
                        float sum171 = sum170 + 50.0;
                        float sum172 = (67.5 >= sum170 ? 1.0 : 0.0) * (sum170 + 1.0) + 50.0;
                        float product99 = sum171 * sum171;
                        float product100 = sum172 * sum172;
                        float value285 = floor(product97);

                        sum173 = product94 - value285;

                        float sum174 = value285 - floor(value285 * 0.014492754) * 69.0;
                        float sum175 = sum174 + 161.0;
                        float sum176 = (67.5 >= sum174 ? 1.0 : 0.0) * (sum174 + 1.0) + 161.0;
                        float product101 = sum175 * sum175;
                        float product102 = sum176 * sum176;
                        float product103 = product101 * product99;
                        float product104 = product101 * product100;
                        float product105 = product102 * product99;
                        float product106 = product102 * product100;
                        float2 sum177 = sum173 + float2(0.0, -1.0);

                        product107 = sum173 * sum173;
                        product108 = sum173 * product107 * (sum173 * (sum173 * 6.0 - 15.0) + 10.0);
                        sum178 = sum173 * 30.0 - 60.0;

                        float value286 = floor(product98);
                        float sum179 = product95 - value286;
                        float sum180 = sum179 - 1.0;
                        float sum181 = value286 - floor(value286 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum181 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum181 ? 1.0 : 0.0) * (sum181 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum182 = frac(ratio7 * product103) - 0.49999;
                        float3 sum183 = frac(ratio7 * product104) - 0.49999;
                        float3 sum184 = frac(ratio7 * product105) - 0.49999;
                        float3 sum185 = frac(ratio7 * product106) - 0.49999;
                        float3 sum186 = frac(ratio8 * product103) - 0.49999;
                        float3 sum187 = frac(ratio8 * product104) - 0.49999;
                        float3 sum188 = frac(ratio8 * product105) - 0.49999;
                        float3 sum189 = frac(ratio8 * product106) - 0.49999;
                        float2 product109 = sum182.xz * sum182.xz;
                        float2 product110 = sum183.xz * sum183.xz;
                        float2 product111 = sum184.xz * sum184.xz;
                        float2 product112 = sum185.xz * sum185.xz;
                        float2 product113 = sum186.xz * sum186.xz;
                        float2 product114 = sum187.xz * sum187.xz;
                        float2 product115 = sum188.xz * sum188.xz;
                        float2 product116 = sum189.xz * sum189.xz;
                        float3 product117 = sum182 * rsqrt(product109.y + (product109.x + sum182.y * sum182.y));
                        float3 product118 = sum183 * rsqrt(product110.y + (product110.x + sum183.y * sum183.y));
                        float3 product120 = sum185 * rsqrt(product112.y + (product112.x + sum185.y * sum185.y));
                        float3 product119 = sum184 * rsqrt(product111.y + (product111.x + sum184.y * sum184.y));
                        float3 product121 = sum186 * rsqrt(product113.y + (product113.x + sum186.y * sum186.y));
                        float3 product122 = sum187 * rsqrt(product114.y + (product114.x + sum187.y * sum187.y));
                        float3 product124 = sum189 * rsqrt(product116.y + (product116.x + sum189.y * sum189.y));
                        float3 product123 = sum188 * rsqrt(product115.y + (product115.x + sum188.y * sum188.y));
                        float3 sum190 = product118 - product117;
                        float3 sum191 = product119 - product117;
                        float3 sum192 = product121 - product117;
                        float3 sum193 = product120 - product119;
                        float3 sum194 = product122 - product121;
                        float3 sum195 = sum194 - sum190;
                        float3 sum196 = product123 - product121;
                        float3 sum197 = product124 - product123 - sum194 - (sum193 - sum190);

                        product125 = sum179 * sum179;
                        product126 = sum179 * product125 * (sum179 * (sum179 * 6.0 - 15.0) + 10.0);
                        sum198 = sum179 * (sum179 * 30.0 - 60.0) + 30.0;

                        float sum199 = product93 - value284;
                        float sum200 = sum199 - 1.0;

                        sum201 = sum179 * product117.z + (sum199 * product117.x + product117.y * sum177.x);

                        float sum202 = sum179 * product119.z + (sum199 * product119.x + product119.y * sum177.y);

                        sum203 = sum180 * product121.z + (sum199 * product121.x + product121.y * sum177.x);

                        float sum204 = sum180 * product123.z + (sum199 * product123.x + product123.y * sum177.y);

                        sum205 = sum179 * product118.z + (sum200 * product118.x + product118.y * sum177.x) - sum201;
                        sum206 = sum202 - sum201;
                        sum207 = sum179 * product120.z + (sum200 * product120.x + product120.y * sum177.y) - sum202
                            - sum205;

                        float sum208 = sum180 * product122.z + (sum200 * product122.x + product122.y * sum177.x)
                            - sum203;

                        sum209 = sum208 - sum205;
                        sum210 = sum204 - sum203 - sum206;
                        sum211 = sum180 * product124.z + (sum200 * product124.x + product124.y * sum177.y) - sum204
                            - sum208 - sum207;
                        product127 = sum199 * sum199;
                        product128 = sum199 * product127 * (sum199 * (sum199 * 6.0 - 15.0) + 10.0);
                        sum212 = sum199 * (sum199 * 30.0 - 60.0) + 30.0;
                        sum213 = product126 * (product128 * (product108 * sum197 + sum195) + sum192)
                            + (product108 * lerp(sum191, sum196, product126)
                            + (product128 * lerp(sum190, sum193, product108) + product117));
                        product129 = sum211 * product128;
                    }

                    float value287;

                    if (DirectionModes == 0)
                    {
                        value287 = sum256.x + dot(float4(sum237, sum244 * product158, product159 * sum247, product159
                            * (sum252 * product158)), (sum255 * product154).xxxx);
                    }
                    else
                    {
                        value287 = dot(float4(sum205, sum207 * product108, product126 * sum209, product126
                            * (sum211 * product108)), (sum212 * product127).xxxx) + sum213.x;
                    }

                    float value288;

                    if (DirectionModes == 0)
                    {
                        value288 = dot(float4(sum239, sum244 * product157, product159 * sum250, product159
                            * product160), ((sum169 * sum253 + 30.0) * product155).xxxx) + sum256.y;
                    }
                    else
                    {
                        value288 = dot(float4(sum206, sum207 * product128, product126 * sum210, product126
                            * product129), ((sum173 * sum178 + 30.0) * product107).xxxx) + sum213.y;
                    }

                    float value289;

                    if (DirectionModes == 0)
                    {
                        value289 = dot(float4(sum241, product157 * sum247, product158 * sum250, product158
                            * product160), ((sum214 * sum254 + 30.0) * product156).xxxx) + sum256.z;
                    }
                    else
                    {
                        value289 = dot(float4(sum203 - sum201, sum209 * product128, product108 * sum210, product108
                            * product129), (sum198 * product125).xxxx) + sum213.z;
                    }

                    value276 += value275;
                    value277 *= g_noiseParameters0.w;
                    value278 += value275 * value287 * 1.1547005;
                    index5 += 1;
                    value279 += value275 * value288 * 1.1547005;
                    value280 += value275 * value289 * 1.1547005;
                    value275 *= g_noiseParameters0.z;
                }

                float ratio11 = value278 / value276;
                float value290;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value290 = g_asymmetryInfluence.y;
                }
                else
                {
                    value290 = ratio11;
                }

                float value291;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value291 = ratio11;
                }
                else
                {
                    value291 = g_asymmetryInfluence.y;
                }

                float ratio12 = value279 / value276;
                float value292;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value292 = g_asymmetryInfluence.y;
                }
                else
                {
                    value292 = ratio12;
                }

                float value293;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value293 = ratio12;
                }
                else
                {
                    value293 = g_asymmetryInfluence.y;
                }

                float ratio13 = value280 / value276;
                float value294;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value294 = g_asymmetryInfluence.y;
                }
                else
                {
                    value294 = ratio13;
                }

                float value295;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    value295 = ratio13;
                }
                else
                {
                    value295 = g_asymmetryInfluence.y;
                }

                product161 = ratio11 * value290;
                product162 = ratio12 * value292;
                product163 = ratio13 * value294;

                float product166 = ratio11 * g_noiseParameters1.z;
                float product167 = ratio12 * g_noiseParameters1.z;
                float product168 = ratio13 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product161 += value255.x;
                    product162 += value255.y;
                    product163 += value255.z;
                }

                float product164 = value291 * product161;
                float product165 = value293 * product162;

                value296 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum140 = float3(sum140.x + (product164 * g_asymmetryInfluence.x + product166), sum140.y
                    + (product165 * g_asymmetryInfluence.x + product167), sum140.z
                    + (value295 * product163 * g_asymmetryInfluence.x + product168));
            }
            else
            {
                value296 = 1.0;

                if (DirectionModes == 0)
                {
                    product161 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product161 = value255.x;
                }

                if (DirectionModes == 0)
                {
                    product162 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product162 = value255.y;
                }

                if (DirectionModes == 0)
                {
                    product163 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3)
                {
                    product163 = value255.z;
                }
            }

            float product170 = value296 * blended11;
            uint value323;

            if (DirectionModes != 3)
            {
                value323 = index6;
            }
            else
            {
                value323 = value320;
            }

            float particleCurvesX7 = asfloat((value323 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended12 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX7);

            if (g_useEmitterLifetimeCurve)
            {
                blended12 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float transformed4, sum258;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(sum140, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum258 = transformed4 - sum160;
                }
            }

            float blended10, product169, value300, value302, blended9;
            float2 sum261, transformed3;
            float3 value301, transformed5;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(sum140, 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum257 = transformed3.x - sum159;
                    float sum262 = transformed3.y - sum161;

                    value301 = dot(float3(sum257, sum258, sum262), float3(sum257, sum258, sum262)) < 1e-07 ? 0.0
                        : normalize(float3(sum257, sum258, sum262));
                }
                else
                {
                    float2 sum259 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value297 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum259 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum260 = sum259 * g_atlasDescHM.grid.xy - value297;
                    float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value297 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value298 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                    float value299 = floor(atlasIndirectHMSample3.x - value298 / g_atlasDescHM.grid.z);

                    blended9 = lerp((value299 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value299 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum260.x);
                    blended10 = lerp((value298 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value298 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum260.y);
                    atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended9, blended10));
                    sum261 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                    product169 = sum261.x * -1.0;
                    value300 = rsqrt(dot(float3(-sum261.x, 1.0, sum261.y), float3(product169, 1.0, sum261.y)));
                }
            }
            else
            {
                transformed5 = mul(float3(product161, product162, product163), (float3x3)g_emitterModel);
                value302 = dot(transformed5, transformed5);
            }

            float3 value303;

            if (DirectionModes == 2)
            {
                value302 = dot(value301, value301);
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
            {
                value303 = normalize(transformed5);
            }

            if (DirectionModes == 2)
            {
                value303 = normalize(value301).zyx;
            }

            float value305;
            float3 value304;

            if (DirectionModes != 4)
            {
                value304 = value302 < 1e-07 ? 0.0 : value303;
                value305 = value304.x;
            }
            else
            {
                value305 = value300 * sum261.y;
            }

            float value306;

            if (DirectionModes != 4)
            {
                value306 = value304.y;
            }
            else
            {
                value306 = value300 * 1.0;
            }

            float value307;

            if (DirectionModes != 4)
            {
                value307 = value304.z;
            }
            else
            {
                value307 = value300 * product169;
            }

            float product172 = value305 * product170;
            float sum263 = value306 * product170 + product171.y;
            float product173 = value307 * product170;
            float value315;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
            {
                value315 = product172;
            }
            else
            {
                value315 = product173;
                product173 = product172;
            }

            float sum264 = value315 + product171.x;
            float sum265 = product173 + product171.z;
            float dotProduct1 = dot(float3(sum264, sum263, sum265), float3(sum264, sum263, sum265));

            if (0.5 < g_survivability.z)
            {
                uint value324 = value323 * 0x2c9277b5u + 0xac564b05u;
                uint value325 = (value324 ^ value324 >> (value324 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value325 ^ value325 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value199, 1u, previous7);
                    g_deadList[previous7] = deadListValue1;
                }
                else
                {
                    float2 blended14;

                    if (DirectionModes == 4 && StickToTerrain)
                    {
                        blended14 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                            frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        transformed3 = mul(float4(sum140, 1.0), g_emitterModel).xz;
                    }

                    float3 value329 = g_continuousPosition ? (asfloat((value310 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum270 = transformed3 + value329.xz;
                    uint value330 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value331 = deadListValue1 * g_particleStride;
                    uint3 value332 = value331 + g_fieldOffsets[0].xyz;
                    float particleCurvesX8;

                    if (g_useEmitterSizeCurve)
                    {
                        particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }
                    else
                    {
                        particleCurvesX8 = 1.0;
                    }

                    bool condition6 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value333;

                    if (DirectionModes == 0 || DirectionModes == 4)
                    {
                        value333 = g_syncVelocityAndSize ? value205 : value310;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2)
                    {
                        value333 = g_syncVelocityAndSize ? value252 : value320;
                    }
                    else
                    {
                        value333 = g_syncVelocityAndSize ? value241 : index6;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum266 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value326 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum266 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum267 = sum266 * g_atlasDescHM.grid.xy - value326;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value326 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value327 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value328 = floor(atlasIndirectHMSample4.x - value327 / g_atlasDescHM.grid.z);
                            float sum268 = value327 + 1.0;
                            float product174 = (value328 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product175 = (value327 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum269 = (value328 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product174, (sum269 - 0.5) * g_atlasDescHM.tex.x, sum267.x),
                                lerp(product175, (sum268 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum267.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX2 = lerp(blended14.y, blended14.x,
                                frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed4 = atlasTilesHMX2 + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                    {
                        transformed4 = mul(float4(sum140, 1.0), g_emitterModel).y;
                    }

                    float sum271 = transformed4 + value329.y;

                    g_particles.Store3(value332.x, uint3(asuint(sum270.x), asuint(sum271), asuint(sum270.y)));
                    g_particles.Store3(value332.z, uint3(asuint(sum264), asuint(sum263), asuint(sum265)));
                    g_particles.Store(value332.y, (value330 << 20)
                        | (uint(min(float(value330) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value334 = uint(g_behaviourFields[index8].w);
                        bool condition7 = value334 == g_fieldOffsets[1].z;
                        uint value335 = (condition6 && condition7 ? value333 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value336 = (value335 ^ value335 >> (value335 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value336 ^ value336 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value331 + value334,
                            asuint((condition7 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value337 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value338 = (value337 ^ value337 >> (value337 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value338 ^ value338 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value331 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value340 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value339 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value341 = value340.x * value340.y + value339.x;
                        uint value342 = value340.y * value341 + value340.x;
                        uint value343 = value341 * value342 + value340.y;
                        uint value344 = value342 >> 16u ^ value342;
                        uint value345 = value343 >> 16u ^ value343;
                        uint value346 = value344 * value345 + (value341 >> 16u ^ value341);
                        uint value347 = value345 * value346 + value344;
                        uint value348 = value346 >> 9u;
                        uint value349 = value347 >> 9u;
                        uint value350 = value346 * value347 + value345 >> 9u;
                        float3 value351 = g_randomAxis
                            ? float3(asfloat(value348 + 0x3f800000u) - 1.0, asfloat(value349 + 0x3f800000u) - 1.0,
                            asfloat(value350 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value352 = (value339.y ^ value339.y >> (value339.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value353 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value354 = (value352 ^ value352 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value355 = (value354 ^ value354 >> (value354 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum272 = asfloat(((value355 ^ value355 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum272);
                        uint3 value356 = f32tof16(dot(value351, value351) < 1e-07 ? 0.5 : normalize(value351) * 0.5
                            + 0.5);
                        uint2 value357 = value356.xy << uint2(17u, 6u);

                        g_particles.Store2(value331 + g_fieldOffsets[0].w,
                            uint2(((value357.y & 0x1ffc00u & 0x1fffffu) | (value357.x & 0xffe00000u))
                            + (value356.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value353.x, value353.y, sum272))));
                    }

                    float4 value358;

                    if (condition5)
                    {
                        g_particles.Store3(value331 + g_fieldOffsets[2].z, asuint(value214));

                        float product176 = float(asuint(value213) >> 24u) * g_colorModifier.x;
                        float2 product177 = float2(asuint(value213) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value358 = g_injectAlbedoColor
                            ? float4(product176 * 0.003921569, product177 * 0.003921569, float(asuint(value213) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value358 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value331 + g_fieldOffsets[3].y,
                            uint3(asuint(sum270.x), asuint(sum271), asuint(sum270.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value358 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value359 = uint4(value358 * 255.0);

                        g_particles.Store(value331 + g_fieldOffsets[2].w, (value359.w & 255u)
                            | (((value359.x << 24) | ((((value359.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value359.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value360 = f32tof16(normalize(float3(sum264, sum263, sum265)) * 0.5 + 0.5);
                        uint2 value361 = value360.xy << uint2(17u, 6u);

                        g_particles.Store(value331 + g_fieldOffsets[3].z,
                            ((value361.y & 0x1ffc00u & 0x1fffffu) | (value361.x & 0xffe00000u))
                            + (value360.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 blended16;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    blended16 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                        frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    transformed3 = mul(float4(sum140, 1.0), g_emitterModel).xz;
                }

                float3 value365 = g_continuousPosition ? (asfloat((value310 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum277 = transformed3 + value365.xz;
                uint value366 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value367 = deadListValue1 * g_particleStride;
                uint3 value368 = value367 + g_fieldOffsets[0].xyz;
                float particleCurvesX10;

                if (g_useEmitterSizeCurve)
                {
                    particleCurvesX10 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }
                else
                {
                    particleCurvesX10 = 1.0;
                }

                bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value369;

                if (DirectionModes == 0 || DirectionModes == 4)
                {
                    value369 = g_syncVelocityAndSize ? value205 : value310;
                }
                else if (DirectionModes == 1 || DirectionModes == 2)
                {
                    value369 = g_syncVelocityAndSize ? value252 : value320;
                }
                else
                {
                    value369 = g_syncVelocityAndSize ? value241 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum273 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value362 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum273 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum274 = sum273 * g_atlasDescHM.grid.xy - value362;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value362 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value363 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value364 = floor(atlasIndirectHMSample5.x - value363 / g_atlasDescHM.grid.z);
                        float sum275 = value363 + 1.0;
                        float product178 = (value364 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product179 = (value363 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum276 = (value364 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product178, (sum276 - 0.5) * g_atlasDescHM.tex.x, sum274.x),
                            lerp(product179, (sum275 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum274.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX3 = lerp(blended16.y, blended16.x, frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed4 = atlasTilesHMX3 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3)
                {
                    transformed4 = mul(float4(sum140, 1.0), g_emitterModel).y;
                }

                float sum278 = transformed4 + value365.y;

                g_particles.Store3(value368.x, uint3(asuint(sum277.x), asuint(sum278), asuint(sum277.y)));
                g_particles.Store3(value368.z, uint3(asuint(sum264), asuint(sum263), asuint(sum265)));
                g_particles.Store(value368.y, (value366 << 20)
                    | (uint(min(float(value366) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3)
                {
                    index6 = value320;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value370 = uint(g_behaviourFields[index9].w);
                    bool condition9 = value370 == g_fieldOffsets[1].z;
                    uint value371 = (condition8 && condition9 ? value369 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value372 = (value371 ^ value371 >> (value371 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value372 ^ value372 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value367 + value370,
                        asuint((condition9 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value373 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value374 = (value373 ^ value373 >> (value373 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value374 ^ value374 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value367 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value376 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value375 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value377 = value376.x * value376.y + value375.x;
                    uint value378 = value376.y * value377 + value376.x;
                    uint value379 = value377 * value378 + value376.y;
                    uint value380 = value378 >> 16u ^ value378;
                    uint value381 = value379 >> 16u ^ value379;
                    uint value382 = value380 * value381 + (value377 >> 16u ^ value377);
                    uint value383 = value381 * value382 + value380;
                    uint value384 = value382 >> 9u;
                    uint value385 = value383 >> 9u;
                    uint value386 = value382 * value383 + value381 >> 9u;
                    float3 value387 = g_randomAxis
                        ? float3(asfloat(value384 + 0x3f800000u) - 1.0, asfloat(value385 + 0x3f800000u) - 1.0,
                        asfloat(value386 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value388 = (value375.y ^ value375.y >> (value375.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value389 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value390 = (value388 ^ value388 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value391 = (value390 ^ value390 >> (value390 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum279 = asfloat(((value391 ^ value391 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum279);
                    uint3 value392 = f32tof16(dot(value387, value387) < 1e-07 ? 0.5 : normalize(value387) * 0.5 + 0.5);
                    uint2 value393 = value392.xy << uint2(17u, 6u);

                    g_particles.Store2(value367 + g_fieldOffsets[0].w,
                        uint2(((value393.y & 0x1ffc00u & 0x1fffffu) | (value393.x & 0xffe00000u))
                        + (value392.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value389.x, value389.y, sum279))));
                }

                float4 value394;

                if (condition5)
                {
                    g_particles.Store3(value367 + g_fieldOffsets[2].z, asuint(value214));

                    float product180 = float(asuint(value213) >> 24u) * g_colorModifier.x;
                    float2 product181 = float2(asuint(value213) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value394 = g_injectAlbedoColor
                        ? float4(product180 * 0.003921569, product181 * 0.003921569, float(asuint(value213) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value394 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value367 + g_fieldOffsets[3].y,
                        uint3(asuint(sum277.x), asuint(sum278), asuint(sum277.y)));
                }

                if (g_useEmitterGradient)
                {
                    value394 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value395 = uint4(value394 * 255.0);

                    g_particles.Store(value367 + g_fieldOffsets[2].w, (value395.w & 255u)
                        | (((value395.x << 24) | ((((value395.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value395.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value396 = f32tof16(normalize(float3(sum264, sum263, sum265)) * 0.5 + 0.5);
                    uint2 value397 = value396.xy << uint2(17u, 6u);

                    g_particles.Store(value367 + g_fieldOffsets[3].z,
                        ((value397.y & 0x1ffc00u & 0x1fffffu) | (value397.x & 0xffe00000u))
                        + (value396.z >> 5u & 1023u));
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

