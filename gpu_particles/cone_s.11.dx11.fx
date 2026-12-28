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
float4 g_coneParams0 < bool exposed = true; string groupName = "Cone parameters"; string xyzName = "Center"; >;
float4 g_coneParams1 < bool exposed = true; string groupName = "Cone parameters"; string xName = "Height"; string yName = "Semi-angle at apex (in degrees)"; > = float4(1.0, 30.0, 0.0, 0.0);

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
selection int g_positioningModes < bool exposed = true; string groupName = "Spawn positioning"; string name = "Positioning mode"; string desc = "Choose initial particles positions"; string control = "ComboBox"; string values = "
('Uniformly over cone', 0);
('Uniformly inside cone', 1);
"; > = 0 : [0, 1];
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
    : SV_GroupThreadID, uniform uint AllowTinySpawn, uniform int DirectionModes, uniform int PositioningModes,
    uniform bool StickToTerrain)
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

                float2 product = g_emitterSizeModifier.xy * g_coneParams1.xy;
                float value18 = max(product.x, 0.0);
                float product1 = abs(product.y) * 0.017453292;
                float ratio = sin(product1) / cos(product1);
                float product2 = value18 * ratio;
                float3 sum = g_epicenterOffsetModifier + g_coneParams0.xyz;
                uint value19 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
                uint value21 = value20 ^ value20 >> 22u;
                float sum1 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
                uint value22 = value21 * 0x2c9277b5u + 0xac564b05u;
                uint value23 = (value22 ^ value22 >> (value22 >> 28u) + 4u) * 0x108ef2d9u;
                uint value24 = value23 ^ value23 >> 22u;
                uint value25 = value24 * 0x2c9277b5u + 0xac564b05u;
                uint value26 = (value25 ^ value25 >> (value25 >> 28u) + 4u) * 0x108ef2d9u;
                uint value27 = value26 ^ value26 >> 22u;
                uint value140 = groupID.x << 5u;
                uint value141 = value140 + 32u;
                float sum14, sum15, sum16;
                uint value50;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value41 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value42 = value41.y * value41.z + value41.x;
                    uint value43 = value41.z * value42 + value41.y;
                    uint value44 = value42 * value43 + value41.z;
                    uint value45 = value43 >> 16u ^ value43;
                    uint value46 = value44 >> 16u ^ value44;
                    uint value47 = value45 * value46 + (value42 >> 16u ^ value42);
                    uint value48 = value46 * value47 + value45;
                    float sum8 = asfloat((value47 >> 9u) + 0x3f800000u) - 1.0;
                    float sum9 = asfloat((value48 >> 9u) + 0x3f800000u) - 1.0;
                    float sum10 = asfloat((value47 * value48 + value46 >> 9u) + 0x3f800000u) - 1.0;
                    uint value49 = (value41.w ^ value41.w >> (value41.w >> 28u) + 4u) * 0x108ef2d9u;

                    value50 = value49 ^ value49 >> 22u;

                    uint2 value51 = (value50 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value52 = value51.x * value51.y + (value50 * 0x19660du + 0x3c6ef35fu);
                    uint value53 = value51.y * value52 + value51.x;
                    uint value54 = value52 * value53 + value51.y;
                    uint value55 = value53 >> 16u ^ value53;
                    uint value56 = value54 >> 16u ^ value54;
                    uint value57 = value55 * value56 + (value52 >> 16u ^ value52);
                    uint value58 = value56 * value57 + value55;
                    float sum11 = asfloat((value57 >> 9u) + 0x3f800000u) - 1.5;
                    float sum12 = asfloat((value58 >> 9u) + 0x3f800000u) - 1.5;
                    float sum13 = asfloat((value57 * value58 + value56 >> 9u) + 0x3f800000u) - 1.5;

                    sum14 = sum8 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum15 = sum9 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum16 = sum10 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum13 ? 1 : 0) + (sum13 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float product3, sum2, product6;
                uint value67, value66, value68;

                if (PositioningModes == 1)
                {
                    product3 = value18 * sqrt(sum1);

                    float ratio1 = product2 * product3 * sqrt(asfloat((value24 >> 9u) + 0x3f800000u) - 1.0) / value18;
                    float product5 = (asfloat((value27 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                    product6 = ratio1 * cos(product5);
                    sum2 = ratio1 * sin(product5);

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value59 = (value27 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value62 = value59.x * value59.y + (value27 * 0x19660du + 0x3c6ef35fu);
                        uint value63 = value59.y * value62 + value59.x;
                        uint value64 = value62 * value63 + value59.y;
                        uint value65 = value63 >> 16u ^ value63;

                        value66 = value64 >> 16u ^ value64;
                        value67 = value65 * value66 + (value62 >> 16u ^ value62);
                        value68 = value66 * value67 + value65;
                    }
                }

                float product11, sum3;

                if (DirectionModes >= 11 || PositioningModes == 1)
                {
                    product11 = value18 * 0.5;

                    if (PositioningModes == 1)
                    {
                        sum3 = product11 - product3;
                    }
                }

                float product4, value34, value35, value36;
                uint value28;

                if (DirectionModes == 11 || PositioningModes == 0)
                {
                    product4 = value18 * value18;

                    if (PositioningModes == 0)
                    {
                        bool condition1 = product2 / (value18 * ratio + sqrt(product2 * product2 + product4)) >= sum1;

                        value28 = condition1 ? value27 : value21;

                        if (!condition1)
                        {
                            uint value29 = value28 * 0x2c9277b5u + 0xac564b05u;
                            uint value30 = (value29 ^ value29 >> (value29 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value31 = value30 ^ value30 >> 22u;
                            float product7 = value18 * sqrt(asfloat((value31 >> 9u) + 0x3f800000u) - 1.0);
                            float ratio2 = product2 * product7 / value18;
                            uint value32 = value31 * 0x2c9277b5u + 0xac564b05u;
                            uint value33 = (value32 ^ value32 >> (value32 >> 28u) + 4u) * 0x108ef2d9u;

                            value28 = value33 ^ value33 >> 22u;

                            float product8 = (asfloat((value28 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                            value34 = sum.x + ratio2 * cos(product8);
                            value35 = sum.y + (value18 * 0.5 - product7);
                            value36 = sum.z + sin(product8) * ratio2;
                        }
                        else
                        {
                            float product9 = sqrt(asfloat((value24 >> 9u) + 0x3f800000u) - 1.0) * product2;
                            float product10 = (asfloat((value27 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                            value34 = sum.x + product9 * cos(product10);
                            value35 = sum.y - value18 * 0.5;
                            value36 = sum.z + product9 * sin(product10);
                        }

                        if (DirectionModes >= 11)
                        {
                            product6 = value34 - sum.x;
                            sum2 = value36 - sum.z;
                        }
                    }
                }

                if (PositioningModes == 1)
                {
                    value28 = value27;
                    value34 = sum.x + product6;
                    value35 = sum.y + sum3;
                    value36 = sum.z + sum2;
                }
                else if (DirectionModes >= 11)
                {
                    sum3 = value35 - sum.y;
                }

                bool condition3;
                float product16, sum27, value86, product14, product15, product17, product13, sum28, sum26;
                float3 value39, direction, direction1, direction2;

                if (DirectionModes >= 11)
                {
                    float sum4 = product11 + sum3;

                    condition3 = (DirectionModes == 11 ? 0.1 : 0.001) >= sum4;

                    if (DirectionModes == 12)
                    {
                        float value37 = dot(float2(product6, sum2), float2(product6, sum2));
                        bool condition2 = value37 < 1e-07;
                        float2 value38 = normalize(float2(product6, sum2));
                        float sum6 = sum4 - product2 * (condition2 ? 0.0 : 0.0);
                        float2 product12 = -product2 * (condition2 ? 0.0 : value38);
                        float sum5 = product12.x + product6;
                        float sum7 = product12.y + sum2;

                        value39 = dot(float3(sum5, sum6, sum7), float3(sum5, sum6, sum7)) < 1e-07 ? -0.0
                            : -normalize(float3(sum5, sum6, sum7));
                        product6 = value39.x;
                    }

                    product13 = condition3 ? 0.0 : product6;

                    float value40;

                    if (DirectionModes == 11)
                    {
                        value40 = sum2 * -1.0;
                    }
                    else
                    {
                        value40 = value39.y;
                    }

                    product14 = condition3 ? 0.0 : value40;

                    if (DirectionModes == 11)
                    {
                        product15 = product13 * product4;
                        product16 = (condition3 ? -1.0 : sum4) * product4;
                        product17 = product14 * (product2 * -product2);
                        direction = normalize(float3(product15, product16, product17));
                    }
                }
                else
                {
                    uint value73;

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        uint2 value60 = (value28 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value69 = value60.x * value60.y + (value28 * 0x19660du + 0x3c6ef35fu);
                        uint value70 = value60.y * value69 + value60.x;
                        uint value71 = value69 * value70 + value60.y;
                        uint value72 = value70 >> 16u ^ value70;

                        value73 = value71 >> 16u ^ value71;
                        value67 = value72 * value73 + (value69 >> 16u ^ value69);
                        value68 = value73 * value67 + value72;
                    }

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint value61 = value28 * 0x2c9277b5u + 0xac564b05u;
                        uint value74;

                        if (PositioningModes == 0)
                        {
                            value74 = value67 * value68 + value73;
                        }
                        else
                        {
                            value74 = value67 * value68 + value66;
                        }

                        float sum17 = asfloat((value67 >> 9u) + 0x3f800000u) - 1.0;
                        float sum18 = asfloat((value68 >> 9u) + 0x3f800000u) - 1.0;
                        float sum19 = asfloat((value74 >> 9u) + 0x3f800000u) - 1.0;
                        uint value75 = (value61 ^ value61 >> (value61 >> 28u) + 4u) * 0x108ef2d9u;

                        value28 = value75 ^ value75 >> 22u;

                        float sum20, sum21, sum22;

                        if (DirectionModes == 3)
                        {
                            sum20 = sum17 * 2.0 - 1.0;
                            sum21 = sum18 * 2.0 - 1.0;
                            sum22 = sum19 * 2.0 - 1.0;
                            direction1 = normalize(float3(sum20, sum21, sum22));
                        }
                        else
                        {
                            uint2 value77 = (value28 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value76 = value28 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value78 = value77.x * value77.y + value76.x;
                            uint value79 = value77.y * value78 + value77.x;
                            uint value80 = value78 * value79 + value77.y;
                            uint value81 = value79 >> 16u ^ value79;
                            uint value82 = value80 >> 16u ^ value80;
                            uint value83 = value81 * value82 + (value78 >> 16u ^ value78);
                            uint value84 = value82 * value83 + value81;
                            float sum23 = asfloat((value83 >> 9u) + 0x3f800000u) - 1.5;
                            float sum24 = asfloat((value84 >> 9u) + 0x3f800000u) - 1.5;
                            float sum25 = asfloat((value83 * value84 + value82 >> 9u) + 0x3f800000u) - 1.5;
                            uint value85 = (value76.y ^ value76.y >> (value76.y >> 28u) + 4u) * 0x108ef2d9u;

                            sum26 = sum17 * abs(g_randomizeEpicenterDir.x)
                                * float((0.0 < sum23 ? 1 : 0) + (sum23 < 0.0 ? -1 : 0)) + sum14;
                            sum27 = sum18 * abs(g_randomizeEpicenterDir.y)
                                * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum15;
                            sum28 = sum19 * abs(g_randomizeEpicenterDir.z)
                                * float((0.0 < sum25 ? 1 : 0) + (sum25 < 0.0 ? -1 : 0)) + sum16;

                            float sum29, sum30, sum31;

                            if (DirectionModes == 1)
                            {
                                sum29 = value34 - sum26;
                                sum30 = value35 - sum27;
                                sum31 = value36 - sum28;
                                direction2 = normalize(float3(sum29, sum30, sum31));
                            }

                            value28 = value85 ^ value85 >> 22u;

                            if (DirectionModes == 1)
                            {
                                value86 = dot(float3(sum29, sum30, sum31), float3(sum29, sum30, sum31));
                            }
                        }

                        if (DirectionModes == 3)
                        {
                            value86 = dot(float3(sum20, sum21, sum22), float3(sum20, sum21, sum22));
                        }
                    }
                }

                if (DirectionModes == 11)
                {
                    value86 = dot(float3(product15, product16, product17), float3(product15, product16, product17));
                }

                float value88;
                float2 value89;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    condition3 = value86 < 1e-07;

                    float2 value87;

                    if (DirectionModes == 1)
                    {
                        value87 = direction2.xy;
                    }
                    else if (DirectionModes == 3)
                    {
                        value87 = direction1.xy;
                    }
                    else
                    {
                        value87 = direction.xy;
                    }

                    value89 = condition3 ? 0.0 : value87;

                    if (DirectionModes == 1)
                    {
                        value88 = direction2.z;
                    }
                    else if (DirectionModes == 3)
                    {
                        value88 = direction1.z;
                    }
                    else
                    {
                        value88 = direction.z;
                    }
                }
                else if (DirectionModes == 12)
                {
                    value88 = value39.z;
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product13 = value89.x;
                    product14 = value89.y;
                }

                float product18;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product18 = condition3 ? 0.0 : value88;
                }

                float value139;

                if (g_asymmetryEnabled)
                {
                    float value136, value138, value137;
                    uint value113, value95, value112, value97, value96;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value90 = value4 * 0x19660du + 0x3c6ef35fu;
                        uint value91 = value90.y * value90.z + value90.x;
                        uint value92 = value90.z * value91 + value90.y;
                        uint value93 = value91 * value92 + value90.z;
                        uint value94 = value92 >> 16u ^ value92;

                        value95 = value93 >> 16u ^ value93;
                        value96 = value94 * value95 + (value91 >> 16u ^ value91);
                        value97 = value95 * value96 + value94;
                    }
                    else
                    {
                        uint value106;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value98 = value50 * 0x2c9277b5u + 0xac564b05u;
                            uint value99 = (value98 ^ value98 >> (value98 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value100 = value99 ^ value99 >> 22u;
                            uint2 value101 = (value100 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value102 = value101.x * value101.y + (value100 * 0x19660du + 0x3c6ef35fu);
                            uint value103 = value101.y * value102 + value101.x;
                            uint value104 = value102 * value103 + value101.y;
                            uint value105 = value103 >> 16u ^ value103;

                            value106 = value104 >> 16u ^ value104;
                            value96 = value105 * value106 + (value102 >> 16u ^ value102);
                            value97 = value106 * value96 + value105;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                        {
                            value136 = value89.x;
                        }
                        else if (DirectionModes == 12)
                        {
                            value136 = product13;
                        }
                        else if (DirectionModes == 5)
                        {
                            value136 = -sum26;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                        {
                            value137 = value89.y;
                        }
                        else if (DirectionModes == 12)
                        {
                            value137 = product14;
                        }
                        else if (DirectionModes == 5)
                        {
                            value137 = -sum27;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value138 = product18;
                        }
                        else if (DirectionModes == 5)
                        {
                            value138 = -sum28;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value107 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value108 = value107.y * value107.z + value107.x;
                            uint value109 = value107.z * value108 + value107.y;
                            uint value110 = value108 * value109 + value107.z;
                            uint value111 = value109 >> 16u ^ value109;

                            value112 = value110 >> 16u ^ value110;
                            value113 = value111 * value112 + (value108 >> 16u ^ value108);
                            value97 = value112 * value113 + value111;
                        }
                        else
                        {
                            value113 = value96 * value97 + value106;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value113 = value96 * value97 + value95;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value96 = value113 * value97 + value112;
                    }

                    float product19 = g_noiseParameters1.x * (asfloat((value113 >> 9u) + 0x3f800000u) - 1.0);
                    float sum32 = g_noiseParameters1.x * (asfloat((value97 >> 9u) + 0x3f800000u) - 1.0) + value35;
                    float product20 = g_noiseParameters1.x * (asfloat((value96 >> 9u) + 0x3f800000u) - 1.0);
                    float value114;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value114 = product19;
                    }
                    else
                    {
                        value114 = product20;
                        product20 = product19;
                    }

                    float sum33 = value114 + value34;
                    float sum34 = product20 + value36;
                    float value115 = 1.0;
                    float value116 = 0.0;
                    float value118 = 0.0;
                    float value120 = g_noiseParameters0.y;
                    int index = 0;
                    float value119 = 0.0;
                    float value117 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product21 = sum33 * value120;
                        float product22 = sum32 * value120;
                        float product23 = sum34 * value120;
                        float product24 = sum33 * value120;
                        float product25 = sum32 * value120;
                        float product26 = sum34 * value120;
                        float sum36, sum40, product53, product36, sum45, sum77, product57, sum117, product84,
                            product86, sum120, product88, sum72, sum73, sum104, sum106, sum108, sum74, sum76, sum111,
                            sum114, sum81, sum78, sum119, product35, product83, product56, sum79, product85, sum122,
                            product55, product82, product54, sum65, product87, sum121, sum68, sum70;
                        float3 sum80, sum123;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value121 = floor(product21);
                            float value122 = floor(product22);
                            float value123 = floor(product23);
                            float sum35 = product24 - value121;

                            sum36 = product25 - value122;
                            sum81 = product26 - value123;

                            float sum82 = sum81 - 1.0;
                            float sum83 = value121 - floor(value121 * 0.014492754) * 69.0;
                            float sum84 = value122 - floor(value122 * 0.014492754) * 69.0;
                            float sum85 = value123 - floor(value123 * 0.014492754) * 69.0;
                            float sum86 = sum83 + 50.0;
                            float sum87 = sum84 + 161.0;
                            float sum88 = (67.5 >= sum83 ? 1.0 : 0.0) * (sum83 + 1.0) + 50.0;
                            float sum89 = (67.5 >= sum84 ? 1.0 : 0.0) * (sum84 + 1.0) + 161.0;
                            float product58 = sum86 * sum86;
                            float product59 = sum87 * sum87;
                            float product60 = sum88 * sum88;
                            float product61 = sum89 * sum89;
                            float product62 = product59 * product58;
                            float product63 = product59 * product60;
                            float product64 = product61 * product58;
                            float product65 = product61 * product60;
                            float3 ratio5 = rcp(sum85 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio6 = rcp((67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum90 = frac(ratio5 * product62) - 0.49999;
                            float3 sum91 = frac(ratio5 * product63) - 0.49999;
                            float3 sum92 = frac(ratio5 * product64) - 0.49999;
                            float3 sum93 = frac(ratio5 * product65) - 0.49999;
                            float3 sum94 = frac(ratio6 * product62) - 0.49999;
                            float3 sum95 = frac(ratio6 * product63) - 0.49999;
                            float3 sum96 = frac(ratio6 * product64) - 0.49999;
                            float3 sum97 = frac(ratio6 * product65) - 0.49999;
                            float2 product66 = sum90.xz * sum90.xz;
                            float2 product67 = sum91.xz * sum91.xz;
                            float2 product68 = sum92.xz * sum92.xz;
                            float2 product69 = sum93.xz * sum93.xz;
                            float2 product70 = sum94.xz * sum94.xz;
                            float2 product71 = sum95.xz * sum95.xz;
                            float2 product72 = sum96.xz * sum96.xz;
                            float2 product73 = sum97.xz * sum97.xz;
                            float3 product74 = sum90 * rsqrt(product66.y + (product66.x + sum90.y * sum90.y));
                            float3 product75 = sum91 * rsqrt(product67.y + (product67.x + sum91.y * sum91.y));
                            float3 product77 = sum93 * rsqrt(product69.y + (product69.x + sum93.y * sum93.y));
                            float3 product76 = sum92 * rsqrt(product68.y + (product68.x + sum92.y * sum92.y));
                            float3 product78 = sum94 * rsqrt(product70.y + (product70.x + sum94.y * sum94.y));
                            float3 product79 = sum95 * rsqrt(product71.y + (product71.x + sum95.y * sum95.y));
                            float3 product81 = sum97 * rsqrt(product73.y + (product73.x + sum97.y * sum97.y));
                            float3 product80 = sum96 * rsqrt(product72.y + (product72.x + sum96.y * sum96.y));
                            float sum98 = sum35 - 1.0;
                            float2 sum99 = sum36 + float2(0.0, -1.0);
                            float sum100 = sum81 * product74.z + (sum35 * product74.x + product74.y * sum99.x);
                            float sum101 = sum81 * product76.z + (sum35 * product76.x + product76.y * sum99.y);
                            float sum102 = sum82 * product78.z + (sum35 * product78.x + product78.y * sum99.x);
                            float sum103 = sum82 * product80.z + (sum35 * product80.x + product80.y * sum99.y);

                            sum104 = sum81 * product75.z + (sum98 * product75.x + product75.y * sum99.x) - sum100;

                            float3 sum105 = product75 - product74;

                            sum106 = sum101 - sum100;

                            float3 sum107 = product76 - product74;

                            sum108 = sum102 - sum100;

                            float3 sum109 = product78 - product74;
                            float3 sum110 = product77 - product76;

                            sum111 = sum81 * product77.z + (sum98 * product77.x + product77.y * sum99.y) - sum101
                                - sum104;

                            float3 sum112 = product79 - product78;
                            float sum113 = sum82 * product79.z + (sum98 * product79.x + product79.y * sum99.x) - sum102;

                            sum114 = sum113 - sum104;

                            float3 sum115 = sum112 - sum105;
                            float3 sum116 = product80 - product78;

                            sum117 = sum103 - sum102 - sum106;

                            float3 sum118 = product81 - product80 - sum112 - (sum110 - sum105);

                            sum119 = sum82 * product81.z + (sum98 * product81.x + product81.y * sum99.y) - sum103
                                - sum113 - sum111;
                            product82 = sum35 * sum35;
                            product83 = sum36 * sum36;
                            product84 = sum81 * sum81;
                            product85 = sum35 * product82 * (sum35 * (sum35 * 6.0 - 15.0) + 10.0);
                            product86 = sum36 * product83 * (sum36 * (sum36 * 6.0 - 15.0) + 10.0);
                            product87 = sum81 * product84 * (sum81 * (sum81 * 6.0 - 15.0) + 10.0);
                            sum120 = sum36 * 30.0 - 60.0;
                            sum121 = sum81 * 30.0 - 60.0;
                            sum122 = sum35 * (sum35 * 30.0 - 60.0) + 30.0;
                            sum123 = product87 * (product85 * (product86 * sum118 + sum115) + sum109)
                                + (product86 * lerp(sum107, sum116, product87)
                                + (product85 * lerp(sum105, sum110, product86) + product74));
                            product88 = sum119 * product85;
                        }
                        else
                        {
                            float value124 = floor(product24);
                            float sum37 = value124 - floor(value124 * 0.014492754) * 69.0;
                            float sum38 = sum37 + 50.0;
                            float sum39 = (67.5 >= sum37 ? 1.0 : 0.0) * (sum37 + 1.0) + 50.0;
                            float product27 = sum38 * sum38;
                            float product28 = sum39 * sum39;
                            float value125 = floor(product25);

                            sum40 = product22 - value125;

                            float sum41 = value125 - floor(value125 * 0.014492754) * 69.0;
                            float sum42 = sum41 + 161.0;
                            float sum43 = (67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0) + 161.0;
                            float product29 = sum42 * sum42;
                            float product30 = sum43 * sum43;
                            float product31 = product29 * product27;
                            float product32 = product29 * product28;
                            float product33 = product30 * product27;
                            float product34 = product30 * product28;
                            float2 sum44 = sum40 + float2(0.0, -1.0);

                            product35 = sum40 * sum40;
                            product36 = sum40 * product35 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                            sum45 = sum40 * 30.0 - 60.0;

                            float value126 = floor(product26);
                            float sum46 = product23 - value126;
                            float sum47 = sum46 - 1.0;
                            float sum48 = value126 - floor(value126 * 0.014492754) * 69.0;
                            float3 ratio3 = rcp(sum48 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio4 = rcp((67.5 >= sum48 ? 1.0 : 0.0) * (sum48 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum49 = frac(ratio3 * product31) - 0.49999;
                            float3 sum50 = frac(ratio3 * product32) - 0.49999;
                            float3 sum51 = frac(ratio3 * product33) - 0.49999;
                            float3 sum52 = frac(ratio3 * product34) - 0.49999;
                            float3 sum53 = frac(ratio4 * product31) - 0.49999;
                            float3 sum54 = frac(ratio4 * product32) - 0.49999;
                            float3 sum55 = frac(ratio4 * product33) - 0.49999;
                            float3 sum56 = frac(ratio4 * product34) - 0.49999;
                            float2 product37 = sum49.xz * sum49.xz;
                            float2 product38 = sum50.xz * sum50.xz;
                            float2 product39 = sum51.xz * sum51.xz;
                            float2 product40 = sum52.xz * sum52.xz;
                            float2 product41 = sum53.xz * sum53.xz;
                            float2 product42 = sum54.xz * sum54.xz;
                            float2 product43 = sum55.xz * sum55.xz;
                            float2 product44 = sum56.xz * sum56.xz;
                            float3 product45 = sum49 * rsqrt(product37.y + (product37.x + sum49.y * sum49.y));
                            float3 product46 = sum50 * rsqrt(product38.y + (product38.x + sum50.y * sum50.y));
                            float3 product48 = sum52 * rsqrt(product40.y + (product40.x + sum52.y * sum52.y));
                            float3 product47 = sum51 * rsqrt(product39.y + (product39.x + sum51.y * sum51.y));
                            float3 product49 = sum53 * rsqrt(product41.y + (product41.x + sum53.y * sum53.y));
                            float3 product50 = sum54 * rsqrt(product42.y + (product42.x + sum54.y * sum54.y));
                            float3 product52 = sum56 * rsqrt(product44.y + (product44.x + sum56.y * sum56.y));
                            float3 product51 = sum55 * rsqrt(product43.y + (product43.x + sum55.y * sum55.y));
                            float3 sum57 = product46 - product45;
                            float3 sum58 = product47 - product45;
                            float3 sum59 = product49 - product45;
                            float3 sum60 = product48 - product47;
                            float3 sum61 = product50 - product49;
                            float3 sum62 = sum61 - sum57;
                            float3 sum63 = product51 - product49;
                            float3 sum64 = product52 - product51 - sum61 - (sum60 - sum57);

                            product53 = sum46 * sum46;
                            product54 = sum46 * product53 * (sum46 * (sum46 * 6.0 - 15.0) + 10.0);
                            sum65 = sum46 * (sum46 * 30.0 - 60.0) + 30.0;

                            float sum66 = product21 - value124;
                            float sum67 = sum66 - 1.0;

                            sum68 = sum46 * product45.z + (sum66 * product45.x + product45.y * sum44.x);

                            float sum69 = sum46 * product47.z + (sum66 * product47.x + product47.y * sum44.y);

                            sum70 = sum47 * product49.z + (sum66 * product49.x + product49.y * sum44.x);

                            float sum71 = sum47 * product51.z + (sum66 * product51.x + product51.y * sum44.y);

                            sum72 = sum46 * product46.z + (sum67 * product46.x + product46.y * sum44.x) - sum68;
                            sum73 = sum69 - sum68;
                            sum74 = sum46 * product48.z + (sum67 * product48.x + product48.y * sum44.y) - sum69 - sum72;

                            float sum75 = sum47 * product50.z + (sum67 * product50.x + product50.y * sum44.x) - sum70;

                            sum76 = sum75 - sum72;
                            sum77 = sum71 - sum70 - sum73;
                            sum78 = sum47 * product52.z + (sum67 * product52.x + product52.y * sum44.y) - sum71 - sum75
                                - sum74;
                            product55 = sum66 * sum66;
                            product56 = sum66 * product55 * (sum66 * (sum66 * 6.0 - 15.0) + 10.0);
                            sum79 = sum66 * (sum66 * 30.0 - 60.0) + 30.0;
                            sum80 = product54 * (product56 * (product36 * sum64 + sum62) + sum59)
                                + (product36 * lerp(sum58, sum63, product54)
                                + (product56 * lerp(sum57, sum60, product36) + product45));
                            product57 = sum78 * product56;
                        }

                        float value127;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value127 = dot(float4(sum104, sum111 * product86, product87 * sum114, product87
                                * (sum119 * product86)), (product82 * sum122).xxxx) + sum123.x;
                        }
                        else
                        {
                            value127 = sum80.x + dot(float4(sum72, sum74 * product36, product54 * sum76, product54
                                * (sum78 * product36)), (sum79 * product55).xxxx);
                        }

                        float value128;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value128 = dot(float4(sum106, product85 * sum111, product87 * sum117, product87
                                * product88), (product83 * (sum36 * sum120 + 30.0)).xxxx) + sum123.y;
                        }
                        else
                        {
                            value128 = dot(float4(sum73, sum74 * product56, product54 * sum77, product54 * product57),
                                ((sum40 * sum45 + 30.0) * product35).xxxx) + sum80.y;
                        }

                        float value129;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value129 = dot(float4(sum108, product85 * sum114, product86 * sum117, product86
                                * product88), (product84 * (sum81 * sum121 + 30.0)).xxxx) + sum123.z;
                        }
                        else
                        {
                            value129 = dot(float4(sum70 - sum68, product56 * sum76, product36 * sum77, product36
                                * product57), (sum65 * product53).xxxx) + sum80.z;
                        }

                        value116 += value115;
                        value118 += value115 * value128 * 1.1547005;
                        value120 *= g_noiseParameters0.w;
                        index += 1;
                        value119 += value115 * value129 * 1.1547005;
                        value117 += value115 * value127 * 1.1547005;
                        value115 *= g_noiseParameters0.z;
                    }

                    float ratio7 = value117 / value116;
                    float value130;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value130 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value130 = ratio7;
                    }

                    float value131;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value131 = ratio7;
                    }
                    else
                    {
                        value131 = g_asymmetryInfluence.y;
                    }

                    float ratio8 = value118 / value116;
                    float value132;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value132 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value132 = ratio8;
                    }

                    float value133;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value133 = ratio8;
                    }
                    else
                    {
                        value133 = g_asymmetryInfluence.y;
                    }

                    float ratio9 = value119 / value116;
                    float value134;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value134 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value134 = ratio9;
                    }

                    float value135;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value135 = ratio9;
                    }
                    else
                    {
                        value135 = g_asymmetryInfluence.y;
                    }

                    product13 = ratio7 * value130;
                    product14 = ratio8 * value132;
                    product18 = ratio9 * value134;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product13 += value136;
                        product14 += value137;
                        product18 += value138;
                    }

                    value139 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio7, ratio8, ratio9)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value34 += value131 * product13 * g_asymmetryInfluence.x + ratio7 * g_noiseParameters1.z;
                    value35 += value133 * product14 * g_asymmetryInfluence.x + ratio8 * g_noiseParameters1.z;
                    value36 += value135 * product18 * g_asymmetryInfluence.x + ratio9 * g_noiseParameters1.z;
                }
                else
                {
                    value139 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product14 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product14 = -sum27;
                    }

                    if (DirectionModes == 0)
                    {
                        product18 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product18 = -sum28;
                    }

                    if (DirectionModes == 0)
                    {
                        product13 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product13 = -sum26;
                    }
                }

                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value141);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value141);
                }

                uint2 sensorDataStaticXy;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value141 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value142 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction3 = normalize(float3(f16tof32(value142 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value143 = abs(direction3.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum124 = value143 * direction3.yzx - direction3 * value143.yzx;
                float3 direction4;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction4 = normalize(sum124.xzy);
                }

                float2 sum133;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum133 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value144;
                float2 product90;
                float3 direction5;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction5 = normalize(sum124.zxy);
                    product90 = direction3.xz * direction5.xz;
                    value144 = direction5.y;
                }
                else
                {
                    value144 = direction4.x;
                    direction5 = direction4.yyz;
                }

                float3 product89 = direction3 * direction5.yzx;
                float sum125 = direction3.y * value144 - product89.z;
                float value145;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value145 = product90.x;
                }
                else
                {
                    value145 = product89.x;
                }

                float sum127 = value145 - product89.y;
                float dotProduct = dot(float4(value34, value35, value36, 1.0),
                    float4(direction5.z, sum125, direction3.x, asfloat(sensorDataStaticX)));
                float dotProduct2 = dot(float4(value34, value35, value36, 1.0),
                    float4(value144, sum127, direction3.z, asfloat(sensorDataStaticXy.x)));
                float value152, dotProduct1;
                float3 direction8, direction9;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum126 = product90.y - product89.x;
                    float sum128, sum130;

                    if (DirectionModes == 2)
                    {
                        sum128 = dotProduct - sum26;
                        sum130 = dotProduct2 - sum28;
                    }

                    float3 value146;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct1 = dot(float4(value34, value35, value36, 1.0),
                            float4(direction5.x, sum126, direction3.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum129 = dotProduct1 - sum27;

                            value146 = dot(float3(sum128, sum129, sum130), float3(sum128, sum129, sum130)) < 1e-07
                                ? 0.0 : normalize(float3(sum128, sum129, sum130));
                            direction8 = normalize(value146);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct3 = dot(float3(product13, product14, product18),
                            float3(direction5.z, sum125, direction3.x));
                        float dotProduct4 = dot(float3(product13, product14, product18),
                            float3(direction5.x, sum126, direction3.y));
                        float dotProduct5 = dot(float3(product13, product14, product18),
                            float3(direction5.y, sum127, direction3.z));

                        direction9 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                        value152 = dot(float3(dotProduct3, dotProduct4, dotProduct5),
                            float3(dotProduct3, dotProduct4, dotProduct5));
                    }
                    else if (DirectionModes == 2)
                    {
                        value152 = dot(value146, value146);
                    }
                }

                if (DirectionModes == 6)
                {
                    value152 = dot(float3(-sum26, -sum27, -sum28), float3(-sum26, -sum27, -sum28));
                }

                bool condition4;
                float value154;
                float2 value155;

                if (DirectionModes != 4)
                {
                    condition4 = value152 < 1e-07;

                    float2 value153;
                    float3 direction7;

                    if (DirectionModes == 6)
                    {
                        direction7 = normalize(float3(-sum26, -sum27, -sum28));
                        value153 = direction7.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value153 = direction9.xy;
                        }
                        else
                        {
                            value153 = direction8.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value154 = direction9.z;
                        }
                        else
                        {
                            value154 = direction8.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value154 = direction7.x;
                    }

                    value155 = condition4 ? 0.0 : value153;
                }

                float product91, value151;
                float2 sum136;
                float3 direction6;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum131 = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum132 = min(max(dotProduct2, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value147 = min(sum133.x, max(floor(sum131 * g_atlasDescHM.grid.x), 0.0));
                    float value148 = min(sum133.y, max(floor(sum132 * g_atlasDescHM.grid.y), 0.0));
                    float sum134 = sum131 * g_atlasDescHM.grid.x - value147;
                    float sum135 = sum132 * g_atlasDescHM.grid.y - value148;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value147 + 0.5) * g_atlasDescHM.grid.z, (value148 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value149 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value150 = floor(atlasIndirectHMSample.x - value149 / g_atlasDescHM.grid.z);
                    float blended = lerp((value150 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value150 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum134);
                    float blended1 = lerp((value149 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value149 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum135);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum136 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product91 = sum136.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction6 = normalize(float3(product91, 1.0, sum136.y));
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
                        value151 = rsqrt(dot(float3(-sum136.x, 1.0, sum136.y), float3(product91, 1.0, sum136.y)));
                    }
                }

                float value156;

                if (DirectionModes != 4)
                {
                    value156 = value155.y;
                }
                else if (StickToTerrain)
                {
                    value156 = direction6.z;
                }
                else
                {
                    value156 = value151 * 1.0;
                }

                float value157;

                if (DirectionModes != 4)
                {
                    value157 = value155.x;
                }
                else if (StickToTerrain)
                {
                    value157 = direction6.y;
                }
                else
                {
                    value157 = value151 * sum136.y;
                }

                float value158;

                if (DirectionModes != 4)
                {
                    value158 = condition4 ? 0.0 : value154;
                }
                else if (StickToTerrain)
                {
                    value158 = direction6.x;
                }
                else
                {
                    value158 = value151 * product91;
                }

                float value159, value175, product100, product101, product99;
                uint value168;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value140 + 48u);

                    value159 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value160 = value28 * 0x2c9277b5u + 0xac564b05u;
                    uint value161 = (value160 ^ value160 >> (value160 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value162 = value161 ^ value161 >> 22u;
                    float particleCurvesX = asfloat((value162 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product92 = value139 * blended3;
                    uint value163 = (g_syncVelocityAndInertia ? value28 : value162) * 0x2c9277b5u + 0xac564b05u;
                    uint value164 = (value163 ^ value163 >> (value163 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value165 = value164 >> 22u;
                    uint value166 = value162 * 0x2c9277b5u + 0xac564b05u;
                    uint value167 = (value166 ^ value166 >> (value166 >> 28u) + 4u) * 0x108ef2d9u;

                    value168 = value167 ^ value167 >> 22u;

                    float3 product93 = direction3
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value164 ^ value165) >> 9u) + 0x3f800000u) - 1.0));
                    float product94 = value156 * product92;
                    float product95 = value157 * product92;
                    float value169;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value169 = product95;
                    }
                    else
                    {
                        value169 = product94;
                    }

                    float product96 = value158 * product92;
                    float value170;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value170 = product95;
                    }
                    else
                    {
                        value170 = product96;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product96 = product94;
                        }
                        else
                        {
                            product96 = product95;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value171 = value168 * 0x2c9277b5u + 0xac564b05u;
                        uint value172 = (value171 ^ value171 >> (value171 >> 28u) + 4u) * 0x108ef2d9u;

                        value168 = value172 ^ value172 >> 22u;

                        float sum137 = asfloat((value168 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product97 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum137;

                        dotProduct += product97.x;
                        dotProduct2 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum137;
                        dotProduct1 += product97.y;
                    }

                    value175 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product100 = value170 + product93.x;
                    product101 = product96 + product93.z;
                    product99 = value169 + product93.y;
                }
                else
                {
                    uint value173 = value28 * 0x2c9277b5u + 0xac564b05u;
                    uint value174 = (value173 ^ value173 >> (value173 >> 28u) + 4u) * 0x108ef2d9u;

                    value168 = value174 ^ value174 >> 22u;

                    float particleCurvesX1 = asfloat((value168 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product98 = value139 * blended4;

                    product99 = product98 * value156;
                    product100 = product98 * value157;
                    product101 = product98 * value158;
                    value175 = 1.0;
                    value159 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next = product101;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product101 = product99;
                        }
                        else
                        {
                            product101 = product100;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product99 = product100;
                        }

                        product100 = next;
                    }
                }

                uint value176 = value168 * 0x2c9277b5u + 0xac564b05u;
                uint value177 = (value176 ^ value176 >> (value176 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value177 ^ value177 >> 22u;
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
                        float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct6 = dot(float3(product100, product99, product101),
                    float3(product100, product99, product101));

                if (0.5 < g_survivability.z)
                {
                    uint value178 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value179 = (value178 ^ value178 >> (value178 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value179 ^ value179 >> 22u;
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
                        uint value180 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value181 = deadListValue * g_particleStride;
                        uint3 value182 = value181 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value182.x,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        g_particles.Store3(value182.z,
                            uint3(asuint(product100), asuint(product99), asuint(product101)));
                        g_particles.Store(value182.y, (value180 << 20)
                            | (uint(min(float(value180) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value175 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition5 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value183 = g_syncVelocityAndSize ? value28 : value168;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value184 = uint(g_behaviourFields[index3].w);
                            bool condition6 = value184 == g_fieldOffsets[1].z;
                            uint value185 = (condition5 && condition6 ? value183 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value186 = (value185 ^ value185 >> (value185 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value186 ^ value186 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value181 + value184,
                                asuint((condition6 ? value175 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value187 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value188 = (value187 ^ value187 >> (value187 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value188 ^ value188 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value190 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value189 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value191 = value190.x * value190.y + value189.x;
                            uint value192 = value190.y * value191 + value190.x;
                            uint value193 = value191 * value192 + value190.y;
                            uint value194 = value192 >> 16u ^ value192;
                            uint value195 = value193 >> 16u ^ value193;
                            uint value196 = value194 * value195 + (value191 >> 16u ^ value191);
                            uint value197 = value195 * value196 + value194;
                            uint value198 = value196 >> 9u;
                            uint value199 = value197 >> 9u;
                            uint value200 = value196 * value197 + value195 >> 9u;
                            float3 value201 = g_randomAxis
                                ? float3(asfloat(value198 + 0x3f800000u) - 1.0, asfloat(value199 + 0x3f800000u) - 1.0,
                                asfloat(value200 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value202 = (value189.y ^ value189.y >> (value189.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value203 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value204 = (value202 ^ value202 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value205 = (value204 ^ value204 >> (value204 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum138 = asfloat(((value205 ^ value205 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum138);
                            uint3 value206 = f32tof16(dot(value201, value201) < 1e-07 ? 0.5 : normalize(value201) * 0.5
                                + 0.5);
                            uint2 value207 = value206.xy << uint2(17u, 6u);

                            g_particles.Store2(value181 + g_fieldOffsets[0].w,
                                uint2(((value207.y & 0x1ffc00u & 0x1fffffu) | (value207.x & 0xffe00000u))
                                + (value206.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value203.x, value203.y, sum138))));
                        }

                        float4 value208;

                        if (condition)
                        {
                            g_particles.Store3(value181 + g_fieldOffsets[2].z, asuint(value17));

                            float product102 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product103 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value208 = g_injectAlbedoColor
                                ? float4(product102 * 0.003921569, product103 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value208 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value181 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value208 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value159, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value209 = uint4(value208 * 255.0);

                            g_particles.Store(value181 + g_fieldOffsets[2].w, (value209.w & 255u)
                                | (((value209.x << 24) | ((((value209.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value209.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value210 = f32tof16(normalize(float3(product100, product99, product101)) * 0.5 + 0.5);
                            uint2 value211 = value210.xy << uint2(17u, 6u);

                            g_particles.Store(value181 + g_fieldOffsets[3].z,
                                ((value211.y & 0x1ffc00u & 0x1fffffu) | (value211.x & 0xffe00000u))
                                + (value210.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value212 = uint(min(blended5, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value213 = deadListValue * g_particleStride;
                    uint3 value214 = value213 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value214.x, uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    g_particles.Store3(value214.z, uint3(asuint(product100), asuint(product99), asuint(product101)));
                    g_particles.Store(value214.y, (value212 << 20)
                        | (uint(min(float(value212) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value175 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition7 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value215 = g_syncVelocityAndSize ? value28 : value168;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value216 = uint(g_behaviourFields[index4].w);
                        bool condition8 = value216 == g_fieldOffsets[1].z;
                        uint value217 = (condition7 && condition8 ? value215 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value218 = (value217 ^ value217 >> (value217 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value218 ^ value218 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value213 + value216,
                            asuint((condition8 ? value175 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value219 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value220 = (value219 ^ value219 >> (value219 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value220 ^ value220 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value222 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value221 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value223 = value222.x * value222.y + value221.x;
                        uint value224 = value222.y * value223 + value222.x;
                        uint value225 = value223 * value224 + value222.y;
                        uint value226 = value224 >> 16u ^ value224;
                        uint value227 = value225 >> 16u ^ value225;
                        uint value228 = value226 * value227 + (value223 >> 16u ^ value223);
                        uint value229 = value227 * value228 + value226;
                        uint value230 = value228 >> 9u;
                        uint value231 = value229 >> 9u;
                        uint value232 = value228 * value229 + value227 >> 9u;
                        float3 value233 = g_randomAxis
                            ? float3(asfloat(value230 + 0x3f800000u) - 1.0, asfloat(value231 + 0x3f800000u) - 1.0,
                            asfloat(value232 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value234 = (value221.y ^ value221.y >> (value221.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value235 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value236 = (value234 ^ value234 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value237 = (value236 ^ value236 >> (value236 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum139 = asfloat(((value237 ^ value237 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum139);
                        uint3 value238 = f32tof16(dot(value233, value233) < 1e-07 ? 0.5 : normalize(value233) * 0.5
                            + 0.5);
                        uint2 value239 = value238.xy << uint2(17u, 6u);

                        g_particles.Store2(value213 + g_fieldOffsets[0].w,
                            uint2(((value239.y & 0x1ffc00u & 0x1fffffu) | (value239.x & 0xffe00000u))
                            + (value238.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value235.x, value235.y, sum139))));
                    }

                    float4 value240;

                    if (condition)
                    {
                        g_particles.Store3(value213 + g_fieldOffsets[2].z, asuint(value17));

                        float product104 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product105 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value240 = g_injectAlbedoColor
                            ? float4(product104 * 0.003921569, product105 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value240 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value213 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct), asuint(dotProduct1), asuint(dotProduct2)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value240 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value159, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value241 = uint4(value240 * 255.0);

                        g_particles.Store(value213 + g_fieldOffsets[2].w, (value241.w & 255u)
                            | (((value241.x << 24) | ((((value241.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value241.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value242 = f32tof16(normalize(float3(product100, product99, product101)) * 0.5 + 0.5);
                        uint2 value243 = value242.xy << uint2(17u, 6u);

                        g_particles.Store(value213 + g_fieldOffsets[3].z,
                            ((value243.y & 0x1ffc00u & 0x1fffffu) | (value243.x & 0xffe00000u))
                            + (value242.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value244 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value245 = (value244 ^ value244 >> (value244 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value245 ^ value245 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value246 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value246, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value246, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value247 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value249 = (value247 ^ value247 >> (value247 >> 28u) + 4u) * 0x108ef2d9u;
                uint value250 = ((value249 ^ value249 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value251 = (value250 ^ value250 >> (value250 >> 28u) + 4u) * 0x108ef2d9u;
                uint value252 = value251 ^ value251 >> 22u;
                bool condition9 = g_fieldOffsets[2].z != 0u;
                float value260;
                float3 value261;

                if (condition9)
                {
                    uint value253 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value254 = uint(float(uint(g_particleTime)) * 10024.0 + float(value252)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value255 = (value254 ^ value254 >> (value254 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value256 = value255 >> 22u;
                    uint value257 = uint(float(value253)
                        * (asfloat(((value255 ^ value256) >> 9u) + 0x3f800000u) - 1.0));
                    uint value258 = value252 * 0x2c9277b5u + 0xac564b05u;
                    uint value259 = (value258 ^ value258 >> (value258 >> 28u) + 4u) * 0x108ef2d9u;

                    value252 = value259 ^ value259 >> 22u;
                    value260 = g_meshSamplesStatic[value257].normal.w;
                    value261 = mul(float4(g_meshSamplesStatic[value257].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value260 = 0.0;
                    value261 = 0.0;
                }

                float2 product106 = g_emitterSizeModifier.xy * g_coneParams1.xy;
                float value262 = max(product106.x, 0.0);
                float product107 = abs(product106.y) * 0.017453292;
                float ratio10 = sin(product107) / cos(product107);
                float product108 = value262 * ratio10;
                float3 sum140 = g_epicenterOffsetModifier + g_coneParams0.xyz;
                uint value263 = value252 * 0x2c9277b5u + 0xac564b05u;
                uint value264 = (value263 ^ value263 >> (value263 >> 28u) + 4u) * 0x108ef2d9u;
                uint value265 = value264 ^ value264 >> 22u;
                float sum141 = asfloat((value265 >> 9u) + 0x3f800000u) - 1.0;
                uint value266 = value265 * 0x2c9277b5u + 0xac564b05u;
                uint value267 = (value266 ^ value266 >> (value266 >> 28u) + 4u) * 0x108ef2d9u;
                uint value268 = value267 ^ value267 >> 22u;
                uint value269 = value268 * 0x2c9277b5u + 0xac564b05u;
                uint value270 = (value269 ^ value269 >> (value269 >> 28u) + 4u) * 0x108ef2d9u;
                uint value271 = value270 ^ value270 >> 22u;
                uint value384 = groupID.x << 5u;
                uint value385 = value384 + 32u;
                float sum154, sum155, sum156;
                uint value294;
                uint3 value248;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value248 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value285 = value248.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value286 = value285.y * value285.z + value285.x;
                    uint value287 = value285.z * value286 + value285.y;
                    uint value288 = value286 * value287 + value285.z;
                    uint value289 = value287 >> 16u ^ value287;
                    uint value290 = value288 >> 16u ^ value288;
                    uint value291 = value289 * value290 + (value286 >> 16u ^ value286);
                    uint value292 = value290 * value291 + value289;
                    float sum148 = asfloat((value291 >> 9u) + 0x3f800000u) - 1.0;
                    float sum149 = asfloat((value292 >> 9u) + 0x3f800000u) - 1.0;
                    float sum150 = asfloat((value291 * value292 + value290 >> 9u) + 0x3f800000u) - 1.0;
                    uint value293 = (value285.w ^ value285.w >> (value285.w >> 28u) + 4u) * 0x108ef2d9u;

                    value294 = value293 ^ value293 >> 22u;

                    uint2 value295 = (value294 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value296 = value295.x * value295.y + (value294 * 0x19660du + 0x3c6ef35fu);
                    uint value297 = value295.y * value296 + value295.x;
                    uint value298 = value296 * value297 + value295.y;
                    uint value299 = value297 >> 16u ^ value297;
                    uint value300 = value298 >> 16u ^ value298;
                    uint value301 = value299 * value300 + (value296 >> 16u ^ value296);
                    uint value302 = value300 * value301 + value299;
                    float sum151 = asfloat((value301 >> 9u) + 0x3f800000u) - 1.5;
                    float sum152 = asfloat((value302 >> 9u) + 0x3f800000u) - 1.5;
                    float sum153 = asfloat((value301 * value302 + value300 >> 9u) + 0x3f800000u) - 1.5;

                    sum154 = sum148 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum151 ? 1 : 0) + (sum151 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum155 = sum149 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum152 ? 1 : 0) + (sum152 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum156 = sum150 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum153 ? 1 : 0) + (sum153 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float product109, sum142, product112;
                uint value311, value310, value312;

                if (PositioningModes == 1)
                {
                    product109 = value262 * sqrt(sum141);

                    float ratio11 = product108 * product109 * sqrt(asfloat((value268 >> 9u) + 0x3f800000u) - 1.0)
                        / value262;
                    float product111 = (asfloat((value271 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                    product112 = ratio11 * cos(product111);
                    sum142 = ratio11 * sin(product111);

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value303 = (value271 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value306 = value303.x * value303.y + (value271 * 0x19660du + 0x3c6ef35fu);
                        uint value307 = value303.y * value306 + value303.x;
                        uint value308 = value306 * value307 + value303.y;
                        uint value309 = value307 >> 16u ^ value307;

                        value310 = value308 >> 16u ^ value308;
                        value311 = value309 * value310 + (value306 >> 16u ^ value306);
                        value312 = value310 * value311 + value309;
                    }
                }

                float product117, sum143;

                if (DirectionModes >= 11 || PositioningModes == 1)
                {
                    product117 = value262 * 0.5;

                    if (PositioningModes == 1)
                    {
                        sum143 = product117 - product109;
                    }
                }

                float product110, value278, value279, value280;
                uint value272;

                if (DirectionModes == 11 || PositioningModes == 0)
                {
                    product110 = value262 * value262;

                    if (PositioningModes == 0)
                    {
                        bool condition10 = product108
                            / (value262 * ratio10 + sqrt(product108 * product108 + product110)) >= sum141;

                        value272 = condition10 ? value271 : value265;

                        if (!condition10)
                        {
                            uint value273 = value272 * 0x2c9277b5u + 0xac564b05u;
                            uint value274 = (value273 ^ value273 >> (value273 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value275 = value274 ^ value274 >> 22u;
                            float product113 = value262 * sqrt(asfloat((value275 >> 9u) + 0x3f800000u) - 1.0);
                            float ratio12 = product108 * product113 / value262;
                            uint value276 = value275 * 0x2c9277b5u + 0xac564b05u;
                            uint value277 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;

                            value272 = value277 ^ value277 >> 22u;

                            float product114 = (asfloat((value272 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                            value278 = sum140.x + ratio12 * cos(product114);
                            value279 = sum140.y + (value262 * 0.5 - product113);
                            value280 = sum140.z + sin(product114) * ratio12;
                        }
                        else
                        {
                            float product115 = sqrt(asfloat((value268 >> 9u) + 0x3f800000u) - 1.0) * product108;
                            float product116 = (asfloat((value271 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                            value278 = sum140.x + product115 * cos(product116);
                            value279 = sum140.y - value262 * 0.5;
                            value280 = sum140.z + product115 * sin(product116);
                        }

                        if (DirectionModes >= 11)
                        {
                            product112 = value278 - sum140.x;
                            sum142 = value280 - sum140.z;
                        }
                    }
                }

                if (PositioningModes == 1)
                {
                    value272 = value271;
                    value278 = sum140.x + product112;
                    value279 = sum140.y + sum143;
                    value280 = sum140.z + sum142;
                }
                else if (DirectionModes >= 11)
                {
                    sum143 = value279 - sum140.y;
                }

                bool condition12;
                float product122, sum166, value330, product119, product121, product123, product120, sum167, sum168;
                float3 value283, direction10, direction11, direction12;

                if (DirectionModes >= 11)
                {
                    float sum144 = product117 + sum143;

                    condition12 = (DirectionModes == 11 ? 0.1 : 0.001) >= sum144;

                    if (DirectionModes == 12)
                    {
                        float value281 = dot(float2(product112, sum142), float2(product112, sum142));
                        bool condition11 = value281 < 1e-07;
                        float2 value282 = normalize(float2(product112, sum142));
                        float sum146 = sum144 - product108 * (condition11 ? 0.0 : 0.0);
                        float2 product118 = -product108 * (condition11 ? 0.0 : value282);
                        float sum145 = product118.x + product112;
                        float sum147 = product118.y + sum142;

                        value283 = dot(float3(sum145, sum146, sum147), float3(sum145, sum146, sum147)) < 1e-07 ? -0.0
                            : -normalize(float3(sum145, sum146, sum147));
                        product112 = value283.x;
                    }

                    product119 = condition12 ? 0.0 : product112;

                    float value284;

                    if (DirectionModes == 11)
                    {
                        value284 = sum142 * -1.0;
                    }
                    else
                    {
                        value284 = value283.y;
                    }

                    product120 = condition12 ? 0.0 : value284;

                    if (DirectionModes == 11)
                    {
                        product121 = product119 * product110;
                        product122 = (condition12 ? -1.0 : sum144) * product110;
                        product123 = product120 * (product108 * -product108);
                        direction10 = normalize(float3(product121, product122, product123));
                    }
                }
                else
                {
                    uint value317;

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        uint2 value304 = (value272 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value313 = value304.x * value304.y + (value272 * 0x19660du + 0x3c6ef35fu);
                        uint value314 = value304.y * value313 + value304.x;
                        uint value315 = value313 * value314 + value304.y;
                        uint value316 = value314 >> 16u ^ value314;

                        value317 = value315 >> 16u ^ value315;
                        value311 = value316 * value317 + (value313 >> 16u ^ value313);
                        value312 = value317 * value311 + value316;
                    }

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint value305 = value272 * 0x2c9277b5u + 0xac564b05u;
                        uint value318;

                        if (PositioningModes == 0)
                        {
                            value318 = value311 * value312 + value317;
                        }
                        else
                        {
                            value318 = value311 * value312 + value310;
                        }

                        float sum157 = asfloat((value311 >> 9u) + 0x3f800000u) - 1.0;
                        float sum158 = asfloat((value312 >> 9u) + 0x3f800000u) - 1.0;
                        float sum159 = asfloat((value318 >> 9u) + 0x3f800000u) - 1.0;
                        uint value319 = (value305 ^ value305 >> (value305 >> 28u) + 4u) * 0x108ef2d9u;

                        value272 = value319 ^ value319 >> 22u;

                        float sum160, sum161, sum162;

                        if (DirectionModes == 3)
                        {
                            sum160 = sum157 * 2.0 - 1.0;
                            sum161 = sum158 * 2.0 - 1.0;
                            sum162 = sum159 * 2.0 - 1.0;
                            direction11 = normalize(float3(sum160, sum161, sum162));
                        }
                        else
                        {
                            uint2 value321 = (value272 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value320 = value272 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value322 = value321.x * value321.y + value320.x;
                            uint value323 = value321.y * value322 + value321.x;
                            uint value324 = value322 * value323 + value321.y;
                            uint value325 = value323 >> 16u ^ value323;
                            uint value326 = value324 >> 16u ^ value324;
                            uint value327 = value325 * value326 + (value322 >> 16u ^ value322);
                            uint value328 = value326 * value327 + value325;
                            float sum163 = asfloat((value327 >> 9u) + 0x3f800000u) - 1.5;
                            float sum164 = asfloat((value328 >> 9u) + 0x3f800000u) - 1.5;
                            float sum165 = asfloat((value327 * value328 + value326 >> 9u) + 0x3f800000u) - 1.5;
                            uint value329 = (value320.y ^ value320.y >> (value320.y >> 28u) + 4u) * 0x108ef2d9u;

                            sum166 = sum157 * abs(g_randomizeEpicenterDir.x)
                                * float((0.0 < sum163 ? 1 : 0) + (sum163 < 0.0 ? -1 : 0)) + sum154;
                            sum167 = sum158 * abs(g_randomizeEpicenterDir.y)
                                * float((0.0 < sum164 ? 1 : 0) + (sum164 < 0.0 ? -1 : 0)) + sum155;
                            sum168 = sum159 * abs(g_randomizeEpicenterDir.z)
                                * float((0.0 < sum165 ? 1 : 0) + (sum165 < 0.0 ? -1 : 0)) + sum156;

                            float sum169, sum170, sum171;

                            if (DirectionModes == 1)
                            {
                                sum169 = value278 - sum166;
                                sum170 = value279 - sum167;
                                sum171 = value280 - sum168;
                                direction12 = normalize(float3(sum169, sum170, sum171));
                            }

                            value272 = value329 ^ value329 >> 22u;

                            if (DirectionModes == 1)
                            {
                                value330 = dot(float3(sum169, sum170, sum171), float3(sum169, sum170, sum171));
                            }
                        }

                        if (DirectionModes == 3)
                        {
                            value330 = dot(float3(sum160, sum161, sum162), float3(sum160, sum161, sum162));
                        }
                    }
                }

                if (DirectionModes == 11)
                {
                    value330 = dot(float3(product121, product122, product123),
                        float3(product121, product122, product123));
                }

                float value332;
                float2 value333;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    condition12 = value330 < 1e-07;

                    float2 value331;

                    if (DirectionModes == 1)
                    {
                        value331 = direction12.xy;
                    }
                    else if (DirectionModes == 3)
                    {
                        value331 = direction11.xy;
                    }
                    else
                    {
                        value331 = direction10.xy;
                    }

                    value333 = condition12 ? 0.0 : value331;

                    if (DirectionModes == 1)
                    {
                        value332 = direction12.z;
                    }
                    else if (DirectionModes == 3)
                    {
                        value332 = direction11.z;
                    }
                    else
                    {
                        value332 = direction10.z;
                    }
                }
                else if (DirectionModes == 12)
                {
                    value332 = value283.z;
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    product119 = value333.x;
                    product120 = value333.y;
                }

                float product124;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product124 = condition12 ? 0.0 : value332;
                }

                float value383;

                if (g_asymmetryEnabled)
                {
                    float value380, value382, value381;
                    uint value357, value339, value356, value341, value340;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value334 = value248 * 0x19660du + 0x3c6ef35fu;
                        uint value335 = value334.y * value334.z + value334.x;
                        uint value336 = value334.z * value335 + value334.y;
                        uint value337 = value335 * value336 + value334.z;
                        uint value338 = value336 >> 16u ^ value336;

                        value339 = value337 >> 16u ^ value337;
                        value340 = value338 * value339 + (value335 >> 16u ^ value335);
                        value341 = value339 * value340 + value338;
                    }
                    else
                    {
                        uint value350;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value342 = value294 * 0x2c9277b5u + 0xac564b05u;
                            uint value343 = (value342 ^ value342 >> (value342 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value344 = value343 ^ value343 >> 22u;
                            uint2 value345 = (value344 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value346 = value345.x * value345.y + (value344 * 0x19660du + 0x3c6ef35fu);
                            uint value347 = value345.y * value346 + value345.x;
                            uint value348 = value346 * value347 + value345.y;
                            uint value349 = value347 >> 16u ^ value347;

                            value350 = value348 >> 16u ^ value348;
                            value340 = value349 * value350 + (value346 >> 16u ^ value346);
                            value341 = value350 * value340 + value349;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                        {
                            value380 = value333.x;
                        }
                        else if (DirectionModes == 12)
                        {
                            value380 = product119;
                        }
                        else if (DirectionModes == 5)
                        {
                            value380 = -sum166;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                        {
                            value381 = value333.y;
                        }
                        else if (DirectionModes == 12)
                        {
                            value381 = product120;
                        }
                        else if (DirectionModes == 5)
                        {
                            value381 = -sum167;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value382 = product124;
                        }
                        else if (DirectionModes == 5)
                        {
                            value382 = -sum168;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value351 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value352 = value351.y * value351.z + value351.x;
                            uint value353 = value351.z * value352 + value351.y;
                            uint value354 = value352 * value353 + value351.z;
                            uint value355 = value353 >> 16u ^ value353;

                            value356 = value354 >> 16u ^ value354;
                            value357 = value355 * value356 + (value352 >> 16u ^ value352);
                            value341 = value356 * value357 + value355;
                        }
                        else
                        {
                            value357 = value340 * value341 + value350;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value357 = value340 * value341 + value339;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value340 = value357 * value341 + value356;
                    }

                    float product125 = g_noiseParameters1.x * (asfloat((value357 >> 9u) + 0x3f800000u) - 1.0);
                    float sum172 = g_noiseParameters1.x * (asfloat((value341 >> 9u) + 0x3f800000u) - 1.0) + value279;
                    float product126 = g_noiseParameters1.x * (asfloat((value340 >> 9u) + 0x3f800000u) - 1.0);
                    float value358;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value358 = product125;
                    }
                    else
                    {
                        value358 = product126;
                        product126 = product125;
                    }

                    float sum173 = value358 + value278;
                    float sum174 = product126 + value280;
                    float value359 = 1.0;
                    float value360 = 0.0;
                    float value361 = 0.0;
                    float value364 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value362 = 0.0;
                    float value363 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product127 = sum173 * value364;
                        float product128 = sum172 * value364;
                        float product129 = sum174 * value364;
                        float product130 = sum173 * value364;
                        float product131 = sum172 * value364;
                        float product132 = sum174 * value364;
                        float sum176, sum180, product141, product142, sum185, sum208, sum210, sum217, product163,
                            sum257, product189, product192, sum260, product194, sum212, sum213, sum244, sum246, sum248,
                            sum214, sum216, sum251, sum254, sum218, sum259, product161, product188, product162, sum219,
                            product191, sum262, sum221, product159, product190, product160, sum205, product193, sum261;
                        float3 sum220, sum263;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value365 = floor(product127);
                            float value366 = floor(product128);
                            float value367 = floor(product129);
                            float sum175 = product130 - value365;

                            sum176 = product131 - value366;
                            sum221 = product132 - value367;

                            float sum222 = sum221 - 1.0;
                            float sum223 = value365 - floor(value365 * 0.014492754) * 69.0;
                            float sum224 = value366 - floor(value366 * 0.014492754) * 69.0;
                            float sum225 = value367 - floor(value367 * 0.014492754) * 69.0;
                            float sum226 = sum223 + 50.0;
                            float sum227 = sum224 + 161.0;
                            float sum228 = (67.5 >= sum223 ? 1.0 : 0.0) * (sum223 + 1.0) + 50.0;
                            float sum229 = (67.5 >= sum224 ? 1.0 : 0.0) * (sum224 + 1.0) + 161.0;
                            float product164 = sum226 * sum226;
                            float product165 = sum227 * sum227;
                            float product166 = sum228 * sum228;
                            float product167 = sum229 * sum229;
                            float product168 = product165 * product164;
                            float product169 = product165 * product166;
                            float product170 = product167 * product164;
                            float product171 = product167 * product166;
                            float3 ratio15 = rcp(sum225 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio16 = rcp((67.5 >= sum225 ? 1.0 : 0.0) * (sum225 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum230 = frac(ratio15 * product168) - 0.49999;
                            float3 sum231 = frac(ratio15 * product169) - 0.49999;
                            float3 sum232 = frac(ratio15 * product170) - 0.49999;
                            float3 sum233 = frac(ratio15 * product171) - 0.49999;
                            float3 sum234 = frac(ratio16 * product168) - 0.49999;
                            float3 sum235 = frac(ratio16 * product169) - 0.49999;
                            float3 sum236 = frac(ratio16 * product170) - 0.49999;
                            float3 sum237 = frac(ratio16 * product171) - 0.49999;
                            float2 product172 = sum230.xz * sum230.xz;
                            float2 product173 = sum231.xz * sum231.xz;
                            float2 product174 = sum232.xz * sum232.xz;
                            float2 product175 = sum233.xz * sum233.xz;
                            float2 product176 = sum234.xz * sum234.xz;
                            float2 product177 = sum235.xz * sum235.xz;
                            float2 product178 = sum236.xz * sum236.xz;
                            float2 product179 = sum237.xz * sum237.xz;
                            float3 product180 = sum230 * rsqrt(product172.y + (product172.x + sum230.y * sum230.y));
                            float3 product181 = sum231 * rsqrt(product173.y + (product173.x + sum231.y * sum231.y));
                            float3 product183 = sum233 * rsqrt(product175.y + (product175.x + sum233.y * sum233.y));
                            float3 product182 = sum232 * rsqrt(product174.y + (product174.x + sum232.y * sum232.y));
                            float3 product184 = sum234 * rsqrt(product176.y + (product176.x + sum234.y * sum234.y));
                            float3 product185 = sum235 * rsqrt(product177.y + (product177.x + sum235.y * sum235.y));
                            float3 product187 = sum237 * rsqrt(product179.y + (product179.x + sum237.y * sum237.y));
                            float3 product186 = sum236 * rsqrt(product178.y + (product178.x + sum236.y * sum236.y));
                            float sum238 = sum175 - 1.0;
                            float2 sum239 = sum176 + float2(0.0, -1.0);
                            float sum240 = sum221 * product180.z + (sum175 * product180.x + product180.y * sum239.x);
                            float sum241 = sum221 * product182.z + (sum175 * product182.x + product182.y * sum239.y);
                            float sum242 = sum222 * product184.z + (sum175 * product184.x + product184.y * sum239.x);
                            float sum243 = sum222 * product186.z + (sum175 * product186.x + product186.y * sum239.y);

                            sum244 = sum221 * product181.z + (sum238 * product181.x + product181.y * sum239.x) - sum240;

                            float3 sum245 = product181 - product180;

                            sum246 = sum241 - sum240;

                            float3 sum247 = product182 - product180;

                            sum248 = sum242 - sum240;

                            float3 sum249 = product184 - product180;
                            float3 sum250 = product183 - product182;

                            sum251 = sum221 * product183.z + (sum238 * product183.x + product183.y * sum239.y) - sum241
                                - sum244;

                            float3 sum252 = product185 - product184;
                            float sum253 = sum222 * product185.z + (sum238 * product185.x + product185.y * sum239.x)
                                - sum242;

                            sum254 = sum253 - sum244;

                            float3 sum255 = sum252 - sum245;
                            float3 sum256 = product186 - product184;

                            sum257 = sum243 - sum242 - sum246;

                            float3 sum258 = product187 - product186 - sum252 - (sum250 - sum245);

                            sum259 = sum222 * product187.z + (sum238 * product187.x + product187.y * sum239.y) - sum243
                                - sum253 - sum251;
                            product188 = sum175 * sum175;
                            product189 = sum176 * sum176;
                            product190 = sum221 * sum221;
                            product191 = sum175 * product188 * (sum175 * (sum175 * 6.0 - 15.0) + 10.0);
                            product192 = sum176 * product189 * (sum176 * (sum176 * 6.0 - 15.0) + 10.0);
                            product193 = sum221 * product190 * (sum221 * (sum221 * 6.0 - 15.0) + 10.0);
                            sum260 = sum176 * 30.0 - 60.0;
                            sum261 = sum221 * 30.0 - 60.0;
                            sum262 = sum175 * (sum175 * 30.0 - 60.0) + 30.0;
                            sum263 = product193 * (product191 * (product192 * sum258 + sum255) + sum249)
                                + (product192 * lerp(sum247, sum256, product193)
                                + (product191 * lerp(sum245, sum250, product192) + product180));
                            product194 = sum259 * product191;
                        }
                        else
                        {
                            float value368 = floor(product130);
                            float sum177 = value368 - floor(value368 * 0.014492754) * 69.0;
                            float sum178 = sum177 + 50.0;
                            float sum179 = (67.5 >= sum177 ? 1.0 : 0.0) * (sum177 + 1.0) + 50.0;
                            float product133 = sum178 * sum178;
                            float product134 = sum179 * sum179;
                            float value369 = floor(product131);

                            sum180 = product128 - value369;

                            float sum181 = value369 - floor(value369 * 0.014492754) * 69.0;
                            float sum182 = sum181 + 161.0;
                            float sum183 = (67.5 >= sum181 ? 1.0 : 0.0) * (sum181 + 1.0) + 161.0;
                            float product135 = sum182 * sum182;
                            float product136 = sum183 * sum183;
                            float product137 = product135 * product133;
                            float product138 = product135 * product134;
                            float product139 = product136 * product133;
                            float product140 = product136 * product134;
                            float2 sum184 = sum180 + float2(0.0, -1.0);

                            product141 = sum180 * sum180;
                            product142 = sum180 * product141 * (sum180 * (sum180 * 6.0 - 15.0) + 10.0);
                            sum185 = sum180 * 30.0 - 60.0;

                            float value370 = floor(product132);
                            float sum186 = product129 - value370;
                            float sum187 = sum186 - 1.0;
                            float sum188 = value370 - floor(value370 * 0.014492754) * 69.0;
                            float3 ratio13 = rcp(sum188 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio14 = rcp((67.5 >= sum188 ? 1.0 : 0.0) * (sum188 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum189 = frac(ratio13 * product137) - 0.49999;
                            float3 sum190 = frac(ratio13 * product138) - 0.49999;
                            float3 sum191 = frac(ratio13 * product139) - 0.49999;
                            float3 sum192 = frac(ratio13 * product140) - 0.49999;
                            float3 sum193 = frac(ratio14 * product137) - 0.49999;
                            float3 sum194 = frac(ratio14 * product138) - 0.49999;
                            float3 sum195 = frac(ratio14 * product139) - 0.49999;
                            float3 sum196 = frac(ratio14 * product140) - 0.49999;
                            float2 product143 = sum189.xz * sum189.xz;
                            float2 product144 = sum190.xz * sum190.xz;
                            float2 product145 = sum191.xz * sum191.xz;
                            float2 product146 = sum192.xz * sum192.xz;
                            float2 product147 = sum193.xz * sum193.xz;
                            float2 product148 = sum194.xz * sum194.xz;
                            float2 product149 = sum195.xz * sum195.xz;
                            float2 product150 = sum196.xz * sum196.xz;
                            float3 product151 = sum189 * rsqrt(product143.y + (product143.x + sum189.y * sum189.y));
                            float3 product152 = sum190 * rsqrt(product144.y + (product144.x + sum190.y * sum190.y));
                            float3 product154 = sum192 * rsqrt(product146.y + (product146.x + sum192.y * sum192.y));
                            float3 product153 = sum191 * rsqrt(product145.y + (product145.x + sum191.y * sum191.y));
                            float3 product155 = sum193 * rsqrt(product147.y + (product147.x + sum193.y * sum193.y));
                            float3 product156 = sum194 * rsqrt(product148.y + (product148.x + sum194.y * sum194.y));
                            float3 product158 = sum196 * rsqrt(product150.y + (product150.x + sum196.y * sum196.y));
                            float3 product157 = sum195 * rsqrt(product149.y + (product149.x + sum195.y * sum195.y));
                            float3 sum197 = product152 - product151;
                            float3 sum198 = product153 - product151;
                            float3 sum199 = product155 - product151;
                            float3 sum200 = product154 - product153;
                            float3 sum201 = product156 - product155;
                            float3 sum202 = sum201 - sum197;
                            float3 sum203 = product157 - product155;
                            float3 sum204 = product158 - product157 - sum201 - (sum200 - sum197);

                            product159 = sum186 * sum186;
                            product160 = sum186 * product159 * (sum186 * (sum186 * 6.0 - 15.0) + 10.0);
                            sum205 = sum186 * (sum186 * 30.0 - 60.0) + 30.0;

                            float sum206 = product127 - value368;
                            float sum207 = sum206 - 1.0;

                            sum208 = sum186 * product151.z + (sum206 * product151.x + product151.y * sum184.x);

                            float sum209 = sum186 * product153.z + (sum206 * product153.x + product153.y * sum184.y);

                            sum210 = sum187 * product155.z + (sum206 * product155.x + product155.y * sum184.x);

                            float sum211 = sum187 * product157.z + (sum206 * product157.x + product157.y * sum184.y);

                            sum212 = sum186 * product152.z + (sum207 * product152.x + product152.y * sum184.x) - sum208;
                            sum213 = sum209 - sum208;
                            sum214 = sum186 * product154.z + (sum207 * product154.x + product154.y * sum184.y) - sum209
                                - sum212;

                            float sum215 = sum187 * product156.z + (sum207 * product156.x + product156.y * sum184.x)
                                - sum210;

                            sum216 = sum215 - sum212;
                            sum217 = sum211 - sum210 - sum213;
                            sum218 = sum187 * product158.z + (sum207 * product158.x + product158.y * sum184.y) - sum211
                                - sum215 - sum214;
                            product161 = sum206 * sum206;
                            product162 = sum206 * product161 * (sum206 * (sum206 * 6.0 - 15.0) + 10.0);
                            sum219 = sum206 * (sum206 * 30.0 - 60.0) + 30.0;
                            sum220 = product160 * (product162 * (product142 * sum204 + sum202) + sum199)
                                + (product142 * lerp(sum198, sum203, product160)
                                + (product162 * lerp(sum197, sum200, product142) + product151));
                            product163 = sum218 * product162;
                        }

                        float value371;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value371 = dot(float4(sum244, sum251 * product192, product193 * sum254, product193
                                * (sum259 * product192)), (product188 * sum262).xxxx) + sum263.x;
                        }
                        else
                        {
                            value371 = sum220.x + dot(float4(sum212, sum214 * product142, product160 * sum216,
                                product160 * (sum218 * product142)), (sum219 * product161).xxxx);
                        }

                        float value372;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value372 = dot(float4(sum246, product191 * sum251, product193 * sum257, product193
                                * product194), (product189 * (sum176 * sum260 + 30.0)).xxxx) + sum263.y;
                        }
                        else
                        {
                            value372 = dot(float4(sum213, sum214 * product162, product160 * sum217, product160
                                * product163), ((sum180 * sum185 + 30.0) * product141).xxxx) + sum220.y;
                        }

                        float value373;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value373 = dot(float4(sum248, product191 * sum254, product192 * sum257, product192
                                * product194), (product190 * (sum221 * sum261 + 30.0)).xxxx) + sum263.z;
                        }
                        else
                        {
                            value373 = dot(float4(sum210 - sum208, product162 * sum216, product142 * sum217, product142
                                * product163), (sum205 * product159).xxxx) + sum220.z;
                        }

                        value360 += value359;
                        value361 += value359 * value371 * 1.1547005;
                        value364 *= g_noiseParameters0.w;
                        index5 += 1;
                        value362 += value359 * value372 * 1.1547005;
                        value363 += value359 * value373 * 1.1547005;
                        value359 *= g_noiseParameters0.z;
                    }

                    float ratio17 = value361 / value360;
                    float value374;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value374 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value374 = ratio17;
                    }

                    float value375;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value375 = ratio17;
                    }
                    else
                    {
                        value375 = g_asymmetryInfluence.y;
                    }

                    float ratio18 = value362 / value360;
                    float value376;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value376 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value376 = ratio18;
                    }

                    float value377;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value377 = ratio18;
                    }
                    else
                    {
                        value377 = g_asymmetryInfluence.y;
                    }

                    float ratio19 = value363 / value360;
                    float value378;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value378 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value378 = ratio19;
                    }

                    float value379;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value379 = ratio19;
                    }
                    else
                    {
                        value379 = g_asymmetryInfluence.y;
                    }

                    product119 = ratio17 * value374;
                    product120 = ratio18 * value376;
                    product124 = ratio19 * value378;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product119 += value380;
                        product120 += value381;
                        product124 += value382;
                    }

                    value383 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio17, ratio18, ratio19)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value278 += value375 * product119 * g_asymmetryInfluence.x + ratio17 * g_noiseParameters1.z;
                    value279 += value377 * product120 * g_asymmetryInfluence.x + ratio18 * g_noiseParameters1.z;
                    value280 += value379 * product124 * g_asymmetryInfluence.x + ratio19 * g_noiseParameters1.z;
                }
                else
                {
                    value383 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product119 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product119 = -sum166;
                    }

                    if (DirectionModes == 0)
                    {
                        product124 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product124 = -sum168;
                    }

                    if (DirectionModes == 0)
                    {
                        product120 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product120 = -sum167;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value385);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value385);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value385 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value386 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction13 = normalize(float3(f16tof32(value386 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value387 = abs(direction13.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum264 = value387 * direction13.yzx - direction13 * value387.yzx;
                float3 direction14;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction14 = normalize(sum264.xzy);
                }

                float2 sum273;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum273 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value388;
                float2 product196;
                float3 direction15;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction15 = normalize(sum264.zxy);
                    product196 = direction13.xz * direction15.xz;
                    value388 = direction15.y;
                }
                else
                {
                    value388 = direction14.x;
                    direction15 = direction14.yyz;
                }

                float3 product195 = direction13 * direction15.yzx;
                float sum265 = direction13.y * value388 - product195.z;
                float value389;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value389 = product196.x;
                }
                else
                {
                    value389 = product195.x;
                }

                float sum267 = value389 - product195.y;
                float dotProduct7 = dot(float4(value278, value279, value280, 1.0),
                    float4(direction15.z, sum265, direction13.x, asfloat(sensorDataStaticX1)));
                float dotProduct9 = dot(float4(value278, value279, value280, 1.0),
                    float4(value388, sum267, direction13.z, asfloat(sensorDataStaticXy1.x)));
                float value396, dotProduct8;
                float3 direction18, direction19;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum266 = product196.y - product195.x;
                    float sum268, sum270;

                    if (DirectionModes == 2)
                    {
                        sum268 = dotProduct7 - sum166;
                        sum270 = dotProduct9 - sum168;
                    }

                    float3 value390;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct8 = dot(float4(value278, value279, value280, 1.0),
                            float4(direction15.x, sum266, direction13.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum269 = dotProduct8 - sum167;

                            value390 = dot(float3(sum268, sum269, sum270), float3(sum268, sum269, sum270)) < 1e-07
                                ? 0.0 : normalize(float3(sum268, sum269, sum270));
                            direction18 = normalize(value390);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct10 = dot(float3(product119, product120, product124),
                            float3(direction15.z, sum265, direction13.x));
                        float dotProduct11 = dot(float3(product119, product120, product124),
                            float3(direction15.x, sum266, direction13.y));
                        float dotProduct12 = dot(float3(product119, product120, product124),
                            float3(direction15.y, sum267, direction13.z));

                        direction19 = normalize(float3(dotProduct10, dotProduct11, dotProduct12));
                        value396 = dot(float3(dotProduct10, dotProduct11, dotProduct12),
                            float3(dotProduct10, dotProduct11, dotProduct12));
                    }
                    else if (DirectionModes == 2)
                    {
                        value396 = dot(value390, value390);
                    }
                }

                if (DirectionModes == 6)
                {
                    value396 = dot(float3(-sum166, -sum167, -sum168), float3(-sum166, -sum167, -sum168));
                }

                bool condition13;
                float value398;
                float2 value399;

                if (DirectionModes != 4)
                {
                    condition13 = value396 < 1e-07;

                    float2 value397;
                    float3 direction17;

                    if (DirectionModes == 6)
                    {
                        direction17 = normalize(float3(-sum166, -sum167, -sum168));
                        value397 = direction17.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value397 = direction19.xy;
                        }
                        else
                        {
                            value397 = direction18.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value398 = direction19.z;
                        }
                        else
                        {
                            value398 = direction18.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value398 = direction17.x;
                    }

                    value399 = condition13 ? 0.0 : value397;
                }

                float product197, value395;
                float2 sum276;
                float3 direction16;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum271 = min(max(dotProduct7, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum272 = min(max(dotProduct9, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value391 = min(sum273.x, max(floor(sum271 * g_atlasDescHM.grid.x), 0.0));
                    float value392 = min(sum273.y, max(floor(sum272 * g_atlasDescHM.grid.y), 0.0));
                    float sum274 = sum271 * g_atlasDescHM.grid.x - value391;
                    float sum275 = sum272 * g_atlasDescHM.grid.y - value392;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value391 + 0.5) * g_atlasDescHM.grid.z, (value392 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value393 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value394 = floor(atlasIndirectHMSample1.x - value393 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value394 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value394 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum274);
                    float blended10 = lerp((value393 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value393 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum275);
                    float atlasTilesHMX1;
                    float2 blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum276 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product197 = sum276.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction16 = normalize(float3(product197, 1.0, sum276.y));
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
                        value395 = rsqrt(dot(float3(-sum276.x, 1.0, sum276.y), float3(product197, 1.0, sum276.y)));
                    }
                }

                float value400;

                if (DirectionModes != 4)
                {
                    value400 = value399.y;
                }
                else if (StickToTerrain)
                {
                    value400 = direction16.z;
                }
                else
                {
                    value400 = value395 * 1.0;
                }

                float value401;

                if (DirectionModes != 4)
                {
                    value401 = value399.x;
                }
                else if (StickToTerrain)
                {
                    value401 = direction16.y;
                }
                else
                {
                    value401 = value395 * sum276.y;
                }

                float value402;

                if (DirectionModes != 4)
                {
                    value402 = condition13 ? 0.0 : value398;
                }
                else if (StickToTerrain)
                {
                    value402 = direction16.x;
                }
                else
                {
                    value402 = value395 * product197;
                }

                float value403, value419, product206, product207, product205;
                uint value412;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value384 + 48u);

                    value403 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value404 = value272 * 0x2c9277b5u + 0xac564b05u;
                    uint value405 = (value404 ^ value404 >> (value404 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value406 = value405 ^ value405 >> 22u;
                    float particleCurvesX5 = asfloat((value406 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product198 = value383 * blended12;
                    uint value407 = (g_syncVelocityAndInertia ? value272 : value406) * 0x2c9277b5u + 0xac564b05u;
                    uint value408 = (value407 ^ value407 >> (value407 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value409 = value408 >> 22u;
                    uint value410 = value406 * 0x2c9277b5u + 0xac564b05u;
                    uint value411 = (value410 ^ value410 >> (value410 >> 28u) + 4u) * 0x108ef2d9u;

                    value412 = value411 ^ value411 >> 22u;

                    float3 product199 = direction13
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value408 ^ value409) >> 9u) + 0x3f800000u) - 1.0));
                    float product200 = value400 * product198;
                    float product201 = value401 * product198;
                    float value413;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value413 = product201;
                    }
                    else
                    {
                        value413 = product200;
                    }

                    float product202 = value402 * product198;
                    float value414;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value414 = product201;
                    }
                    else
                    {
                        value414 = product202;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product202 = product200;
                        }
                        else
                        {
                            product202 = product201;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value415 = value412 * 0x2c9277b5u + 0xac564b05u;
                        uint value416 = (value415 ^ value415 >> (value415 >> 28u) + 4u) * 0x108ef2d9u;

                        value412 = value416 ^ value416 >> 22u;

                        float sum277 = asfloat((value412 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product203 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum277;

                        dotProduct7 += product203.x;
                        dotProduct9 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum277;
                        dotProduct8 += product203.y;
                    }

                    value419 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product206 = value414 + product199.x;
                    product207 = product202 + product199.z;
                    product205 = value413 + product199.y;
                }
                else
                {
                    uint value417 = value272 * 0x2c9277b5u + 0xac564b05u;
                    uint value418 = (value417 ^ value417 >> (value417 >> 28u) + 4u) * 0x108ef2d9u;

                    value412 = value418 ^ value418 >> 22u;

                    float particleCurvesX6 = asfloat((value412 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product204 = value383 * blended13;

                    product205 = product204 * value400;
                    product206 = product204 * value401;
                    product207 = product204 * value402;
                    value419 = 1.0;
                    value403 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next1 = product207;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product207 = product205;
                        }
                        else
                        {
                            product207 = product206;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product205 = product206;
                        }

                        product206 = next1;
                    }
                }

                uint value420 = value412 * 0x2c9277b5u + 0xac564b05u;
                uint value421 = (value420 ^ value420 >> (value420 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value421 ^ value421 >> 22u;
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
                        float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct13 = dot(float3(product206, product205, product207),
                    float3(product206, product205, product207));

                if (0.5 < g_survivability.z)
                {
                    uint value422 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value423 = (value422 ^ value422 >> (value422 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value423 ^ value423 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct13 < blended15 * blended15)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value246, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value424 = uint(min(blended14, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value425 = deadListValue1 * g_particleStride;
                        uint3 value426 = value425 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value426.x,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        g_particles.Store3(value426.z,
                            uint3(asuint(product206), asuint(product205), asuint(product207)));
                        g_particles.Store(value426.y, (value424 << 20)
                            | (uint(min(float(value424) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value419 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition14 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value427 = g_syncVelocityAndSize ? value272 : value412;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value428 = uint(g_behaviourFields[index8].w);
                            bool condition15 = value428 == g_fieldOffsets[1].z;
                            uint value429 = (condition14 && condition15 ? value427 : index7) * 0x2c9277b5u
                                + 0xac564b05u;
                            uint value430 = (value429 ^ value429 >> (value429 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value430 ^ value430 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value425 + value428,
                                asuint((condition15 ? value419 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value431 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value432 = (value431 ^ value431 >> (value431 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value432 ^ value432 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value434 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value433 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value435 = value434.x * value434.y + value433.x;
                            uint value436 = value434.y * value435 + value434.x;
                            uint value437 = value435 * value436 + value434.y;
                            uint value438 = value436 >> 16u ^ value436;
                            uint value439 = value437 >> 16u ^ value437;
                            uint value440 = value438 * value439 + (value435 >> 16u ^ value435);
                            uint value441 = value439 * value440 + value438;
                            uint value442 = value440 >> 9u;
                            uint value443 = value441 >> 9u;
                            uint value444 = value440 * value441 + value439 >> 9u;
                            float3 value445 = g_randomAxis
                                ? float3(asfloat(value442 + 0x3f800000u) - 1.0, asfloat(value443 + 0x3f800000u) - 1.0,
                                asfloat(value444 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value446 = (value433.y ^ value433.y >> (value433.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value447 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value448 = (value446 ^ value446 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value449 = (value448 ^ value448 >> (value448 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum278 = asfloat(((value449 ^ value449 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum278);
                            uint3 value450 = f32tof16(dot(value445, value445) < 1e-07 ? 0.5 : normalize(value445) * 0.5
                                + 0.5);
                            uint2 value451 = value450.xy << uint2(17u, 6u);

                            g_particles.Store2(value425 + g_fieldOffsets[0].w,
                                uint2(((value451.y & 0x1ffc00u & 0x1fffffu) | (value451.x & 0xffe00000u))
                                + (value450.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value447.x, value447.y, sum278))));
                        }

                        float4 value452;

                        if (condition9)
                        {
                            g_particles.Store3(value425 + g_fieldOffsets[2].z, asuint(value261));

                            float product208 = float(asuint(value260) >> 24u) * g_colorModifier.x;
                            float2 product209 = float2(asuint(value260) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value452 = g_injectAlbedoColor
                                ? float4(product208 * 0.003921569, product209 * 0.003921569,
                                float(asuint(value260) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value452 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value425 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value452 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value403, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value453 = uint4(value452 * 255.0);

                            g_particles.Store(value425 + g_fieldOffsets[2].w, (value453.w & 255u)
                                | (((value453.x << 24) | ((((value453.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value453.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value454 = f32tof16(normalize(float3(product206, product205, product207)) * 0.5
                                + 0.5);
                            uint2 value455 = value454.xy << uint2(17u, 6u);

                            g_particles.Store(value425 + g_fieldOffsets[3].z,
                                ((value455.y & 0x1ffc00u & 0x1fffffu) | (value455.x & 0xffe00000u))
                                + (value454.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value456 = uint(min(blended14, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value457 = deadListValue1 * g_particleStride;
                    uint3 value458 = value457 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value458.x,
                        uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    g_particles.Store3(value458.z, uint3(asuint(product206), asuint(product205), asuint(product207)));
                    g_particles.Store(value458.y, (value456 << 20)
                        | (uint(min(float(value456) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value419 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition16 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value459 = g_syncVelocityAndSize ? value272 : value412;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value460 = uint(g_behaviourFields[index9].w);
                        bool condition17 = value460 == g_fieldOffsets[1].z;
                        uint value461 = (condition16 && condition17 ? value459 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value462 = (value461 ^ value461 >> (value461 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value462 ^ value462 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value457 + value460,
                            asuint((condition17 ? value419 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value463 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value464 = (value463 ^ value463 >> (value463 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value464 ^ value464 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value466 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value465 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value467 = value466.x * value466.y + value465.x;
                        uint value468 = value466.y * value467 + value466.x;
                        uint value469 = value467 * value468 + value466.y;
                        uint value470 = value468 >> 16u ^ value468;
                        uint value471 = value469 >> 16u ^ value469;
                        uint value472 = value470 * value471 + (value467 >> 16u ^ value467);
                        uint value473 = value471 * value472 + value470;
                        uint value474 = value472 >> 9u;
                        uint value475 = value473 >> 9u;
                        uint value476 = value472 * value473 + value471 >> 9u;
                        float3 value477 = g_randomAxis
                            ? float3(asfloat(value474 + 0x3f800000u) - 1.0, asfloat(value475 + 0x3f800000u) - 1.0,
                            asfloat(value476 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value478 = (value465.y ^ value465.y >> (value465.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value479 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value480 = (value478 ^ value478 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value481 = (value480 ^ value480 >> (value480 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum279 = asfloat(((value481 ^ value481 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum279);
                        uint3 value482 = f32tof16(dot(value477, value477) < 1e-07 ? 0.5 : normalize(value477) * 0.5
                            + 0.5);
                        uint2 value483 = value482.xy << uint2(17u, 6u);

                        g_particles.Store2(value457 + g_fieldOffsets[0].w,
                            uint2(((value483.y & 0x1ffc00u & 0x1fffffu) | (value483.x & 0xffe00000u))
                            + (value482.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value479.x, value479.y, sum279))));
                    }

                    float4 value484;

                    if (condition9)
                    {
                        g_particles.Store3(value457 + g_fieldOffsets[2].z, asuint(value261));

                        float product210 = float(asuint(value260) >> 24u) * g_colorModifier.x;
                        float2 product211 = float2(asuint(value260) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value484 = g_injectAlbedoColor
                            ? float4(product210 * 0.003921569, product211 * 0.003921569, float(asuint(value260) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value484 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value457 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct7), asuint(dotProduct8), asuint(dotProduct9)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value484 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value403, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value485 = uint4(value484 * 255.0);

                        g_particles.Store(value457 + g_fieldOffsets[2].w, (value485.w & 255u)
                            | (((value485.x << 24) | ((((value485.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value485.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value486 = f32tof16(normalize(float3(product206, product205, product207)) * 0.5 + 0.5);
                        uint2 value487 = value486.xy << uint2(17u, 6u);

                        g_particles.Store(value457 + g_fieldOffsets[3].z,
                            ((value487.y & 0x1ffc00u & 0x1fffffu) | (value487.x & 0xffe00000u))
                            + (value486.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform uint AllowTinySpawn, uniform int DirectionModes,
    uniform bool LocalSpaceParticles, uniform int PositioningModes, uniform bool StickToTerrain)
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

            float2 product = g_emitterSizeModifier.xy * g_coneParams1.xy;
            float value16 = max(product.x, 0.0);
            float product1 = abs(product.y) * 0.017453292;
            float ratio = sin(product1) / cos(product1);
            float product2 = value16 * ratio;
            float3 sum = g_epicenterOffsetModifier + g_coneParams0.xyz;
            uint value17 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value18 = (value17 ^ value17 >> (value17 >> 28u) + 4u) * 0x108ef2d9u;
            uint value19 = value18 ^ value18 >> 22u;
            float sum1 = asfloat((value19 >> 9u) + 0x3f800000u) - 1.0;
            uint value20 = value19 * 0x2c9277b5u + 0xac564b05u;
            uint value21 = (value20 ^ value20 >> (value20 >> 28u) + 4u) * 0x108ef2d9u;
            uint value22 = value21 ^ value21 >> 22u;
            uint value23 = value22 * 0x2c9277b5u + 0xac564b05u;
            uint value24 = (value23 ^ value23 >> (value23 >> 28u) + 4u) * 0x108ef2d9u;
            uint value25 = value24 ^ value24 >> 22u;
            float sum14, sum15, sum16;
            uint value48;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value39 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value40 = value39.y * value39.z + value39.x;
                uint value41 = value39.z * value40 + value39.y;
                uint value42 = value40 * value41 + value39.z;
                uint value43 = value41 >> 16u ^ value41;
                uint value44 = value42 >> 16u ^ value42;
                uint value45 = value43 * value44 + (value40 >> 16u ^ value40);
                uint value46 = value44 * value45 + value43;
                float sum8 = asfloat((value45 >> 9u) + 0x3f800000u) - 1.0;
                float sum9 = asfloat((value46 >> 9u) + 0x3f800000u) - 1.0;
                float sum10 = asfloat((value45 * value46 + value44 >> 9u) + 0x3f800000u) - 1.0;
                uint value47 = (value39.w ^ value39.w >> (value39.w >> 28u) + 4u) * 0x108ef2d9u;

                value48 = value47 ^ value47 >> 22u;

                uint2 value49 = (value48 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value50 = value49.x * value49.y + (value48 * 0x19660du + 0x3c6ef35fu);
                uint value51 = value49.y * value50 + value49.x;
                uint value52 = value50 * value51 + value49.y;
                uint value53 = value51 >> 16u ^ value51;
                uint value54 = value52 >> 16u ^ value52;
                uint value55 = value53 * value54 + (value50 >> 16u ^ value50);
                uint value56 = value54 * value55 + value53;
                float sum11 = asfloat((value55 >> 9u) + 0x3f800000u) - 1.5;
                float sum12 = asfloat((value56 >> 9u) + 0x3f800000u) - 1.5;
                float sum13 = asfloat((value55 * value56 + value54 >> 9u) + 0x3f800000u) - 1.5;

                sum14 = sum8 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum15 = sum9 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum16 = sum10 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum13 ? 1 : 0) + (sum13 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;
            }

            float product3, sum2, product6;
            uint value64, value26, value81, value63, value65, value80, value82;

            if (PositioningModes == 1)
            {
                product3 = value16 * sqrt(sum1);

                float ratio1 = product2 * product3 * sqrt(asfloat((value22 >> 9u) + 0x3f800000u) - 1.0) / value16;
                float product5 = (asfloat((value25 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                product6 = ratio1 * cos(product5);
                sum2 = ratio1 * sin(product5);

                uint value58 = value25 * 0x2c9277b5u + 0xac564b05u;
                uint value73 = (value58 ^ value58 >> (value58 >> 28u) + 4u) * 0x108ef2d9u;

                value26 = value73 ^ value73 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value57 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value59 = value57.x * value57.y + (value25 * 0x19660du + 0x3c6ef35fu);
                    uint value60 = value57.y * value59 + value57.x;
                    uint value61 = value59 * value60 + value57.y;
                    uint value62 = value60 >> 16u ^ value60;

                    value63 = value61 >> 16u ^ value61;
                    value64 = value62 * value63 + (value59 >> 16u ^ value59);
                    value65 = value63 * value64 + value62;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value75 = (value26 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value76 = value75.x * value75.y + (value26 * 0x19660du + 0x3c6ef35fu);
                        uint value77 = value75.y * value76 + value75.x;
                        uint value78 = value76 * value77 + value75.y;
                        uint value79 = value77 >> 16u ^ value77;

                        value80 = value78 >> 16u ^ value78;
                        value81 = value79 * value80 + (value76 >> 16u ^ value76);
                        value82 = value80 * value81 + value79;
                    }
                }
            }

            float product11, sum3;

            if (DirectionModes >= 11 || PositioningModes == 1)
            {
                product11 = value16 * 0.5;

                if (PositioningModes == 1)
                {
                    sum3 = product11 - product3;
                }
            }

            float product4, value32, value33, value34;

            if (DirectionModes == 11 || PositioningModes == 0)
            {
                product4 = value16 * value16;

                if (PositioningModes == 0)
                {
                    bool condition1 = product2 / (value16 * ratio + sqrt(product2 * product2 + product4)) >= sum1;

                    value26 = condition1 ? value25 : value19;

                    if (!condition1)
                    {
                        uint value27 = value26 * 0x2c9277b5u + 0xac564b05u;
                        uint value28 = (value27 ^ value27 >> (value27 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value29 = value28 ^ value28 >> 22u;
                        float product7 = value16 * sqrt(asfloat((value29 >> 9u) + 0x3f800000u) - 1.0);
                        float ratio2 = product2 * product7 / value16;
                        uint value30 = value29 * 0x2c9277b5u + 0xac564b05u;
                        uint value31 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;

                        value26 = value31 ^ value31 >> 22u;

                        float product8 = (asfloat((value26 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                        value32 = sum.x + ratio2 * cos(product8);
                        value33 = sum.y + (value16 * 0.5 - product7);
                        value34 = sum.z + sin(product8) * ratio2;
                    }
                    else
                    {
                        float product9 = sqrt(asfloat((value22 >> 9u) + 0x3f800000u) - 1.0) * product2;
                        float product10 = (asfloat((value25 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                        value32 = sum.x + product9 * cos(product10);
                        value33 = sum.y - value16 * 0.5;
                        value34 = sum.z + product9 * sin(product10);
                    }

                    if (DirectionModes >= 11)
                    {
                        product6 = value32 - sum.x;
                        sum2 = value34 - sum.z;
                        sum3 = value33 - sum.y;
                    }
                }
            }

            bool condition3;
            float sum4;
            float3 value37;

            if (DirectionModes >= 11)
            {
                sum4 = product11 + sum3;
                condition3 = (DirectionModes == 11 ? 0.1 : 0.001) >= sum4;

                if (DirectionModes == 12)
                {
                    float value35 = dot(float2(product6, sum2), float2(product6, sum2));
                    bool condition2 = value35 < 1e-07;
                    float2 value36 = normalize(float2(product6, sum2));
                    float sum6 = sum4 - product2 * (condition2 ? 0.0 : 0.0);
                    float2 product12 = -product2 * (condition2 ? 0.0 : value36);
                    float sum5 = product12.x + product6;
                    float sum7 = product12.y + sum2;

                    value37 = dot(float3(sum5, sum6, sum7), float3(sum5, sum6, sum7)) < 1e-07 ? -0.0
                        : -normalize(float3(sum5, sum6, sum7));
                }
            }

            if (PositioningModes == 1)
            {
                value32 = sum.x + product6;
                value33 = sum.y + sum3;
                value34 = sum.z + sum2;
            }

            uint value74 = value26 * 0x2c9277b5u + 0xac564b05u;
            uint value83 = (value74 ^ value74 >> (value74 >> 28u) + 4u) * 0x108ef2d9u;
            uint value84 = value83 ^ value83 >> 22u;
            uint value86 = value84 * 0x2c9277b5u + 0xac564b05u;
            uint value93 = (value86 ^ value86 >> (value86 >> 28u) + 4u) * 0x108ef2d9u;
            uint value94 = value93 ^ value93 >> 22u;
            uint value160 = value94 * 0x2c9277b5u + 0xac564b05u;
            uint value161 = (value160 ^ value160 >> (value160 >> 28u) + 4u) * 0x108ef2d9u;
            uint value162 = value161 ^ value161 >> 22u;
            uint value163;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value163 = g_syncVelocityAndInertia ? value26 : value84;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value163 = g_syncVelocityAndInertia ? value94 : value162;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value163 = g_syncVelocityAndInertia ? value84 : value94;
            }
            else
            {
                value163 = g_syncVelocityAndInertia ? value25 : value26;
            }

            uint value164 = value163 * 0x2c9277b5u + 0xac564b05u;
            uint value165 = (value164 ^ value164 >> (value164 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product90 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value165 ^ value165 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;

            if (DirectionModes == 12)
            {
                product6 = value37.x;
            }

            float product16, sum19, sum22, product14, product17, product15, sum17, sum18, product13, sum20, sum21;
            float3 direction, direction1;
            uint value91;

            if (DirectionModes >= 11)
            {
                product13 = condition3 ? 0.0 : product6;

                float value38;

                if (DirectionModes == 11)
                {
                    value38 = sum2 * -1.0;
                }
                else
                {
                    value38 = value37.y;
                }

                product14 = condition3 ? 0.0 : value38;

                if (DirectionModes == 11)
                {
                    product15 = product13 * product4;
                    product16 = (condition3 ? -1.0 : sum4) * product4;
                    product17 = product14 * (product2 * -product2);
                    direction = normalize(float3(product15, product16, product17));
                }
            }
            else
            {
                uint value72;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    uint2 value66 = (value26 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value67 = value66.x * value66.y + (value26 * 0x19660du + 0x3c6ef35fu);
                    uint value68 = value66.y * value67 + value66.x;
                    uint value69 = value67 * value68 + value66.y;
                    uint value70 = value68 >> 16u ^ value68;
                    uint value71 = value69 >> 16u ^ value69;

                    value64 = value70 * value71 + (value67 >> 16u ^ value67);
                    value65 = value71 * value64 + value70;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value85 = (value84 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value87 = value85.x * value85.y + (value84 * 0x19660du + 0x3c6ef35fu);
                        uint value88 = value85.y * value87 + value85.x;
                        uint value89 = value87 * value88 + value85.y;
                        uint value90 = value88 >> 16u ^ value88;

                        value91 = value89 >> 16u ^ value89;
                        value81 = value90 * value91 + (value87 >> 16u ^ value87);
                        value82 = value91 * value81 + value90;
                    }

                    value72 = value64 * value65 + value71;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    value72 = value64 * value65 + value63;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    sum17 = asfloat((value64 >> 9u) + 0x3f800000u) - 1.0;
                    sum18 = asfloat((value65 >> 9u) + 0x3f800000u) - 1.0;
                    sum19 = asfloat((value72 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum20 = sum17 * 2.0 - 1.0;
                        sum21 = sum18 * 2.0 - 1.0;
                        sum22 = sum19 * 2.0 - 1.0;
                        direction1 = normalize(float3(sum20, sum21, sum22));
                    }
                }
            }

            float sum26, value95, sum27, sum28;
            float3 direction2;
            uint index1;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                uint value166 = value162 * 0x2c9277b5u + 0xac564b05u;
                uint value167 = (value166 ^ value166 >> (value166 >> 28u) + 4u) * 0x108ef2d9u;

                index1 = value167 ^ value167 >> 22u;

                uint value92;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    value92 = value81 * value82 + value91;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value92 = value81 * value82 + value80;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    float sum23 = asfloat((value81 >> 9u) + 0x3f800000u) - 1.5;
                    float sum24 = asfloat((value82 >> 9u) + 0x3f800000u) - 1.5;
                    float sum25 = asfloat((value92 >> 9u) + 0x3f800000u) - 1.5;

                    sum26 = sum17 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum23 ? 1 : 0) + (sum23 < 0.0 ? -1 : 0)) + sum14;
                    sum27 = sum18 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum15;
                    sum28 = sum19 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum25 ? 1 : 0) + (sum25 < 0.0 ? -1 : 0)) + sum16;

                    if (DirectionModes == 1)
                    {
                        float sum29 = value32 - sum26;
                        float sum30 = value33 - sum27;
                        float sum31 = value34 - sum28;

                        direction2 = normalize(float3(sum29, sum30, sum31));
                        value95 = dot(float3(sum29, sum30, sum31), float3(sum29, sum30, sum31));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value95 = dot(float3(sum20, sum21, sum22), float3(sum20, sum21, sum22));
                }
            }

            if (DirectionModes == 11)
            {
                value95 = dot(float3(product15, product16, product17), float3(product15, product16, product17));
            }

            float value97;
            float2 value98;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                condition3 = value95 < 1e-07;

                float2 value96;

                if (DirectionModes == 1)
                {
                    value96 = direction2.xy;
                }
                else if (DirectionModes == 3)
                {
                    value96 = direction1.xy;
                }
                else
                {
                    value96 = direction.xy;
                }

                value98 = condition3 ? 0.0 : value96;

                if (DirectionModes == 1)
                {
                    value97 = direction2.z;
                }
                else if (DirectionModes == 3)
                {
                    value97 = direction1.z;
                }
                else
                {
                    value97 = direction.z;
                }
            }
            else if (DirectionModes == 12)
            {
                value97 = value37.z;
            }

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                product13 = value98.x;
                product14 = value98.y;
            }

            float product18;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                product18 = condition3 ? 0.0 : value97;
            }

            float value148;

            if (g_asymmetryEnabled)
            {
                float value145, value147, value146;
                uint value122, value104, value121, value106, value105;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value99 = value2 * 0x19660du + 0x3c6ef35fu;
                    uint value100 = value99.y * value99.z + value99.x;
                    uint value101 = value99.z * value100 + value99.y;
                    uint value102 = value100 * value101 + value99.z;
                    uint value103 = value101 >> 16u ^ value101;

                    value104 = value102 >> 16u ^ value102;
                    value105 = value103 * value104 + (value100 >> 16u ^ value100);
                    value106 = value104 * value105 + value103;
                }
                else
                {
                    uint value115;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value107 = value48 * 0x2c9277b5u + 0xac564b05u;
                        uint value108 = (value107 ^ value107 >> (value107 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value109 = value108 ^ value108 >> 22u;
                        uint2 value110 = (value109 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value111 = value110.x * value110.y + (value109 * 0x19660du + 0x3c6ef35fu);
                        uint value112 = value110.y * value111 + value110.x;
                        uint value113 = value111 * value112 + value110.y;
                        uint value114 = value112 >> 16u ^ value112;

                        value115 = value113 >> 16u ^ value113;
                        value105 = value114 * value115 + (value111 >> 16u ^ value111);
                        value106 = value115 * value105 + value114;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        value145 = value98.x;
                    }
                    else if (DirectionModes == 12)
                    {
                        value145 = product13;
                    }
                    else if (DirectionModes == 5)
                    {
                        value145 = -sum26;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        value146 = value98.y;
                    }
                    else if (DirectionModes == 12)
                    {
                        value146 = product14;
                    }
                    else if (DirectionModes == 5)
                    {
                        value146 = -sum27;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value147 = product18;
                    }
                    else if (DirectionModes == 5)
                    {
                        value147 = -sum28;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value116 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value117 = value116.y * value116.z + value116.x;
                        uint value118 = value116.z * value117 + value116.y;
                        uint value119 = value117 * value118 + value116.z;
                        uint value120 = value118 >> 16u ^ value118;

                        value121 = value119 >> 16u ^ value119;
                        value122 = value120 * value121 + (value117 >> 16u ^ value117);
                        value106 = value121 * value122 + value120;
                    }
                    else
                    {
                        value122 = value105 * value106 + value115;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value122 = value105 * value106 + value104;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value105 = value122 * value106 + value121;
                }

                float product19 = g_noiseParameters1.x * (asfloat((value122 >> 9u) + 0x3f800000u) - 1.0);
                float sum32 = g_noiseParameters1.x * (asfloat((value106 >> 9u) + 0x3f800000u) - 1.0) + value33;
                float product20 = g_noiseParameters1.x * (asfloat((value105 >> 9u) + 0x3f800000u) - 1.0);
                float value123;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value123 = product19;
                }
                else
                {
                    value123 = product20;
                    product20 = product19;
                }

                float sum33 = value123 + value32;
                float sum34 = product20 + value34;
                float value124 = 1.0;
                float value125 = 0.0;
                float value127 = 0.0;
                float value129 = g_noiseParameters0.y;
                int index = 0;
                float value128 = 0.0;
                float value126 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product21 = sum33 * value129;
                    float product22 = sum32 * value129;
                    float product23 = sum34 * value129;
                    float product24 = sum33 * value129;
                    float product25 = sum32 * value129;
                    float product26 = sum34 * value129;
                    float sum36, sum40, product53, product36, sum45, sum77, product57, sum117, product84, product86,
                        sum120, product88, sum72, sum73, sum104, sum106, sum108, sum74, sum76, sum111, sum114, sum81,
                        sum78, sum119, product35, product83, product56, sum79, product85, sum122, product55, product82,
                        product54, sum65, product87, sum121, sum68, sum70;
                    float3 sum80, sum123;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value130 = floor(product21);
                        float value131 = floor(product22);
                        float value132 = floor(product23);
                        float sum35 = product24 - value130;

                        sum36 = product25 - value131;
                        sum81 = product26 - value132;

                        float sum82 = sum81 - 1.0;
                        float sum83 = value130 - floor(value130 * 0.014492754) * 69.0;
                        float sum84 = value131 - floor(value131 * 0.014492754) * 69.0;
                        float sum85 = value132 - floor(value132 * 0.014492754) * 69.0;
                        float sum86 = sum83 + 50.0;
                        float sum87 = sum84 + 161.0;
                        float sum88 = (67.5 >= sum83 ? 1.0 : 0.0) * (sum83 + 1.0) + 50.0;
                        float sum89 = (67.5 >= sum84 ? 1.0 : 0.0) * (sum84 + 1.0) + 161.0;
                        float product58 = sum86 * sum86;
                        float product59 = sum87 * sum87;
                        float product60 = sum88 * sum88;
                        float product61 = sum89 * sum89;
                        float product62 = product59 * product58;
                        float product63 = product59 * product60;
                        float product64 = product61 * product58;
                        float product65 = product61 * product60;
                        float3 ratio5 = rcp(sum85 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio6 = rcp((67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum90 = frac(ratio5 * product62) - 0.49999;
                        float3 sum91 = frac(ratio5 * product63) - 0.49999;
                        float3 sum92 = frac(ratio5 * product64) - 0.49999;
                        float3 sum93 = frac(ratio5 * product65) - 0.49999;
                        float3 sum94 = frac(ratio6 * product62) - 0.49999;
                        float3 sum95 = frac(ratio6 * product63) - 0.49999;
                        float3 sum96 = frac(ratio6 * product64) - 0.49999;
                        float3 sum97 = frac(ratio6 * product65) - 0.49999;
                        float2 product66 = sum90.xz * sum90.xz;
                        float2 product67 = sum91.xz * sum91.xz;
                        float2 product68 = sum92.xz * sum92.xz;
                        float2 product69 = sum93.xz * sum93.xz;
                        float2 product70 = sum94.xz * sum94.xz;
                        float2 product71 = sum95.xz * sum95.xz;
                        float2 product72 = sum96.xz * sum96.xz;
                        float2 product73 = sum97.xz * sum97.xz;
                        float3 product74 = sum90 * rsqrt(product66.y + (product66.x + sum90.y * sum90.y));
                        float3 product75 = sum91 * rsqrt(product67.y + (product67.x + sum91.y * sum91.y));
                        float3 product77 = sum93 * rsqrt(product69.y + (product69.x + sum93.y * sum93.y));
                        float3 product76 = sum92 * rsqrt(product68.y + (product68.x + sum92.y * sum92.y));
                        float3 product78 = sum94 * rsqrt(product70.y + (product70.x + sum94.y * sum94.y));
                        float3 product79 = sum95 * rsqrt(product71.y + (product71.x + sum95.y * sum95.y));
                        float3 product81 = sum97 * rsqrt(product73.y + (product73.x + sum97.y * sum97.y));
                        float3 product80 = sum96 * rsqrt(product72.y + (product72.x + sum96.y * sum96.y));
                        float sum98 = sum35 - 1.0;
                        float2 sum99 = sum36 + float2(0.0, -1.0);
                        float sum100 = sum81 * product74.z + (sum35 * product74.x + product74.y * sum99.x);
                        float sum101 = sum81 * product76.z + (sum35 * product76.x + product76.y * sum99.y);
                        float sum102 = sum82 * product78.z + (sum35 * product78.x + product78.y * sum99.x);
                        float sum103 = sum82 * product80.z + (sum35 * product80.x + product80.y * sum99.y);

                        sum104 = sum81 * product75.z + (sum98 * product75.x + product75.y * sum99.x) - sum100;

                        float3 sum105 = product75 - product74;

                        sum106 = sum101 - sum100;

                        float3 sum107 = product76 - product74;

                        sum108 = sum102 - sum100;

                        float3 sum109 = product78 - product74;
                        float3 sum110 = product77 - product76;

                        sum111 = sum81 * product77.z + (sum98 * product77.x + product77.y * sum99.y) - sum101 - sum104;

                        float3 sum112 = product79 - product78;
                        float sum113 = sum82 * product79.z + (sum98 * product79.x + product79.y * sum99.x) - sum102;

                        sum114 = sum113 - sum104;

                        float3 sum115 = sum112 - sum105;
                        float3 sum116 = product80 - product78;

                        sum117 = sum103 - sum102 - sum106;

                        float3 sum118 = product81 - product80 - sum112 - (sum110 - sum105);

                        sum119 = sum82 * product81.z + (sum98 * product81.x + product81.y * sum99.y) - sum103 - sum113
                            - sum111;
                        product82 = sum35 * sum35;
                        product83 = sum36 * sum36;
                        product84 = sum81 * sum81;
                        product85 = sum35 * product82 * (sum35 * (sum35 * 6.0 - 15.0) + 10.0);
                        product86 = sum36 * product83 * (sum36 * (sum36 * 6.0 - 15.0) + 10.0);
                        product87 = sum81 * product84 * (sum81 * (sum81 * 6.0 - 15.0) + 10.0);
                        sum120 = sum36 * 30.0 - 60.0;
                        sum121 = sum81 * 30.0 - 60.0;
                        sum122 = sum35 * (sum35 * 30.0 - 60.0) + 30.0;
                        sum123 = product87 * (product85 * (product86 * sum118 + sum115) + sum109)
                            + (product86 * lerp(sum107, sum116, product87)
                            + (product85 * lerp(sum105, sum110, product86) + product74));
                        product88 = sum119 * product85;
                    }
                    else
                    {
                        float value133 = floor(product24);
                        float sum37 = value133 - floor(value133 * 0.014492754) * 69.0;
                        float sum38 = sum37 + 50.0;
                        float sum39 = (67.5 >= sum37 ? 1.0 : 0.0) * (sum37 + 1.0) + 50.0;
                        float product27 = sum38 * sum38;
                        float product28 = sum39 * sum39;
                        float value134 = floor(product25);

                        sum40 = product22 - value134;

                        float sum41 = value134 - floor(value134 * 0.014492754) * 69.0;
                        float sum42 = sum41 + 161.0;
                        float sum43 = (67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0) + 161.0;
                        float product29 = sum42 * sum42;
                        float product30 = sum43 * sum43;
                        float product31 = product29 * product27;
                        float product32 = product29 * product28;
                        float product33 = product30 * product27;
                        float product34 = product30 * product28;
                        float2 sum44 = sum40 + float2(0.0, -1.0);

                        product35 = sum40 * sum40;
                        product36 = sum40 * product35 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                        sum45 = sum40 * 30.0 - 60.0;

                        float value135 = floor(product26);
                        float sum46 = product23 - value135;
                        float sum47 = sum46 - 1.0;
                        float sum48 = value135 - floor(value135 * 0.014492754) * 69.0;
                        float3 ratio3 = rcp(sum48 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio4 = rcp((67.5 >= sum48 ? 1.0 : 0.0) * (sum48 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum49 = frac(ratio3 * product31) - 0.49999;
                        float3 sum50 = frac(ratio3 * product32) - 0.49999;
                        float3 sum51 = frac(ratio3 * product33) - 0.49999;
                        float3 sum52 = frac(ratio3 * product34) - 0.49999;
                        float3 sum53 = frac(ratio4 * product31) - 0.49999;
                        float3 sum54 = frac(ratio4 * product32) - 0.49999;
                        float3 sum55 = frac(ratio4 * product33) - 0.49999;
                        float3 sum56 = frac(ratio4 * product34) - 0.49999;
                        float2 product37 = sum49.xz * sum49.xz;
                        float2 product38 = sum50.xz * sum50.xz;
                        float2 product39 = sum51.xz * sum51.xz;
                        float2 product40 = sum52.xz * sum52.xz;
                        float2 product41 = sum53.xz * sum53.xz;
                        float2 product42 = sum54.xz * sum54.xz;
                        float2 product43 = sum55.xz * sum55.xz;
                        float2 product44 = sum56.xz * sum56.xz;
                        float3 product45 = sum49 * rsqrt(product37.y + (product37.x + sum49.y * sum49.y));
                        float3 product46 = sum50 * rsqrt(product38.y + (product38.x + sum50.y * sum50.y));
                        float3 product48 = sum52 * rsqrt(product40.y + (product40.x + sum52.y * sum52.y));
                        float3 product47 = sum51 * rsqrt(product39.y + (product39.x + sum51.y * sum51.y));
                        float3 product49 = sum53 * rsqrt(product41.y + (product41.x + sum53.y * sum53.y));
                        float3 product50 = sum54 * rsqrt(product42.y + (product42.x + sum54.y * sum54.y));
                        float3 product52 = sum56 * rsqrt(product44.y + (product44.x + sum56.y * sum56.y));
                        float3 product51 = sum55 * rsqrt(product43.y + (product43.x + sum55.y * sum55.y));
                        float3 sum57 = product46 - product45;
                        float3 sum58 = product47 - product45;
                        float3 sum59 = product49 - product45;
                        float3 sum60 = product48 - product47;
                        float3 sum61 = product50 - product49;
                        float3 sum62 = sum61 - sum57;
                        float3 sum63 = product51 - product49;
                        float3 sum64 = product52 - product51 - sum61 - (sum60 - sum57);

                        product53 = sum46 * sum46;
                        product54 = sum46 * product53 * (sum46 * (sum46 * 6.0 - 15.0) + 10.0);
                        sum65 = sum46 * (sum46 * 30.0 - 60.0) + 30.0;

                        float sum66 = product21 - value133;
                        float sum67 = sum66 - 1.0;

                        sum68 = sum46 * product45.z + (sum66 * product45.x + product45.y * sum44.x);

                        float sum69 = sum46 * product47.z + (sum66 * product47.x + product47.y * sum44.y);

                        sum70 = sum47 * product49.z + (sum66 * product49.x + product49.y * sum44.x);

                        float sum71 = sum47 * product51.z + (sum66 * product51.x + product51.y * sum44.y);

                        sum72 = sum46 * product46.z + (sum67 * product46.x + product46.y * sum44.x) - sum68;
                        sum73 = sum69 - sum68;
                        sum74 = sum46 * product48.z + (sum67 * product48.x + product48.y * sum44.y) - sum69 - sum72;

                        float sum75 = sum47 * product50.z + (sum67 * product50.x + product50.y * sum44.x) - sum70;

                        sum76 = sum75 - sum72;
                        sum77 = sum71 - sum70 - sum73;
                        sum78 = sum47 * product52.z + (sum67 * product52.x + product52.y * sum44.y) - sum71 - sum75
                            - sum74;
                        product55 = sum66 * sum66;
                        product56 = sum66 * product55 * (sum66 * (sum66 * 6.0 - 15.0) + 10.0);
                        sum79 = sum66 * (sum66 * 30.0 - 60.0) + 30.0;
                        sum80 = product54 * (product56 * (product36 * sum64 + sum62) + sum59)
                            + (product36 * lerp(sum58, sum63, product54)
                            + (product56 * lerp(sum57, sum60, product36) + product45));
                        product57 = sum78 * product56;
                    }

                    float value136;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value136 = sum123.x + dot(float4(sum104, sum111 * product86, product87 * sum114, product87
                            * (sum119 * product86)), (sum122 * product82).xxxx);
                    }
                    else
                    {
                        value136 = sum80.x + dot(float4(sum72, sum74 * product36, product54 * sum76, product54
                            * (sum78 * product36)), (sum79 * product55).xxxx);
                    }

                    float value137;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value137 = dot(float4(sum106, sum111 * product85, product87 * sum117, product87 * product88),
                            ((sum36 * sum120 + 30.0) * product83).xxxx) + sum123.y;
                    }
                    else
                    {
                        value137 = dot(float4(sum73, sum74 * product56, product54 * sum77, product54 * product57),
                            ((sum40 * sum45 + 30.0) * product35).xxxx) + sum80.y;
                    }

                    float value138;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value138 = dot(float4(sum108, product85 * sum114, product86 * sum117, product86 * product88),
                            ((sum81 * sum121 + 30.0) * product84).xxxx) + sum123.z;
                    }
                    else
                    {
                        value138 = dot(float4(sum70 - sum68, product56 * sum76, product36 * sum77, product36
                            * product57), (sum65 * product53).xxxx) + sum80.z;
                    }

                    value125 += value124;
                    value127 += value124 * value137 * 1.1547005;
                    value129 *= g_noiseParameters0.w;
                    index += 1;
                    value128 += value124 * value138 * 1.1547005;
                    value126 += value124 * value136 * 1.1547005;
                    value124 *= g_noiseParameters0.z;
                }

                float ratio7 = value126 / value125;
                float value139;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value139 = g_asymmetryInfluence.y;
                }
                else
                {
                    value139 = ratio7;
                }

                float value140;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value140 = ratio7;
                }
                else
                {
                    value140 = g_asymmetryInfluence.y;
                }

                float ratio8 = value127 / value125;
                float value141;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value141 = g_asymmetryInfluence.y;
                }
                else
                {
                    value141 = ratio8;
                }

                float value142;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value142 = ratio8;
                }
                else
                {
                    value142 = g_asymmetryInfluence.y;
                }

                float ratio9 = value128 / value125;
                float value143;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value143 = g_asymmetryInfluence.y;
                }
                else
                {
                    value143 = ratio9;
                }

                float value144;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value144 = ratio9;
                }
                else
                {
                    value144 = g_asymmetryInfluence.y;
                }

                product13 = ratio7 * value139;
                product14 = ratio8 * value141;
                product18 = ratio9 * value143;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product13 += value145;
                    product14 += value146;
                    product18 += value147;
                }

                value148 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio7, ratio8, ratio9)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value32 += value140 * product13 * g_asymmetryInfluence.x + ratio7 * g_noiseParameters1.z;
                value33 += value142 * product14 * g_asymmetryInfluence.x + ratio8 * g_noiseParameters1.z;
                value34 += value144 * product18 * g_asymmetryInfluence.x + ratio9 * g_noiseParameters1.z;
            }
            else
            {
                value148 = 1.0;

                if (DirectionModes == 0)
                {
                    product14 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product14 = -sum27;
                }

                if (DirectionModes == 0)
                {
                    product18 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product18 = -sum28;
                }

                if (DirectionModes == 0)
                {
                    product13 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product13 = -sum26;
                }
            }

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value94 = value26;
            }

            float transformed1, sum125;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum125 = transformed1 - sum27;
                }
            }

            float2 transformed;
            float3 value153;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum124 = transformed.x - sum26;
                    float sum129 = transformed.y - sum28;

                    value153 = dot(float3(sum124, sum125, sum129), float3(sum124, sum125, sum129)) < 1e-07 ? 0.0
                        : normalize(float3(sum124, sum125, sum129));
                }
            }

            uint value170, value171;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value168 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value169 = (value168 ^ value168 >> (value168 >> 28u) + 4u) * 0x108ef2d9u;

                value170 = value169 ^ value169 >> 22u;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    uint value173 = value170 * 0x2c9277b5u + 0xac564b05u;
                    uint value174 = (value173 ^ value173 >> (value173 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value174 ^ value174 >> 22u;
                }
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                value171 = index1;
            }

            uint value172;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value171 = value170;
            }
            else
            {
                if (DirectionModes != 3 && (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 5 || DirectionModes == 6 || PositioningModes == 1))
                {
                    value171 = value162;
                }
                else
                {
                    value172 = value162;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value172 = value170;
                }
            }

            uint value175;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value172 = index1;
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value172 = value94;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value175 = value84;
            }

            uint value176;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value175 = value94;
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value175 = value26;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value175 = index1;
                value176 = index1;
            }

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || PositioningModes == 1)
            {
                value176 = value171;
            }

            float sum130 = asfloat((value175 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX = asfloat((value171 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX1;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || PositioningModes == 1)
            {
                particleCurvesX1 = sum130;
            }
            else
            {
                particleCurvesX1 = particleCurvesX;
                particleCurvesX = sum130;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended2 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX1);

            if (g_useEmitterSpeedCurve)
            {
                blended2 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product91 = value148 * blended2;

            if (g_useLifetimeCurve)
            {
                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended3 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX);

            if (g_useEmitterLifetimeCurve)
            {
                blended3 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float blended1, product89, value152, value157, blended;
            float2 sum128;
            float3 value156;
            float4 atlasTilesHMSample;

            if (DirectionModes == 4)
            {
                float2 sum126 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value149 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum126 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum127 = sum126 * g_atlasDescHM.grid.xy - value149;
                float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                    float4((value149 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value150 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                float value151 = floor(atlasIndirectHMSample.x - value150 / g_atlasDescHM.grid.z);

                blended = lerp((value151 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                    ((value151 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                    sum127.x);
                blended1 = lerp((value150 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                    ((value150 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                    sum127.y);
                atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                    float2(blended, blended1));
                sum128 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                product89 = sum128.x * -1.0;
                value152 = rsqrt(dot(float3(-sum128.x, 1.0, sum128.y), float3(product89, 1.0, sum128.y)));
            }
            else
            {
                float value154;
                float3 transformed2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    transformed2 = mul(float3(product13, product14, product18), (float3x3)g_emitterModel);
                    value154 = dot(transformed2, transformed2);
                }
                else if (DirectionModes == 2)
                {
                    value154 = dot(value153, value153);
                }
                else
                {
                    value154 = dot(float3(-sum26, -sum27, -sum28), float3(-sum26, -sum27, -sum28));
                }

                float3 value155;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value155 = normalize(transformed2);
                }
                else if (DirectionModes == 2)
                {
                    value155 = normalize(value153).zyx;
                }
                else
                {
                    value155 = normalize(float3(-sum26, -sum27, -sum28)).yzx;
                }

                value156 = value154 < 1e-07 ? 0.0 : value155;
                value157 = value156.x;
            }

            float value158;

            if (DirectionModes == 4)
            {
                value157 = value152 * sum128.y;
            }
            else
            {
                value158 = value156.y;
            }

            float value159;

            if (DirectionModes == 4)
            {
                value158 = value152 * 1.0;
            }
            else
            {
                value159 = value156.z;
            }

            if (DirectionModes == 4)
            {
                value159 = value152 * product89;
            }

            float product92 = value157 * product91;
            float product93 = value158 * product91;
            float value177;

            if (DirectionModes != 6)
            {
                value177 = product93;
            }
            else
            {
                value177 = product92;
            }

            float sum131 = value177 + product90.y;
            float product94 = value159 * product91;
            float value178;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value178 = product92;
            }
            else
            {
                value178 = product94;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product94 = product92;
                }
                else
                {
                    product94 = product93;
                }
            }

            float sum132 = value178 + product90.x;
            float sum133 = product94 + product90.z;
            float dotProduct = dot(float3(sum132, sum131, sum133), float3(sum132, sum131, sum133));

            if (0.5 < g_survivability.z)
            {
                uint value179 = value176 * 0x2c9277b5u + 0xac564b05u;
                uint value180 = (value179 ^ value179 >> (value179 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value180 ^ value180 >> 22u;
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
                        transformed = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).xz;
                    }

                    float3 value184 = g_continuousPosition ? (asfloat((value172 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum138 = transformed + value184.xz;
                    uint value185 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value186 = deadListValue * g_particleStride;
                    uint3 value187 = value186 + g_fieldOffsets[0].xyz;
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

                    bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value188;

                    if (DirectionModes == 3 && PositioningModes == 1
                        || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value188 = g_syncVelocityAndSize ? value26 : value162;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value188 = g_syncVelocityAndSize ? value94 : value170;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value188 = g_syncVelocityAndSize ? value84 : index1;
                    }
                    else
                    {
                        value188 = g_syncVelocityAndSize ? value25 : value94;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum134 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value181 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum134 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum135 = sum134 * g_atlasDescHM.grid.xy - value181;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value181 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value182 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value183 = floor(atlasIndirectHMSample1.x - value182 / g_atlasDescHM.grid.z);
                            float sum136 = value182 + 1.0;
                            float product95 = (value183 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product96 = (value182 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum137 = (value183 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product95, (sum137 - 0.5) * g_atlasDescHM.tex.x, sum135.x),
                                lerp(product96, (sum136 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum135.y)), 0.0, 0.0)).x;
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
                        transformed1 = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).y;
                    }

                    float sum139 = transformed1 + value184.y;

                    g_particles.Store3(value187.x, uint3(asuint(sum138.x), asuint(sum139), asuint(sum138.y)));
                    g_particles.Store3(value187.z, uint3(asuint(sum132), asuint(sum131), asuint(sum133)));
                    g_particles.Store(value187.y, (value185 << 20)
                        | (uint(min(float(value185) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value189 = uint(g_behaviourFields[index3].w);
                        bool condition5 = value189 == g_fieldOffsets[1].z;
                        uint value190 = (condition4 && condition5 ? value188 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value191 = (value190 ^ value190 >> (value190 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value191 ^ value191 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value186 + value189,
                            asuint((condition5 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value192 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value193 = (value192 ^ value192 >> (value192 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value193 ^ value193 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value186 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value195 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value194 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value196 = value195.x * value195.y + value194.x;
                        uint value197 = value195.y * value196 + value195.x;
                        uint value198 = value196 * value197 + value195.y;
                        uint value199 = value197 >> 16u ^ value197;
                        uint value200 = value198 >> 16u ^ value198;
                        uint value201 = value199 * value200 + (value196 >> 16u ^ value196);
                        uint value202 = value200 * value201 + value199;
                        uint value203 = value201 >> 9u;
                        uint value204 = value202 >> 9u;
                        uint value205 = value201 * value202 + value200 >> 9u;
                        float3 value206 = g_randomAxis
                            ? float3(asfloat(value203 + 0x3f800000u) - 1.0, asfloat(value204 + 0x3f800000u) - 1.0,
                            asfloat(value205 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value207 = (value194.y ^ value194.y >> (value194.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value208 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value209 = (value207 ^ value207 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value210 = (value209 ^ value209 >> (value209 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum140 = asfloat(((value210 ^ value210 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum140);
                        uint3 value211 = f32tof16(dot(value206, value206) < 1e-07 ? 0.5 : normalize(value206) * 0.5
                            + 0.5);
                        uint2 value212 = value211.xy << uint2(17u, 6u);

                        g_particles.Store2(value186 + g_fieldOffsets[0].w,
                            uint2(((value212.y & 0x1ffc00u & 0x1fffffu) | (value212.x & 0xffe00000u))
                            + (value211.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value208.x, value208.y, sum140))));
                    }

                    float4 value213;

                    if (condition)
                    {
                        g_particles.Store3(value186 + g_fieldOffsets[2].z, asuint(value15));

                        float product97 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product98 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value213 = g_injectAlbedoColor
                            ? float4(product97 * 0.003921569, product98 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value213 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value186 + g_fieldOffsets[3].y,
                            uint3(asuint(sum138.x), asuint(sum139), asuint(sum138.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value213 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value214 = uint4(value213 * 255.0);

                        g_particles.Store(value186 + g_fieldOffsets[2].w, (value214.w & 255u)
                            | (((value214.x << 24) | ((((value214.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value214.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value215 = f32tof16(normalize(float3(sum132, sum131, sum133)) * 0.5 + 0.5);
                        uint2 value216 = value215.xy << uint2(17u, 6u);

                        g_particles.Store(value186 + g_fieldOffsets[3].z,
                            ((value216.y & 0x1ffc00u & 0x1fffffu) | (value216.x & 0xffe00000u))
                            + (value215.z >> 5u & 1023u));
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
                    transformed = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).xz;
                }

                float3 value220 = g_continuousPosition ? (asfloat((value172 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum145 = transformed + value220.xz;
                uint value221 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value222 = deadListValue * g_particleStride;
                uint3 value223 = value222 + g_fieldOffsets[0].xyz;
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

                bool condition6 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value224;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value224 = g_syncVelocityAndSize ? value25 : value94;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value224 = g_syncVelocityAndSize ? value94 : value172;
                }
                else
                {
                    value224 = g_syncVelocityAndSize ? value84 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum141 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value217 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum141 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum142 = sum141 * g_atlasDescHM.grid.xy - value217;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value217 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value218 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value219 = floor(atlasIndirectHMSample2.x - value218 / g_atlasDescHM.grid.z);
                        float sum143 = value218 + 1.0;
                        float product99 = (value219 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product100 = (value218 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum144 = (value219 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product99, (sum144 - 0.5) * g_atlasDescHM.tex.x, sum142.x),
                            lerp(product100, (sum143 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum142.y)), 0.0, 0.0)).x;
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
                    transformed1 = mul(float4(float3(value32, value33, value34), 1.0), g_emitterModel).y;
                }

                float sum146 = transformed1 + value220.y;

                g_particles.Store3(value223.x, uint3(asuint(sum145.x), asuint(sum146), asuint(sum145.y)));
                g_particles.Store3(value223.z, uint3(asuint(sum132), asuint(sum131), asuint(sum133)));
                g_particles.Store(value223.y, (value221 << 20)
                    | (uint(min(float(value221) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index1 = value170;
                }
                else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index1 = value162;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value225 = uint(g_behaviourFields[index4].w);
                    bool condition7 = value225 == g_fieldOffsets[1].z;
                    uint value226 = (condition6 && condition7 ? value224 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value227 = (value226 ^ value226 >> (value226 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value227 ^ value227 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value222 + value225,
                        asuint((condition7 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value228 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value229 = (value228 ^ value228 >> (value228 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value229 ^ value229 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value222 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value231 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value230 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value232 = value231.x * value231.y + value230.x;
                    uint value233 = value231.y * value232 + value231.x;
                    uint value234 = value232 * value233 + value231.y;
                    uint value235 = value233 >> 16u ^ value233;
                    uint value236 = value234 >> 16u ^ value234;
                    uint value237 = value235 * value236 + (value232 >> 16u ^ value232);
                    uint value238 = value236 * value237 + value235;
                    uint value239 = value237 >> 9u;
                    uint value240 = value238 >> 9u;
                    uint value241 = value237 * value238 + value236 >> 9u;
                    float3 value242 = g_randomAxis
                        ? float3(asfloat(value239 + 0x3f800000u) - 1.0, asfloat(value240 + 0x3f800000u) - 1.0,
                        asfloat(value241 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value243 = (value230.y ^ value230.y >> (value230.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value244 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value245 = (value243 ^ value243 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value246 = (value245 ^ value245 >> (value245 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum147 = asfloat(((value246 ^ value246 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum147);
                    uint3 value247 = f32tof16(dot(value242, value242) < 1e-07 ? 0.5 : normalize(value242) * 0.5 + 0.5);
                    uint2 value248 = value247.xy << uint2(17u, 6u);

                    g_particles.Store2(value222 + g_fieldOffsets[0].w,
                        uint2(((value248.y & 0x1ffc00u & 0x1fffffu) | (value248.x & 0xffe00000u))
                        + (value247.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value244.x, value244.y, sum147))));
                }

                float4 value249;

                if (condition)
                {
                    g_particles.Store3(value222 + g_fieldOffsets[2].z, asuint(value15));

                    float product101 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product102 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value249 = g_injectAlbedoColor
                        ? float4(product101 * 0.003921569, product102 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value249 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value222 + g_fieldOffsets[3].y,
                        uint3(asuint(sum145.x), asuint(sum146), asuint(sum145.y)));
                }

                if (g_useEmitterGradient)
                {
                    value249 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value250 = uint4(value249 * 255.0);

                    g_particles.Store(value222 + g_fieldOffsets[2].w, (value250.w & 255u)
                        | (((value250.x << 24) | ((((value250.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value250.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value251 = f32tof16(normalize(float3(sum132, sum131, sum133)) * 0.5 + 0.5);
                    uint2 value252 = value251.xy << uint2(17u, 6u);

                    g_particles.Store(value222 + g_fieldOffsets[3].z,
                        ((value252.y & 0x1ffc00u & 0x1fffffu) | (value252.x & 0xffe00000u))
                        + (value251.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value253 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value253, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value253, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value254 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value256 = (value254 ^ value254 >> (value254 >> 28u) + 4u) * 0x108ef2d9u;
            uint value257 = ((value256 ^ value256 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value258 = (value257 ^ value257 >> (value257 >> 28u) + 4u) * 0x108ef2d9u;
            uint value259 = value258 ^ value258 >> 22u;
            bool condition8 = g_fieldOffsets[2].z != 0u;
            float value267;
            float3 value268;

            if (condition8)
            {
                uint value260 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value261 = uint(float(uint(g_particleTime)) * 10024.0 + float(value259)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value262 = (value261 ^ value261 >> (value261 >> 28u) + 4u) * 0x108ef2d9u;
                uint value263 = value262 >> 22u;
                uint value264 = uint(float(value260) * (asfloat(((value262 ^ value263) >> 9u) + 0x3f800000u) - 1.0));
                uint value265 = value259 * 0x2c9277b5u + 0xac564b05u;
                uint value266 = (value265 ^ value265 >> (value265 >> 28u) + 4u) * 0x108ef2d9u;

                value259 = value266 ^ value266 >> 22u;
                value267 = g_meshSamplesStatic[value264].normal.w;
                value268 = mul(float4(g_meshSamplesStatic[value264].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value267 = 0.0;
                value268 = 0.0;
            }

            float2 product103 = g_emitterSizeModifier.xy * g_coneParams1.xy;
            float value269 = max(product103.x, 0.0);
            float product104 = abs(product103.y) * 0.017453292;
            float ratio10 = sin(product104) / cos(product104);
            float product105 = value269 * ratio10;
            float3 sum148 = g_epicenterOffsetModifier + g_coneParams0.xyz;
            uint value270 = value259 * 0x2c9277b5u + 0xac564b05u;
            uint value271 = (value270 ^ value270 >> (value270 >> 28u) + 4u) * 0x108ef2d9u;
            uint value272 = value271 ^ value271 >> 22u;
            float sum149 = asfloat((value272 >> 9u) + 0x3f800000u) - 1.0;
            uint value273 = value272 * 0x2c9277b5u + 0xac564b05u;
            uint value274 = (value273 ^ value273 >> (value273 >> 28u) + 4u) * 0x108ef2d9u;
            uint value275 = value274 ^ value274 >> 22u;
            uint value276 = value275 * 0x2c9277b5u + 0xac564b05u;
            uint value277 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;
            uint value278 = value277 ^ value277 >> 22u;
            float sum162, sum163, sum164;
            uint value301;
            uint3 value255;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value255 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value292 = value255.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value293 = value292.y * value292.z + value292.x;
                uint value294 = value292.z * value293 + value292.y;
                uint value295 = value293 * value294 + value292.z;
                uint value296 = value294 >> 16u ^ value294;
                uint value297 = value295 >> 16u ^ value295;
                uint value298 = value296 * value297 + (value293 >> 16u ^ value293);
                uint value299 = value297 * value298 + value296;
                float sum156 = asfloat((value298 >> 9u) + 0x3f800000u) - 1.0;
                float sum157 = asfloat((value299 >> 9u) + 0x3f800000u) - 1.0;
                float sum158 = asfloat((value298 * value299 + value297 >> 9u) + 0x3f800000u) - 1.0;
                uint value300 = (value292.w ^ value292.w >> (value292.w >> 28u) + 4u) * 0x108ef2d9u;

                value301 = value300 ^ value300 >> 22u;

                uint2 value302 = (value301 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value303 = value302.x * value302.y + (value301 * 0x19660du + 0x3c6ef35fu);
                uint value304 = value302.y * value303 + value302.x;
                uint value305 = value303 * value304 + value302.y;
                uint value306 = value304 >> 16u ^ value304;
                uint value307 = value305 >> 16u ^ value305;
                uint value308 = value306 * value307 + (value303 >> 16u ^ value303);
                uint value309 = value307 * value308 + value306;
                float sum159 = asfloat((value308 >> 9u) + 0x3f800000u) - 1.5;
                float sum160 = asfloat((value309 >> 9u) + 0x3f800000u) - 1.5;
                float sum161 = asfloat((value308 * value309 + value307 >> 9u) + 0x3f800000u) - 1.5;

                sum162 = sum156 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum159 ? 1 : 0) + (sum159 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum163 = sum157 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum160 ? 1 : 0) + (sum160 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum164 = sum158 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum161 ? 1 : 0) + (sum161 < 0.0 ? -1 : 0)) + g_directionParams0.z;
            }

            float product106, sum150, product109;
            uint value317, value279, value334, value316, value318, value333, value335;

            if (PositioningModes == 1)
            {
                product106 = value269 * sqrt(sum149);

                float ratio11 = product105 * product106 * sqrt(asfloat((value275 >> 9u) + 0x3f800000u) - 1.0)
                    / value269;
                float product108 = (asfloat((value278 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                product109 = ratio11 * cos(product108);
                sum150 = ratio11 * sin(product108);

                uint value311 = value278 * 0x2c9277b5u + 0xac564b05u;
                uint value326 = (value311 ^ value311 >> (value311 >> 28u) + 4u) * 0x108ef2d9u;

                value279 = value326 ^ value326 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value310 = (value278 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value312 = value310.x * value310.y + (value278 * 0x19660du + 0x3c6ef35fu);
                    uint value313 = value310.y * value312 + value310.x;
                    uint value314 = value312 * value313 + value310.y;
                    uint value315 = value313 >> 16u ^ value313;

                    value316 = value314 >> 16u ^ value314;
                    value317 = value315 * value316 + (value312 >> 16u ^ value312);
                    value318 = value316 * value317 + value315;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value328 = (value279 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value329 = value328.x * value328.y + (value279 * 0x19660du + 0x3c6ef35fu);
                        uint value330 = value328.y * value329 + value328.x;
                        uint value331 = value329 * value330 + value328.y;
                        uint value332 = value330 >> 16u ^ value330;

                        value333 = value331 >> 16u ^ value331;
                        value334 = value332 * value333 + (value329 >> 16u ^ value329);
                        value335 = value333 * value334 + value332;
                    }
                }
            }

            float product114, sum151;

            if (DirectionModes >= 11 || PositioningModes == 1)
            {
                product114 = value269 * 0.5;

                if (PositioningModes == 1)
                {
                    sum151 = product114 - product106;
                }
            }

            float product107, value285, value286, value287;

            if (DirectionModes == 11 || PositioningModes == 0)
            {
                product107 = value269 * value269;

                if (PositioningModes == 0)
                {
                    bool condition9 = product105
                        / (value269 * ratio10 + sqrt(product105 * product105 + product107)) >= sum149;

                    value279 = condition9 ? value278 : value272;

                    if (!condition9)
                    {
                        uint value280 = value279 * 0x2c9277b5u + 0xac564b05u;
                        uint value281 = (value280 ^ value280 >> (value280 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value282 = value281 ^ value281 >> 22u;
                        float product110 = value269 * sqrt(asfloat((value282 >> 9u) + 0x3f800000u) - 1.0);
                        float ratio12 = product105 * product110 / value269;
                        uint value283 = value282 * 0x2c9277b5u + 0xac564b05u;
                        uint value284 = (value283 ^ value283 >> (value283 >> 28u) + 4u) * 0x108ef2d9u;

                        value279 = value284 ^ value284 >> 22u;

                        float product111 = (asfloat((value279 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                        value285 = sum148.x + ratio12 * cos(product111);
                        value286 = sum148.y + (value269 * 0.5 - product110);
                        value287 = sum148.z + sin(product111) * ratio12;
                    }
                    else
                    {
                        float product112 = sqrt(asfloat((value275 >> 9u) + 0x3f800000u) - 1.0) * product105;
                        float product113 = (asfloat((value278 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;

                        value285 = sum148.x + product112 * cos(product113);
                        value286 = sum148.y - value269 * 0.5;
                        value287 = sum148.z + product112 * sin(product113);
                    }

                    if (DirectionModes >= 11)
                    {
                        product109 = value285 - sum148.x;
                        sum150 = value287 - sum148.z;
                        sum151 = value286 - sum148.y;
                    }
                }
            }

            bool condition11;
            float sum152;
            float3 value290;

            if (DirectionModes >= 11)
            {
                sum152 = product114 + sum151;
                condition11 = (DirectionModes == 11 ? 0.1 : 0.001) >= sum152;

                if (DirectionModes == 12)
                {
                    float value288 = dot(float2(product109, sum150), float2(product109, sum150));
                    bool condition10 = value288 < 1e-07;
                    float2 value289 = normalize(float2(product109, sum150));
                    float sum154 = sum152 - product105 * (condition10 ? 0.0 : 0.0);
                    float2 product115 = -product105 * (condition10 ? 0.0 : value289);
                    float sum153 = product115.x + product109;
                    float sum155 = product115.y + sum150;

                    value290 = dot(float3(sum153, sum154, sum155), float3(sum153, sum154, sum155)) < 1e-07 ? -0.0
                        : -normalize(float3(sum153, sum154, sum155));
                }
            }

            if (PositioningModes == 1)
            {
                value285 = sum148.x + product109;
                value286 = sum148.y + sum151;
                value287 = sum148.z + sum150;
            }

            uint value327 = value279 * 0x2c9277b5u + 0xac564b05u;
            uint value336 = (value327 ^ value327 >> (value327 >> 28u) + 4u) * 0x108ef2d9u;
            uint value337 = value336 ^ value336 >> 22u;
            uint value339 = value337 * 0x2c9277b5u + 0xac564b05u;
            uint value346 = (value339 ^ value339 >> (value339 >> 28u) + 4u) * 0x108ef2d9u;
            uint value347 = value346 ^ value346 >> 22u;
            uint value413 = value347 * 0x2c9277b5u + 0xac564b05u;
            uint value414 = (value413 ^ value413 >> (value413 >> 28u) + 4u) * 0x108ef2d9u;
            uint value415 = value414 ^ value414 >> 22u;
            uint value416;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value416 = g_syncVelocityAndInertia ? value279 : value337;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value416 = g_syncVelocityAndInertia ? value347 : value415;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value416 = g_syncVelocityAndInertia ? value337 : value347;
            }
            else
            {
                value416 = g_syncVelocityAndInertia ? value278 : value279;
            }

            uint value417 = value416 * 0x2c9277b5u + 0xac564b05u;
            uint value418 = (value417 ^ value417 >> (value417 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product193 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value418 ^ value418 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;

            if (DirectionModes == 12)
            {
                product109 = value290.x;
            }

            float product119, sum165, sum168, product116, product118, product120, sum166, sum167, product117, sum169,
                sum170;
            float3 direction3, direction4;
            uint value344;

            if (DirectionModes >= 11)
            {
                product116 = condition11 ? 0.0 : product109;

                float value291;

                if (DirectionModes == 11)
                {
                    value291 = sum150 * -1.0;
                }
                else
                {
                    value291 = value290.y;
                }

                product117 = condition11 ? 0.0 : value291;

                if (DirectionModes == 11)
                {
                    product118 = product116 * product107;
                    product119 = (condition11 ? -1.0 : sum152) * product107;
                    product120 = product117 * (product105 * -product105);
                    direction3 = normalize(float3(product118, product119, product120));
                }
            }
            else
            {
                uint value325;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    uint2 value319 = (value279 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value320 = value319.x * value319.y + (value279 * 0x19660du + 0x3c6ef35fu);
                    uint value321 = value319.y * value320 + value319.x;
                    uint value322 = value320 * value321 + value319.y;
                    uint value323 = value321 >> 16u ^ value321;
                    uint value324 = value322 >> 16u ^ value322;

                    value317 = value323 * value324 + (value320 >> 16u ^ value320);
                    value318 = value324 * value317 + value323;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value338 = (value337 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value340 = value338.x * value338.y + (value337 * 0x19660du + 0x3c6ef35fu);
                        uint value341 = value338.y * value340 + value338.x;
                        uint value342 = value340 * value341 + value338.y;
                        uint value343 = value341 >> 16u ^ value341;

                        value344 = value342 >> 16u ^ value342;
                        value334 = value343 * value344 + (value340 >> 16u ^ value340);
                        value335 = value344 * value334 + value343;
                    }

                    value325 = value317 * value318 + value324;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    value325 = value317 * value318 + value316;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    sum165 = asfloat((value317 >> 9u) + 0x3f800000u) - 1.0;
                    sum166 = asfloat((value318 >> 9u) + 0x3f800000u) - 1.0;
                    sum167 = asfloat((value325 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum168 = sum165 * 2.0 - 1.0;
                        sum169 = sum166 * 2.0 - 1.0;
                        sum170 = sum167 * 2.0 - 1.0;
                        direction4 = normalize(float3(sum168, sum169, sum170));
                    }
                }
            }

            float sum174, value348, sum175, sum176;
            float3 direction5;
            uint index6;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                uint value419 = value415 * 0x2c9277b5u + 0xac564b05u;
                uint value420 = (value419 ^ value419 >> (value419 >> 28u) + 4u) * 0x108ef2d9u;

                index6 = value420 ^ value420 >> 22u;

                uint value345;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    value345 = value334 * value335 + value344;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value345 = value334 * value335 + value333;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    float sum171 = asfloat((value334 >> 9u) + 0x3f800000u) - 1.5;
                    float sum172 = asfloat((value335 >> 9u) + 0x3f800000u) - 1.5;
                    float sum173 = asfloat((value345 >> 9u) + 0x3f800000u) - 1.5;

                    sum174 = sum165 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum171 ? 1 : 0) + (sum171 < 0.0 ? -1 : 0)) + sum162;
                    sum175 = sum166 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum172 ? 1 : 0) + (sum172 < 0.0 ? -1 : 0)) + sum163;
                    sum176 = sum167 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum173 ? 1 : 0) + (sum173 < 0.0 ? -1 : 0)) + sum164;

                    if (DirectionModes == 1)
                    {
                        float sum177 = value285 - sum174;
                        float sum178 = value286 - sum175;
                        float sum179 = value287 - sum176;

                        direction5 = normalize(float3(sum177, sum178, sum179));
                        value348 = dot(float3(sum177, sum178, sum179), float3(sum177, sum178, sum179));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value348 = dot(float3(sum168, sum169, sum170), float3(sum168, sum169, sum170));
                }
            }

            if (DirectionModes == 11)
            {
                value348 = dot(float3(product118, product119, product120), float3(product118, product119, product120));
            }

            float value350;
            float2 value351;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                condition11 = value348 < 1e-07;

                float2 value349;

                if (DirectionModes == 1)
                {
                    value349 = direction5.xy;
                }
                else if (DirectionModes == 3)
                {
                    value349 = direction4.xy;
                }
                else
                {
                    value349 = direction3.xy;
                }

                value351 = condition11 ? 0.0 : value349;

                if (DirectionModes == 1)
                {
                    value350 = direction5.z;
                }
                else if (DirectionModes == 3)
                {
                    value350 = direction4.z;
                }
                else
                {
                    value350 = direction3.z;
                }
            }
            else if (DirectionModes == 12)
            {
                value350 = value290.z;
            }

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                product116 = value351.x;
                product117 = value351.y;
            }

            float product121;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                product121 = condition11 ? 0.0 : value350;
            }

            float value401;

            if (g_asymmetryEnabled)
            {
                float value398, value400, value399;
                uint value375, value357, value374, value359, value358;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value352 = value255 * 0x19660du + 0x3c6ef35fu;
                    uint value353 = value352.y * value352.z + value352.x;
                    uint value354 = value352.z * value353 + value352.y;
                    uint value355 = value353 * value354 + value352.z;
                    uint value356 = value354 >> 16u ^ value354;

                    value357 = value355 >> 16u ^ value355;
                    value358 = value356 * value357 + (value353 >> 16u ^ value353);
                    value359 = value357 * value358 + value356;
                }
                else
                {
                    uint value368;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value360 = value301 * 0x2c9277b5u + 0xac564b05u;
                        uint value361 = (value360 ^ value360 >> (value360 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value362 = value361 ^ value361 >> 22u;
                        uint2 value363 = (value362 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value364 = value363.x * value363.y + (value362 * 0x19660du + 0x3c6ef35fu);
                        uint value365 = value363.y * value364 + value363.x;
                        uint value366 = value364 * value365 + value363.y;
                        uint value367 = value365 >> 16u ^ value365;

                        value368 = value366 >> 16u ^ value366;
                        value358 = value367 * value368 + (value364 >> 16u ^ value364);
                        value359 = value368 * value358 + value367;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        value398 = value351.x;
                    }
                    else if (DirectionModes == 12)
                    {
                        value398 = product116;
                    }
                    else if (DirectionModes == 5)
                    {
                        value398 = -sum174;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                    {
                        value399 = value351.y;
                    }
                    else if (DirectionModes == 12)
                    {
                        value399 = product117;
                    }
                    else if (DirectionModes == 5)
                    {
                        value399 = -sum175;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value400 = product121;
                    }
                    else if (DirectionModes == 5)
                    {
                        value400 = -sum176;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value369 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value370 = value369.y * value369.z + value369.x;
                        uint value371 = value369.z * value370 + value369.y;
                        uint value372 = value370 * value371 + value369.z;
                        uint value373 = value371 >> 16u ^ value371;

                        value374 = value372 >> 16u ^ value372;
                        value375 = value373 * value374 + (value370 >> 16u ^ value370);
                        value359 = value374 * value375 + value373;
                    }
                    else
                    {
                        value375 = value358 * value359 + value368;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value375 = value358 * value359 + value357;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value358 = value375 * value359 + value374;
                }

                float product122 = g_noiseParameters1.x * (asfloat((value375 >> 9u) + 0x3f800000u) - 1.0);
                float sum180 = g_noiseParameters1.x * (asfloat((value359 >> 9u) + 0x3f800000u) - 1.0) + value286;
                float product123 = g_noiseParameters1.x * (asfloat((value358 >> 9u) + 0x3f800000u) - 1.0);
                float value376;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value376 = product122;
                }
                else
                {
                    value376 = product123;
                    product123 = product122;
                }

                float sum181 = value376 + value285;
                float sum182 = product123 + value287;
                float value377 = 1.0;
                float value378 = 0.0;
                float value379 = 0.0;
                float value382 = g_noiseParameters0.y;
                int index5 = 0;
                float value380 = 0.0;
                float value381 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product124 = sum181 * value382;
                    float product125 = sum180 * value382;
                    float product126 = sum182 * value382;
                    float product127 = sum181 * value382;
                    float product128 = sum180 * value382;
                    float product129 = sum182 * value382;
                    float sum184, sum188, product138, product139, sum193, sum216, sum218, sum225, product160, sum265,
                        product186, product189, sum268, product191, sum220, sum221, sum252, sum254, sum256, sum222,
                        sum224, sum259, sum262, sum226, sum267, product158, product185, product159, sum227, product188,
                        sum270, sum229, product156, product187, product157, sum213, product190, sum269;
                    float3 sum228, sum271;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value383 = floor(product124);
                        float value384 = floor(product125);
                        float value385 = floor(product126);
                        float sum183 = product127 - value383;

                        sum184 = product128 - value384;
                        sum229 = product129 - value385;

                        float sum230 = sum229 - 1.0;
                        float sum231 = value383 - floor(value383 * 0.014492754) * 69.0;
                        float sum232 = value384 - floor(value384 * 0.014492754) * 69.0;
                        float sum233 = value385 - floor(value385 * 0.014492754) * 69.0;
                        float sum234 = sum231 + 50.0;
                        float sum235 = sum232 + 161.0;
                        float sum236 = (67.5 >= sum231 ? 1.0 : 0.0) * (sum231 + 1.0) + 50.0;
                        float sum237 = (67.5 >= sum232 ? 1.0 : 0.0) * (sum232 + 1.0) + 161.0;
                        float product161 = sum234 * sum234;
                        float product162 = sum235 * sum235;
                        float product163 = sum236 * sum236;
                        float product164 = sum237 * sum237;
                        float product165 = product162 * product161;
                        float product166 = product162 * product163;
                        float product167 = product164 * product161;
                        float product168 = product164 * product163;
                        float3 ratio15 = rcp(sum233 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio16 = rcp((67.5 >= sum233 ? 1.0 : 0.0) * (sum233 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum238 = frac(ratio15 * product165) - 0.49999;
                        float3 sum239 = frac(ratio15 * product166) - 0.49999;
                        float3 sum240 = frac(ratio15 * product167) - 0.49999;
                        float3 sum241 = frac(ratio15 * product168) - 0.49999;
                        float3 sum242 = frac(ratio16 * product165) - 0.49999;
                        float3 sum243 = frac(ratio16 * product166) - 0.49999;
                        float3 sum244 = frac(ratio16 * product167) - 0.49999;
                        float3 sum245 = frac(ratio16 * product168) - 0.49999;
                        float2 product169 = sum238.xz * sum238.xz;
                        float2 product170 = sum239.xz * sum239.xz;
                        float2 product171 = sum240.xz * sum240.xz;
                        float2 product172 = sum241.xz * sum241.xz;
                        float2 product173 = sum242.xz * sum242.xz;
                        float2 product174 = sum243.xz * sum243.xz;
                        float2 product175 = sum244.xz * sum244.xz;
                        float2 product176 = sum245.xz * sum245.xz;
                        float3 product177 = sum238 * rsqrt(product169.y + (product169.x + sum238.y * sum238.y));
                        float3 product178 = sum239 * rsqrt(product170.y + (product170.x + sum239.y * sum239.y));
                        float3 product180 = sum241 * rsqrt(product172.y + (product172.x + sum241.y * sum241.y));
                        float3 product179 = sum240 * rsqrt(product171.y + (product171.x + sum240.y * sum240.y));
                        float3 product181 = sum242 * rsqrt(product173.y + (product173.x + sum242.y * sum242.y));
                        float3 product182 = sum243 * rsqrt(product174.y + (product174.x + sum243.y * sum243.y));
                        float3 product184 = sum245 * rsqrt(product176.y + (product176.x + sum245.y * sum245.y));
                        float3 product183 = sum244 * rsqrt(product175.y + (product175.x + sum244.y * sum244.y));
                        float sum246 = sum183 - 1.0;
                        float2 sum247 = sum184 + float2(0.0, -1.0);
                        float sum248 = sum229 * product177.z + (sum183 * product177.x + product177.y * sum247.x);
                        float sum249 = sum229 * product179.z + (sum183 * product179.x + product179.y * sum247.y);
                        float sum250 = sum230 * product181.z + (sum183 * product181.x + product181.y * sum247.x);
                        float sum251 = sum230 * product183.z + (sum183 * product183.x + product183.y * sum247.y);

                        sum252 = sum229 * product178.z + (sum246 * product178.x + product178.y * sum247.x) - sum248;

                        float3 sum253 = product178 - product177;

                        sum254 = sum249 - sum248;

                        float3 sum255 = product179 - product177;

                        sum256 = sum250 - sum248;

                        float3 sum257 = product181 - product177;
                        float3 sum258 = product180 - product179;

                        sum259 = sum229 * product180.z + (sum246 * product180.x + product180.y * sum247.y) - sum249
                            - sum252;

                        float3 sum260 = product182 - product181;
                        float sum261 = sum230 * product182.z + (sum246 * product182.x + product182.y * sum247.x)
                            - sum250;

                        sum262 = sum261 - sum252;

                        float3 sum263 = sum260 - sum253;
                        float3 sum264 = product183 - product181;

                        sum265 = sum251 - sum250 - sum254;

                        float3 sum266 = product184 - product183 - sum260 - (sum258 - sum253);

                        sum267 = sum230 * product184.z + (sum246 * product184.x + product184.y * sum247.y) - sum251
                            - sum261 - sum259;
                        product185 = sum183 * sum183;
                        product186 = sum184 * sum184;
                        product187 = sum229 * sum229;
                        product188 = sum183 * product185 * (sum183 * (sum183 * 6.0 - 15.0) + 10.0);
                        product189 = sum184 * product186 * (sum184 * (sum184 * 6.0 - 15.0) + 10.0);
                        product190 = sum229 * product187 * (sum229 * (sum229 * 6.0 - 15.0) + 10.0);
                        sum268 = sum184 * 30.0 - 60.0;
                        sum269 = sum229 * 30.0 - 60.0;
                        sum270 = sum183 * (sum183 * 30.0 - 60.0) + 30.0;
                        sum271 = product190 * (product188 * (product189 * sum266 + sum263) + sum257)
                            + (product189 * lerp(sum255, sum264, product190)
                            + (product188 * lerp(sum253, sum258, product189) + product177));
                        product191 = sum267 * product188;
                    }
                    else
                    {
                        float value386 = floor(product127);
                        float sum185 = value386 - floor(value386 * 0.014492754) * 69.0;
                        float sum186 = sum185 + 50.0;
                        float sum187 = (67.5 >= sum185 ? 1.0 : 0.0) * (sum185 + 1.0) + 50.0;
                        float product130 = sum186 * sum186;
                        float product131 = sum187 * sum187;
                        float value387 = floor(product128);

                        sum188 = product125 - value387;

                        float sum189 = value387 - floor(value387 * 0.014492754) * 69.0;
                        float sum190 = sum189 + 161.0;
                        float sum191 = (67.5 >= sum189 ? 1.0 : 0.0) * (sum189 + 1.0) + 161.0;
                        float product132 = sum190 * sum190;
                        float product133 = sum191 * sum191;
                        float product134 = product132 * product130;
                        float product135 = product132 * product131;
                        float product136 = product133 * product130;
                        float product137 = product133 * product131;
                        float2 sum192 = sum188 + float2(0.0, -1.0);

                        product138 = sum188 * sum188;
                        product139 = sum188 * product138 * (sum188 * (sum188 * 6.0 - 15.0) + 10.0);
                        sum193 = sum188 * 30.0 - 60.0;

                        float value388 = floor(product129);
                        float sum194 = product126 - value388;
                        float sum195 = sum194 - 1.0;
                        float sum196 = value388 - floor(value388 * 0.014492754) * 69.0;
                        float3 ratio13 = rcp(sum196 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio14 = rcp((67.5 >= sum196 ? 1.0 : 0.0) * (sum196 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum197 = frac(ratio13 * product134) - 0.49999;
                        float3 sum198 = frac(ratio13 * product135) - 0.49999;
                        float3 sum199 = frac(ratio13 * product136) - 0.49999;
                        float3 sum200 = frac(ratio13 * product137) - 0.49999;
                        float3 sum201 = frac(ratio14 * product134) - 0.49999;
                        float3 sum202 = frac(ratio14 * product135) - 0.49999;
                        float3 sum203 = frac(ratio14 * product136) - 0.49999;
                        float3 sum204 = frac(ratio14 * product137) - 0.49999;
                        float2 product140 = sum197.xz * sum197.xz;
                        float2 product141 = sum198.xz * sum198.xz;
                        float2 product142 = sum199.xz * sum199.xz;
                        float2 product143 = sum200.xz * sum200.xz;
                        float2 product144 = sum201.xz * sum201.xz;
                        float2 product145 = sum202.xz * sum202.xz;
                        float2 product146 = sum203.xz * sum203.xz;
                        float2 product147 = sum204.xz * sum204.xz;
                        float3 product148 = sum197 * rsqrt(product140.y + (product140.x + sum197.y * sum197.y));
                        float3 product149 = sum198 * rsqrt(product141.y + (product141.x + sum198.y * sum198.y));
                        float3 product151 = sum200 * rsqrt(product143.y + (product143.x + sum200.y * sum200.y));
                        float3 product150 = sum199 * rsqrt(product142.y + (product142.x + sum199.y * sum199.y));
                        float3 product152 = sum201 * rsqrt(product144.y + (product144.x + sum201.y * sum201.y));
                        float3 product153 = sum202 * rsqrt(product145.y + (product145.x + sum202.y * sum202.y));
                        float3 product155 = sum204 * rsqrt(product147.y + (product147.x + sum204.y * sum204.y));
                        float3 product154 = sum203 * rsqrt(product146.y + (product146.x + sum203.y * sum203.y));
                        float3 sum205 = product149 - product148;
                        float3 sum206 = product150 - product148;
                        float3 sum207 = product152 - product148;
                        float3 sum208 = product151 - product150;
                        float3 sum209 = product153 - product152;
                        float3 sum210 = sum209 - sum205;
                        float3 sum211 = product154 - product152;
                        float3 sum212 = product155 - product154 - sum209 - (sum208 - sum205);

                        product156 = sum194 * sum194;
                        product157 = sum194 * product156 * (sum194 * (sum194 * 6.0 - 15.0) + 10.0);
                        sum213 = sum194 * (sum194 * 30.0 - 60.0) + 30.0;

                        float sum214 = product124 - value386;
                        float sum215 = sum214 - 1.0;

                        sum216 = sum194 * product148.z + (sum214 * product148.x + product148.y * sum192.x);

                        float sum217 = sum194 * product150.z + (sum214 * product150.x + product150.y * sum192.y);

                        sum218 = sum195 * product152.z + (sum214 * product152.x + product152.y * sum192.x);

                        float sum219 = sum195 * product154.z + (sum214 * product154.x + product154.y * sum192.y);

                        sum220 = sum194 * product149.z + (sum215 * product149.x + product149.y * sum192.x) - sum216;
                        sum221 = sum217 - sum216;
                        sum222 = sum194 * product151.z + (sum215 * product151.x + product151.y * sum192.y) - sum217
                            - sum220;

                        float sum223 = sum195 * product153.z + (sum215 * product153.x + product153.y * sum192.x)
                            - sum218;

                        sum224 = sum223 - sum220;
                        sum225 = sum219 - sum218 - sum221;
                        sum226 = sum195 * product155.z + (sum215 * product155.x + product155.y * sum192.y) - sum219
                            - sum223 - sum222;
                        product158 = sum214 * sum214;
                        product159 = sum214 * product158 * (sum214 * (sum214 * 6.0 - 15.0) + 10.0);
                        sum227 = sum214 * (sum214 * 30.0 - 60.0) + 30.0;
                        sum228 = product157 * (product159 * (product139 * sum212 + sum210) + sum207)
                            + (product139 * lerp(sum206, sum211, product157)
                            + (product159 * lerp(sum205, sum208, product139) + product148));
                        product160 = sum226 * product159;
                    }

                    float value389;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value389 = sum271.x + dot(float4(sum252, sum259 * product189, product190 * sum262, product190
                            * (sum267 * product189)), (sum270 * product185).xxxx);
                    }
                    else
                    {
                        value389 = sum228.x + dot(float4(sum220, sum222 * product139, product157 * sum224, product157
                            * (sum226 * product139)), (sum227 * product158).xxxx);
                    }

                    float value390;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value390 = dot(float4(sum254, sum259 * product188, product190 * sum265, product190
                            * product191), ((sum184 * sum268 + 30.0) * product186).xxxx) + sum271.y;
                    }
                    else
                    {
                        value390 = dot(float4(sum221, sum222 * product159, product157 * sum225, product157
                            * product160), ((sum188 * sum193 + 30.0) * product138).xxxx) + sum228.y;
                    }

                    float value391;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value391 = dot(float4(sum256, product188 * sum262, product189 * sum265, product189
                            * product191), ((sum229 * sum269 + 30.0) * product187).xxxx) + sum271.z;
                    }
                    else
                    {
                        value391 = dot(float4(sum218 - sum216, product159 * sum224, product139 * sum225, product139
                            * product160), (sum213 * product156).xxxx) + sum228.z;
                    }

                    value378 += value377;
                    value379 += value377 * value389 * 1.1547005;
                    value382 *= g_noiseParameters0.w;
                    index5 += 1;
                    value380 += value377 * value390 * 1.1547005;
                    value381 += value377 * value391 * 1.1547005;
                    value377 *= g_noiseParameters0.z;
                }

                float ratio17 = value379 / value378;
                float value392;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value392 = g_asymmetryInfluence.y;
                }
                else
                {
                    value392 = ratio17;
                }

                float value393;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value393 = ratio17;
                }
                else
                {
                    value393 = g_asymmetryInfluence.y;
                }

                float ratio18 = value380 / value378;
                float value394;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value394 = g_asymmetryInfluence.y;
                }
                else
                {
                    value394 = ratio18;
                }

                float value395;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value395 = ratio18;
                }
                else
                {
                    value395 = g_asymmetryInfluence.y;
                }

                float ratio19 = value381 / value378;
                float value396;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value396 = g_asymmetryInfluence.y;
                }
                else
                {
                    value396 = ratio19;
                }

                float value397;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value397 = ratio19;
                }
                else
                {
                    value397 = g_asymmetryInfluence.y;
                }

                product116 = ratio17 * value392;
                product117 = ratio18 * value394;
                product121 = ratio19 * value396;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product116 += value398;
                    product117 += value399;
                    product121 += value400;
                }

                value401 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio17, ratio18, ratio19)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value285 += value393 * product116 * g_asymmetryInfluence.x + ratio17 * g_noiseParameters1.z;
                value286 += value395 * product117 * g_asymmetryInfluence.x + ratio18 * g_noiseParameters1.z;
                value287 += value397 * product121 * g_asymmetryInfluence.x + ratio19 * g_noiseParameters1.z;
            }
            else
            {
                value401 = 1.0;

                if (DirectionModes == 0)
                {
                    product116 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product116 = -sum174;
                }

                if (DirectionModes == 0)
                {
                    product121 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product121 = -sum176;
                }

                if (DirectionModes == 0)
                {
                    product117 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product117 = -sum175;
                }
            }

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value347 = value279;
            }

            float transformed4, sum273;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum273 = transformed4 - sum175;
                }
            }

            float2 transformed3;
            float3 value406;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum272 = transformed3.x - sum174;
                    float sum277 = transformed3.y - sum176;

                    value406 = dot(float3(sum272, sum273, sum277), float3(sum272, sum273, sum277)) < 1e-07 ? 0.0
                        : normalize(float3(sum272, sum273, sum277));
                }
            }

            uint value423, value424;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value421 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value422 = (value421 ^ value421 >> (value421 >> 28u) + 4u) * 0x108ef2d9u;

                value423 = value422 ^ value422 >> 22u;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    uint value426 = value423 * 0x2c9277b5u + 0xac564b05u;
                    uint value427 = (value426 ^ value426 >> (value426 >> 28u) + 4u) * 0x108ef2d9u;

                    index6 = value427 ^ value427 >> 22u;
                }
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                value424 = index6;
            }

            uint value425;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value424 = value423;
            }
            else
            {
                if (DirectionModes != 3 && (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 5 || DirectionModes == 6 || PositioningModes == 1))
                {
                    value424 = value415;
                }
                else
                {
                    value425 = value415;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value425 = value423;
                }
            }

            uint value428;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value425 = index6;
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value425 = value347;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value428 = value337;
            }

            uint value429;

            if (DirectionModes == 3 && PositioningModes == 0
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value428 = value347;
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value428 = value279;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value428 = index6;
                value429 = index6;
            }

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || PositioningModes == 1)
            {
                value429 = value424;
            }

            float sum278 = asfloat((value428 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX6 = asfloat((value424 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX7;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || PositioningModes == 1)
            {
                particleCurvesX7 = sum278;
            }
            else
            {
                particleCurvesX7 = particleCurvesX6;
                particleCurvesX6 = sum278;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended11 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX7);

            if (g_useEmitterSpeedCurve)
            {
                blended11 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product194 = value401 * blended11;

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
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float blended10, product192, value405, value410, blended9;
            float2 sum276;
            float3 value409;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 4)
            {
                float2 sum274 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value402 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum274 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum275 = sum274 * g_atlasDescHM.grid.xy - value402;
                float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                    float4((value402 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value403 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                float value404 = floor(atlasIndirectHMSample3.x - value403 / g_atlasDescHM.grid.z);

                blended9 = lerp((value404 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                    ((value404 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                    sum275.x);
                blended10 = lerp((value403 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                    ((value403 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                    sum275.y);
                atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                    float2(blended9, blended10));
                sum276 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                product192 = sum276.x * -1.0;
                value405 = rsqrt(dot(float3(-sum276.x, 1.0, sum276.y), float3(product192, 1.0, sum276.y)));
            }
            else
            {
                float value407;
                float3 transformed5;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    transformed5 = mul(float3(product116, product117, product121), (float3x3)g_emitterModel);
                    value407 = dot(transformed5, transformed5);
                }
                else if (DirectionModes == 2)
                {
                    value407 = dot(value406, value406);
                }
                else
                {
                    value407 = dot(float3(-sum174, -sum175, -sum176), float3(-sum174, -sum175, -sum176));
                }

                float3 value408;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value408 = normalize(transformed5);
                }
                else if (DirectionModes == 2)
                {
                    value408 = normalize(value406).zyx;
                }
                else
                {
                    value408 = normalize(float3(-sum174, -sum175, -sum176)).yzx;
                }

                value409 = value407 < 1e-07 ? 0.0 : value408;
                value410 = value409.x;
            }

            float value411;

            if (DirectionModes == 4)
            {
                value410 = value405 * sum276.y;
            }
            else
            {
                value411 = value409.y;
            }

            float value412;

            if (DirectionModes == 4)
            {
                value411 = value405 * 1.0;
            }
            else
            {
                value412 = value409.z;
            }

            if (DirectionModes == 4)
            {
                value412 = value405 * product192;
            }

            float product195 = value410 * product194;
            float product196 = value411 * product194;
            float value430;

            if (DirectionModes != 6)
            {
                value430 = product196;
            }
            else
            {
                value430 = product195;
            }

            float sum279 = value430 + product193.y;
            float product197 = value412 * product194;
            float value431;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value431 = product195;
            }
            else
            {
                value431 = product197;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product197 = product195;
                }
                else
                {
                    product197 = product196;
                }
            }

            float sum280 = value431 + product193.x;
            float sum281 = product197 + product193.z;
            float dotProduct1 = dot(float3(sum280, sum279, sum281), float3(sum280, sum279, sum281));

            if (0.5 < g_survivability.z)
            {
                uint value432 = value429 * 0x2c9277b5u + 0xac564b05u;
                uint value433 = (value432 ^ value432 >> (value432 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value433 ^ value433 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value253, 1u, previous7);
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
                        transformed3 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).xz;
                    }

                    float3 value437 = g_continuousPosition ? (asfloat((value425 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum286 = transformed3 + value437.xz;
                    uint value438 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value439 = deadListValue1 * g_particleStride;
                    uint3 value440 = value439 + g_fieldOffsets[0].xyz;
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

                    bool condition12 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value441;

                    if (DirectionModes == 3 && PositioningModes == 1
                        || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value441 = g_syncVelocityAndSize ? value279 : value415;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value441 = g_syncVelocityAndSize ? value347 : value423;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value441 = g_syncVelocityAndSize ? value337 : index6;
                    }
                    else
                    {
                        value441 = g_syncVelocityAndSize ? value278 : value347;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum282 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value434 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum282 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum283 = sum282 * g_atlasDescHM.grid.xy - value434;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value434 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value435 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value436 = floor(atlasIndirectHMSample4.x - value435 / g_atlasDescHM.grid.z);
                            float sum284 = value435 + 1.0;
                            float product198 = (value436 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product199 = (value435 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum285 = (value436 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product198, (sum285 - 0.5) * g_atlasDescHM.tex.x, sum283.x),
                                lerp(product199, (sum284 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum283.y)), 0.0, 0.0)).x;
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
                        transformed4 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).y;
                    }

                    float sum287 = transformed4 + value437.y;

                    g_particles.Store3(value440.x, uint3(asuint(sum286.x), asuint(sum287), asuint(sum286.y)));
                    g_particles.Store3(value440.z, uint3(asuint(sum280), asuint(sum279), asuint(sum281)));
                    g_particles.Store(value440.y, (value438 << 20)
                        | (uint(min(float(value438) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value442 = uint(g_behaviourFields[index8].w);
                        bool condition13 = value442 == g_fieldOffsets[1].z;
                        uint value443 = (condition12 && condition13 ? value441 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value444 = (value443 ^ value443 >> (value443 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value444 ^ value444 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value439 + value442,
                            asuint((condition13 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value445 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value446 = (value445 ^ value445 >> (value445 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value446 ^ value446 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value439 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value448 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value447 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value449 = value448.x * value448.y + value447.x;
                        uint value450 = value448.y * value449 + value448.x;
                        uint value451 = value449 * value450 + value448.y;
                        uint value452 = value450 >> 16u ^ value450;
                        uint value453 = value451 >> 16u ^ value451;
                        uint value454 = value452 * value453 + (value449 >> 16u ^ value449);
                        uint value455 = value453 * value454 + value452;
                        uint value456 = value454 >> 9u;
                        uint value457 = value455 >> 9u;
                        uint value458 = value454 * value455 + value453 >> 9u;
                        float3 value459 = g_randomAxis
                            ? float3(asfloat(value456 + 0x3f800000u) - 1.0, asfloat(value457 + 0x3f800000u) - 1.0,
                            asfloat(value458 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value460 = (value447.y ^ value447.y >> (value447.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value461 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value462 = (value460 ^ value460 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value463 = (value462 ^ value462 >> (value462 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum288 = asfloat(((value463 ^ value463 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum288);
                        uint3 value464 = f32tof16(dot(value459, value459) < 1e-07 ? 0.5 : normalize(value459) * 0.5
                            + 0.5);
                        uint2 value465 = value464.xy << uint2(17u, 6u);

                        g_particles.Store2(value439 + g_fieldOffsets[0].w,
                            uint2(((value465.y & 0x1ffc00u & 0x1fffffu) | (value465.x & 0xffe00000u))
                            + (value464.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value461.x, value461.y, sum288))));
                    }

                    float4 value466;

                    if (condition8)
                    {
                        g_particles.Store3(value439 + g_fieldOffsets[2].z, asuint(value268));

                        float product200 = float(asuint(value267) >> 24u) * g_colorModifier.x;
                        float2 product201 = float2(asuint(value267) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value466 = g_injectAlbedoColor
                            ? float4(product200 * 0.003921569, product201 * 0.003921569, float(asuint(value267) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value466 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value439 + g_fieldOffsets[3].y,
                            uint3(asuint(sum286.x), asuint(sum287), asuint(sum286.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value466 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value467 = uint4(value466 * 255.0);

                        g_particles.Store(value439 + g_fieldOffsets[2].w, (value467.w & 255u)
                            | (((value467.x << 24) | ((((value467.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value467.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value468 = f32tof16(normalize(float3(sum280, sum279, sum281)) * 0.5 + 0.5);
                        uint2 value469 = value468.xy << uint2(17u, 6u);

                        g_particles.Store(value439 + g_fieldOffsets[3].z,
                            ((value469.y & 0x1ffc00u & 0x1fffffu) | (value469.x & 0xffe00000u))
                            + (value468.z >> 5u & 1023u));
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
                    transformed3 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).xz;
                }

                float3 value473 = g_continuousPosition ? (asfloat((value425 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum293 = transformed3 + value473.xz;
                uint value474 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value475 = deadListValue1 * g_particleStride;
                uint3 value476 = value475 + g_fieldOffsets[0].xyz;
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

                bool condition14 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value477;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value477 = g_syncVelocityAndSize ? value278 : value347;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value477 = g_syncVelocityAndSize ? value347 : value425;
                }
                else
                {
                    value477 = g_syncVelocityAndSize ? value337 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum289 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value470 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum289 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum290 = sum289 * g_atlasDescHM.grid.xy - value470;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value470 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value471 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value472 = floor(atlasIndirectHMSample5.x - value471 / g_atlasDescHM.grid.z);
                        float sum291 = value471 + 1.0;
                        float product202 = (value472 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product203 = (value471 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum292 = (value472 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product202, (sum292 - 0.5) * g_atlasDescHM.tex.x, sum290.x),
                            lerp(product203, (sum291 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum290.y)), 0.0, 0.0)).x;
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
                    transformed4 = mul(float4(float3(value285, value286, value287), 1.0), g_emitterModel).y;
                }

                float sum294 = transformed4 + value473.y;

                g_particles.Store3(value476.x, uint3(asuint(sum293.x), asuint(sum294), asuint(sum293.y)));
                g_particles.Store3(value476.z, uint3(asuint(sum280), asuint(sum279), asuint(sum281)));
                g_particles.Store(value476.y, (value474 << 20)
                    | (uint(min(float(value474) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index6 = value423;
                }
                else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index6 = value415;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value478 = uint(g_behaviourFields[index9].w);
                    bool condition15 = value478 == g_fieldOffsets[1].z;
                    uint value479 = (condition14 && condition15 ? value477 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value480 = (value479 ^ value479 >> (value479 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value480 ^ value480 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value475 + value478,
                        asuint((condition15 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value481 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value482 = (value481 ^ value481 >> (value481 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value482 ^ value482 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value475 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value484 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value483 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value485 = value484.x * value484.y + value483.x;
                    uint value486 = value484.y * value485 + value484.x;
                    uint value487 = value485 * value486 + value484.y;
                    uint value488 = value486 >> 16u ^ value486;
                    uint value489 = value487 >> 16u ^ value487;
                    uint value490 = value488 * value489 + (value485 >> 16u ^ value485);
                    uint value491 = value489 * value490 + value488;
                    uint value492 = value490 >> 9u;
                    uint value493 = value491 >> 9u;
                    uint value494 = value490 * value491 + value489 >> 9u;
                    float3 value495 = g_randomAxis
                        ? float3(asfloat(value492 + 0x3f800000u) - 1.0, asfloat(value493 + 0x3f800000u) - 1.0,
                        asfloat(value494 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value496 = (value483.y ^ value483.y >> (value483.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value497 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value498 = (value496 ^ value496 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value499 = (value498 ^ value498 >> (value498 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum295 = asfloat(((value499 ^ value499 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum295);
                    uint3 value500 = f32tof16(dot(value495, value495) < 1e-07 ? 0.5 : normalize(value495) * 0.5 + 0.5);
                    uint2 value501 = value500.xy << uint2(17u, 6u);

                    g_particles.Store2(value475 + g_fieldOffsets[0].w,
                        uint2(((value501.y & 0x1ffc00u & 0x1fffffu) | (value501.x & 0xffe00000u))
                        + (value500.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value497.x, value497.y, sum295))));
                }

                float4 value502;

                if (condition8)
                {
                    g_particles.Store3(value475 + g_fieldOffsets[2].z, asuint(value268));

                    float product204 = float(asuint(value267) >> 24u) * g_colorModifier.x;
                    float2 product205 = float2(asuint(value267) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value502 = g_injectAlbedoColor
                        ? float4(product204 * 0.003921569, product205 * 0.003921569, float(asuint(value267) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value502 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value475 + g_fieldOffsets[3].y,
                        uint3(asuint(sum293.x), asuint(sum294), asuint(sum293.y)));
                }

                if (g_useEmitterGradient)
                {
                    value502 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value503 = uint4(value502 * 255.0);

                    g_particles.Store(value475 + g_fieldOffsets[2].w, (value503.w & 255u)
                        | (((value503.x << 24) | ((((value503.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value503.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value504 = f32tof16(normalize(float3(sum280, sum279, sum281)) * 0.5 + 0.5);
                    uint2 value505 = value504.xy << uint2(17u, 6u);

                    g_particles.Store(value475 + g_fieldOffsets[3].z,
                        ((value505.y & 0x1ffc00u & 0x1fffffu) | (value505.x & 0xffe00000u))
                        + (value504.z >> 5u & 1023u));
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_allowTinySpawn, g_directionModes, g_positioningModes, g_stickToTerrain);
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_allowTinySpawn, g_directionModes, g_localSpaceParticles, g_positioningModes, g_stickToTerrain);
    }
}

