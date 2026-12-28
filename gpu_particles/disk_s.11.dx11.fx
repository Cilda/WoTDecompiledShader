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
float4 g_diskParams0 < bool exposed = true; string groupName = "Disk parameters"; string xyzName = "Center"; >;
float4 g_diskParams1 < bool exposed = true; string groupName = "Disk parameters"; string xName = "Inner radius"; string yName = "Outer radius"; > = float4(0.5, 1.0, 0.0, 0.0);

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
('Slip off from surface', 12);
('Move from epicenter area (in local coordinates)', 5);
('Move from epicenter area (in world coordinates)', 6);
"; > = 0 : [0, 1, 2, 3, 4, 11, 12, 5, 6];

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

                float3 sum = g_epicenterOffsetModifier + g_diskParams0.xyz;
                float2 value18 = max(g_emitterSizeModifier.xy * g_diskParams1.xy, 0.0);
                uint value19 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
                uint value21 = value20 ^ value20 >> 22u;
                float value22 = sqrt(lerp(value18.x * value18.x, value18.y * value18.y,
                    asfloat((value21 >> 9u) + 0x3f800000u) - 1.0));
                uint value23 = value21 * 0x2c9277b5u + 0xac564b05u;
                uint value24 = (value23 ^ value23 >> (value23 >> 28u) + 4u) * 0x108ef2d9u;
                uint value25 = value24 ^ value24 >> 22u;
                float product = (asfloat((value25 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                float product1 = value22 * sin(product);
                float product2 = value22 * cos(product);
                float sum1 = sum.x + product1;
                float sum2 = sum.y + 0.0;
                float sum3 = sum.z + product2;
                uint value117 = groupID.x << 5u;
                uint value118 = value117 + 32u;
                float sum13, sum14, sum15;
                uint value35;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value26 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value27 = value26.y * value26.z + value26.x;
                    uint value28 = value26.z * value27 + value26.y;
                    uint value29 = value27 * value28 + value26.z;
                    uint value30 = value28 >> 16u ^ value28;
                    uint value31 = value29 >> 16u ^ value29;
                    uint value32 = value30 * value31 + (value27 >> 16u ^ value27);
                    uint value33 = value31 * value32 + value30;
                    float sum7 = asfloat((value32 >> 9u) + 0x3f800000u) - 1.0;
                    float sum8 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.0;
                    float sum9 = asfloat((value32 * value33 + value31 >> 9u) + 0x3f800000u) - 1.0;
                    uint value34 = (value26.w ^ value26.w >> (value26.w >> 28u) + 4u) * 0x108ef2d9u;

                    value35 = value34 ^ value34 >> 22u;

                    uint2 value36 = (value35 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value37 = value36.x * value36.y + (value35 * 0x19660du + 0x3c6ef35fu);
                    uint value38 = value36.y * value37 + value36.x;
                    uint value39 = value37 * value38 + value36.y;
                    uint value40 = value38 >> 16u ^ value38;
                    uint value41 = value39 >> 16u ^ value39;
                    uint value42 = value40 * value41 + (value37 >> 16u ^ value37);
                    uint value43 = value41 * value42 + value40;
                    float sum10 = asfloat((value42 >> 9u) + 0x3f800000u) - 1.5;
                    float sum11 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.5;
                    float sum12 = asfloat((value42 * value43 + value41 >> 9u) + 0x3f800000u) - 1.5;

                    sum13 = sum7 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum10 ? 1 : 0) + (sum10 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum14 = sum8 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum15 = sum9 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum16, sum19, sum17, sum18, sum20, sum21;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value44 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value46 = value44.x * value44.y + (value25 * 0x19660du + 0x3c6ef35fu);
                    uint value47 = value44.y * value46 + value44.x;
                    uint value48 = value46 * value47 + value44.y;
                    uint value49 = value47 >> 16u ^ value47;
                    uint value50 = value48 >> 16u ^ value48;
                    uint value51 = value49 * value50 + (value46 >> 16u ^ value46);
                    uint value52 = value50 * value51 + value49;

                    sum16 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.0;
                    sum17 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.0;
                    sum18 = asfloat((value51 * value52 + value50 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum19 = sum16 * 2.0 - 1.0;
                        sum20 = sum17 * 2.0 - 1.0;
                        sum21 = sum18 * 2.0 - 1.0;
                    }
                }

                float sum4, sum5, sum6;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value45 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value53 = (value45 ^ value45 >> (value45 >> 28u) + 4u) * 0x108ef2d9u;

                    value25 = value53 ^ value53 >> 22u;

                    if (DirectionModes == 11)
                    {
                        float sum22 = asfloat((value25 >> 9u) + 0x3f800000u) - 1.5;

                        sum5 = float((0.0 < sum22 ? 1 : 0) + (sum22 < 0.0 ? -1 : 0));
                    }
                }
                else if (DirectionModes == 12)
                {
                    sum4 = product2 + -0.0;
                    sum5 = product1 * 0.0 + -0.0;
                    sum6 = 0.0 - product1;
                }

                float sum26, sum30, value64, sum29, sum31, sum27, sum28;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value55 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value54 = value25 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value56 = value55.x * value55.y + value54.x;
                    uint value57 = value55.y * value56 + value55.x;
                    uint value58 = value56 * value57 + value55.y;
                    uint value59 = value57 >> 16u ^ value57;
                    uint value60 = value58 >> 16u ^ value58;
                    uint value61 = value59 * value60 + (value56 >> 16u ^ value56);
                    uint value62 = value60 * value61 + value59;
                    float sum23 = asfloat((value61 >> 9u) + 0x3f800000u) - 1.5;
                    float sum24 = asfloat((value62 >> 9u) + 0x3f800000u) - 1.5;
                    float sum25 = asfloat((value61 * value62 + value60 >> 9u) + 0x3f800000u) - 1.5;
                    uint value63 = (value54.y ^ value54.y >> (value54.y >> 28u) + 4u) * 0x108ef2d9u;

                    sum26 = sum16 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum23 ? 1 : 0) + (sum23 < 0.0 ? -1 : 0)) + sum13;
                    sum27 = sum17 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum14;
                    sum28 = sum18 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum25 ? 1 : 0) + (sum25 < 0.0 ? -1 : 0)) + sum15;

                    if (DirectionModes == 1)
                    {
                        sum29 = sum1 - sum26;
                        sum30 = sum2 - sum27;
                        sum31 = sum3 - sum28;
                    }

                    value25 = value63 ^ value63 >> 22u;

                    if (DirectionModes == 1)
                    {
                        value64 = dot(float3(sum29, sum30, sum31), float3(sum29, sum30, sum31));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value64 = dot(float3(sum19, sum20, sum21), float3(sum19, sum20, sum21));
                }

                float3 value65;

                if (DirectionModes == 1)
                {
                    value65 = normalize(float3(sum29, sum30, sum31));
                }
                else if (DirectionModes == 3)
                {
                    value65 = normalize(float3(sum19, sum20, sum21));
                }

                float3 value66;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value66 = value64 < 1e-07 ? 0.0 : value65;
                    sum4 = value66.x;
                    sum6 = value66.z;
                    sum5 = value66.y;
                }

                float value116;

                if (g_asymmetryEnabled)
                {
                    float value115, value114, value113;
                    uint value90, value72, value89, value74, value73;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value67 = value4 * 0x19660du + 0x3c6ef35fu;
                        uint value68 = value67.y * value67.z + value67.x;
                        uint value69 = value67.z * value68 + value67.y;
                        uint value70 = value68 * value69 + value67.z;
                        uint value71 = value69 >> 16u ^ value69;

                        value72 = value70 >> 16u ^ value70;
                        value73 = value71 * value72 + (value68 >> 16u ^ value68);
                        value74 = value72 * value73 + value71;
                    }
                    else
                    {
                        uint value83;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value75 = value35 * 0x2c9277b5u + 0xac564b05u;
                            uint value76 = (value75 ^ value75 >> (value75 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value77 = value76 ^ value76 >> 22u;
                            uint2 value78 = (value77 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value79 = value78.x * value78.y + (value77 * 0x19660du + 0x3c6ef35fu);
                            uint value80 = value78.y * value79 + value78.x;
                            uint value81 = value79 * value80 + value78.y;
                            uint value82 = value80 >> 16u ^ value80;

                            value83 = value81 >> 16u ^ value81;
                            value73 = value82 * value83 + (value79 >> 16u ^ value79);
                            value74 = value83 * value73 + value82;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value113 = value66.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value113 = 0.0;
                        }
                        else if (DirectionModes == 12)
                        {
                            value113 = sum4;
                        }
                        else if (DirectionModes == 5)
                        {
                            value113 = -sum26;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value114 = value66.y;
                        }
                        else if (DirectionModes >= 11)
                        {
                            value114 = sum5;
                        }
                        else if (DirectionModes == 5)
                        {
                            value114 = -sum27;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value115 = value66.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value115 = 0.0;
                        }
                        else if (DirectionModes == 12)
                        {
                            value115 = sum6;
                        }
                        else if (DirectionModes == 5)
                        {
                            value115 = -sum28;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value84 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value85 = value84.y * value84.z + value84.x;
                            uint value86 = value84.z * value85 + value84.y;
                            uint value87 = value85 * value86 + value84.z;
                            uint value88 = value86 >> 16u ^ value86;

                            value89 = value87 >> 16u ^ value87;
                            value90 = value88 * value89 + (value85 >> 16u ^ value85);
                            value74 = value89 * value90 + value88;
                        }
                        else
                        {
                            value90 = value73 * value74 + value83;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value90 = value73 * value74 + value72;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value73 = value90 * value74 + value89;
                    }

                    float product3 = g_noiseParameters1.x * (asfloat((value90 >> 9u) + 0x3f800000u) - 1.0);
                    float sum32 = g_noiseParameters1.x * (asfloat((value74 >> 9u) + 0x3f800000u) - 1.0) + sum2;
                    float product4 = g_noiseParameters1.x * (asfloat((value73 >> 9u) + 0x3f800000u) - 1.0);
                    float value91;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value91 = product3;
                    }
                    else
                    {
                        value91 = product4;
                        product4 = product3;
                    }

                    float sum33 = value91 + sum1;
                    float sum34 = product4 + sum3;
                    float value92 = 1.0;
                    float value93 = 0.0;
                    float value95 = 0.0;
                    float value97 = g_noiseParameters0.y;
                    int index = 0;
                    float value96 = 0.0;
                    float value94 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product5 = sum33 * value97;
                        float product6 = sum32 * value97;
                        float product7 = sum34 * value97;
                        float product8 = sum33 * value97;
                        float product9 = sum32 * value97;
                        float product10 = sum34 * value97;
                        float sum36, sum40, product37, product20, sum45, sum77, product41, sum117, product68,
                            product70, sum120, product72, sum72, sum73, sum104, sum106, sum108, sum74, sum76, sum111,
                            sum114, sum81, sum78, sum119, product19, product67, product39, product40, sum79, product66,
                            product69, sum122, product38, sum65, product71, sum121, sum68, sum70;
                        float3 sum80, sum123;

                        if (DirectionModes == 0)
                        {
                            float value98 = floor(product5);
                            float value99 = floor(product6);
                            float value100 = floor(product7);
                            float sum35 = product8 - value98;

                            sum36 = product9 - value99;
                            sum81 = product10 - value100;

                            float sum82 = sum81 - 1.0;
                            float sum83 = value98 - floor(value98 * 0.014492754) * 69.0;
                            float sum84 = value99 - floor(value99 * 0.014492754) * 69.0;
                            float sum85 = value100 - floor(value100 * 0.014492754) * 69.0;
                            float sum86 = sum83 + 50.0;
                            float sum87 = sum84 + 161.0;
                            float sum88 = (67.5 >= sum83 ? 1.0 : 0.0) * (sum83 + 1.0) + 50.0;
                            float sum89 = (67.5 >= sum84 ? 1.0 : 0.0) * (sum84 + 1.0) + 161.0;
                            float product42 = sum86 * sum86;
                            float product43 = sum87 * sum87;
                            float product44 = sum88 * sum88;
                            float product45 = sum89 * sum89;
                            float product46 = product43 * product42;
                            float product47 = product43 * product44;
                            float product48 = product45 * product42;
                            float product49 = product45 * product44;
                            float3 ratio2 = rcp(sum85 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio3 = rcp((67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum90 = frac(ratio2 * product46) - 0.49999;
                            float3 sum91 = frac(ratio2 * product47) - 0.49999;
                            float3 sum92 = frac(ratio2 * product48) - 0.49999;
                            float3 sum93 = frac(ratio2 * product49) - 0.49999;
                            float3 sum94 = frac(ratio3 * product46) - 0.49999;
                            float3 sum95 = frac(ratio3 * product47) - 0.49999;
                            float3 sum96 = frac(ratio3 * product48) - 0.49999;
                            float3 sum97 = frac(ratio3 * product49) - 0.49999;
                            float2 product50 = sum90.xz * sum90.xz;
                            float2 product51 = sum91.xz * sum91.xz;
                            float2 product52 = sum92.xz * sum92.xz;
                            float2 product53 = sum93.xz * sum93.xz;
                            float2 product54 = sum94.xz * sum94.xz;
                            float2 product55 = sum95.xz * sum95.xz;
                            float2 product56 = sum96.xz * sum96.xz;
                            float2 product57 = sum97.xz * sum97.xz;
                            float3 product58 = sum90 * rsqrt(product50.y + (product50.x + sum90.y * sum90.y));
                            float3 product59 = sum91 * rsqrt(product51.y + (product51.x + sum91.y * sum91.y));
                            float3 product61 = sum93 * rsqrt(product53.y + (product53.x + sum93.y * sum93.y));
                            float3 product60 = sum92 * rsqrt(product52.y + (product52.x + sum92.y * sum92.y));
                            float3 product62 = sum94 * rsqrt(product54.y + (product54.x + sum94.y * sum94.y));
                            float3 product63 = sum95 * rsqrt(product55.y + (product55.x + sum95.y * sum95.y));
                            float3 product65 = sum97 * rsqrt(product57.y + (product57.x + sum97.y * sum97.y));
                            float3 product64 = sum96 * rsqrt(product56.y + (product56.x + sum96.y * sum96.y));
                            float sum98 = sum35 - 1.0;
                            float2 sum99 = sum36 + float2(0.0, -1.0);
                            float sum100 = sum81 * product58.z + (sum35 * product58.x + product58.y * sum99.x);
                            float sum101 = sum81 * product60.z + (sum35 * product60.x + product60.y * sum99.y);
                            float sum102 = sum82 * product62.z + (sum35 * product62.x + product62.y * sum99.x);
                            float sum103 = sum82 * product64.z + (sum35 * product64.x + product64.y * sum99.y);

                            sum104 = sum81 * product59.z + (sum98 * product59.x + product59.y * sum99.x) - sum100;

                            float3 sum105 = product59 - product58;

                            sum106 = sum101 - sum100;

                            float3 sum107 = product60 - product58;

                            sum108 = sum102 - sum100;

                            float3 sum109 = product62 - product58;
                            float3 sum110 = product61 - product60;

                            sum111 = sum81 * product61.z + (sum98 * product61.x + product61.y * sum99.y) - sum101
                                - sum104;

                            float3 sum112 = product63 - product62;
                            float sum113 = sum82 * product63.z + (sum98 * product63.x + product63.y * sum99.x) - sum102;

                            sum114 = sum113 - sum104;

                            float3 sum115 = sum112 - sum105;
                            float3 sum116 = product64 - product62;

                            sum117 = sum103 - sum102 - sum106;

                            float3 sum118 = product65 - product64 - sum112 - (sum110 - sum105);

                            sum119 = sum82 * product65.z + (sum98 * product65.x + product65.y * sum99.y) - sum103
                                - sum113 - sum111;
                            product66 = sum35 * sum35;
                            product67 = sum36 * sum36;
                            product68 = sum81 * sum81;
                            product69 = sum35 * product66 * (sum35 * (sum35 * 6.0 - 15.0) + 10.0);
                            product70 = sum36 * product67 * (sum36 * (sum36 * 6.0 - 15.0) + 10.0);
                            product71 = sum81 * product68 * (sum81 * (sum81 * 6.0 - 15.0) + 10.0);
                            sum120 = sum36 * 30.0 - 60.0;
                            sum121 = sum81 * 30.0 - 60.0;
                            sum122 = sum35 * (sum35 * 30.0 - 60.0) + 30.0;
                            sum123 = product71 * (product69 * (product70 * sum118 + sum115) + sum109)
                                + (product70 * lerp(sum107, sum116, product71)
                                + (product69 * lerp(sum105, sum110, product70) + product58));
                            product72 = sum119 * product69;
                        }
                        else
                        {
                            float value101 = floor(product8);
                            float sum37 = value101 - floor(value101 * 0.014492754) * 69.0;
                            float sum38 = sum37 + 50.0;
                            float sum39 = (67.5 >= sum37 ? 1.0 : 0.0) * (sum37 + 1.0) + 50.0;
                            float product11 = sum38 * sum38;
                            float product12 = sum39 * sum39;
                            float value102 = floor(product9);

                            sum40 = product6 - value102;

                            float sum41 = value102 - floor(value102 * 0.014492754) * 69.0;
                            float sum42 = sum41 + 161.0;
                            float sum43 = (67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0) + 161.0;
                            float product13 = sum42 * sum42;
                            float product14 = sum43 * sum43;
                            float product15 = product13 * product11;
                            float product16 = product13 * product12;
                            float product17 = product14 * product11;
                            float product18 = product14 * product12;
                            float2 sum44 = sum40 + float2(0.0, -1.0);

                            product19 = sum40 * sum40;
                            product20 = sum40 * product19 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                            sum45 = sum40 * 30.0 - 60.0;

                            float value103 = floor(product10);
                            float sum46 = product7 - value103;
                            float sum47 = sum46 - 1.0;
                            float sum48 = value103 - floor(value103 * 0.014492754) * 69.0;
                            float3 ratio = rcp(sum48 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio1 = rcp((67.5 >= sum48 ? 1.0 : 0.0) * (sum48 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum49 = frac(ratio * product15) - 0.49999;
                            float3 sum50 = frac(ratio * product16) - 0.49999;
                            float3 sum51 = frac(ratio * product17) - 0.49999;
                            float3 sum52 = frac(ratio * product18) - 0.49999;
                            float3 sum53 = frac(ratio1 * product15) - 0.49999;
                            float3 sum54 = frac(ratio1 * product16) - 0.49999;
                            float3 sum55 = frac(ratio1 * product17) - 0.49999;
                            float3 sum56 = frac(ratio1 * product18) - 0.49999;
                            float2 product21 = sum49.xz * sum49.xz;
                            float2 product22 = sum50.xz * sum50.xz;
                            float2 product23 = sum51.xz * sum51.xz;
                            float2 product24 = sum52.xz * sum52.xz;
                            float2 product25 = sum53.xz * sum53.xz;
                            float2 product26 = sum54.xz * sum54.xz;
                            float2 product27 = sum55.xz * sum55.xz;
                            float2 product28 = sum56.xz * sum56.xz;
                            float3 product29 = sum49 * rsqrt(product21.y + (product21.x + sum49.y * sum49.y));
                            float3 product30 = sum50 * rsqrt(product22.y + (product22.x + sum50.y * sum50.y));
                            float3 product32 = sum52 * rsqrt(product24.y + (product24.x + sum52.y * sum52.y));
                            float3 product31 = sum51 * rsqrt(product23.y + (product23.x + sum51.y * sum51.y));
                            float3 product33 = sum53 * rsqrt(product25.y + (product25.x + sum53.y * sum53.y));
                            float3 product34 = sum54 * rsqrt(product26.y + (product26.x + sum54.y * sum54.y));
                            float3 product36 = sum56 * rsqrt(product28.y + (product28.x + sum56.y * sum56.y));
                            float3 product35 = sum55 * rsqrt(product27.y + (product27.x + sum55.y * sum55.y));
                            float3 sum57 = product30 - product29;
                            float3 sum58 = product31 - product29;
                            float3 sum59 = product33 - product29;
                            float3 sum60 = product32 - product31;
                            float3 sum61 = product34 - product33;
                            float3 sum62 = sum61 - sum57;
                            float3 sum63 = product35 - product33;
                            float3 sum64 = product36 - product35 - sum61 - (sum60 - sum57);

                            product37 = sum46 * sum46;
                            product38 = sum46 * product37 * (sum46 * (sum46 * 6.0 - 15.0) + 10.0);
                            sum65 = sum46 * (sum46 * 30.0 - 60.0) + 30.0;

                            float sum66 = product5 - value101;
                            float sum67 = sum66 - 1.0;

                            sum68 = sum46 * product29.z + (sum66 * product29.x + product29.y * sum44.x);

                            float sum69 = sum46 * product31.z + (sum66 * product31.x + product31.y * sum44.y);

                            sum70 = sum47 * product33.z + (sum66 * product33.x + product33.y * sum44.x);

                            float sum71 = sum47 * product35.z + (sum66 * product35.x + product35.y * sum44.y);

                            sum72 = sum46 * product30.z + (sum67 * product30.x + product30.y * sum44.x) - sum68;
                            sum73 = sum69 - sum68;
                            sum74 = sum46 * product32.z + (sum67 * product32.x + product32.y * sum44.y) - sum69 - sum72;

                            float sum75 = sum47 * product34.z + (sum67 * product34.x + product34.y * sum44.x) - sum70;

                            sum76 = sum75 - sum72;
                            sum77 = sum71 - sum70 - sum73;
                            sum78 = sum47 * product36.z + (sum67 * product36.x + product36.y * sum44.y) - sum71 - sum75
                                - sum74;
                            product39 = sum66 * sum66;
                            product40 = sum66 * product39 * (sum66 * (sum66 * 6.0 - 15.0) + 10.0);
                            sum79 = sum66 * (sum66 * 30.0 - 60.0) + 30.0;
                            sum80 = product38 * (product40 * (product20 * sum64 + sum62) + sum59)
                                + (product20 * lerp(sum58, sum63, product38)
                                + (product40 * lerp(sum57, sum60, product20) + product29));
                            product41 = sum78 * product40;
                        }

                        float value104;

                        if (DirectionModes == 0)
                        {
                            value104 = dot(float4(sum104, sum111 * product70, product71 * sum114, product71
                                * (sum119 * product70)), (product66 * sum122).xxxx) + sum123.x;
                        }
                        else
                        {
                            value104 = sum80.x + dot(float4(sum72, sum74 * product20, product38 * sum76, product38
                                * (sum78 * product20)), (sum79 * product39).xxxx);
                        }

                        float value105;

                        if (DirectionModes == 0)
                        {
                            value105 = dot(float4(sum106, product69 * sum111, product71 * sum117, product71
                                * product72), (product67 * (sum36 * sum120 + 30.0)).xxxx) + sum123.y;
                        }
                        else
                        {
                            value105 = dot(float4(sum73, sum74 * product40, product38 * sum77, product38 * product41),
                                ((sum40 * sum45 + 30.0) * product19).xxxx) + sum80.y;
                        }

                        float value106;

                        if (DirectionModes == 0)
                        {
                            value106 = dot(float4(sum108, product69 * sum114, product70 * sum117, product70
                                * product72), (product68 * (sum81 * sum121 + 30.0)).xxxx) + sum123.z;
                        }
                        else
                        {
                            value106 = dot(float4(sum70 - sum68, product40 * sum76, product20 * sum77, product20
                                * product41), (sum65 * product37).xxxx) + sum80.z;
                        }

                        value93 += value92;
                        value95 += value92 * value105 * 1.1547005;
                        value97 *= g_noiseParameters0.w;
                        index += 1;
                        value96 += value92 * value106 * 1.1547005;
                        value94 += value92 * value104 * 1.1547005;
                        value92 *= g_noiseParameters0.z;
                    }

                    float ratio4 = value94 / value93;
                    float value107;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value107 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value107 = ratio4;
                    }

                    float value108;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value108 = ratio4;
                    }
                    else
                    {
                        value108 = g_asymmetryInfluence.y;
                    }

                    float ratio5 = value95 / value93;
                    float value109;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value109 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value109 = ratio5;
                    }

                    float value110;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value110 = ratio5;
                    }
                    else
                    {
                        value110 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value96 / value93;
                    float value111;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value111 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value111 = ratio6;
                    }

                    float value112;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value112 = ratio6;
                    }
                    else
                    {
                        value112 = g_asymmetryInfluence.y;
                    }

                    sum4 = ratio4 * value107;
                    sum5 = ratio5 * value109;
                    sum6 = ratio6 * value111;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        sum4 += value113;
                        sum5 += value114;
                        sum6 += value115;
                    }

                    value116 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum2 += value110 * sum5 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                    sum1 += value108 * sum4 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                    sum3 += value112 * sum6 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                }
                else
                {
                    value116 = 1.0;

                    if (DirectionModes == 0)
                    {
                        sum5 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum5 = -sum27;
                    }

                    if (DirectionModes == 0 || DirectionModes == 11)
                    {
                        sum6 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum6 = -sum28;
                    }

                    if (DirectionModes == 0 || DirectionModes == 11)
                    {
                        sum4 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum4 = -sum26;
                    }
                }

                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value118);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value118);
                }

                uint2 sensorDataStaticXy;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value118 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value119 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction = normalize(float3(f16tof32(value119 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value120 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum124 = value120 * direction.yzx - direction * value120.yzx;
                float3 direction1;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction1 = normalize(sum124.xzy);
                }

                float2 sum133;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum133 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value121;
                float2 product74;
                float3 direction2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction2 = normalize(sum124.zxy);
                    product74 = direction.xz * direction2.xz;
                    value121 = direction2.y;
                }
                else
                {
                    value121 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product73 = direction * direction2.yzx;
                float sum125 = direction.y * value121 - product73.z;
                float value122;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value122 = product74.x;
                }
                else
                {
                    value122 = product73.x;
                }

                float sum127 = value122 - product73.y;
                float dotProduct = dot(float4(sum1, sum2, sum3, 1.0),
                    float4(direction2.z, sum125, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct2 = dot(float4(sum1, sum2, sum3, 1.0),
                    float4(value121, sum127, direction.z, asfloat(sensorDataStaticXy.x)));
                float value129, dotProduct1;
                float3 direction5, direction6;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum126 = product74.y - product73.x;
                    float sum128, sum130;

                    if (DirectionModes == 2)
                    {
                        sum128 = dotProduct - sum26;
                        sum130 = dotProduct2 - sum28;
                    }

                    float3 value123;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct1 = dot(float4(sum1, sum2, sum3, 1.0),
                            float4(direction2.x, sum126, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum129 = dotProduct1 - sum27;

                            value123 = dot(float3(sum128, sum129, sum130), float3(sum128, sum129, sum130)) < 1e-07
                                ? 0.0 : normalize(float3(sum128, sum129, sum130));
                            direction5 = normalize(value123);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct3 = dot(float3(sum4, sum5, sum6), float3(direction2.z, sum125, direction.x));
                        float dotProduct4 = dot(float3(sum4, sum5, sum6), float3(direction2.x, sum126, direction.y));
                        float dotProduct5 = dot(float3(sum4, sum5, sum6), float3(direction2.y, sum127, direction.z));

                        direction6 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                        value129 = dot(float3(dotProduct3, dotProduct4, dotProduct5),
                            float3(dotProduct3, dotProduct4, dotProduct5));
                    }
                    else if (DirectionModes == 2)
                    {
                        value129 = dot(value123, value123);
                    }
                }

                if (DirectionModes == 6)
                {
                    value129 = dot(float3(-sum26, -sum27, -sum28), float3(-sum26, -sum27, -sum28));
                }

                bool condition1;
                float value131;
                float2 value132;

                if (DirectionModes != 4)
                {
                    condition1 = value129 < 1e-07;

                    float2 value130;
                    float3 direction4;

                    if (DirectionModes == 6)
                    {
                        direction4 = normalize(float3(-sum26, -sum27, -sum28));
                        value130 = direction4.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value130 = direction6.xy;
                        }
                        else
                        {
                            value130 = direction5.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value131 = direction6.z;
                        }
                        else
                        {
                            value131 = direction5.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value131 = direction4.x;
                    }

                    value132 = condition1 ? 0.0 : value130;
                }

                float product75, value128;
                float2 sum136;
                float3 direction3;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum131 = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum132 = min(max(dotProduct2, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value124 = min(sum133.x, max(floor(sum131 * g_atlasDescHM.grid.x), 0.0));
                    float value125 = min(sum133.y, max(floor(sum132 * g_atlasDescHM.grid.y), 0.0));
                    float sum134 = sum131 * g_atlasDescHM.grid.x - value124;
                    float sum135 = sum132 * g_atlasDescHM.grid.y - value125;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value124 + 0.5) * g_atlasDescHM.grid.z, (value125 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value126 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value127 = floor(atlasIndirectHMSample.x - value126 / g_atlasDescHM.grid.z);
                    float blended = lerp((value127 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value127 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum134);
                    float blended1 = lerp((value126 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value126 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum135);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum136 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product75 = sum136.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product75, 1.0, sum136.y));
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
                        value128 = rsqrt(dot(float3(-sum136.x, 1.0, sum136.y), float3(product75, 1.0, sum136.y)));
                    }
                }

                float value133;

                if (DirectionModes != 4)
                {
                    value133 = value132.y;
                }
                else if (StickToTerrain)
                {
                    value133 = direction3.z;
                }
                else
                {
                    value133 = value128 * 1.0;
                }

                float value134;

                if (DirectionModes != 4)
                {
                    value134 = value132.x;
                }
                else if (StickToTerrain)
                {
                    value134 = direction3.y;
                }
                else
                {
                    value134 = value128 * sum136.y;
                }

                float value135;

                if (DirectionModes != 4)
                {
                    value135 = condition1 ? 0.0 : value131;
                }
                else if (StickToTerrain)
                {
                    value135 = direction3.x;
                }
                else
                {
                    value135 = value128 * product75;
                }

                float product84, value136, value152, product85, product83;
                uint value145;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value117 + 48u);

                    value136 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value137 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value138 = (value137 ^ value137 >> (value137 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value139 = value138 ^ value138 >> 22u;
                    float particleCurvesX = asfloat((value139 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value136 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product76 = value116 * blended3;
                    uint value140 = (g_syncVelocityAndInertia ? value25 : value139) * 0x2c9277b5u + 0xac564b05u;
                    uint value141 = (value140 ^ value140 >> (value140 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value142 = value141 >> 22u;
                    uint value143 = value139 * 0x2c9277b5u + 0xac564b05u;
                    uint value144 = (value143 ^ value143 >> (value143 >> 28u) + 4u) * 0x108ef2d9u;

                    value145 = value144 ^ value144 >> 22u;

                    float3 product77 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value141 ^ value142) >> 9u) + 0x3f800000u) - 1.0));
                    float product78 = value133 * product76;
                    float product79 = value134 * product76;
                    float value146;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value146 = product79;
                    }
                    else
                    {
                        value146 = product78;
                    }

                    float product80 = value135 * product76;
                    float value147;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value147 = product79;
                    }
                    else
                    {
                        value147 = product80;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product80 = product78;
                        }
                        else
                        {
                            product80 = product79;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value148 = value145 * 0x2c9277b5u + 0xac564b05u;
                        uint value149 = (value148 ^ value148 >> (value148 >> 28u) + 4u) * 0x108ef2d9u;

                        value145 = value149 ^ value149 >> 22u;

                        float sum137 = asfloat((value145 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product81 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum137;

                        dotProduct += product81.x;
                        dotProduct2 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum137;
                        dotProduct1 += product81.y;
                    }

                    value152 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product84 = value147 + product77.x;
                    product85 = product80 + product77.z;
                    product83 = value146 + product77.y;
                }
                else
                {
                    uint value150 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value151 = (value150 ^ value150 >> (value150 >> 28u) + 4u) * 0x108ef2d9u;

                    value145 = value151 ^ value151 >> 22u;

                    float particleCurvesX1 = asfloat((value145 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product82 = value116 * blended4;

                    product83 = product82 * value133;
                    product84 = product82 * value134;
                    product85 = product82 * value135;
                    value152 = 1.0;
                    value136 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next = product85;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product85 = product83;
                        }
                        else
                        {
                            product85 = product84;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product83 = product84;
                        }

                        product84 = next;
                    }
                }

                uint value153 = value145 * 0x2c9277b5u + 0xac564b05u;
                uint value154 = (value153 ^ value153 >> (value153 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value154 ^ value154 >> 22u;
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
                        float3(value136 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct6 = dot(float3(product84, product83, product85),
                    float3(product84, product83, product85));

                if (0.5 < g_survivability.z)
                {
                    uint value155 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value156 = (value155 ^ value155 >> (value155 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value156 ^ value156 >> 22u;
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
                        uint value157 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value158 = deadListValue * g_particleStride;
                        uint3 value159 = value158 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value159.x,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        g_particles.Store3(value159.z, uint3(asuint(product84), asuint(product83), asuint(product85)));
                        g_particles.Store(value159.y, (value157 << 20)
                            | (uint(min(float(value157) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value152 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value136 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition2 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value160 = g_syncVelocityAndSize ? value25 : value145;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value161 = uint(g_behaviourFields[index3].w);
                            bool condition3 = value161 == g_fieldOffsets[1].z;
                            uint value162 = (condition2 && condition3 ? value160 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value163 = (value162 ^ value162 >> (value162 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value163 ^ value163 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value158 + value161,
                                asuint((condition3 ? value152 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value164 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value165 = (value164 ^ value164 >> (value164 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value165 ^ value165 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value167 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value166 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value168 = value167.x * value167.y + value166.x;
                            uint value169 = value167.y * value168 + value167.x;
                            uint value170 = value168 * value169 + value167.y;
                            uint value171 = value169 >> 16u ^ value169;
                            uint value172 = value170 >> 16u ^ value170;
                            uint value173 = value171 * value172 + (value168 >> 16u ^ value168);
                            uint value174 = value172 * value173 + value171;
                            uint value175 = value173 >> 9u;
                            uint value176 = value174 >> 9u;
                            uint value177 = value173 * value174 + value172 >> 9u;
                            float3 value178 = g_randomAxis
                                ? float3(asfloat(value175 + 0x3f800000u) - 1.0, asfloat(value176 + 0x3f800000u) - 1.0,
                                asfloat(value177 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value179 = (value166.y ^ value166.y >> (value166.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value180 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value181 = (value179 ^ value179 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value182 = (value181 ^ value181 >> (value181 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum138 = asfloat(((value182 ^ value182 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum138);
                            uint3 value183 = f32tof16(dot(value178, value178) < 1e-07 ? 0.5 : normalize(value178) * 0.5
                                + 0.5);
                            uint2 value184 = value183.xy << uint2(17u, 6u);

                            g_particles.Store2(value158 + g_fieldOffsets[0].w,
                                uint2(((value184.y & 0x1ffc00u & 0x1fffffu) | (value184.x & 0xffe00000u))
                                + (value183.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value180.x, value180.y, sum138))));
                        }

                        float4 value185;

                        if (condition)
                        {
                            g_particles.Store3(value158 + g_fieldOffsets[2].z, asuint(value17));

                            float product86 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product87 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value185 = g_injectAlbedoColor
                                ? float4(product86 * 0.003921569, product87 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value185 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value158 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value185 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value136, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value186 = uint4(value185 * 255.0);

                            g_particles.Store(value158 + g_fieldOffsets[2].w, (value186.w & 255u)
                                | (((value186.x << 24) | ((((value186.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value186.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value187 = f32tof16(normalize(float3(product84, product83, product85)) * 0.5 + 0.5);
                            uint2 value188 = value187.xy << uint2(17u, 6u);

                            g_particles.Store(value158 + g_fieldOffsets[3].z,
                                ((value188.y & 0x1ffc00u & 0x1fffffu) | (value188.x & 0xffe00000u))
                                + (value187.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value189 = uint(min(blended5, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value190 = deadListValue * g_particleStride;
                    uint3 value191 = value190 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value191.x, uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    g_particles.Store3(value191.z, uint3(asuint(product84), asuint(product83), asuint(product85)));
                    g_particles.Store(value191.y, (value189 << 20)
                        | (uint(min(float(value189) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value152 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value136 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value192 = g_syncVelocityAndSize ? value25 : value145;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value193 = uint(g_behaviourFields[index4].w);
                        bool condition5 = value193 == g_fieldOffsets[1].z;
                        uint value194 = (condition4 && condition5 ? value192 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value195 = (value194 ^ value194 >> (value194 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value195 ^ value195 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value190 + value193,
                            asuint((condition5 ? value152 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value196 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value197 = (value196 ^ value196 >> (value196 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value197 ^ value197 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value199 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value198 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value200 = value199.x * value199.y + value198.x;
                        uint value201 = value199.y * value200 + value199.x;
                        uint value202 = value200 * value201 + value199.y;
                        uint value203 = value201 >> 16u ^ value201;
                        uint value204 = value202 >> 16u ^ value202;
                        uint value205 = value203 * value204 + (value200 >> 16u ^ value200);
                        uint value206 = value204 * value205 + value203;
                        uint value207 = value205 >> 9u;
                        uint value208 = value206 >> 9u;
                        uint value209 = value205 * value206 + value204 >> 9u;
                        float3 value210 = g_randomAxis
                            ? float3(asfloat(value207 + 0x3f800000u) - 1.0, asfloat(value208 + 0x3f800000u) - 1.0,
                            asfloat(value209 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value211 = (value198.y ^ value198.y >> (value198.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value212 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value213 = (value211 ^ value211 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value214 = (value213 ^ value213 >> (value213 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum139 = asfloat(((value214 ^ value214 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum139);
                        uint3 value215 = f32tof16(dot(value210, value210) < 1e-07 ? 0.5 : normalize(value210) * 0.5
                            + 0.5);
                        uint2 value216 = value215.xy << uint2(17u, 6u);

                        g_particles.Store2(value190 + g_fieldOffsets[0].w,
                            uint2(((value216.y & 0x1ffc00u & 0x1fffffu) | (value216.x & 0xffe00000u))
                            + (value215.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value212.x, value212.y, sum139))));
                    }

                    float4 value217;

                    if (condition)
                    {
                        g_particles.Store3(value190 + g_fieldOffsets[2].z, asuint(value17));

                        float product88 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product89 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value217 = g_injectAlbedoColor
                            ? float4(product88 * 0.003921569, product89 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value217 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value190 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value217 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value136, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value218 = uint4(value217 * 255.0);

                        g_particles.Store(value190 + g_fieldOffsets[2].w, (value218.w & 255u)
                            | (((value218.x << 24) | ((((value218.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value218.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value219 = f32tof16(normalize(float3(product84, product83, product85)) * 0.5 + 0.5);
                        uint2 value220 = value219.xy << uint2(17u, 6u);

                        g_particles.Store(value190 + g_fieldOffsets[3].z,
                            ((value220.y & 0x1ffc00u & 0x1fffffu) | (value220.x & 0xffe00000u))
                            + (value219.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value221 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value222 = (value221 ^ value221 >> (value221 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value222 ^ value222 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value223 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value223, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value223, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value224 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value226 = (value224 ^ value224 >> (value224 >> 28u) + 4u) * 0x108ef2d9u;
                uint value227 = ((value226 ^ value226 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value228 = (value227 ^ value227 >> (value227 >> 28u) + 4u) * 0x108ef2d9u;
                uint value229 = value228 ^ value228 >> 22u;
                bool condition6 = g_fieldOffsets[2].z != 0u;
                float value237;
                float3 value238;

                if (condition6)
                {
                    uint value230 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value231 = uint(float(uint(g_particleTime)) * 10024.0 + float(value229)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value232 = (value231 ^ value231 >> (value231 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value233 = value232 >> 22u;
                    uint value234 = uint(float(value230)
                        * (asfloat(((value232 ^ value233) >> 9u) + 0x3f800000u) - 1.0));
                    uint value235 = value229 * 0x2c9277b5u + 0xac564b05u;
                    uint value236 = (value235 ^ value235 >> (value235 >> 28u) + 4u) * 0x108ef2d9u;

                    value229 = value236 ^ value236 >> 22u;
                    value237 = g_meshSamplesStatic[value234].normal.w;
                    value238 = mul(float4(g_meshSamplesStatic[value234].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value237 = 0.0;
                    value238 = 0.0;
                }

                float3 sum140 = g_epicenterOffsetModifier + g_diskParams0.xyz;
                float2 value239 = max(g_emitterSizeModifier.xy * g_diskParams1.xy, 0.0);
                uint value240 = value229 * 0x2c9277b5u + 0xac564b05u;
                uint value241 = (value240 ^ value240 >> (value240 >> 28u) + 4u) * 0x108ef2d9u;
                uint value242 = value241 ^ value241 >> 22u;
                float value243 = sqrt(lerp(value239.x * value239.x, value239.y * value239.y,
                    asfloat((value242 >> 9u) + 0x3f800000u) - 1.0));
                uint value244 = value242 * 0x2c9277b5u + 0xac564b05u;
                uint value245 = (value244 ^ value244 >> (value244 >> 28u) + 4u) * 0x108ef2d9u;
                uint value246 = value245 ^ value245 >> 22u;
                float product90 = (asfloat((value246 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                float product91 = value243 * sin(product90);
                float product92 = value243 * cos(product90);
                float sum141 = sum140.x + product91;
                float sum142 = sum140.y + 0.0;
                float sum143 = sum140.z + product92;
                uint value338 = groupID.x << 5u;
                uint value339 = value338 + 32u;
                float sum153, sum154, sum155;
                uint value256;
                uint3 value225;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value225 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value247 = value225.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value248 = value247.y * value247.z + value247.x;
                    uint value249 = value247.z * value248 + value247.y;
                    uint value250 = value248 * value249 + value247.z;
                    uint value251 = value249 >> 16u ^ value249;
                    uint value252 = value250 >> 16u ^ value250;
                    uint value253 = value251 * value252 + (value248 >> 16u ^ value248);
                    uint value254 = value252 * value253 + value251;
                    float sum147 = asfloat((value253 >> 9u) + 0x3f800000u) - 1.0;
                    float sum148 = asfloat((value254 >> 9u) + 0x3f800000u) - 1.0;
                    float sum149 = asfloat((value253 * value254 + value252 >> 9u) + 0x3f800000u) - 1.0;
                    uint value255 = (value247.w ^ value247.w >> (value247.w >> 28u) + 4u) * 0x108ef2d9u;

                    value256 = value255 ^ value255 >> 22u;

                    uint2 value257 = (value256 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value258 = value257.x * value257.y + (value256 * 0x19660du + 0x3c6ef35fu);
                    uint value259 = value257.y * value258 + value257.x;
                    uint value260 = value258 * value259 + value257.y;
                    uint value261 = value259 >> 16u ^ value259;
                    uint value262 = value260 >> 16u ^ value260;
                    uint value263 = value261 * value262 + (value258 >> 16u ^ value258);
                    uint value264 = value262 * value263 + value261;
                    float sum150 = asfloat((value263 >> 9u) + 0x3f800000u) - 1.5;
                    float sum151 = asfloat((value264 >> 9u) + 0x3f800000u) - 1.5;
                    float sum152 = asfloat((value263 * value264 + value262 >> 9u) + 0x3f800000u) - 1.5;

                    sum153 = sum147 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum150 ? 1 : 0) + (sum150 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum154 = sum148 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum151 ? 1 : 0) + (sum151 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum155 = sum149 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum152 ? 1 : 0) + (sum152 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum156, sum159, sum157, sum158, sum160, sum161;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value265 = (value246 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value267 = value265.x * value265.y + (value246 * 0x19660du + 0x3c6ef35fu);
                    uint value268 = value265.y * value267 + value265.x;
                    uint value269 = value267 * value268 + value265.y;
                    uint value270 = value268 >> 16u ^ value268;
                    uint value271 = value269 >> 16u ^ value269;
                    uint value272 = value270 * value271 + (value267 >> 16u ^ value267);
                    uint value273 = value271 * value272 + value270;

                    sum156 = asfloat((value272 >> 9u) + 0x3f800000u) - 1.0;
                    sum157 = asfloat((value273 >> 9u) + 0x3f800000u) - 1.0;
                    sum158 = asfloat((value272 * value273 + value271 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum159 = sum156 * 2.0 - 1.0;
                        sum160 = sum157 * 2.0 - 1.0;
                        sum161 = sum158 * 2.0 - 1.0;
                    }
                }

                float sum146, sum145, sum144;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value266 = value246 * 0x2c9277b5u + 0xac564b05u;
                    uint value274 = (value266 ^ value266 >> (value266 >> 28u) + 4u) * 0x108ef2d9u;

                    value246 = value274 ^ value274 >> 22u;

                    if (DirectionModes == 11)
                    {
                        float sum162 = asfloat((value246 >> 9u) + 0x3f800000u) - 1.5;

                        sum145 = float((0.0 < sum162 ? 1 : 0) + (sum162 < 0.0 ? -1 : 0));
                    }
                }
                else if (DirectionModes == 12)
                {
                    sum144 = product92 + -0.0;
                    sum145 = product91 * 0.0 + -0.0;
                    sum146 = 0.0 - product91;
                }

                float sum166, sum170, value285, sum169, sum171, sum167, sum168;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value276 = (value246 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value275 = value246 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value277 = value276.x * value276.y + value275.x;
                    uint value278 = value276.y * value277 + value276.x;
                    uint value279 = value277 * value278 + value276.y;
                    uint value280 = value278 >> 16u ^ value278;
                    uint value281 = value279 >> 16u ^ value279;
                    uint value282 = value280 * value281 + (value277 >> 16u ^ value277);
                    uint value283 = value281 * value282 + value280;
                    float sum163 = asfloat((value282 >> 9u) + 0x3f800000u) - 1.5;
                    float sum164 = asfloat((value283 >> 9u) + 0x3f800000u) - 1.5;
                    float sum165 = asfloat((value282 * value283 + value281 >> 9u) + 0x3f800000u) - 1.5;
                    uint value284 = (value275.y ^ value275.y >> (value275.y >> 28u) + 4u) * 0x108ef2d9u;

                    sum166 = sum156 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum163 ? 1 : 0) + (sum163 < 0.0 ? -1 : 0)) + sum153;
                    sum167 = sum157 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum164 ? 1 : 0) + (sum164 < 0.0 ? -1 : 0)) + sum154;
                    sum168 = sum158 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum165 ? 1 : 0) + (sum165 < 0.0 ? -1 : 0)) + sum155;

                    if (DirectionModes == 1)
                    {
                        sum169 = sum141 - sum166;
                        sum170 = sum142 - sum167;
                        sum171 = sum143 - sum168;
                    }

                    value246 = value284 ^ value284 >> 22u;

                    if (DirectionModes == 1)
                    {
                        value285 = dot(float3(sum169, sum170, sum171), float3(sum169, sum170, sum171));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value285 = dot(float3(sum159, sum160, sum161), float3(sum159, sum160, sum161));
                }

                float3 value286;

                if (DirectionModes == 1)
                {
                    value286 = normalize(float3(sum169, sum170, sum171));
                }
                else if (DirectionModes == 3)
                {
                    value286 = normalize(float3(sum159, sum160, sum161));
                }

                float3 value287;

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value287 = value285 < 1e-07 ? 0.0 : value286;
                    sum144 = value287.x;
                    sum146 = value287.z;
                    sum145 = value287.y;
                }

                float value337;

                if (g_asymmetryEnabled)
                {
                    float value336, value335, value334;
                    uint value311, value293, value310, value295, value294;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value288 = value225 * 0x19660du + 0x3c6ef35fu;
                        uint value289 = value288.y * value288.z + value288.x;
                        uint value290 = value288.z * value289 + value288.y;
                        uint value291 = value289 * value290 + value288.z;
                        uint value292 = value290 >> 16u ^ value290;

                        value293 = value291 >> 16u ^ value291;
                        value294 = value292 * value293 + (value289 >> 16u ^ value289);
                        value295 = value293 * value294 + value292;
                    }
                    else
                    {
                        uint value304;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value296 = value256 * 0x2c9277b5u + 0xac564b05u;
                            uint value297 = (value296 ^ value296 >> (value296 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value298 = value297 ^ value297 >> 22u;
                            uint2 value299 = (value298 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value300 = value299.x * value299.y + (value298 * 0x19660du + 0x3c6ef35fu);
                            uint value301 = value299.y * value300 + value299.x;
                            uint value302 = value300 * value301 + value299.y;
                            uint value303 = value301 >> 16u ^ value301;

                            value304 = value302 >> 16u ^ value302;
                            value294 = value303 * value304 + (value300 >> 16u ^ value300);
                            value295 = value304 * value294 + value303;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value334 = value287.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value334 = 0.0;
                        }
                        else if (DirectionModes == 12)
                        {
                            value334 = sum144;
                        }
                        else if (DirectionModes == 5)
                        {
                            value334 = -sum166;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value335 = value287.y;
                        }
                        else if (DirectionModes >= 11)
                        {
                            value335 = sum145;
                        }
                        else if (DirectionModes == 5)
                        {
                            value335 = -sum167;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value336 = value287.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value336 = 0.0;
                        }
                        else if (DirectionModes == 12)
                        {
                            value336 = sum146;
                        }
                        else if (DirectionModes == 5)
                        {
                            value336 = -sum168;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value305 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value306 = value305.y * value305.z + value305.x;
                            uint value307 = value305.z * value306 + value305.y;
                            uint value308 = value306 * value307 + value305.z;
                            uint value309 = value307 >> 16u ^ value307;

                            value310 = value308 >> 16u ^ value308;
                            value311 = value309 * value310 + (value306 >> 16u ^ value306);
                            value295 = value310 * value311 + value309;
                        }
                        else
                        {
                            value311 = value294 * value295 + value304;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value311 = value294 * value295 + value293;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value294 = value311 * value295 + value310;
                    }

                    float product93 = g_noiseParameters1.x * (asfloat((value311 >> 9u) + 0x3f800000u) - 1.0);
                    float sum172 = g_noiseParameters1.x * (asfloat((value295 >> 9u) + 0x3f800000u) - 1.0) + sum142;
                    float product94 = g_noiseParameters1.x * (asfloat((value294 >> 9u) + 0x3f800000u) - 1.0);
                    float value312;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value312 = product93;
                    }
                    else
                    {
                        value312 = product94;
                        product94 = product93;
                    }

                    float sum173 = value312 + sum141;
                    float sum174 = product94 + sum143;
                    float value313 = 1.0;
                    float value314 = 0.0;
                    float value315 = 0.0;
                    float value318 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value316 = 0.0;
                    float value317 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product95 = sum173 * value318;
                        float product96 = sum172 * value318;
                        float product97 = sum174 * value318;
                        float product98 = sum173 * value318;
                        float product99 = sum172 * value318;
                        float product100 = sum174 * value318;
                        float sum176, sum180, product109, product110, sum185, sum208, sum210, sum217, product131,
                            sum257, product157, product160, sum260, product162, sum212, sum213, sum244, sum246, sum248,
                            sum214, sum216, sum251, sum254, sum218, sum259, product129, product156, sum221, product130,
                            sum219, product159, sum262, product127, product158, product128, sum205, product161, sum261;
                        float3 sum220, sum263;

                        if (DirectionModes == 0)
                        {
                            float value319 = floor(product95);
                            float value320 = floor(product96);
                            float value321 = floor(product97);
                            float sum175 = product98 - value319;

                            sum176 = product99 - value320;
                            sum221 = product100 - value321;

                            float sum222 = sum221 - 1.0;
                            float sum223 = value319 - floor(value319 * 0.014492754) * 69.0;
                            float sum224 = value320 - floor(value320 * 0.014492754) * 69.0;
                            float sum225 = value321 - floor(value321 * 0.014492754) * 69.0;
                            float sum226 = sum223 + 50.0;
                            float sum227 = sum224 + 161.0;
                            float sum228 = (67.5 >= sum223 ? 1.0 : 0.0) * (sum223 + 1.0) + 50.0;
                            float sum229 = (67.5 >= sum224 ? 1.0 : 0.0) * (sum224 + 1.0) + 161.0;
                            float product132 = sum226 * sum226;
                            float product133 = sum227 * sum227;
                            float product134 = sum228 * sum228;
                            float product135 = sum229 * sum229;
                            float product136 = product133 * product132;
                            float product137 = product133 * product134;
                            float product138 = product135 * product132;
                            float product139 = product135 * product134;
                            float3 ratio9 = rcp(sum225 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum225 ? 1.0 : 0.0) * (sum225 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum230 = frac(ratio9 * product136) - 0.49999;
                            float3 sum231 = frac(ratio9 * product137) - 0.49999;
                            float3 sum232 = frac(ratio9 * product138) - 0.49999;
                            float3 sum233 = frac(ratio9 * product139) - 0.49999;
                            float3 sum234 = frac(ratio10 * product136) - 0.49999;
                            float3 sum235 = frac(ratio10 * product137) - 0.49999;
                            float3 sum236 = frac(ratio10 * product138) - 0.49999;
                            float3 sum237 = frac(ratio10 * product139) - 0.49999;
                            float2 product140 = sum230.xz * sum230.xz;
                            float2 product141 = sum231.xz * sum231.xz;
                            float2 product142 = sum232.xz * sum232.xz;
                            float2 product143 = sum233.xz * sum233.xz;
                            float2 product144 = sum234.xz * sum234.xz;
                            float2 product145 = sum235.xz * sum235.xz;
                            float2 product146 = sum236.xz * sum236.xz;
                            float2 product147 = sum237.xz * sum237.xz;
                            float3 product148 = sum230 * rsqrt(product140.y + (product140.x + sum230.y * sum230.y));
                            float3 product149 = sum231 * rsqrt(product141.y + (product141.x + sum231.y * sum231.y));
                            float3 product151 = sum233 * rsqrt(product143.y + (product143.x + sum233.y * sum233.y));
                            float3 product150 = sum232 * rsqrt(product142.y + (product142.x + sum232.y * sum232.y));
                            float3 product152 = sum234 * rsqrt(product144.y + (product144.x + sum234.y * sum234.y));
                            float3 product153 = sum235 * rsqrt(product145.y + (product145.x + sum235.y * sum235.y));
                            float3 product155 = sum237 * rsqrt(product147.y + (product147.x + sum237.y * sum237.y));
                            float3 product154 = sum236 * rsqrt(product146.y + (product146.x + sum236.y * sum236.y));
                            float sum238 = sum175 - 1.0;
                            float2 sum239 = sum176 + float2(0.0, -1.0);
                            float sum240 = sum221 * product148.z + (sum175 * product148.x + product148.y * sum239.x);
                            float sum241 = sum221 * product150.z + (sum175 * product150.x + product150.y * sum239.y);
                            float sum242 = sum222 * product152.z + (sum175 * product152.x + product152.y * sum239.x);
                            float sum243 = sum222 * product154.z + (sum175 * product154.x + product154.y * sum239.y);

                            sum244 = sum221 * product149.z + (sum238 * product149.x + product149.y * sum239.x) - sum240;

                            float3 sum245 = product149 - product148;

                            sum246 = sum241 - sum240;

                            float3 sum247 = product150 - product148;

                            sum248 = sum242 - sum240;

                            float3 sum249 = product152 - product148;
                            float3 sum250 = product151 - product150;

                            sum251 = sum221 * product151.z + (sum238 * product151.x + product151.y * sum239.y) - sum241
                                - sum244;

                            float3 sum252 = product153 - product152;
                            float sum253 = sum222 * product153.z + (sum238 * product153.x + product153.y * sum239.x)
                                - sum242;

                            sum254 = sum253 - sum244;

                            float3 sum255 = sum252 - sum245;
                            float3 sum256 = product154 - product152;

                            sum257 = sum243 - sum242 - sum246;

                            float3 sum258 = product155 - product154 - sum252 - (sum250 - sum245);

                            sum259 = sum222 * product155.z + (sum238 * product155.x + product155.y * sum239.y) - sum243
                                - sum253 - sum251;
                            product156 = sum175 * sum175;
                            product157 = sum176 * sum176;
                            product158 = sum221 * sum221;
                            product159 = sum175 * product156 * (sum175 * (sum175 * 6.0 - 15.0) + 10.0);
                            product160 = sum176 * product157 * (sum176 * (sum176 * 6.0 - 15.0) + 10.0);
                            product161 = sum221 * product158 * (sum221 * (sum221 * 6.0 - 15.0) + 10.0);
                            sum260 = sum176 * 30.0 - 60.0;
                            sum261 = sum221 * 30.0 - 60.0;
                            sum262 = sum175 * (sum175 * 30.0 - 60.0) + 30.0;
                            sum263 = product161 * (product159 * (product160 * sum258 + sum255) + sum249)
                                + (product160 * lerp(sum247, sum256, product161)
                                + (product159 * lerp(sum245, sum250, product160) + product148));
                            product162 = sum259 * product159;
                        }
                        else
                        {
                            float value322 = floor(product98);
                            float sum177 = value322 - floor(value322 * 0.014492754) * 69.0;
                            float sum178 = sum177 + 50.0;
                            float sum179 = (67.5 >= sum177 ? 1.0 : 0.0) * (sum177 + 1.0) + 50.0;
                            float product101 = sum178 * sum178;
                            float product102 = sum179 * sum179;
                            float value323 = floor(product99);

                            sum180 = product96 - value323;

                            float sum181 = value323 - floor(value323 * 0.014492754) * 69.0;
                            float sum182 = sum181 + 161.0;
                            float sum183 = (67.5 >= sum181 ? 1.0 : 0.0) * (sum181 + 1.0) + 161.0;
                            float product103 = sum182 * sum182;
                            float product104 = sum183 * sum183;
                            float product105 = product103 * product101;
                            float product106 = product103 * product102;
                            float product107 = product104 * product101;
                            float product108 = product104 * product102;
                            float2 sum184 = sum180 + float2(0.0, -1.0);

                            product109 = sum180 * sum180;
                            product110 = sum180 * product109 * (sum180 * (sum180 * 6.0 - 15.0) + 10.0);
                            sum185 = sum180 * 30.0 - 60.0;

                            float value324 = floor(product100);
                            float sum186 = product97 - value324;
                            float sum187 = sum186 - 1.0;
                            float sum188 = value324 - floor(value324 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum188 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum188 ? 1.0 : 0.0) * (sum188 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum189 = frac(ratio7 * product105) - 0.49999;
                            float3 sum190 = frac(ratio7 * product106) - 0.49999;
                            float3 sum191 = frac(ratio7 * product107) - 0.49999;
                            float3 sum192 = frac(ratio7 * product108) - 0.49999;
                            float3 sum193 = frac(ratio8 * product105) - 0.49999;
                            float3 sum194 = frac(ratio8 * product106) - 0.49999;
                            float3 sum195 = frac(ratio8 * product107) - 0.49999;
                            float3 sum196 = frac(ratio8 * product108) - 0.49999;
                            float2 product111 = sum189.xz * sum189.xz;
                            float2 product112 = sum190.xz * sum190.xz;
                            float2 product113 = sum191.xz * sum191.xz;
                            float2 product114 = sum192.xz * sum192.xz;
                            float2 product115 = sum193.xz * sum193.xz;
                            float2 product116 = sum194.xz * sum194.xz;
                            float2 product117 = sum195.xz * sum195.xz;
                            float2 product118 = sum196.xz * sum196.xz;
                            float3 product119 = sum189 * rsqrt(product111.y + (product111.x + sum189.y * sum189.y));
                            float3 product120 = sum190 * rsqrt(product112.y + (product112.x + sum190.y * sum190.y));
                            float3 product122 = sum192 * rsqrt(product114.y + (product114.x + sum192.y * sum192.y));
                            float3 product121 = sum191 * rsqrt(product113.y + (product113.x + sum191.y * sum191.y));
                            float3 product123 = sum193 * rsqrt(product115.y + (product115.x + sum193.y * sum193.y));
                            float3 product124 = sum194 * rsqrt(product116.y + (product116.x + sum194.y * sum194.y));
                            float3 product126 = sum196 * rsqrt(product118.y + (product118.x + sum196.y * sum196.y));
                            float3 product125 = sum195 * rsqrt(product117.y + (product117.x + sum195.y * sum195.y));
                            float3 sum197 = product120 - product119;
                            float3 sum198 = product121 - product119;
                            float3 sum199 = product123 - product119;
                            float3 sum200 = product122 - product121;
                            float3 sum201 = product124 - product123;
                            float3 sum202 = sum201 - sum197;
                            float3 sum203 = product125 - product123;
                            float3 sum204 = product126 - product125 - sum201 - (sum200 - sum197);

                            product127 = sum186 * sum186;
                            product128 = sum186 * product127 * (sum186 * (sum186 * 6.0 - 15.0) + 10.0);
                            sum205 = sum186 * (sum186 * 30.0 - 60.0) + 30.0;

                            float sum206 = product95 - value322;
                            float sum207 = sum206 - 1.0;

                            sum208 = sum186 * product119.z + (sum206 * product119.x + product119.y * sum184.x);

                            float sum209 = sum186 * product121.z + (sum206 * product121.x + product121.y * sum184.y);

                            sum210 = sum187 * product123.z + (sum206 * product123.x + product123.y * sum184.x);

                            float sum211 = sum187 * product125.z + (sum206 * product125.x + product125.y * sum184.y);

                            sum212 = sum186 * product120.z + (sum207 * product120.x + product120.y * sum184.x) - sum208;
                            sum213 = sum209 - sum208;
                            sum214 = sum186 * product122.z + (sum207 * product122.x + product122.y * sum184.y) - sum209
                                - sum212;

                            float sum215 = sum187 * product124.z + (sum207 * product124.x + product124.y * sum184.x)
                                - sum210;

                            sum216 = sum215 - sum212;
                            sum217 = sum211 - sum210 - sum213;
                            sum218 = sum187 * product126.z + (sum207 * product126.x + product126.y * sum184.y) - sum211
                                - sum215 - sum214;
                            product129 = sum206 * sum206;
                            product130 = sum206 * product129 * (sum206 * (sum206 * 6.0 - 15.0) + 10.0);
                            sum219 = sum206 * (sum206 * 30.0 - 60.0) + 30.0;
                            sum220 = product128 * (product130 * (product110 * sum204 + sum202) + sum199)
                                + (product110 * lerp(sum198, sum203, product128)
                                + (product130 * lerp(sum197, sum200, product110) + product119));
                            product131 = sum218 * product130;
                        }

                        float value325;

                        if (DirectionModes == 0)
                        {
                            value325 = dot(float4(sum244, sum251 * product160, product161 * sum254, product161
                                * (sum259 * product160)), (product156 * sum262).xxxx) + sum263.x;
                        }
                        else
                        {
                            value325 = sum220.x + dot(float4(sum212, sum214 * product110, product128 * sum216,
                                product128 * (sum218 * product110)), (sum219 * product129).xxxx);
                        }

                        float value326;

                        if (DirectionModes == 0)
                        {
                            value326 = dot(float4(sum246, product159 * sum251, product161 * sum257, product161
                                * product162), (product157 * (sum176 * sum260 + 30.0)).xxxx) + sum263.y;
                        }
                        else
                        {
                            value326 = dot(float4(sum213, sum214 * product130, product128 * sum217, product128
                                * product131), ((sum180 * sum185 + 30.0) * product109).xxxx) + sum220.y;
                        }

                        float value327;

                        if (DirectionModes == 0)
                        {
                            value327 = dot(float4(sum248, product159 * sum254, product160 * sum257, product160
                                * product162), (product158 * (sum221 * sum261 + 30.0)).xxxx) + sum263.z;
                        }
                        else
                        {
                            value327 = dot(float4(sum210 - sum208, product130 * sum216, product110 * sum217, product110
                                * product131), (sum205 * product127).xxxx) + sum220.z;
                        }

                        value314 += value313;
                        value315 += value313 * value325 * 1.1547005;
                        value318 *= g_noiseParameters0.w;
                        index5 += 1;
                        value316 += value313 * value326 * 1.1547005;
                        value317 += value313 * value327 * 1.1547005;
                        value313 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value315 / value314;
                    float value328;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value328 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value328 = ratio11;
                    }

                    float value329;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value329 = ratio11;
                    }
                    else
                    {
                        value329 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value316 / value314;
                    float value330;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value330 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value330 = ratio12;
                    }

                    float value331;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value331 = ratio12;
                    }
                    else
                    {
                        value331 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value317 / value314;
                    float value332;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value332 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value332 = ratio13;
                    }

                    float value333;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value333 = ratio13;
                    }
                    else
                    {
                        value333 = g_asymmetryInfluence.y;
                    }

                    sum144 = ratio11 * value328;
                    sum145 = ratio12 * value330;
                    sum146 = ratio13 * value332;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        sum144 += value334;
                        sum145 += value335;
                        sum146 += value336;
                    }

                    value337 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum142 += value331 * sum145 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
                    sum141 += value329 * sum144 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                    sum143 += value333 * sum146 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                }
                else
                {
                    value337 = 1.0;

                    if (DirectionModes == 0)
                    {
                        sum145 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum145 = -sum167;
                    }

                    if (DirectionModes == 0 || DirectionModes == 11)
                    {
                        sum146 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum146 = -sum168;
                    }

                    if (DirectionModes == 0 || DirectionModes == 11)
                    {
                        sum144 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum144 = -sum166;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value339);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value339);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value339 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value340 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction7 = normalize(float3(f16tof32(value340 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value341 = abs(direction7.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum264 = value341 * direction7.yzx - direction7 * value341.yzx;
                float3 direction8;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction8 = normalize(sum264.xzy);
                }

                float2 sum273;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum273 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value342;
                float2 product164;
                float3 direction9;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction9 = normalize(sum264.zxy);
                    product164 = direction7.xz * direction9.xz;
                    value342 = direction9.y;
                }
                else
                {
                    value342 = direction8.x;
                    direction9 = direction8.yyz;
                }

                float3 product163 = direction7 * direction9.yzx;
                float sum265 = direction7.y * value342 - product163.z;
                float value343;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value343 = product164.x;
                }
                else
                {
                    value343 = product163.x;
                }

                float sum267 = value343 - product163.y;
                float dotProduct7 = dot(float4(sum141, sum142, sum143, 1.0),
                    float4(direction9.z, sum265, direction7.x, asfloat(sensorDataStaticX1)));
                float dotProduct9 = dot(float4(sum141, sum142, sum143, 1.0),
                    float4(value342, sum267, direction7.z, asfloat(sensorDataStaticXy1.x)));
                float value350, dotProduct8;
                float3 direction12, direction13;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum266 = product164.y - product163.x;
                    float sum268, sum270;

                    if (DirectionModes == 2)
                    {
                        sum268 = dotProduct7 - sum166;
                        sum270 = dotProduct9 - sum168;
                    }

                    float3 value344;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct8 = dot(float4(sum141, sum142, sum143, 1.0),
                            float4(direction9.x, sum266, direction7.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum269 = dotProduct8 - sum167;

                            value344 = dot(float3(sum268, sum269, sum270), float3(sum268, sum269, sum270)) < 1e-07
                                ? 0.0 : normalize(float3(sum268, sum269, sum270));
                            direction12 = normalize(value344);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct10 = dot(float3(sum144, sum145, sum146),
                            float3(direction9.z, sum265, direction7.x));
                        float dotProduct11 = dot(float3(sum144, sum145, sum146),
                            float3(direction9.x, sum266, direction7.y));
                        float dotProduct12 = dot(float3(sum144, sum145, sum146),
                            float3(direction9.y, sum267, direction7.z));

                        direction13 = normalize(float3(dotProduct10, dotProduct11, dotProduct12));
                        value350 = dot(float3(dotProduct10, dotProduct11, dotProduct12),
                            float3(dotProduct10, dotProduct11, dotProduct12));
                    }
                    else if (DirectionModes == 2)
                    {
                        value350 = dot(value344, value344);
                    }
                }

                if (DirectionModes == 6)
                {
                    value350 = dot(float3(-sum166, -sum167, -sum168), float3(-sum166, -sum167, -sum168));
                }

                bool condition7;
                float value352;
                float2 value353;

                if (DirectionModes != 4)
                {
                    condition7 = value350 < 1e-07;

                    float2 value351;
                    float3 direction11;

                    if (DirectionModes == 6)
                    {
                        direction11 = normalize(float3(-sum166, -sum167, -sum168));
                        value351 = direction11.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value351 = direction13.xy;
                        }
                        else
                        {
                            value351 = direction12.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value352 = direction13.z;
                        }
                        else
                        {
                            value352 = direction12.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value352 = direction11.x;
                    }

                    value353 = condition7 ? 0.0 : value351;
                }

                float product165, value349;
                float2 sum276;
                float3 direction10;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum271 = min(max(dotProduct7, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum272 = min(max(dotProduct9, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value345 = min(sum273.x, max(floor(sum271 * g_atlasDescHM.grid.x), 0.0));
                    float value346 = min(sum273.y, max(floor(sum272 * g_atlasDescHM.grid.y), 0.0));
                    float sum274 = sum271 * g_atlasDescHM.grid.x - value345;
                    float sum275 = sum272 * g_atlasDescHM.grid.y - value346;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value345 + 0.5) * g_atlasDescHM.grid.z, (value346 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value347 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value348 = floor(atlasIndirectHMSample1.x - value347 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value348 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value348 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum274);
                    float blended10 = lerp((value347 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value347 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum275);
                    float atlasTilesHMX1;
                    float2 blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum276 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product165 = sum276.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction10 = normalize(float3(product165, 1.0, sum276.y));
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
                        value349 = rsqrt(dot(float3(-sum276.x, 1.0, sum276.y), float3(product165, 1.0, sum276.y)));
                    }
                }

                float value354;

                if (DirectionModes != 4)
                {
                    value354 = value353.y;
                }
                else if (StickToTerrain)
                {
                    value354 = direction10.z;
                }
                else
                {
                    value354 = value349 * 1.0;
                }

                float value355;

                if (DirectionModes != 4)
                {
                    value355 = value353.x;
                }
                else if (StickToTerrain)
                {
                    value355 = direction10.y;
                }
                else
                {
                    value355 = value349 * sum276.y;
                }

                float value356;

                if (DirectionModes != 4)
                {
                    value356 = condition7 ? 0.0 : value352;
                }
                else if (StickToTerrain)
                {
                    value356 = direction10.x;
                }
                else
                {
                    value356 = value349 * product165;
                }

                float product174, value357, value373, product175, product173;
                uint value366;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value338 + 48u);

                    value357 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value358 = value246 * 0x2c9277b5u + 0xac564b05u;
                    uint value359 = (value358 ^ value358 >> (value358 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value360 = value359 ^ value359 >> 22u;
                    float particleCurvesX5 = asfloat((value360 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value357 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product166 = value337 * blended12;
                    uint value361 = (g_syncVelocityAndInertia ? value246 : value360) * 0x2c9277b5u + 0xac564b05u;
                    uint value362 = (value361 ^ value361 >> (value361 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value363 = value362 >> 22u;
                    uint value364 = value360 * 0x2c9277b5u + 0xac564b05u;
                    uint value365 = (value364 ^ value364 >> (value364 >> 28u) + 4u) * 0x108ef2d9u;

                    value366 = value365 ^ value365 >> 22u;

                    float3 product167 = direction7
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value362 ^ value363) >> 9u) + 0x3f800000u) - 1.0));
                    float product168 = value354 * product166;
                    float product169 = value355 * product166;
                    float value367;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value367 = product169;
                    }
                    else
                    {
                        value367 = product168;
                    }

                    float product170 = value356 * product166;
                    float value368;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value368 = product169;
                    }
                    else
                    {
                        value368 = product170;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product170 = product168;
                        }
                        else
                        {
                            product170 = product169;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value369 = value366 * 0x2c9277b5u + 0xac564b05u;
                        uint value370 = (value369 ^ value369 >> (value369 >> 28u) + 4u) * 0x108ef2d9u;

                        value366 = value370 ^ value370 >> 22u;

                        float sum277 = asfloat((value366 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product171 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum277;

                        dotProduct7 += product171.x;
                        dotProduct9 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum277;
                        dotProduct8 += product171.y;
                    }

                    value373 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product174 = value368 + product167.x;
                    product175 = product170 + product167.z;
                    product173 = value367 + product167.y;
                }
                else
                {
                    uint value371 = value246 * 0x2c9277b5u + 0xac564b05u;
                    uint value372 = (value371 ^ value371 >> (value371 >> 28u) + 4u) * 0x108ef2d9u;

                    value366 = value372 ^ value372 >> 22u;

                    float particleCurvesX6 = asfloat((value366 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product172 = value337 * blended13;

                    product173 = product172 * value354;
                    product174 = product172 * value355;
                    product175 = product172 * value356;
                    value373 = 1.0;
                    value357 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next1 = product175;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product175 = product173;
                        }
                        else
                        {
                            product175 = product174;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product173 = product174;
                        }

                        product174 = next1;
                    }
                }

                uint value374 = value366 * 0x2c9277b5u + 0xac564b05u;
                uint value375 = (value374 ^ value374 >> (value374 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value375 ^ value375 >> 22u;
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
                        float3(value357 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct13 = dot(float3(product174, product173, product175),
                    float3(product174, product173, product175));

                if (0.5 < g_survivability.z)
                {
                    uint value376 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value377 = (value376 ^ value376 >> (value376 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value377 ^ value377 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct13 < blended15 * blended15)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value223, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value378 = uint(min(blended14, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value379 = deadListValue1 * g_particleStride;
                        uint3 value380 = value379 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value380.x,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        g_particles.Store3(value380.z,
                            uint3(asuint(product174), asuint(product173), asuint(product175)));
                        g_particles.Store(value380.y, (value378 << 20)
                            | (uint(min(float(value378) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value373 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value357 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value381 = g_syncVelocityAndSize ? value246 : value366;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value382 = uint(g_behaviourFields[index8].w);
                            bool condition9 = value382 == g_fieldOffsets[1].z;
                            uint value383 = (condition8 && condition9 ? value381 : index7) * 0x2c9277b5u + 0xac564b05u;
                            uint value384 = (value383 ^ value383 >> (value383 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value384 ^ value384 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value379 + value382,
                                asuint((condition9 ? value373 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value385 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value386 = (value385 ^ value385 >> (value385 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value386 ^ value386 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value388 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value387 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value389 = value388.x * value388.y + value387.x;
                            uint value390 = value388.y * value389 + value388.x;
                            uint value391 = value389 * value390 + value388.y;
                            uint value392 = value390 >> 16u ^ value390;
                            uint value393 = value391 >> 16u ^ value391;
                            uint value394 = value392 * value393 + (value389 >> 16u ^ value389);
                            uint value395 = value393 * value394 + value392;
                            uint value396 = value394 >> 9u;
                            uint value397 = value395 >> 9u;
                            uint value398 = value394 * value395 + value393 >> 9u;
                            float3 value399 = g_randomAxis
                                ? float3(asfloat(value396 + 0x3f800000u) - 1.0, asfloat(value397 + 0x3f800000u) - 1.0,
                                asfloat(value398 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value400 = (value387.y ^ value387.y >> (value387.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value401 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value402 = (value400 ^ value400 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value403 = (value402 ^ value402 >> (value402 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum278 = asfloat(((value403 ^ value403 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum278);
                            uint3 value404 = f32tof16(dot(value399, value399) < 1e-07 ? 0.5 : normalize(value399) * 0.5
                                + 0.5);
                            uint2 value405 = value404.xy << uint2(17u, 6u);

                            g_particles.Store2(value379 + g_fieldOffsets[0].w,
                                uint2(((value405.y & 0x1ffc00u & 0x1fffffu) | (value405.x & 0xffe00000u))
                                + (value404.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value401.x, value401.y, sum278))));
                        }

                        float4 value406;

                        if (condition6)
                        {
                            g_particles.Store3(value379 + g_fieldOffsets[2].z, asuint(value238));

                            float product176 = float(asuint(value237) >> 24u) * g_colorModifier.x;
                            float2 product177 = float2(asuint(value237) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value406 = g_injectAlbedoColor
                                ? float4(product176 * 0.003921569, product177 * 0.003921569,
                                float(asuint(value237) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value406 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value379 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value406 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value357, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value407 = uint4(value406 * 255.0);

                            g_particles.Store(value379 + g_fieldOffsets[2].w, (value407.w & 255u)
                                | (((value407.x << 24) | ((((value407.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value407.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value408 = f32tof16(normalize(float3(product174, product173, product175)) * 0.5
                                + 0.5);
                            uint2 value409 = value408.xy << uint2(17u, 6u);

                            g_particles.Store(value379 + g_fieldOffsets[3].z,
                                ((value409.y & 0x1ffc00u & 0x1fffffu) | (value409.x & 0xffe00000u))
                                + (value408.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value410 = uint(min(blended14, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value411 = deadListValue1 * g_particleStride;
                    uint3 value412 = value411 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value412.x,
                        uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    g_particles.Store3(value412.z, uint3(asuint(product174), asuint(product173), asuint(product175)));
                    g_particles.Store(value412.y, (value410 << 20)
                        | (uint(min(float(value410) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value373 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value357 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition10 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value413 = g_syncVelocityAndSize ? value246 : value366;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value414 = uint(g_behaviourFields[index9].w);
                        bool condition11 = value414 == g_fieldOffsets[1].z;
                        uint value415 = (condition10 && condition11 ? value413 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value416 = (value415 ^ value415 >> (value415 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value416 ^ value416 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value411 + value414,
                            asuint((condition11 ? value373 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value417 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value418 = (value417 ^ value417 >> (value417 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value418 ^ value418 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value420 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value419 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value421 = value420.x * value420.y + value419.x;
                        uint value422 = value420.y * value421 + value420.x;
                        uint value423 = value421 * value422 + value420.y;
                        uint value424 = value422 >> 16u ^ value422;
                        uint value425 = value423 >> 16u ^ value423;
                        uint value426 = value424 * value425 + (value421 >> 16u ^ value421);
                        uint value427 = value425 * value426 + value424;
                        uint value428 = value426 >> 9u;
                        uint value429 = value427 >> 9u;
                        uint value430 = value426 * value427 + value425 >> 9u;
                        float3 value431 = g_randomAxis
                            ? float3(asfloat(value428 + 0x3f800000u) - 1.0, asfloat(value429 + 0x3f800000u) - 1.0,
                            asfloat(value430 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value432 = (value419.y ^ value419.y >> (value419.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value433 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value434 = (value432 ^ value432 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value435 = (value434 ^ value434 >> (value434 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum279 = asfloat(((value435 ^ value435 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum279);
                        uint3 value436 = f32tof16(dot(value431, value431) < 1e-07 ? 0.5 : normalize(value431) * 0.5
                            + 0.5);
                        uint2 value437 = value436.xy << uint2(17u, 6u);

                        g_particles.Store2(value411 + g_fieldOffsets[0].w,
                            uint2(((value437.y & 0x1ffc00u & 0x1fffffu) | (value437.x & 0xffe00000u))
                            + (value436.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value433.x, value433.y, sum279))));
                    }

                    float4 value438;

                    if (condition6)
                    {
                        g_particles.Store3(value411 + g_fieldOffsets[2].z, asuint(value238));

                        float product178 = float(asuint(value237) >> 24u) * g_colorModifier.x;
                        float2 product179 = float2(asuint(value237) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value438 = g_injectAlbedoColor
                            ? float4(product178 * 0.003921569, product179 * 0.003921569, float(asuint(value237) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value438 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value411 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value438 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value357, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value439 = uint4(value438 * 255.0);

                        g_particles.Store(value411 + g_fieldOffsets[2].w, (value439.w & 255u)
                            | (((value439.x << 24) | ((((value439.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value439.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value440 = f32tof16(normalize(float3(product174, product173, product175)) * 0.5 + 0.5);
                        uint2 value441 = value440.xy << uint2(17u, 6u);

                        g_particles.Store(value411 + g_fieldOffsets[3].z,
                            ((value441.y & 0x1ffc00u & 0x1fffffu) | (value441.x & 0xffe00000u))
                            + (value440.z >> 5u & 1023u));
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
            uint value3 = (value1 ^ value1 >> (value1 >> 28u) + 4u) * 0x108ef2d9u;
            uint value4 = ((value3 ^ value3 >> 22u) + deadListValue) * 0x2c9277b5u + 0xac564b05u;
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

            float3 sum = g_epicenterOffsetModifier + g_diskParams0.xyz;
            float2 value16 = max(g_emitterSizeModifier.xy * g_diskParams1.xy, 0.0);
            uint value17 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value18 = (value17 ^ value17 >> (value17 >> 28u) + 4u) * 0x108ef2d9u;
            uint value19 = value18 ^ value18 >> 22u;
            float value20 = sqrt(lerp(value16.x * value16.x, value16.y * value16.y,
                asfloat((value19 >> 9u) + 0x3f800000u) - 1.0));
            uint value21 = value19 * 0x2c9277b5u + 0xac564b05u;
            uint value22 = (value21 ^ value21 >> (value21 >> 28u) + 4u) * 0x108ef2d9u;
            uint value23 = value22 ^ value22 >> 22u;
            float product = (asfloat((value23 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            float product1 = value20 * sin(product);
            float product2 = value20 * cos(product);
            float sum1 = sum.x + product1;
            float sum2 = sum.y + 0.0;
            float sum3 = sum.z + product2;
            uint value43 = value23 * 0x2c9277b5u + 0xac564b05u;
            uint value51 = (value43 ^ value43 >> (value43 >> 28u) + 4u) * 0x108ef2d9u;
            uint value52 = value51 ^ value51 >> 22u;
            uint value55 = value52 * 0x2c9277b5u + 0xac564b05u;
            uint value63 = (value55 ^ value55 >> (value55 >> 28u) + 4u) * 0x108ef2d9u;
            uint value64 = value63 ^ value63 >> 22u;
            uint value128 = value64 * 0x2c9277b5u + 0xac564b05u;
            uint value129 = (value128 ^ value128 >> (value128 >> 28u) + 4u) * 0x108ef2d9u;
            uint value130 = value129 ^ value129 >> 22u;
            uint value131;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
            {
                value131 = g_syncVelocityAndInertia ? value23 : value52;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value131 = g_syncVelocityAndInertia ? value64 : value130;
            }
            else
            {
                value131 = g_syncVelocityAndInertia ? value52 : value64;
            }

            uint value132 = value131 * 0x2c9277b5u + 0xac564b05u;
            uint value133 = (value132 ^ value132 >> (value132 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product76 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value133 ^ value133 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value136 = value130 * 0x2c9277b5u + 0xac564b05u;
            uint value137 = (value136 ^ value136 >> (value136 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value137 ^ value137 >> 22u;
            float sum13, sum23, sum24, sum25, sum14, sum15;
            uint value33;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value24 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value25 = value24.y * value24.z + value24.x;
                uint value26 = value24.z * value25 + value24.y;
                uint value27 = value25 * value26 + value24.z;
                uint value28 = value26 >> 16u ^ value26;
                uint value29 = value27 >> 16u ^ value27;
                uint value30 = value28 * value29 + (value25 >> 16u ^ value25);
                uint value31 = value29 * value30 + value28;
                float sum7 = asfloat((value30 >> 9u) + 0x3f800000u) - 1.0;
                float sum8 = asfloat((value31 >> 9u) + 0x3f800000u) - 1.0;
                float sum9 = asfloat((value30 * value31 + value29 >> 9u) + 0x3f800000u) - 1.0;
                uint value32 = (value24.w ^ value24.w >> (value24.w >> 28u) + 4u) * 0x108ef2d9u;

                value33 = value32 ^ value32 >> 22u;

                uint2 value34 = (value33 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value35 = value34.x * value34.y + (value33 * 0x19660du + 0x3c6ef35fu);
                uint value36 = value34.y * value35 + value34.x;
                uint value37 = value35 * value36 + value34.y;
                uint value38 = value36 >> 16u ^ value36;
                uint value39 = value37 >> 16u ^ value37;
                uint value40 = value38 * value39 + (value35 >> 16u ^ value35);
                uint value41 = value39 * value40 + value38;
                float sum10 = asfloat((value40 >> 9u) + 0x3f800000u) - 1.5;
                float sum11 = asfloat((value41 >> 9u) + 0x3f800000u) - 1.5;
                float sum12 = asfloat((value40 * value41 + value39 >> 9u) + 0x3f800000u) - 1.5;

                sum13 = sum7 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum10 ? 1 : 0) + (sum10 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum14 = sum8 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum15 = sum9 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                uint2 value54 = (value52 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value56 = value54.x * value54.y + (value52 * 0x19660du + 0x3c6ef35fu);
                uint value57 = value54.y * value56 + value54.x;
                uint value58 = value56 * value57 + value54.y;
                uint value59 = value57 >> 16u ^ value57;
                uint value60 = value58 >> 16u ^ value58;
                uint value61 = value59 * value60 + (value56 >> 16u ^ value56);
                uint value62 = value60 * value61 + value59;

                sum23 = asfloat((value61 >> 9u) + 0x3f800000u) - 1.5;
                sum24 = asfloat((value62 >> 9u) + 0x3f800000u) - 1.5;
                sum25 = asfloat((value61 * value62 + value60 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum16, sum19, sum17, sum18, sum20, sum21;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value42 = (value23 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value44 = value42.x * value42.y + (value23 * 0x19660du + 0x3c6ef35fu);
                uint value45 = value42.y * value44 + value42.x;
                uint value46 = value44 * value45 + value42.y;
                uint value47 = value45 >> 16u ^ value45;
                uint value48 = value46 >> 16u ^ value46;
                uint value49 = value47 * value48 + (value44 >> 16u ^ value44);
                uint value50 = value48 * value49 + value47;

                sum16 = asfloat((value49 >> 9u) + 0x3f800000u) - 1.0;
                sum17 = asfloat((value50 >> 9u) + 0x3f800000u) - 1.0;
                sum18 = asfloat((value49 * value50 + value48 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum19 = sum16 * 2.0 - 1.0;
                    sum20 = sum17 * 2.0 - 1.0;
                    sum21 = sum18 * 2.0 - 1.0;
                }
            }

            if (DirectionModes == 3 || DirectionModes == 11)
            {
                value130 = value64;
            }

            float sum26, sum27, sum28;
            float3 value67;
            uint value140, value141;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value138 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value139 = (value138 ^ value138 >> (value138 >> 28u) + 4u) * 0x108ef2d9u;

                value140 = value139 ^ value139 >> 22u;

                float sum30, value65, sum29, sum31;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum26 = sum16 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum23 ? 1 : 0) + (sum23 < 0.0 ? -1 : 0)) + sum13;
                    sum27 = sum17 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum14;
                    sum28 = sum18 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum25 ? 1 : 0) + (sum25 < 0.0 ? -1 : 0)) + sum15;

                    uint value142 = value140 * 0x2c9277b5u + 0xac564b05u;
                    uint value143 = (value142 ^ value142 >> (value142 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value143 ^ value143 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum29 = sum1 - sum26;
                        sum30 = sum2 - sum27;
                        sum31 = sum3 - sum28;
                        value65 = dot(float3(sum29, sum30, sum31), float3(sum29, sum30, sum31));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value65 = dot(float3(sum19, sum20, sum21), float3(sum19, sum20, sum21));
                }

                float3 value66;

                if (DirectionModes == 1)
                {
                    value66 = normalize(float3(sum29, sum30, sum31));
                }
                else if (DirectionModes == 3)
                {
                    value66 = normalize(float3(sum19, sum20, sum21));
                }

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value67 = value65 < 1e-07 ? 0.0 : value66;
                }
            }
            else
            {
                value141 = value130;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value141 = value140;
            }
            else if (DirectionModes == 3 || DirectionModes == 11)
            {
                value141 = index1;
            }

            uint value144;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 4
                || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
            {
                value144 = index1;
            }
            else
            {
                value144 = value140;
            }

            float particleCurvesX1 = asfloat((value144 >> 9u) + 0x3f800000u) - 1.0;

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

            float sum5, sum4, sum6;

            if (DirectionModes == 12)
            {
                sum4 = product1 * 0.0 + -0.0;
                sum5 = product2 + -0.0;
                sum6 = 0.0 - product1;
            }

            float product3;
            uint value53;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
            {
                value53 = (value52 >> 9u) + 0x3f800000u;

                if (DirectionModes == 11)
                {
                    float sum22 = asfloat(value53) - 1.5;

                    product3 = float((0.0 < sum22 ? 1 : 0) + (sum22 < 0.0 ? -1 : 0));
                }
            }
            else if (DirectionModes == 1 || DirectionModes == 3)
            {
                product3 = value67.y;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value53 = (value130 >> 9u) + 0x3f800000u;
            }

            float particleCurvesX = asfloat(value53) - 1.0;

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

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                sum5 = value67.x;
                sum6 = value67.z;
            }

            float value116;

            if (g_asymmetryEnabled)
            {
                float value115, value114;
                uint value91, value73, value90, value75, value74;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value68 = value2 * 0x19660du + 0x3c6ef35fu;
                    uint value69 = value68.y * value68.z + value68.x;
                    uint value70 = value68.z * value69 + value68.y;
                    uint value71 = value69 * value70 + value68.z;
                    uint value72 = value70 >> 16u ^ value70;

                    value73 = value71 >> 16u ^ value71;
                    value74 = value72 * value73 + (value69 >> 16u ^ value69);
                    value75 = value73 * value74 + value72;
                }
                else
                {
                    uint value84;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value76 = value33 * 0x2c9277b5u + 0xac564b05u;
                        uint value77 = (value76 ^ value76 >> (value76 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value78 = value77 ^ value77 >> 22u;
                        uint2 value79 = (value78 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value80 = value79.x * value79.y + (value78 * 0x19660du + 0x3c6ef35fu);
                        uint value81 = value79.y * value80 + value79.x;
                        uint value82 = value80 * value81 + value79.y;
                        uint value83 = value81 >> 16u ^ value81;

                        value84 = value82 >> 16u ^ value82;
                        value74 = value83 * value84 + (value80 >> 16u ^ value80);
                        value75 = value84 * value74 + value83;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value114 = value67.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value114 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        value114 = sum5;
                    }
                    else if (DirectionModes == 5)
                    {
                        value114 = -sum26;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        sum4 = value67.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        sum4 = product3;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum4 = -sum27;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value115 = value67.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value115 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        value115 = sum6;
                    }
                    else if (DirectionModes == 5)
                    {
                        value115 = -sum28;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value85 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value86 = value85.y * value85.z + value85.x;
                        uint value87 = value85.z * value86 + value85.y;
                        uint value88 = value86 * value87 + value85.z;
                        uint value89 = value87 >> 16u ^ value87;

                        value90 = value88 >> 16u ^ value88;
                        value91 = value89 * value90 + (value86 >> 16u ^ value86);
                        value75 = value90 * value91 + value89;
                    }
                    else
                    {
                        value91 = value74 * value75 + value84;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value91 = value74 * value75 + value73;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value74 = value91 * value75 + value90;
                }

                float product4 = g_noiseParameters1.x * (asfloat((value91 >> 9u) + 0x3f800000u) - 1.0);
                float sum32 = g_noiseParameters1.x * (asfloat((value75 >> 9u) + 0x3f800000u) - 1.0) + sum2;
                float product5 = g_noiseParameters1.x * (asfloat((value74 >> 9u) + 0x3f800000u) - 1.0);
                float value92;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value92 = product4;
                }
                else
                {
                    value92 = product5;
                    product5 = product4;
                }

                float sum33 = value92 + sum1;
                float sum34 = product5 + sum3;
                float value93 = 1.0;
                float value94 = 0.0;
                float value95 = g_noiseParameters0.y;
                float value97 = 0.0;
                int index = 0;
                float value98 = 0.0;
                float value96 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product6 = value95 * sum33;
                    float product7 = value95 * sum32;
                    float product8 = value95 * sum34;
                    float product9 = sum33 * value95;
                    float product10 = sum32 * value95;
                    float product11 = sum34 * value95;
                    float sum36, sum40, product38, product21, sum45, sum77, product42, sum117, product69, product71,
                        sum120, product73, sum72, sum73, sum104, sum106, sum108, sum74, sum76, sum111, sum114, sum81,
                        sum78, sum119, product20, product68, product40, product41, sum79, product67, product70, sum122,
                        product39, sum65, product72, sum121, sum68, sum70;
                    float3 sum80, sum123;

                    if (DirectionModes == 0)
                    {
                        float value99 = floor(product6);
                        float value100 = floor(product7);
                        float value101 = floor(product8);
                        float sum35 = product9 - value99;

                        sum36 = product10 - value100;
                        sum81 = product11 - value101;

                        float sum82 = sum81 - 1.0;
                        float sum83 = value99 - floor(value99 * 0.014492754) * 69.0;
                        float sum84 = value100 - floor(value100 * 0.014492754) * 69.0;
                        float sum85 = value101 - floor(value101 * 0.014492754) * 69.0;
                        float sum86 = sum83 + 50.0;
                        float sum87 = sum84 + 161.0;
                        float sum88 = (67.5 >= sum83 ? 1.0 : 0.0) * (sum83 + 1.0) + 50.0;
                        float sum89 = (67.5 >= sum84 ? 1.0 : 0.0) * (sum84 + 1.0) + 161.0;
                        float product43 = sum86 * sum86;
                        float product44 = sum87 * sum87;
                        float product45 = sum88 * sum88;
                        float product46 = sum89 * sum89;
                        float product47 = product44 * product43;
                        float product48 = product44 * product45;
                        float product49 = product46 * product43;
                        float product50 = product46 * product45;
                        float3 ratio2 = rcp(sum85 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio3 = rcp((67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum90 = frac(ratio2 * product47) - 0.49999;
                        float3 sum91 = frac(ratio2 * product48) - 0.49999;
                        float3 sum92 = frac(ratio2 * product49) - 0.49999;
                        float3 sum93 = frac(ratio2 * product50) - 0.49999;
                        float3 sum94 = frac(ratio3 * product47) - 0.49999;
                        float3 sum95 = frac(ratio3 * product48) - 0.49999;
                        float3 sum96 = frac(ratio3 * product49) - 0.49999;
                        float3 sum97 = frac(ratio3 * product50) - 0.49999;
                        float2 product51 = sum90.xz * sum90.xz;
                        float2 product52 = sum91.xz * sum91.xz;
                        float2 product53 = sum92.xz * sum92.xz;
                        float2 product54 = sum93.xz * sum93.xz;
                        float2 product55 = sum94.xz * sum94.xz;
                        float2 product56 = sum95.xz * sum95.xz;
                        float2 product57 = sum96.xz * sum96.xz;
                        float2 product58 = sum97.xz * sum97.xz;
                        float3 product59 = sum90 * rsqrt(product51.y + (product51.x + sum90.y * sum90.y));
                        float3 product60 = sum91 * rsqrt(product52.y + (product52.x + sum91.y * sum91.y));
                        float3 product62 = sum93 * rsqrt(product54.y + (product54.x + sum93.y * sum93.y));
                        float3 product61 = sum92 * rsqrt(product53.y + (product53.x + sum92.y * sum92.y));
                        float3 product63 = sum94 * rsqrt(product55.y + (product55.x + sum94.y * sum94.y));
                        float3 product64 = sum95 * rsqrt(product56.y + (product56.x + sum95.y * sum95.y));
                        float3 product66 = sum97 * rsqrt(product58.y + (product58.x + sum97.y * sum97.y));
                        float3 product65 = sum96 * rsqrt(product57.y + (product57.x + sum96.y * sum96.y));
                        float sum98 = sum35 - 1.0;
                        float2 sum99 = sum36 + float2(0.0, -1.0);
                        float sum100 = sum81 * product59.z + (sum35 * product59.x + product59.y * sum99.x);
                        float sum101 = sum81 * product61.z + (sum35 * product61.x + product61.y * sum99.y);
                        float sum102 = sum82 * product63.z + (sum35 * product63.x + product63.y * sum99.x);
                        float sum103 = sum82 * product65.z + (sum35 * product65.x + product65.y * sum99.y);

                        sum104 = sum81 * product60.z + (sum98 * product60.x + product60.y * sum99.x) - sum100;

                        float3 sum105 = product60 - product59;

                        sum106 = sum101 - sum100;

                        float3 sum107 = product61 - product59;

                        sum108 = sum102 - sum100;

                        float3 sum109 = product63 - product59;
                        float3 sum110 = product62 - product61;

                        sum111 = sum81 * product62.z + (sum98 * product62.x + product62.y * sum99.y) - sum101 - sum104;

                        float3 sum112 = product64 - product63;
                        float sum113 = sum82 * product64.z + (sum98 * product64.x + product64.y * sum99.x) - sum102;

                        sum114 = sum113 - sum104;

                        float3 sum115 = sum112 - sum105;
                        float3 sum116 = product65 - product63;

                        sum117 = sum103 - sum102 - sum106;

                        float3 sum118 = product66 - product65 - sum112 - (sum110 - sum105);

                        sum119 = sum82 * product66.z + (sum98 * product66.x + product66.y * sum99.y) - sum103 - sum113
                            - sum111;
                        product67 = sum35 * sum35;
                        product68 = sum36 * sum36;
                        product69 = sum81 * sum81;
                        product70 = sum35 * product67 * (sum35 * (sum35 * 6.0 - 15.0) + 10.0);
                        product71 = sum36 * product68 * (sum36 * (sum36 * 6.0 - 15.0) + 10.0);
                        product72 = sum81 * product69 * (sum81 * (sum81 * 6.0 - 15.0) + 10.0);
                        sum120 = sum36 * 30.0 - 60.0;
                        sum121 = sum81 * 30.0 - 60.0;
                        sum122 = sum35 * (sum35 * 30.0 - 60.0) + 30.0;
                        sum123 = product72 * (product70 * (product71 * sum118 + sum115) + sum109)
                            + (product71 * lerp(sum107, sum116, product72)
                            + (product70 * lerp(sum105, sum110, product71) + product59));
                        product73 = sum119 * product70;
                    }
                    else
                    {
                        float value102 = floor(product9);
                        float sum37 = value102 - floor(value102 * 0.014492754) * 69.0;
                        float sum38 = sum37 + 50.0;
                        float sum39 = (67.5 >= sum37 ? 1.0 : 0.0) * (sum37 + 1.0) + 50.0;
                        float product12 = sum38 * sum38;
                        float product13 = sum39 * sum39;
                        float value103 = floor(product10);

                        sum40 = product7 - value103;

                        float sum41 = value103 - floor(value103 * 0.014492754) * 69.0;
                        float sum42 = sum41 + 161.0;
                        float sum43 = (67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0) + 161.0;
                        float product14 = sum42 * sum42;
                        float product15 = sum43 * sum43;
                        float product16 = product14 * product12;
                        float product17 = product14 * product13;
                        float product18 = product15 * product12;
                        float product19 = product15 * product13;
                        float2 sum44 = sum40 + float2(0.0, -1.0);

                        product20 = sum40 * sum40;
                        product21 = sum40 * product20 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                        sum45 = sum40 * 30.0 - 60.0;

                        float value104 = floor(product11);
                        float sum46 = product8 - value104;
                        float sum47 = sum46 - 1.0;
                        float sum48 = value104 - floor(value104 * 0.014492754) * 69.0;
                        float3 ratio = rcp(sum48 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio1 = rcp((67.5 >= sum48 ? 1.0 : 0.0) * (sum48 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum49 = frac(ratio * product16) - 0.49999;
                        float3 sum50 = frac(ratio * product17) - 0.49999;
                        float3 sum51 = frac(ratio * product18) - 0.49999;
                        float3 sum52 = frac(ratio * product19) - 0.49999;
                        float3 sum53 = frac(ratio1 * product16) - 0.49999;
                        float3 sum54 = frac(ratio1 * product17) - 0.49999;
                        float3 sum55 = frac(ratio1 * product18) - 0.49999;
                        float3 sum56 = frac(ratio1 * product19) - 0.49999;
                        float2 product22 = sum49.xz * sum49.xz;
                        float2 product23 = sum50.xz * sum50.xz;
                        float2 product24 = sum51.xz * sum51.xz;
                        float2 product25 = sum52.xz * sum52.xz;
                        float2 product26 = sum53.xz * sum53.xz;
                        float2 product27 = sum54.xz * sum54.xz;
                        float2 product28 = sum55.xz * sum55.xz;
                        float2 product29 = sum56.xz * sum56.xz;
                        float3 product30 = sum49 * rsqrt(product22.y + (product22.x + sum49.y * sum49.y));
                        float3 product31 = sum50 * rsqrt(product23.y + (product23.x + sum50.y * sum50.y));
                        float3 product33 = sum52 * rsqrt(product25.y + (product25.x + sum52.y * sum52.y));
                        float3 product32 = sum51 * rsqrt(product24.y + (product24.x + sum51.y * sum51.y));
                        float3 product34 = sum53 * rsqrt(product26.y + (product26.x + sum53.y * sum53.y));
                        float3 product35 = sum54 * rsqrt(product27.y + (product27.x + sum54.y * sum54.y));
                        float3 product37 = sum56 * rsqrt(product29.y + (product29.x + sum56.y * sum56.y));
                        float3 product36 = sum55 * rsqrt(product28.y + (product28.x + sum55.y * sum55.y));
                        float3 sum57 = product31 - product30;
                        float3 sum58 = product32 - product30;
                        float3 sum59 = product34 - product30;
                        float3 sum60 = product33 - product32;
                        float3 sum61 = product35 - product34;
                        float3 sum62 = sum61 - sum57;
                        float3 sum63 = product36 - product34;
                        float3 sum64 = product37 - product36 - sum61 - (sum60 - sum57);

                        product38 = sum46 * sum46;
                        product39 = sum46 * product38 * (sum46 * (sum46 * 6.0 - 15.0) + 10.0);
                        sum65 = sum46 * (sum46 * 30.0 - 60.0) + 30.0;

                        float sum66 = product6 - value102;
                        float sum67 = sum66 - 1.0;

                        sum68 = sum46 * product30.z + (sum66 * product30.x + product30.y * sum44.x);

                        float sum69 = sum46 * product32.z + (sum66 * product32.x + product32.y * sum44.y);

                        sum70 = sum47 * product34.z + (sum66 * product34.x + product34.y * sum44.x);

                        float sum71 = sum47 * product36.z + (sum66 * product36.x + product36.y * sum44.y);

                        sum72 = sum46 * product31.z + (sum67 * product31.x + product31.y * sum44.x) - sum68;
                        sum73 = sum69 - sum68;
                        sum74 = sum46 * product33.z + (sum67 * product33.x + product33.y * sum44.y) - sum69 - sum72;

                        float sum75 = sum47 * product35.z + (sum67 * product35.x + product35.y * sum44.x) - sum70;

                        sum76 = sum75 - sum72;
                        sum77 = sum71 - sum70 - sum73;
                        sum78 = sum47 * product37.z + (sum67 * product37.x + product37.y * sum44.y) - sum71 - sum75
                            - sum74;
                        product40 = sum66 * sum66;
                        product41 = sum66 * product40 * (sum66 * (sum66 * 6.0 - 15.0) + 10.0);
                        sum79 = sum66 * (sum66 * 30.0 - 60.0) + 30.0;
                        sum80 = product39 * (product41 * (product21 * sum64 + sum62) + sum59)
                            + (product21 * lerp(sum58, sum63, product39)
                            + (product41 * lerp(sum57, sum60, product21) + product30));
                        product42 = sum78 * product41;
                    }

                    float value105;

                    if (DirectionModes == 0)
                    {
                        value105 = sum123.x + dot(float4(sum104, sum111 * product71, product72 * sum114, product72
                            * (sum119 * product71)), (sum122 * product67).xxxx);
                    }
                    else
                    {
                        value105 = dot(float4(sum72, sum74 * product21, product39 * sum76, product39
                            * (sum78 * product21)), (sum79 * product40).xxxx) + sum80.x;
                    }

                    float value106;

                    if (DirectionModes == 0)
                    {
                        value106 = dot(float4(sum106, sum111 * product70, product72 * sum117, product72 * product73),
                            ((sum36 * sum120 + 30.0) * product68).xxxx) + sum123.y;
                    }
                    else
                    {
                        value106 = dot(float4(sum73, sum74 * product41, product39 * sum77, product39 * product42),
                            ((sum40 * sum45 + 30.0) * product20).xxxx) + sum80.y;
                    }

                    float value107;

                    if (DirectionModes == 0)
                    {
                        value107 = dot(float4(sum108, product70 * sum114, product71 * sum117, product71 * product73),
                            ((sum81 * sum121 + 30.0) * product69).xxxx) + sum123.z;
                    }
                    else
                    {
                        value107 = dot(float4(sum70 - sum68, sum76 * product41, product21 * sum77, product21
                            * product42), (sum65 * product38).xxxx) + sum80.z;
                    }

                    value94 += value93;
                    value95 *= g_noiseParameters0.w;
                    value97 += value93 * value106 * 1.1547005;
                    index += 1;
                    value98 += value93 * value107 * 1.1547005;
                    value96 += value93 * value105 * 1.1547005;
                    value93 *= g_noiseParameters0.z;
                }

                float ratio4 = value96 / value94;
                float value108;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value108 = g_asymmetryInfluence.y;
                }
                else
                {
                    value108 = ratio4;
                }

                float value109;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value109 = ratio4;
                }
                else
                {
                    value109 = g_asymmetryInfluence.y;
                }

                float ratio5 = value97 / value94;
                float value110;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value110 = g_asymmetryInfluence.y;
                }
                else
                {
                    value110 = ratio5;
                }

                float value111;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value111 = ratio5;
                }
                else
                {
                    value111 = g_asymmetryInfluence.y;
                }

                float ratio6 = value98 / value94;
                float value112;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value112 = g_asymmetryInfluence.y;
                }
                else
                {
                    value112 = ratio6;
                }

                float value113;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value113 = ratio6;
                }
                else
                {
                    value113 = g_asymmetryInfluence.y;
                }

                sum5 = ratio4 * value108;
                product3 = ratio5 * value110;
                sum6 = ratio6 * value112;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    sum5 += value114;
                    product3 += sum4;
                    sum6 += value115;
                }

                value116 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum2 += value111 * product3 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                sum1 += value109 * sum5 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                sum3 += value113 * sum6 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
            }
            else
            {
                value116 = 1.0;

                if (DirectionModes == 0 || DirectionModes == 11)
                {
                    sum6 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum6 = -sum28;
                }

                if (DirectionModes == 0 || DirectionModes == 12)
                {
                    product3 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product3 = -sum27;
                }

                if (DirectionModes == 0 || DirectionModes == 11)
                {
                    sum5 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum5 = -sum26;
                }
            }

            float product75 = value116 * blended2;
            float transformed1, sum125;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum125 = transformed1 - sum27;
                }
            }

            float blended1, product74, value120, value122, blended;
            float2 sum128, transformed;
            float3 value121, transformed2;
            float4 atlasTilesHMSample;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum124 = transformed.x - sum26;
                    float sum129 = transformed.y - sum28;

                    value121 = dot(float3(sum124, sum125, sum129), float3(sum124, sum125, sum129)) < 1e-07 ? 0.0
                        : normalize(float3(sum124, sum125, sum129));
                }
                else
                {
                    float2 sum126 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value117 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum126 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum127 = sum126 * g_atlasDescHM.grid.xy - value117;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4((value117 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value118 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value119 = floor(atlasIndirectHMSample.x - value118 / g_atlasDescHM.grid.z);

                    blended = lerp((value119 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value119 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum127.x);
                    blended1 = lerp((value118 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                        ((value118 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                        sum127.y);
                    atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended, blended1));
                    sum128 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                    product74 = sum128.x * -1.0;
                    value120 = rsqrt(dot(float3(-sum128.x, 1.0, sum128.y), float3(product74, 1.0, sum128.y)));
                }
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed2 = mul(float3(sum5, product3, sum6), (float3x3)g_emitterModel);
                value122 = dot(transformed2, transformed2);
            }

            float3 value123;

            if (DirectionModes == 2)
            {
                value122 = dot(value121, value121);
            }
            else if (DirectionModes == 6)
            {
                value122 = dot(float3(-sum26, -sum27, -sum28), float3(-sum26, -sum27, -sum28));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value123 = normalize(transformed2);
            }

            if (DirectionModes == 2)
            {
                value123 = normalize(value121).zyx;
            }
            else if (DirectionModes == 6)
            {
                value123 = normalize(float3(-sum26, -sum27, -sum28)).yzx;
            }

            float value125;
            float3 value124;

            if (DirectionModes != 4)
            {
                value124 = value122 < 1e-07 ? 0.0 : value123;
                value125 = value124.x;
            }
            else
            {
                value125 = value120 * sum128.y;
            }

            float value126;

            if (DirectionModes != 4)
            {
                value126 = value124.y;
            }
            else
            {
                value126 = value120 * 1.0;
            }

            float value127;

            if (DirectionModes != 4)
            {
                value127 = value124.z;
            }
            else
            {
                value127 = value120 * product74;
            }

            float product77 = value125 * product75;
            float product78 = value126 * product75;
            float value134;

            if (DirectionModes != 6)
            {
                value134 = product78;
            }
            else
            {
                value134 = product77;
            }

            float sum130 = value134 + product76.y;
            float product79 = value127 * product75;
            float value135;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value135 = product77;
            }
            else
            {
                value135 = product79;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product79 = product77;
                }
                else
                {
                    product79 = product78;
                }
            }

            float sum131 = value135 + product76.x;
            float sum132 = product79 + product76.z;
            float dotProduct = dot(float3(sum131, sum130, sum132), float3(sum131, sum130, sum132));

            if (0.5 < g_survivability.z)
            {
                uint value145 = value144 * 0x2c9277b5u + 0xac564b05u;
                uint value146 = (value145 ^ value145 >> (value145 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value146 ^ value146 >> 22u;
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
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).xz;
                    }

                    float3 value150 = g_continuousPosition ? (asfloat((value141 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum137 = transformed + value150.xz;
                    uint value151 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value152 = deadListValue * g_particleStride;
                    uint3 value153 = value152 + g_fieldOffsets[0].xyz;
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
                    uint value154;

                    if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
                    {
                        value154 = g_syncVelocityAndSize ? value23 : value130;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value154 = g_syncVelocityAndSize ? value64 : value140;
                    }
                    else
                    {
                        value154 = g_syncVelocityAndSize ? value52 : index1;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum133 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value147 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum133 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum134 = sum133 * g_atlasDescHM.grid.xy - value147;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value147 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value148 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value149 = floor(atlasIndirectHMSample1.x - value148 / g_atlasDescHM.grid.z);
                            float sum135 = value148 + 1.0;
                            float product80 = (value149 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product81 = (value148 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum136 = (value149 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product80, (sum136 - 0.5) * g_atlasDescHM.tex.x, sum134.x),
                                lerp(product81, (sum135 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum134.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX = lerp(blended5.y, blended5.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed1 = atlasTilesHMX + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed1 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).y;
                    }

                    float sum138 = transformed1 + value150.y;

                    g_particles.Store3(value153.x, uint3(asuint(sum137.x), asuint(sum138), asuint(sum137.y)));
                    g_particles.Store3(value153.z, uint3(asuint(sum131), asuint(sum130), asuint(sum132)));
                    g_particles.Store(value153.y, (value151 << 20)
                        | (uint(min(float(value151) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value155 = uint(g_behaviourFields[index3].w);
                        bool condition2 = value155 == g_fieldOffsets[1].z;
                        uint value156 = (condition1 && condition2 ? value154 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value157 = (value156 ^ value156 >> (value156 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value157 ^ value157 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value152 + value155,
                            asuint((condition2 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value158 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value159 = (value158 ^ value158 >> (value158 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value159 ^ value159 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value152 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value161 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value160 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value162 = value161.x * value161.y + value160.x;
                        uint value163 = value161.y * value162 + value161.x;
                        uint value164 = value162 * value163 + value161.y;
                        uint value165 = value163 >> 16u ^ value163;
                        uint value166 = value164 >> 16u ^ value164;
                        uint value167 = value165 * value166 + (value162 >> 16u ^ value162);
                        uint value168 = value166 * value167 + value165;
                        uint value169 = value167 >> 9u;
                        uint value170 = value168 >> 9u;
                        uint value171 = value167 * value168 + value166 >> 9u;
                        float3 value172 = g_randomAxis
                            ? float3(asfloat(value169 + 0x3f800000u) - 1.0, asfloat(value170 + 0x3f800000u) - 1.0,
                            asfloat(value171 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value173 = (value160.y ^ value160.y >> (value160.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value174 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value175 = (value173 ^ value173 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value176 = (value175 ^ value175 >> (value175 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum139 = asfloat(((value176 ^ value176 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum139);
                        uint3 value177 = f32tof16(dot(value172, value172) < 1e-07 ? 0.5 : normalize(value172) * 0.5
                            + 0.5);
                        uint2 value178 = value177.xy << uint2(17u, 6u);

                        g_particles.Store2(value152 + g_fieldOffsets[0].w,
                            uint2(((value178.y & 0x1ffc00u & 0x1fffffu) | (value178.x & 0xffe00000u))
                            + (value177.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value174.x, value174.y, sum139))));
                    }

                    float4 value179;

                    if (condition)
                    {
                        g_particles.Store3(value152 + g_fieldOffsets[2].z, asuint(value15));

                        float product82 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product83 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value179 = g_injectAlbedoColor
                            ? float4(product82 * 0.003921569, product83 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value179 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value152 + g_fieldOffsets[3].y,
                            uint3(asuint(sum137.x), asuint(sum138), asuint(sum137.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value179 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value180 = uint4(value179 * 255.0);

                        g_particles.Store(value152 + g_fieldOffsets[2].w, (value180.w & 255u)
                            | (((value180.x << 24) | ((((value180.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value180.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value181 = f32tof16(normalize(float3(sum131, sum130, sum132)) * 0.5 + 0.5);
                        uint2 value182 = value181.xy << uint2(17u, 6u);

                        g_particles.Store(value152 + g_fieldOffsets[3].z,
                            ((value182.y & 0x1ffc00u & 0x1fffffu) | (value182.x & 0xffe00000u))
                            + (value181.z >> 5u & 1023u));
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
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).xz;
                }

                float3 value186 = g_continuousPosition ? (asfloat((value141 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum144 = transformed + value186.xz;
                uint value187 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value188 = deadListValue * g_particleStride;
                uint3 value189 = value188 + g_fieldOffsets[0].xyz;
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
                uint value190;

                if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
                {
                    value190 = g_syncVelocityAndSize ? value23 : value130;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value190 = g_syncVelocityAndSize ? value64 : value140;
                }
                else
                {
                    value190 = g_syncVelocityAndSize ? value52 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum140 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value183 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum140 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum141 = sum140 * g_atlasDescHM.grid.xy - value183;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value183 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value184 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value185 = floor(atlasIndirectHMSample2.x - value184 / g_atlasDescHM.grid.z);
                        float sum142 = value184 + 1.0;
                        float product84 = (value185 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product85 = (value184 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum143 = (value185 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product84, (sum143 - 0.5) * g_atlasDescHM.tex.x, sum141.x),
                            lerp(product85, (sum142 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum141.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX1 = lerp(blended7.y, blended7.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed1 = atlasTilesHMX1 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed1 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_emitterModel).y;
                }

                float sum145 = transformed1 + value186.y;

                g_particles.Store3(value189.x, uint3(asuint(sum144.x), asuint(sum145), asuint(sum144.y)));
                g_particles.Store3(value189.z, uint3(asuint(sum131), asuint(sum130), asuint(sum132)));
                g_particles.Store(value189.y, (value187 << 20)
                    | (uint(min(float(value187) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3 || DirectionModes == 11)
                {
                    index1 = value140;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value191 = uint(g_behaviourFields[index4].w);
                    bool condition4 = value191 == g_fieldOffsets[1].z;
                    uint value192 = (condition3 && condition4 ? value190 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value193 = (value192 ^ value192 >> (value192 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value193 ^ value193 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value188 + value191,
                        asuint((condition4 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value194 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value195 = (value194 ^ value194 >> (value194 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value195 ^ value195 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value188 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value197 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value196 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value198 = value197.x * value197.y + value196.x;
                    uint value199 = value197.y * value198 + value197.x;
                    uint value200 = value198 * value199 + value197.y;
                    uint value201 = value199 >> 16u ^ value199;
                    uint value202 = value200 >> 16u ^ value200;
                    uint value203 = value201 * value202 + (value198 >> 16u ^ value198);
                    uint value204 = value202 * value203 + value201;
                    uint value205 = value203 >> 9u;
                    uint value206 = value204 >> 9u;
                    uint value207 = value203 * value204 + value202 >> 9u;
                    float3 value208 = g_randomAxis
                        ? float3(asfloat(value205 + 0x3f800000u) - 1.0, asfloat(value206 + 0x3f800000u) - 1.0,
                        asfloat(value207 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value209 = (value196.y ^ value196.y >> (value196.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value210 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value211 = (value209 ^ value209 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value212 = (value211 ^ value211 >> (value211 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum146 = asfloat(((value212 ^ value212 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum146);
                    uint3 value213 = f32tof16(dot(value208, value208) < 1e-07 ? 0.5 : normalize(value208) * 0.5 + 0.5);
                    uint2 value214 = value213.xy << uint2(17u, 6u);

                    g_particles.Store2(value188 + g_fieldOffsets[0].w,
                        uint2(((value214.y & 0x1ffc00u & 0x1fffffu) | (value214.x & 0xffe00000u))
                        + (value213.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value210.x, value210.y, sum146))));
                }

                float4 value215;

                if (condition)
                {
                    g_particles.Store3(value188 + g_fieldOffsets[2].z, asuint(value15));

                    float product86 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product87 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value215 = g_injectAlbedoColor
                        ? float4(product86 * 0.003921569, product87 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value215 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value188 + g_fieldOffsets[3].y,
                        uint3(asuint(sum144.x), asuint(sum145), asuint(sum144.y)));
                }

                if (g_useEmitterGradient)
                {
                    value215 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value216 = uint4(value215 * 255.0);

                    g_particles.Store(value188 + g_fieldOffsets[2].w, (value216.w & 255u)
                        | (((value216.x << 24) | ((((value216.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value216.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value217 = f32tof16(normalize(float3(sum131, sum130, sum132)) * 0.5 + 0.5);
                    uint2 value218 = value217.xy << uint2(17u, 6u);

                    g_particles.Store(value188 + g_fieldOffsets[3].z,
                        ((value218.y & 0x1ffc00u & 0x1fffffu) | (value218.x & 0xffe00000u))
                        + (value217.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value219 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value219, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value219, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value220 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value222 = (value220 ^ value220 >> (value220 >> 28u) + 4u) * 0x108ef2d9u;
            uint value223 = ((value222 ^ value222 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value224 = (value223 ^ value223 >> (value223 >> 28u) + 4u) * 0x108ef2d9u;
            uint value225 = value224 ^ value224 >> 22u;
            bool condition5 = g_fieldOffsets[2].z != 0u;
            float value233;
            float3 value234;

            if (condition5)
            {
                uint value226 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value227 = uint(float(uint(g_particleTime)) * 10024.0 + float(value225)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value228 = (value227 ^ value227 >> (value227 >> 28u) + 4u) * 0x108ef2d9u;
                uint value229 = value228 >> 22u;
                uint value230 = uint(float(value226) * (asfloat(((value228 ^ value229) >> 9u) + 0x3f800000u) - 1.0));
                uint value231 = value225 * 0x2c9277b5u + 0xac564b05u;
                uint value232 = (value231 ^ value231 >> (value231 >> 28u) + 4u) * 0x108ef2d9u;

                value225 = value232 ^ value232 >> 22u;
                value233 = g_meshSamplesStatic[value230].normal.w;
                value234 = mul(float4(g_meshSamplesStatic[value230].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value233 = 0.0;
                value234 = 0.0;
            }

            float3 sum147 = g_epicenterOffsetModifier + g_diskParams0.xyz;
            float2 value235 = max(g_emitterSizeModifier.xy * g_diskParams1.xy, 0.0);
            uint value236 = value225 * 0x2c9277b5u + 0xac564b05u;
            uint value237 = (value236 ^ value236 >> (value236 >> 28u) + 4u) * 0x108ef2d9u;
            uint value238 = value237 ^ value237 >> 22u;
            float value239 = sqrt(lerp(value235.x * value235.x, value235.y * value235.y,
                asfloat((value238 >> 9u) + 0x3f800000u) - 1.0));
            uint value240 = value238 * 0x2c9277b5u + 0xac564b05u;
            uint value241 = (value240 ^ value240 >> (value240 >> 28u) + 4u) * 0x108ef2d9u;
            uint value242 = value241 ^ value241 >> 22u;
            float product88 = (asfloat((value242 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            float product89 = value239 * sin(product88);
            float product90 = value239 * cos(product88);
            float sum148 = sum147.x + product89;
            float sum149 = sum147.y + 0.0;
            float sum150 = sum147.z + product90;
            uint value262 = value242 * 0x2c9277b5u + 0xac564b05u;
            uint value270 = (value262 ^ value262 >> (value262 >> 28u) + 4u) * 0x108ef2d9u;
            uint value271 = value270 ^ value270 >> 22u;
            uint value274 = value271 * 0x2c9277b5u + 0xac564b05u;
            uint value282 = (value274 ^ value274 >> (value274 >> 28u) + 4u) * 0x108ef2d9u;
            uint value283 = value282 ^ value282 >> 22u;
            uint value347 = value283 * 0x2c9277b5u + 0xac564b05u;
            uint value348 = (value347 ^ value347 >> (value347 >> 28u) + 4u) * 0x108ef2d9u;
            uint value349 = value348 ^ value348 >> 22u;
            uint value350;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
            {
                value350 = g_syncVelocityAndInertia ? value242 : value271;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value350 = g_syncVelocityAndInertia ? value283 : value349;
            }
            else
            {
                value350 = g_syncVelocityAndInertia ? value271 : value283;
            }

            uint value351 = value350 * 0x2c9277b5u + 0xac564b05u;
            uint value352 = (value351 ^ value351 >> (value351 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product164 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value352 ^ value352 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value355 = value349 * 0x2c9277b5u + 0xac564b05u;
            uint value356 = (value355 ^ value355 >> (value355 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value356 ^ value356 >> 22u;
            float sum160, sum170, sum171, sum172, sum161, sum162;
            uint value252;
            uint3 value221;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value221 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value243 = value221.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value244 = value243.y * value243.z + value243.x;
                uint value245 = value243.z * value244 + value243.y;
                uint value246 = value244 * value245 + value243.z;
                uint value247 = value245 >> 16u ^ value245;
                uint value248 = value246 >> 16u ^ value246;
                uint value249 = value247 * value248 + (value244 >> 16u ^ value244);
                uint value250 = value248 * value249 + value247;
                float sum154 = asfloat((value249 >> 9u) + 0x3f800000u) - 1.0;
                float sum155 = asfloat((value250 >> 9u) + 0x3f800000u) - 1.0;
                float sum156 = asfloat((value249 * value250 + value248 >> 9u) + 0x3f800000u) - 1.0;
                uint value251 = (value243.w ^ value243.w >> (value243.w >> 28u) + 4u) * 0x108ef2d9u;

                value252 = value251 ^ value251 >> 22u;

                uint2 value253 = (value252 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value254 = value253.x * value253.y + (value252 * 0x19660du + 0x3c6ef35fu);
                uint value255 = value253.y * value254 + value253.x;
                uint value256 = value254 * value255 + value253.y;
                uint value257 = value255 >> 16u ^ value255;
                uint value258 = value256 >> 16u ^ value256;
                uint value259 = value257 * value258 + (value254 >> 16u ^ value254);
                uint value260 = value258 * value259 + value257;
                float sum157 = asfloat((value259 >> 9u) + 0x3f800000u) - 1.5;
                float sum158 = asfloat((value260 >> 9u) + 0x3f800000u) - 1.5;
                float sum159 = asfloat((value259 * value260 + value258 >> 9u) + 0x3f800000u) - 1.5;

                sum160 = sum154 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum157 ? 1 : 0) + (sum157 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum161 = sum155 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum158 ? 1 : 0) + (sum158 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum162 = sum156 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum159 ? 1 : 0) + (sum159 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                uint2 value273 = (value271 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value275 = value273.x * value273.y + (value271 * 0x19660du + 0x3c6ef35fu);
                uint value276 = value273.y * value275 + value273.x;
                uint value277 = value275 * value276 + value273.y;
                uint value278 = value276 >> 16u ^ value276;
                uint value279 = value277 >> 16u ^ value277;
                uint value280 = value278 * value279 + (value275 >> 16u ^ value275);
                uint value281 = value279 * value280 + value278;

                sum170 = asfloat((value280 >> 9u) + 0x3f800000u) - 1.5;
                sum171 = asfloat((value281 >> 9u) + 0x3f800000u) - 1.5;
                sum172 = asfloat((value280 * value281 + value279 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum163, sum166, sum164, sum165, sum167, sum168;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value261 = (value242 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value263 = value261.x * value261.y + (value242 * 0x19660du + 0x3c6ef35fu);
                uint value264 = value261.y * value263 + value261.x;
                uint value265 = value263 * value264 + value261.y;
                uint value266 = value264 >> 16u ^ value264;
                uint value267 = value265 >> 16u ^ value265;
                uint value268 = value266 * value267 + (value263 >> 16u ^ value263);
                uint value269 = value267 * value268 + value266;

                sum163 = asfloat((value268 >> 9u) + 0x3f800000u) - 1.0;
                sum164 = asfloat((value269 >> 9u) + 0x3f800000u) - 1.0;
                sum165 = asfloat((value268 * value269 + value267 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum166 = sum163 * 2.0 - 1.0;
                    sum167 = sum164 * 2.0 - 1.0;
                    sum168 = sum165 * 2.0 - 1.0;
                }
            }

            if (DirectionModes == 3 || DirectionModes == 11)
            {
                value349 = value283;
            }

            float sum173, sum174, sum175;
            float3 value286;
            uint value359, value360;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value357 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value358 = (value357 ^ value357 >> (value357 >> 28u) + 4u) * 0x108ef2d9u;

                value359 = value358 ^ value358 >> 22u;

                float sum177, value284, sum176, sum178;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum173 = sum163 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum170 ? 1 : 0) + (sum170 < 0.0 ? -1 : 0)) + sum160;
                    sum174 = sum164 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum171 ? 1 : 0) + (sum171 < 0.0 ? -1 : 0)) + sum161;
                    sum175 = sum165 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum172 ? 1 : 0) + (sum172 < 0.0 ? -1 : 0)) + sum162;

                    uint value361 = value359 * 0x2c9277b5u + 0xac564b05u;
                    uint value362 = (value361 ^ value361 >> (value361 >> 28u) + 4u) * 0x108ef2d9u;

                    index6 = value362 ^ value362 >> 22u;

                    if (DirectionModes == 1)
                    {
                        sum176 = sum148 - sum173;
                        sum177 = sum149 - sum174;
                        sum178 = sum150 - sum175;
                        value284 = dot(float3(sum176, sum177, sum178), float3(sum176, sum177, sum178));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value284 = dot(float3(sum166, sum167, sum168), float3(sum166, sum167, sum168));
                }

                float3 value285;

                if (DirectionModes == 1)
                {
                    value285 = normalize(float3(sum176, sum177, sum178));
                }
                else if (DirectionModes == 3)
                {
                    value285 = normalize(float3(sum166, sum167, sum168));
                }

                if (DirectionModes == 1 || DirectionModes == 3)
                {
                    value286 = value284 < 1e-07 ? 0.0 : value285;
                }
            }
            else
            {
                value360 = value349;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value360 = value359;
            }
            else if (DirectionModes == 3 || DirectionModes == 11)
            {
                value360 = index6;
            }

            uint value363;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 4
                || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
            {
                value363 = index6;
            }
            else
            {
                value363 = value359;
            }

            float particleCurvesX7 = asfloat((value363 >> 9u) + 0x3f800000u) - 1.0;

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

            float sum153, sum151, sum152;

            if (DirectionModes == 12)
            {
                sum151 = product89 * 0.0 + -0.0;
                sum152 = product90 + -0.0;
                sum153 = 0.0 - product89;
            }

            float product91;
            uint value272;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
            {
                value272 = (value271 >> 9u) + 0x3f800000u;

                if (DirectionModes == 11)
                {
                    float sum169 = asfloat(value272) - 1.5;

                    product91 = float((0.0 < sum169 ? 1 : 0) + (sum169 < 0.0 ? -1 : 0));
                }
            }
            else if (DirectionModes == 1 || DirectionModes == 3)
            {
                product91 = value286.y;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value272 = (value349 >> 9u) + 0x3f800000u;
            }

            float particleCurvesX6 = asfloat(value272) - 1.0;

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

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                sum152 = value286.x;
                sum153 = value286.z;
            }

            float value335;

            if (g_asymmetryEnabled)
            {
                float value334, value333;
                uint value310, value292, value309, value294, value293;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value287 = value221 * 0x19660du + 0x3c6ef35fu;
                    uint value288 = value287.y * value287.z + value287.x;
                    uint value289 = value287.z * value288 + value287.y;
                    uint value290 = value288 * value289 + value287.z;
                    uint value291 = value289 >> 16u ^ value289;

                    value292 = value290 >> 16u ^ value290;
                    value293 = value291 * value292 + (value288 >> 16u ^ value288);
                    value294 = value292 * value293 + value291;
                }
                else
                {
                    uint value303;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value295 = value252 * 0x2c9277b5u + 0xac564b05u;
                        uint value296 = (value295 ^ value295 >> (value295 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value297 = value296 ^ value296 >> 22u;
                        uint2 value298 = (value297 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value299 = value298.x * value298.y + (value297 * 0x19660du + 0x3c6ef35fu);
                        uint value300 = value298.y * value299 + value298.x;
                        uint value301 = value299 * value300 + value298.y;
                        uint value302 = value300 >> 16u ^ value300;

                        value303 = value301 >> 16u ^ value301;
                        value293 = value302 * value303 + (value299 >> 16u ^ value299);
                        value294 = value303 * value293 + value302;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value333 = value286.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value333 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        value333 = sum152;
                    }
                    else if (DirectionModes == 5)
                    {
                        value333 = -sum173;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        sum151 = value286.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        sum151 = product91;
                    }
                    else if (DirectionModes == 5)
                    {
                        sum151 = -sum174;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value334 = value286.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value334 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        value334 = sum153;
                    }
                    else if (DirectionModes == 5)
                    {
                        value334 = -sum175;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value304 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value305 = value304.y * value304.z + value304.x;
                        uint value306 = value304.z * value305 + value304.y;
                        uint value307 = value305 * value306 + value304.z;
                        uint value308 = value306 >> 16u ^ value306;

                        value309 = value307 >> 16u ^ value307;
                        value310 = value308 * value309 + (value305 >> 16u ^ value305);
                        value294 = value309 * value310 + value308;
                    }
                    else
                    {
                        value310 = value293 * value294 + value303;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value310 = value293 * value294 + value292;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value293 = value310 * value294 + value309;
                }

                float product92 = g_noiseParameters1.x * (asfloat((value310 >> 9u) + 0x3f800000u) - 1.0);
                float sum179 = g_noiseParameters1.x * (asfloat((value294 >> 9u) + 0x3f800000u) - 1.0) + sum149;
                float product93 = g_noiseParameters1.x * (asfloat((value293 >> 9u) + 0x3f800000u) - 1.0);
                float value311;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value311 = product92;
                }
                else
                {
                    value311 = product93;
                    product93 = product92;
                }

                float sum180 = value311 + sum148;
                float sum181 = product93 + sum150;
                float value312 = 1.0;
                float value313 = 0.0;
                float value314 = g_noiseParameters0.y;
                float value315 = 0.0;
                int index5 = 0;
                float value316 = 0.0;
                float value317 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product94 = value314 * sum180;
                    float product95 = value314 * sum179;
                    float product96 = value314 * sum181;
                    float product97 = sum180 * value314;
                    float product98 = sum179 * value314;
                    float product99 = sum181 * value314;
                    float sum183, sum187, product108, product109, sum192, sum215, sum217, sum224, product130, sum264,
                        product156, product159, sum267, product161, sum219, sum220, sum251, sum253, sum255, sum221,
                        sum223, sum258, sum261, sum225, sum266, product128, product155, sum228, product129, sum226,
                        product158, sum269, product126, product157, product127, sum212, product160, sum268;
                    float3 sum227, sum270;

                    if (DirectionModes == 0)
                    {
                        float value318 = floor(product94);
                        float value319 = floor(product95);
                        float value320 = floor(product96);
                        float sum182 = product97 - value318;

                        sum183 = product98 - value319;
                        sum228 = product99 - value320;

                        float sum229 = sum228 - 1.0;
                        float sum230 = value318 - floor(value318 * 0.014492754) * 69.0;
                        float sum231 = value319 - floor(value319 * 0.014492754) * 69.0;
                        float sum232 = value320 - floor(value320 * 0.014492754) * 69.0;
                        float sum233 = sum230 + 50.0;
                        float sum234 = sum231 + 161.0;
                        float sum235 = (67.5 >= sum230 ? 1.0 : 0.0) * (sum230 + 1.0) + 50.0;
                        float sum236 = (67.5 >= sum231 ? 1.0 : 0.0) * (sum231 + 1.0) + 161.0;
                        float product131 = sum233 * sum233;
                        float product132 = sum234 * sum234;
                        float product133 = sum235 * sum235;
                        float product134 = sum236 * sum236;
                        float product135 = product132 * product131;
                        float product136 = product132 * product133;
                        float product137 = product134 * product131;
                        float product138 = product134 * product133;
                        float3 ratio9 = rcp(sum232 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum232 ? 1.0 : 0.0) * (sum232 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum237 = frac(ratio9 * product135) - 0.49999;
                        float3 sum238 = frac(ratio9 * product136) - 0.49999;
                        float3 sum239 = frac(ratio9 * product137) - 0.49999;
                        float3 sum240 = frac(ratio9 * product138) - 0.49999;
                        float3 sum241 = frac(ratio10 * product135) - 0.49999;
                        float3 sum242 = frac(ratio10 * product136) - 0.49999;
                        float3 sum243 = frac(ratio10 * product137) - 0.49999;
                        float3 sum244 = frac(ratio10 * product138) - 0.49999;
                        float2 product139 = sum237.xz * sum237.xz;
                        float2 product140 = sum238.xz * sum238.xz;
                        float2 product141 = sum239.xz * sum239.xz;
                        float2 product142 = sum240.xz * sum240.xz;
                        float2 product143 = sum241.xz * sum241.xz;
                        float2 product144 = sum242.xz * sum242.xz;
                        float2 product145 = sum243.xz * sum243.xz;
                        float2 product146 = sum244.xz * sum244.xz;
                        float3 product147 = sum237 * rsqrt(product139.y + (product139.x + sum237.y * sum237.y));
                        float3 product148 = sum238 * rsqrt(product140.y + (product140.x + sum238.y * sum238.y));
                        float3 product150 = sum240 * rsqrt(product142.y + (product142.x + sum240.y * sum240.y));
                        float3 product149 = sum239 * rsqrt(product141.y + (product141.x + sum239.y * sum239.y));
                        float3 product151 = sum241 * rsqrt(product143.y + (product143.x + sum241.y * sum241.y));
                        float3 product152 = sum242 * rsqrt(product144.y + (product144.x + sum242.y * sum242.y));
                        float3 product154 = sum244 * rsqrt(product146.y + (product146.x + sum244.y * sum244.y));
                        float3 product153 = sum243 * rsqrt(product145.y + (product145.x + sum243.y * sum243.y));
                        float sum245 = sum182 - 1.0;
                        float2 sum246 = sum183 + float2(0.0, -1.0);
                        float sum247 = sum228 * product147.z + (sum182 * product147.x + product147.y * sum246.x);
                        float sum248 = sum228 * product149.z + (sum182 * product149.x + product149.y * sum246.y);
                        float sum249 = sum229 * product151.z + (sum182 * product151.x + product151.y * sum246.x);
                        float sum250 = sum229 * product153.z + (sum182 * product153.x + product153.y * sum246.y);

                        sum251 = sum228 * product148.z + (sum245 * product148.x + product148.y * sum246.x) - sum247;

                        float3 sum252 = product148 - product147;

                        sum253 = sum248 - sum247;

                        float3 sum254 = product149 - product147;

                        sum255 = sum249 - sum247;

                        float3 sum256 = product151 - product147;
                        float3 sum257 = product150 - product149;

                        sum258 = sum228 * product150.z + (sum245 * product150.x + product150.y * sum246.y) - sum248
                            - sum251;

                        float3 sum259 = product152 - product151;
                        float sum260 = sum229 * product152.z + (sum245 * product152.x + product152.y * sum246.x)
                            - sum249;

                        sum261 = sum260 - sum251;

                        float3 sum262 = sum259 - sum252;
                        float3 sum263 = product153 - product151;

                        sum264 = sum250 - sum249 - sum253;

                        float3 sum265 = product154 - product153 - sum259 - (sum257 - sum252);

                        sum266 = sum229 * product154.z + (sum245 * product154.x + product154.y * sum246.y) - sum250
                            - sum260 - sum258;
                        product155 = sum182 * sum182;
                        product156 = sum183 * sum183;
                        product157 = sum228 * sum228;
                        product158 = sum182 * product155 * (sum182 * (sum182 * 6.0 - 15.0) + 10.0);
                        product159 = sum183 * product156 * (sum183 * (sum183 * 6.0 - 15.0) + 10.0);
                        product160 = sum228 * product157 * (sum228 * (sum228 * 6.0 - 15.0) + 10.0);
                        sum267 = sum183 * 30.0 - 60.0;
                        sum268 = sum228 * 30.0 - 60.0;
                        sum269 = sum182 * (sum182 * 30.0 - 60.0) + 30.0;
                        sum270 = product160 * (product158 * (product159 * sum265 + sum262) + sum256)
                            + (product159 * lerp(sum254, sum263, product160)
                            + (product158 * lerp(sum252, sum257, product159) + product147));
                        product161 = sum266 * product158;
                    }
                    else
                    {
                        float value321 = floor(product97);
                        float sum184 = value321 - floor(value321 * 0.014492754) * 69.0;
                        float sum185 = sum184 + 50.0;
                        float sum186 = (67.5 >= sum184 ? 1.0 : 0.0) * (sum184 + 1.0) + 50.0;
                        float product100 = sum185 * sum185;
                        float product101 = sum186 * sum186;
                        float value322 = floor(product98);

                        sum187 = product95 - value322;

                        float sum188 = value322 - floor(value322 * 0.014492754) * 69.0;
                        float sum189 = sum188 + 161.0;
                        float sum190 = (67.5 >= sum188 ? 1.0 : 0.0) * (sum188 + 1.0) + 161.0;
                        float product102 = sum189 * sum189;
                        float product103 = sum190 * sum190;
                        float product104 = product102 * product100;
                        float product105 = product102 * product101;
                        float product106 = product103 * product100;
                        float product107 = product103 * product101;
                        float2 sum191 = sum187 + float2(0.0, -1.0);

                        product108 = sum187 * sum187;
                        product109 = sum187 * product108 * (sum187 * (sum187 * 6.0 - 15.0) + 10.0);
                        sum192 = sum187 * 30.0 - 60.0;

                        float value323 = floor(product99);
                        float sum193 = product96 - value323;
                        float sum194 = sum193 - 1.0;
                        float sum195 = value323 - floor(value323 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum195 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum195 ? 1.0 : 0.0) * (sum195 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum196 = frac(ratio7 * product104) - 0.49999;
                        float3 sum197 = frac(ratio7 * product105) - 0.49999;
                        float3 sum198 = frac(ratio7 * product106) - 0.49999;
                        float3 sum199 = frac(ratio7 * product107) - 0.49999;
                        float3 sum200 = frac(ratio8 * product104) - 0.49999;
                        float3 sum201 = frac(ratio8 * product105) - 0.49999;
                        float3 sum202 = frac(ratio8 * product106) - 0.49999;
                        float3 sum203 = frac(ratio8 * product107) - 0.49999;
                        float2 product110 = sum196.xz * sum196.xz;
                        float2 product111 = sum197.xz * sum197.xz;
                        float2 product112 = sum198.xz * sum198.xz;
                        float2 product113 = sum199.xz * sum199.xz;
                        float2 product114 = sum200.xz * sum200.xz;
                        float2 product115 = sum201.xz * sum201.xz;
                        float2 product116 = sum202.xz * sum202.xz;
                        float2 product117 = sum203.xz * sum203.xz;
                        float3 product118 = sum196 * rsqrt(product110.y + (product110.x + sum196.y * sum196.y));
                        float3 product119 = sum197 * rsqrt(product111.y + (product111.x + sum197.y * sum197.y));
                        float3 product121 = sum199 * rsqrt(product113.y + (product113.x + sum199.y * sum199.y));
                        float3 product120 = sum198 * rsqrt(product112.y + (product112.x + sum198.y * sum198.y));
                        float3 product122 = sum200 * rsqrt(product114.y + (product114.x + sum200.y * sum200.y));
                        float3 product123 = sum201 * rsqrt(product115.y + (product115.x + sum201.y * sum201.y));
                        float3 product125 = sum203 * rsqrt(product117.y + (product117.x + sum203.y * sum203.y));
                        float3 product124 = sum202 * rsqrt(product116.y + (product116.x + sum202.y * sum202.y));
                        float3 sum204 = product119 - product118;
                        float3 sum205 = product120 - product118;
                        float3 sum206 = product122 - product118;
                        float3 sum207 = product121 - product120;
                        float3 sum208 = product123 - product122;
                        float3 sum209 = sum208 - sum204;
                        float3 sum210 = product124 - product122;
                        float3 sum211 = product125 - product124 - sum208 - (sum207 - sum204);

                        product126 = sum193 * sum193;
                        product127 = sum193 * product126 * (sum193 * (sum193 * 6.0 - 15.0) + 10.0);
                        sum212 = sum193 * (sum193 * 30.0 - 60.0) + 30.0;

                        float sum213 = product94 - value321;
                        float sum214 = sum213 - 1.0;

                        sum215 = sum193 * product118.z + (sum213 * product118.x + product118.y * sum191.x);

                        float sum216 = sum193 * product120.z + (sum213 * product120.x + product120.y * sum191.y);

                        sum217 = sum194 * product122.z + (sum213 * product122.x + product122.y * sum191.x);

                        float sum218 = sum194 * product124.z + (sum213 * product124.x + product124.y * sum191.y);

                        sum219 = sum193 * product119.z + (sum214 * product119.x + product119.y * sum191.x) - sum215;
                        sum220 = sum216 - sum215;
                        sum221 = sum193 * product121.z + (sum214 * product121.x + product121.y * sum191.y) - sum216
                            - sum219;

                        float sum222 = sum194 * product123.z + (sum214 * product123.x + product123.y * sum191.x)
                            - sum217;

                        sum223 = sum222 - sum219;
                        sum224 = sum218 - sum217 - sum220;
                        sum225 = sum194 * product125.z + (sum214 * product125.x + product125.y * sum191.y) - sum218
                            - sum222 - sum221;
                        product128 = sum213 * sum213;
                        product129 = sum213 * product128 * (sum213 * (sum213 * 6.0 - 15.0) + 10.0);
                        sum226 = sum213 * (sum213 * 30.0 - 60.0) + 30.0;
                        sum227 = product127 * (product129 * (product109 * sum211 + sum209) + sum206)
                            + (product109 * lerp(sum205, sum210, product127)
                            + (product129 * lerp(sum204, sum207, product109) + product118));
                        product130 = sum225 * product129;
                    }

                    float value324;

                    if (DirectionModes == 0)
                    {
                        value324 = sum270.x + dot(float4(sum251, sum258 * product159, product160 * sum261, product160
                            * (sum266 * product159)), (sum269 * product155).xxxx);
                    }
                    else
                    {
                        value324 = dot(float4(sum219, sum221 * product109, product127 * sum223, product127
                            * (sum225 * product109)), (sum226 * product128).xxxx) + sum227.x;
                    }

                    float value325;

                    if (DirectionModes == 0)
                    {
                        value325 = dot(float4(sum253, sum258 * product158, product160 * sum264, product160
                            * product161), ((sum183 * sum267 + 30.0) * product156).xxxx) + sum270.y;
                    }
                    else
                    {
                        value325 = dot(float4(sum220, sum221 * product129, product127 * sum224, product127
                            * product130), ((sum187 * sum192 + 30.0) * product108).xxxx) + sum227.y;
                    }

                    float value326;

                    if (DirectionModes == 0)
                    {
                        value326 = dot(float4(sum255, product158 * sum261, product159 * sum264, product159
                            * product161), ((sum228 * sum268 + 30.0) * product157).xxxx) + sum270.z;
                    }
                    else
                    {
                        value326 = dot(float4(sum217 - sum215, sum223 * product129, product109 * sum224, product109
                            * product130), (sum212 * product126).xxxx) + sum227.z;
                    }

                    value313 += value312;
                    value314 *= g_noiseParameters0.w;
                    value315 += value312 * value324 * 1.1547005;
                    index5 += 1;
                    value316 += value312 * value325 * 1.1547005;
                    value317 += value312 * value326 * 1.1547005;
                    value312 *= g_noiseParameters0.z;
                }

                float ratio11 = value315 / value313;
                float value327;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value327 = g_asymmetryInfluence.y;
                }
                else
                {
                    value327 = ratio11;
                }

                float value328;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value328 = ratio11;
                }
                else
                {
                    value328 = g_asymmetryInfluence.y;
                }

                float ratio12 = value316 / value313;
                float value329;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value329 = g_asymmetryInfluence.y;
                }
                else
                {
                    value329 = ratio12;
                }

                float value330;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value330 = ratio12;
                }
                else
                {
                    value330 = g_asymmetryInfluence.y;
                }

                float ratio13 = value317 / value313;
                float value331;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value331 = g_asymmetryInfluence.y;
                }
                else
                {
                    value331 = ratio13;
                }

                float value332;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value332 = ratio13;
                }
                else
                {
                    value332 = g_asymmetryInfluence.y;
                }

                sum152 = ratio11 * value327;
                product91 = ratio12 * value329;
                sum153 = ratio13 * value331;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    sum152 += value333;
                    product91 += sum151;
                    sum153 += value334;
                }

                value335 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum149 += value330 * product91 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
                sum148 += value328 * sum152 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                sum150 += value332 * sum153 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
            }
            else
            {
                value335 = 1.0;

                if (DirectionModes == 0 || DirectionModes == 11)
                {
                    sum153 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum153 = -sum175;
                }

                if (DirectionModes == 0 || DirectionModes == 12)
                {
                    product91 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product91 = -sum174;
                }

                if (DirectionModes == 0 || DirectionModes == 11)
                {
                    sum152 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    sum152 = -sum173;
                }
            }

            float product163 = value335 * blended11;
            float transformed4, sum272;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum272 = transformed4 - sum174;
                }
            }

            float blended10, product162, value339, value341, blended9;
            float2 sum275, transformed3;
            float3 value340, transformed5;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum271 = transformed3.x - sum173;
                    float sum276 = transformed3.y - sum175;

                    value340 = dot(float3(sum271, sum272, sum276), float3(sum271, sum272, sum276)) < 1e-07 ? 0.0
                        : normalize(float3(sum271, sum272, sum276));
                }
                else
                {
                    float2 sum273 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value336 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum273 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum274 = sum273 * g_atlasDescHM.grid.xy - value336;
                    float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value336 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value337 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                    float value338 = floor(atlasIndirectHMSample3.x - value337 / g_atlasDescHM.grid.z);

                    blended9 = lerp((value338 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value338 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum274.x);
                    blended10 = lerp((value337 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value337 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum274.y);
                    atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended9, blended10));
                    sum275 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                    product162 = sum275.x * -1.0;
                    value339 = rsqrt(dot(float3(-sum275.x, 1.0, sum275.y), float3(product162, 1.0, sum275.y)));
                }
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed5 = mul(float3(sum152, product91, sum153), (float3x3)g_emitterModel);
                value341 = dot(transformed5, transformed5);
            }

            float3 value342;

            if (DirectionModes == 2)
            {
                value341 = dot(value340, value340);
            }
            else if (DirectionModes == 6)
            {
                value341 = dot(float3(-sum173, -sum174, -sum175), float3(-sum173, -sum174, -sum175));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value342 = normalize(transformed5);
            }

            if (DirectionModes == 2)
            {
                value342 = normalize(value340).zyx;
            }
            else if (DirectionModes == 6)
            {
                value342 = normalize(float3(-sum173, -sum174, -sum175)).yzx;
            }

            float value344;
            float3 value343;

            if (DirectionModes != 4)
            {
                value343 = value341 < 1e-07 ? 0.0 : value342;
                value344 = value343.x;
            }
            else
            {
                value344 = value339 * sum275.y;
            }

            float value345;

            if (DirectionModes != 4)
            {
                value345 = value343.y;
            }
            else
            {
                value345 = value339 * 1.0;
            }

            float value346;

            if (DirectionModes != 4)
            {
                value346 = value343.z;
            }
            else
            {
                value346 = value339 * product162;
            }

            float product165 = value344 * product163;
            float product166 = value345 * product163;
            float value353;

            if (DirectionModes != 6)
            {
                value353 = product166;
            }
            else
            {
                value353 = product165;
            }

            float sum277 = value353 + product164.y;
            float product167 = value346 * product163;
            float value354;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value354 = product165;
            }
            else
            {
                value354 = product167;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product167 = product165;
                }
                else
                {
                    product167 = product166;
                }
            }

            float sum278 = value354 + product164.x;
            float sum279 = product167 + product164.z;
            float dotProduct1 = dot(float3(sum278, sum277, sum279), float3(sum278, sum277, sum279));

            if (0.5 < g_survivability.z)
            {
                uint value364 = value363 * 0x2c9277b5u + 0xac564b05u;
                uint value365 = (value364 ^ value364 >> (value364 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value365 ^ value365 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value219, 1u, previous7);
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
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed3 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).xz;
                    }

                    float3 value369 = g_continuousPosition ? (asfloat((value360 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum284 = transformed3 + value369.xz;
                    uint value370 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value371 = deadListValue1 * g_particleStride;
                    uint3 value372 = value371 + g_fieldOffsets[0].xyz;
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
                    uint value373;

                    if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
                    {
                        value373 = g_syncVelocityAndSize ? value242 : value349;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value373 = g_syncVelocityAndSize ? value283 : value359;
                    }
                    else
                    {
                        value373 = g_syncVelocityAndSize ? value271 : index6;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum280 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value366 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum280 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum281 = sum280 * g_atlasDescHM.grid.xy - value366;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value366 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value367 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value368 = floor(atlasIndirectHMSample4.x - value367 / g_atlasDescHM.grid.z);
                            float sum282 = value367 + 1.0;
                            float product168 = (value368 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product169 = (value367 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum283 = (value368 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product168, (sum283 - 0.5) * g_atlasDescHM.tex.x, sum281.x),
                                lerp(product169, (sum282 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum281.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX2 = lerp(blended14.y, blended14.x,
                                frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed4 = atlasTilesHMX2 + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed4 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).y;
                    }

                    float sum285 = transformed4 + value369.y;

                    g_particles.Store3(value372.x, uint3(asuint(sum284.x), asuint(sum285), asuint(sum284.y)));
                    g_particles.Store3(value372.z, uint3(asuint(sum278), asuint(sum277), asuint(sum279)));
                    g_particles.Store(value372.y, (value370 << 20)
                        | (uint(min(float(value370) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value374 = uint(g_behaviourFields[index8].w);
                        bool condition7 = value374 == g_fieldOffsets[1].z;
                        uint value375 = (condition6 && condition7 ? value373 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value376 = (value375 ^ value375 >> (value375 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value376 ^ value376 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value371 + value374,
                            asuint((condition7 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value377 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value378 = (value377 ^ value377 >> (value377 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value378 ^ value378 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value371 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value380 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value379 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value381 = value380.x * value380.y + value379.x;
                        uint value382 = value380.y * value381 + value380.x;
                        uint value383 = value381 * value382 + value380.y;
                        uint value384 = value382 >> 16u ^ value382;
                        uint value385 = value383 >> 16u ^ value383;
                        uint value386 = value384 * value385 + (value381 >> 16u ^ value381);
                        uint value387 = value385 * value386 + value384;
                        uint value388 = value386 >> 9u;
                        uint value389 = value387 >> 9u;
                        uint value390 = value386 * value387 + value385 >> 9u;
                        float3 value391 = g_randomAxis
                            ? float3(asfloat(value388 + 0x3f800000u) - 1.0, asfloat(value389 + 0x3f800000u) - 1.0,
                            asfloat(value390 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value392 = (value379.y ^ value379.y >> (value379.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value393 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value394 = (value392 ^ value392 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value395 = (value394 ^ value394 >> (value394 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum286 = asfloat(((value395 ^ value395 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum286);
                        uint3 value396 = f32tof16(dot(value391, value391) < 1e-07 ? 0.5 : normalize(value391) * 0.5
                            + 0.5);
                        uint2 value397 = value396.xy << uint2(17u, 6u);

                        g_particles.Store2(value371 + g_fieldOffsets[0].w,
                            uint2(((value397.y & 0x1ffc00u & 0x1fffffu) | (value397.x & 0xffe00000u))
                            + (value396.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value393.x, value393.y, sum286))));
                    }

                    float4 value398;

                    if (condition5)
                    {
                        g_particles.Store3(value371 + g_fieldOffsets[2].z, asuint(value234));

                        float product170 = float(asuint(value233) >> 24u) * g_colorModifier.x;
                        float2 product171 = float2(asuint(value233) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value398 = g_injectAlbedoColor
                            ? float4(product170 * 0.003921569, product171 * 0.003921569, float(asuint(value233) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value398 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value371 + g_fieldOffsets[3].y,
                            uint3(asuint(sum284.x), asuint(sum285), asuint(sum284.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value398 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value399 = uint4(value398 * 255.0);

                        g_particles.Store(value371 + g_fieldOffsets[2].w, (value399.w & 255u)
                            | (((value399.x << 24) | ((((value399.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value399.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value400 = f32tof16(normalize(float3(sum278, sum277, sum279)) * 0.5 + 0.5);
                        uint2 value401 = value400.xy << uint2(17u, 6u);

                        g_particles.Store(value371 + g_fieldOffsets[3].z,
                            ((value401.y & 0x1ffc00u & 0x1fffffu) | (value401.x & 0xffe00000u))
                            + (value400.z >> 5u & 1023u));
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
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed3 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).xz;
                }

                float3 value405 = g_continuousPosition ? (asfloat((value360 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum291 = transformed3 + value405.xz;
                uint value406 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value407 = deadListValue1 * g_particleStride;
                uint3 value408 = value407 + g_fieldOffsets[0].xyz;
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
                uint value409;

                if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 12)
                {
                    value409 = g_syncVelocityAndSize ? value242 : value349;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value409 = g_syncVelocityAndSize ? value283 : value359;
                }
                else
                {
                    value409 = g_syncVelocityAndSize ? value271 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum287 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value402 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum287 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum288 = sum287 * g_atlasDescHM.grid.xy - value402;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value402 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value403 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value404 = floor(atlasIndirectHMSample5.x - value403 / g_atlasDescHM.grid.z);
                        float sum289 = value403 + 1.0;
                        float product172 = (value404 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product173 = (value403 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum290 = (value404 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product172, (sum290 - 0.5) * g_atlasDescHM.tex.x, sum288.x),
                            lerp(product173, (sum289 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum288.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX3 = lerp(blended16.y, blended16.x, frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed4 = atlasTilesHMX3 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed4 = mul(float4(float3(sum148, sum149, sum150), 1.0), g_emitterModel).y;
                }

                float sum292 = transformed4 + value405.y;

                g_particles.Store3(value408.x, uint3(asuint(sum291.x), asuint(sum292), asuint(sum291.y)));
                g_particles.Store3(value408.z, uint3(asuint(sum278), asuint(sum277), asuint(sum279)));
                g_particles.Store(value408.y, (value406 << 20)
                    | (uint(min(float(value406) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3 || DirectionModes == 11)
                {
                    index6 = value359;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value410 = uint(g_behaviourFields[index9].w);
                    bool condition9 = value410 == g_fieldOffsets[1].z;
                    uint value411 = (condition8 && condition9 ? value409 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value412 = (value411 ^ value411 >> (value411 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value412 ^ value412 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value407 + value410,
                        asuint((condition9 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value413 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value414 = (value413 ^ value413 >> (value413 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value414 ^ value414 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value407 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value416 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value415 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value417 = value416.x * value416.y + value415.x;
                    uint value418 = value416.y * value417 + value416.x;
                    uint value419 = value417 * value418 + value416.y;
                    uint value420 = value418 >> 16u ^ value418;
                    uint value421 = value419 >> 16u ^ value419;
                    uint value422 = value420 * value421 + (value417 >> 16u ^ value417);
                    uint value423 = value421 * value422 + value420;
                    uint value424 = value422 >> 9u;
                    uint value425 = value423 >> 9u;
                    uint value426 = value422 * value423 + value421 >> 9u;
                    float3 value427 = g_randomAxis
                        ? float3(asfloat(value424 + 0x3f800000u) - 1.0, asfloat(value425 + 0x3f800000u) - 1.0,
                        asfloat(value426 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value428 = (value415.y ^ value415.y >> (value415.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value429 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value430 = (value428 ^ value428 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value431 = (value430 ^ value430 >> (value430 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum293 = asfloat(((value431 ^ value431 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum293);
                    uint3 value432 = f32tof16(dot(value427, value427) < 1e-07 ? 0.5 : normalize(value427) * 0.5 + 0.5);
                    uint2 value433 = value432.xy << uint2(17u, 6u);

                    g_particles.Store2(value407 + g_fieldOffsets[0].w,
                        uint2(((value433.y & 0x1ffc00u & 0x1fffffu) | (value433.x & 0xffe00000u))
                        + (value432.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value429.x, value429.y, sum293))));
                }

                float4 value434;

                if (condition5)
                {
                    g_particles.Store3(value407 + g_fieldOffsets[2].z, asuint(value234));

                    float product174 = float(asuint(value233) >> 24u) * g_colorModifier.x;
                    float2 product175 = float2(asuint(value233) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value434 = g_injectAlbedoColor
                        ? float4(product174 * 0.003921569, product175 * 0.003921569, float(asuint(value233) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value434 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value407 + g_fieldOffsets[3].y,
                        uint3(asuint(sum291.x), asuint(sum292), asuint(sum291.y)));
                }

                if (g_useEmitterGradient)
                {
                    value434 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value435 = uint4(value434 * 255.0);

                    g_particles.Store(value407 + g_fieldOffsets[2].w, (value435.w & 255u)
                        | (((value435.x << 24) | ((((value435.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value435.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value436 = f32tof16(normalize(float3(sum278, sum277, sum279)) * 0.5 + 0.5);
                    uint2 value437 = value436.xy << uint2(17u, 6u);

                    g_particles.Store(value407 + g_fieldOffsets[3].z,
                        ((value437.y & 0x1ffc00u & 0x1fffffu) | (value437.x & 0xffe00000u))
                        + (value436.z >> 5u & 1023u));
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

