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
float4 g_cuboidParams0 < bool exposed = true; string groupName = "Cuboid parameters"; string xyzName = "Center"; >;
float4 g_cuboidParams1 < bool exposed = true; string groupName = "Cuboid parameters"; string xyzName = "Heights along axes"; > = float4(1.0, 1.0, 1.0, 0.0);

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
('Uniformly over cuboid', 0);
('Uniformly inside cuboid', 1);
"; > = 0 : [0, 1];
selection int g_directionModes < bool exposed = true; string groupName = "Initial direction mode"; string name = "Direction mode"; string desc = "Choose initial directions for particles trajectories"; string control = "ComboBox"; string values = "
('Don't move', 0);
('Move from epicenter (in local coordinates)', 1);
('Move from epicenter (in world coordinates)', 2);
('Move towards random position', 3);
('Move along terrain normal', 4);
('Move along surface normal', 11);
('Move up', 12);
('Move left', 13);
('Move forward', 14);
('Move from epicenter area (in local coordinates)', 5);
('Move from epicenter area (in world coordinates)', 6);
"; > = 0 : [0, 1, 2, 3, 4, 11, 12, 13, 14, 5, 6];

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

                float3 sum = g_epicenterOffsetModifier + g_cuboidParams0.xyz;
                float3 value18 = max(g_emitterSizeModifier * g_cuboidParams1.xyz, 0.0);
                uint value20 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value28 = (value20 ^ value20 >> (value20 >> 28u) + 4u) * 0x108ef2d9u;
                uint value29 = value28 ^ value28 >> 22u;
                uint value143 = groupID.x << 5u;
                uint value144 = value143 + 32u;
                float sum14, sum15, sum16;
                uint value58;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value49 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value50 = value49.y * value49.z + value49.x;
                    uint value51 = value49.z * value50 + value49.y;
                    uint value52 = value50 * value51 + value49.z;
                    uint value53 = value51 >> 16u ^ value51;
                    uint value54 = value52 >> 16u ^ value52;
                    uint value55 = value53 * value54 + (value50 >> 16u ^ value50);
                    uint value56 = value54 * value55 + value53;
                    float sum8 = asfloat((value55 >> 9u) + 0x3f800000u) - 1.0;
                    float sum9 = asfloat((value56 >> 9u) + 0x3f800000u) - 1.0;
                    float sum10 = asfloat((value55 * value56 + value54 >> 9u) + 0x3f800000u) - 1.0;
                    uint value57 = (value49.w ^ value49.w >> (value49.w >> 28u) + 4u) * 0x108ef2d9u;

                    value58 = value57 ^ value57 >> 22u;

                    uint2 value59 = (value58 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value60 = value59.x * value59.y + (value58 * 0x19660du + 0x3c6ef35fu);
                    uint value61 = value59.y * value60 + value59.x;
                    uint value62 = value60 * value61 + value59.y;
                    uint value63 = value61 >> 16u ^ value61;
                    uint value64 = value62 >> 16u ^ value62;
                    uint value65 = value63 * value64 + (value60 >> 16u ^ value60);
                    uint value66 = value64 * value65 + value63;
                    float sum11 = asfloat((value65 >> 9u) + 0x3f800000u) - 1.5;
                    float sum12 = asfloat((value66 >> 9u) + 0x3f800000u) - 1.5;
                    float sum13 = asfloat((value65 * value66 + value64 >> 9u) + 0x3f800000u) - 1.5;

                    sum14 = sum8 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum15 = sum9 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum16 = sum10 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum13 ? 1 : 0) + (sum13 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                bool condition2, condition3;
                float value44;
                uint value43, value31;
                uint2 value30;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 0)
                {
                    value31 = (value29 + 1u) * 0x19660du + 0x3c6ef35fu;
                    value30 = value29 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);

                    uint value42 = (value30.y ^ value30.y >> (value30.y >> 28u) + 4u) * 0x108ef2d9u;

                    value43 = value42 ^ value42 >> 22u;

                    if (PositioningModes == 0)
                    {
                        float2 product = value18.yz * value18.x;
                        float sum1 = product.y + product.x;
                        float sum2 = asfloat((value29 >> 9u) + 0x3f800000u) - 1.0;
                        bool condition1 = 0.5 >= sum2;
                        float dotProduct = dot((sum2 + (condition1 ? -0.0 : -0.5)).xx,
                            (value18.y * value18.z + sum1).xx);

                        condition2 = sum1 >= dotProduct;
                        value44 = condition1 ? 1.0 : 0.0;
                        condition3 = product.x >= dotProduct;
                    }
                }

                uint value25, value26, value27, value32;

                if (PositioningModes == 1)
                {
                    uint2 value19 = (value8 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value21 = value19.x * value19.y + (value8 * 0x19660du + 0x3c6ef35fu);
                    uint value22 = value19.y * value21 + value19.x;
                    uint value23 = value21 * value22 + value19.y;
                    uint value24 = value22 >> 16u ^ value22;

                    value25 = value23 >> 16u ^ value23;
                    value26 = value24 * value25 + (value21 >> 16u ^ value21);
                    value27 = value25 * value26 + value24;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value32 = (value29 + 2u) * 0x19660du + 0x3c6ef35fu;
                    }
                }
                else
                {
                    value32 = 0x19660du;
                }

                float sum3, value45, sum4;
                uint value37, value38, value39, value40, value41;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 0)
                {
                    uint value33 = value31 * value32 + value30.x;
                    uint value34 = value33 * value32 + value31;
                    uint value36 = value34 >> 16u ^ value34;

                    if (PositioningModes == 1)
                    {
                        uint value35 = value33 * value34 + value32;

                        value37 = value35 >> 16u ^ value35;
                    }
                    else
                    {
                        value37 = 0x19660du;
                    }

                    value38 = value36 * value37 + (value33 >> 16u ^ value33);
                    value39 = value38 * value37 + value36;
                    value40 = value38 >> (PositioningModes == 0 ? 16u : 9u);
                    value41 = value39 >> (PositioningModes == 0 ? 16u : 9u);

                    if (PositioningModes == 0)
                    {
                        sum3 = asfloat(((value40 ^ value38) >> 9u) + 0x3f800000u) - 1.0;
                        sum4 = asfloat(((value41 ^ value39) >> 9u) + 0x3f800000u) - 1.0;
                        value45 = (condition2 ? sum3 : value44) - 0.5;
                    }
                }

                float value46;

                if (PositioningModes == 1)
                {
                    value45 = asfloat((value26 >> 9u) + 0x3f800000u) - 1.5;
                }
                else
                {
                    value46 = (condition3 ? sum4 : condition2 ? value44 : sum3) - 0.5;
                }

                float value47;

                if (PositioningModes == 1)
                {
                    value46 = asfloat((value27 >> 9u) + 0x3f800000u) - 1.5;
                }
                else
                {
                    value47 = (condition3 ? value44 : sum4) - 0.5;
                }

                if (PositioningModes == 1)
                {
                    value47 = asfloat((value26 * value27 + value25 >> 9u) + 0x3f800000u) - 1.5;
                }

                float sum5 = value45 * value18.x + sum.x;
                float sum6 = value46 * value18.y + sum.y;
                float sum7 = value47 * value18.z + sum.z;
                float value77, sum21, sum19, product6, value78, product5, product4, value76, sum17, sum18, sum22, sum20;
                uint value87, value88, value86;

                if (DirectionModes == 11)
                {
                    float3 ratio = rcp(value18);
                    float product1 = ratio.x * (value18.x * value45);
                    float product2 = ratio.y * (value18.y * value46);
                    float product3 = ratio.z * (value18.z * value47);
                    float value48 = max(abs(product3), max(abs(product2), abs(product1)));
                    bool condition4 = 0.0 < sum5;
                    bool condition5 = 0.0 < sum6;
                    bool condition6 = 0.0 < sum7;

                    product4 = float((value48 == abs(product1) ? 1 : 0)
                        * ((condition4 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0)));
                    product5 = float((value48 == abs(product2) ? 1 : 0)
                        * ((condition5 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0)));
                    product6 = float((value48 == abs(product3) ? 1 : 0)
                        * ((condition6 ? 1 : 0) + (sum7 < 0.0 ? -1 : 0)));
                }
                else
                {
                    uint value89;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value68 = (value43 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value67 = value43 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value69 = value68.x * value68.y + value67.x;
                        uint value70 = value68.y * value69 + value68.x;
                        uint value71 = value69 * value70 + value68.y;
                        uint value72 = value70 >> 16u ^ value70;
                        uint value73 = value71 >> 16u ^ value71;
                        uint value74 = value72 * value73 + (value69 >> 16u ^ value69);
                        uint value75 = value73 * value74 + value72;

                        sum17 = asfloat((value74 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                        sum18 = asfloat((value75 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                        sum19 = asfloat((value74 * value75 + value73 >> 9u) + 0x3f800000u)
                            + (PositioningModes == 0 ? -1.0 : -1.5);

                        uint value79 = (value67.y ^ value67.y >> (value67.y >> 28u) + 4u) * 0x108ef2d9u;

                        value43 = value79 ^ value79 >> 22u;

                        if (PositioningModes == 0)
                        {
                            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5
                                || DirectionModes == 6)
                            {
                                uint2 value81 = (value43 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                                uint2 value80 = value43 * uint2(0x19660du, 0x2c9277b5u)
                                    + uint2(0x3c6ef35fu, 0xac564b05u);
                                uint value82 = value81.x * value81.y + value80.x;
                                uint value83 = value81.y * value82 + value81.x;
                                uint value84 = value82 * value83 + value81.y;
                                uint value85 = value83 >> 16u ^ value83;

                                value86 = value84 >> 16u ^ value84;
                                value87 = value85 * value86 + (value82 >> 16u ^ value82);
                                value88 = value86 * value87 + value85;
                                value89 = (value80.y ^ value80.y >> (value80.y >> 28u) + 4u) * 0x108ef2d9u;
                            }

                            value76 = sum17;
                        }
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value76 = asfloat(value40 + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value77 = sum18;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value77 = asfloat(value41 + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value78 = sum19;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value78 = asfloat((value38 * value39 + value37 >> 9u) + 0x3f800000u) - 1.0;
                    }

                    if (DirectionModes == 3)
                    {
                        sum20 = value76 * 2.0 - 1.0;
                        sum21 = value77 * 2.0 - 1.0;
                        sum22 = value78 * 2.0 - 1.0;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value43 = value89 ^ value89 >> 22u;
                    }
                }

                float sum24, sum25, sum23;
                float3 value92;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14) && PositioningModes == 1)
                {
                    value43 = value29;
                }
                else
                {
                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        sum17 = asfloat((value87 >> 9u) + 0x3f800000u) - 1.5;
                        sum18 = asfloat((value88 >> 9u) + 0x3f800000u) - 1.5;
                        sum19 = asfloat((value87 * value88 + value86 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    float sum26, value90, sum27, sum28;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        sum23 = value76 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum17 ? 1 : 0) + (sum17 < 0.0 ? -1 : 0)) + sum14;
                        sum24 = value77 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum18 ? 1 : 0) + (sum18 < 0.0 ? -1 : 0)) + sum15;
                        sum25 = value78 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum19 ? 1 : 0) + (sum19 < 0.0 ? -1 : 0)) + sum16;

                        if (DirectionModes == 1)
                        {
                            sum26 = sum5 - sum23;
                            sum27 = sum6 - sum24;
                            sum28 = sum7 - sum25;
                            value90 = dot(float3(sum26, sum27, sum28), float3(sum26, sum27, sum28));
                        }
                    }
                    else if (DirectionModes == 3)
                    {
                        value90 = dot(float3(sum20, sum21, sum22), float3(sum20, sum21, sum22));
                    }

                    float3 value91;

                    if (DirectionModes == 1)
                    {
                        value91 = normalize(float3(sum26, sum27, sum28));
                    }
                    else if (DirectionModes == 3)
                    {
                        value91 = normalize(float3(sum20, sum21, sum22));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value92 = value90 < 1e-07 ? 0.0 : value91;
                        product4 = value92.x;
                        product5 = value92.y;
                        product6 = value92.z;
                    }
                }

                float value142;

                if (g_asymmetryEnabled)
                {
                    float value140, value139, value141;
                    uint value116, value98, value115, value100, value99;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value93 = value4 * 0x19660du + 0x3c6ef35fu;
                        uint value94 = value93.y * value93.z + value93.x;
                        uint value95 = value93.z * value94 + value93.y;
                        uint value96 = value94 * value95 + value93.z;
                        uint value97 = value95 >> 16u ^ value95;

                        value98 = value96 >> 16u ^ value96;
                        value99 = value97 * value98 + (value94 >> 16u ^ value94);
                        value100 = value98 * value99 + value97;
                    }
                    else
                    {
                        uint value109;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value101 = value58 * 0x2c9277b5u + 0xac564b05u;
                            uint value102 = (value101 ^ value101 >> (value101 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value103 = value102 ^ value102 >> 22u;
                            uint2 value104 = (value103 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value105 = value104.x * value104.y + (value103 * 0x19660du + 0x3c6ef35fu);
                            uint value106 = value104.y * value105 + value104.x;
                            uint value107 = value105 * value106 + value104.y;
                            uint value108 = value106 >> 16u ^ value106;

                            value109 = value107 >> 16u ^ value107;
                            value99 = value108 * value109 + (value105 >> 16u ^ value105);
                            value100 = value109 * value99 + value108;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value139 = value92.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value139 = product4;
                        }
                        else if (DirectionModes == 12 || DirectionModes == 14)
                        {
                            value139 = 0.0;
                        }
                        else if (DirectionModes == 13)
                        {
                            value139 = -1.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value139 = -sum23;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value140 = value92.y;
                        }
                        else if (DirectionModes == 11)
                        {
                            value140 = product5;
                        }
                        else if (DirectionModes == 12)
                        {
                            value140 = 1.0;
                        }
                        else if (DirectionModes >= 13)
                        {
                            value140 = 0.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value140 = -sum24;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value141 = value92.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value141 = product6;
                        }
                        else if (DirectionModes == 12 || DirectionModes == 13)
                        {
                            value141 = 0.0;
                        }
                        else if (DirectionModes == 14)
                        {
                            value141 = 1.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value141 = -sum25;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                        {
                            uint3 value110 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value111 = value110.y * value110.z + value110.x;
                            uint value112 = value110.z * value111 + value110.y;
                            uint value113 = value111 * value112 + value110.z;
                            uint value114 = value112 >> 16u ^ value112;

                            value115 = value113 >> 16u ^ value113;
                            value116 = value114 * value115 + (value111 >> 16u ^ value111);
                            value100 = value115 * value116 + value114;
                        }
                        else
                        {
                            value116 = value99 * value100 + value109;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value116 = value99 * value100 + value98;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        value99 = value116 * value100 + value115;
                    }

                    float product7 = g_noiseParameters1.x * (asfloat((value116 >> 9u) + 0x3f800000u) - 1.0);
                    float sum29 = g_noiseParameters1.x * (asfloat((value100 >> 9u) + 0x3f800000u) - 1.0) + sum6;
                    float product8 = g_noiseParameters1.x * (asfloat((value99 >> 9u) + 0x3f800000u) - 1.0);
                    float value117;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        value117 = product7;
                    }
                    else
                    {
                        value117 = product8;
                        product8 = product7;
                    }

                    float sum30 = value117 + sum5;
                    float sum31 = product8 + sum7;
                    float value118 = 1.0;
                    float value119 = 0.0;
                    float value121 = 0.0;
                    float value123 = g_noiseParameters0.y;
                    int index = 0;
                    float value122 = 0.0;
                    float value120 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product9 = sum30 * value123;
                        float product10 = sum29 * value123;
                        float product11 = sum31 * value123;
                        float product12 = sum30 * value123;
                        float product13 = sum29 * value123;
                        float product14 = sum31 * value123;
                        float sum33, sum37, product41, product24, sum42, sum74, product45, sum114, product72,
                            product74, sum117, product76, sum69, sum70, sum101, sum103, sum105, sum71, sum73, sum108,
                            sum111, sum78, sum75, sum116, product23, product71, product44, sum76, product73, sum119,
                            product43, product70, sum65, sum67, product42, sum62, product75, sum118;
                        float3 sum77, sum120;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value124 = floor(product9);
                            float value125 = floor(product10);
                            float value126 = floor(product11);
                            float sum32 = product12 - value124;

                            sum33 = product13 - value125;
                            sum78 = product14 - value126;

                            float sum79 = sum78 - 1.0;
                            float sum80 = value124 - floor(value124 * 0.014492754) * 69.0;
                            float sum81 = value125 - floor(value125 * 0.014492754) * 69.0;
                            float sum82 = value126 - floor(value126 * 0.014492754) * 69.0;
                            float sum83 = sum80 + 50.0;
                            float sum84 = sum81 + 161.0;
                            float sum85 = (67.5 >= sum80 ? 1.0 : 0.0) * (sum80 + 1.0) + 50.0;
                            float sum86 = (67.5 >= sum81 ? 1.0 : 0.0) * (sum81 + 1.0) + 161.0;
                            float product46 = sum83 * sum83;
                            float product47 = sum84 * sum84;
                            float product48 = sum85 * sum85;
                            float product49 = sum86 * sum86;
                            float product50 = product47 * product46;
                            float product51 = product47 * product48;
                            float product52 = product49 * product46;
                            float product53 = product49 * product48;
                            float3 ratio3 = rcp(sum82 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio4 = rcp((67.5 >= sum82 ? 1.0 : 0.0) * (sum82 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum87 = frac(ratio3 * product50) - 0.49999;
                            float3 sum88 = frac(ratio3 * product51) - 0.49999;
                            float3 sum89 = frac(ratio3 * product52) - 0.49999;
                            float3 sum90 = frac(ratio3 * product53) - 0.49999;
                            float3 sum91 = frac(ratio4 * product50) - 0.49999;
                            float3 sum92 = frac(ratio4 * product51) - 0.49999;
                            float3 sum93 = frac(ratio4 * product52) - 0.49999;
                            float3 sum94 = frac(ratio4 * product53) - 0.49999;
                            float2 product54 = sum87.xz * sum87.xz;
                            float2 product55 = sum88.xz * sum88.xz;
                            float2 product56 = sum89.xz * sum89.xz;
                            float2 product57 = sum90.xz * sum90.xz;
                            float2 product58 = sum91.xz * sum91.xz;
                            float2 product59 = sum92.xz * sum92.xz;
                            float2 product60 = sum93.xz * sum93.xz;
                            float2 product61 = sum94.xz * sum94.xz;
                            float3 product62 = sum87 * rsqrt(product54.y + (product54.x + sum87.y * sum87.y));
                            float3 product63 = sum88 * rsqrt(product55.y + (product55.x + sum88.y * sum88.y));
                            float3 product65 = sum90 * rsqrt(product57.y + (product57.x + sum90.y * sum90.y));
                            float3 product64 = sum89 * rsqrt(product56.y + (product56.x + sum89.y * sum89.y));
                            float3 product66 = sum91 * rsqrt(product58.y + (product58.x + sum91.y * sum91.y));
                            float3 product67 = sum92 * rsqrt(product59.y + (product59.x + sum92.y * sum92.y));
                            float3 product69 = sum94 * rsqrt(product61.y + (product61.x + sum94.y * sum94.y));
                            float3 product68 = sum93 * rsqrt(product60.y + (product60.x + sum93.y * sum93.y));
                            float sum95 = sum32 - 1.0;
                            float2 sum96 = sum33 + float2(0.0, -1.0);
                            float sum97 = sum78 * product62.z + (sum32 * product62.x + product62.y * sum96.x);
                            float sum98 = sum78 * product64.z + (sum32 * product64.x + product64.y * sum96.y);
                            float sum99 = sum79 * product66.z + (sum32 * product66.x + product66.y * sum96.x);
                            float sum100 = sum79 * product68.z + (sum32 * product68.x + product68.y * sum96.y);

                            sum101 = sum78 * product63.z + (sum95 * product63.x + product63.y * sum96.x) - sum97;

                            float3 sum102 = product63 - product62;

                            sum103 = sum98 - sum97;

                            float3 sum104 = product64 - product62;

                            sum105 = sum99 - sum97;

                            float3 sum106 = product66 - product62;
                            float3 sum107 = product65 - product64;

                            sum108 = sum78 * product65.z + (sum95 * product65.x + product65.y * sum96.y) - sum98
                                - sum101;

                            float3 sum109 = product67 - product66;
                            float sum110 = sum79 * product67.z + (sum95 * product67.x + product67.y * sum96.x) - sum99;

                            sum111 = sum110 - sum101;

                            float3 sum112 = sum109 - sum102;
                            float3 sum113 = product68 - product66;

                            sum114 = sum100 - sum99 - sum103;

                            float3 sum115 = product69 - product68 - sum109 - (sum107 - sum102);

                            sum116 = sum79 * product69.z + (sum95 * product69.x + product69.y * sum96.y) - sum100
                                - sum110 - sum108;
                            product70 = sum32 * sum32;
                            product71 = sum33 * sum33;
                            product72 = sum78 * sum78;
                            product73 = sum32 * product70 * (sum32 * (sum32 * 6.0 - 15.0) + 10.0);
                            product74 = sum33 * product71 * (sum33 * (sum33 * 6.0 - 15.0) + 10.0);
                            product75 = sum78 * product72 * (sum78 * (sum78 * 6.0 - 15.0) + 10.0);
                            sum117 = sum33 * 30.0 - 60.0;
                            sum118 = sum78 * 30.0 - 60.0;
                            sum119 = sum32 * (sum32 * 30.0 - 60.0) + 30.0;
                            sum120 = product75 * (product73 * (product74 * sum115 + sum112) + sum106)
                                + (product74 * lerp(sum104, sum113, product75)
                                + (product73 * lerp(sum102, sum107, product74) + product62));
                            product76 = sum116 * product73;
                        }
                        else
                        {
                            float value127 = floor(product12);
                            float sum34 = value127 - floor(value127 * 0.014492754) * 69.0;
                            float sum35 = sum34 + 50.0;
                            float sum36 = (67.5 >= sum34 ? 1.0 : 0.0) * (sum34 + 1.0) + 50.0;
                            float product15 = sum35 * sum35;
                            float product16 = sum36 * sum36;
                            float value128 = floor(product13);

                            sum37 = product10 - value128;

                            float sum38 = value128 - floor(value128 * 0.014492754) * 69.0;
                            float sum39 = sum38 + 161.0;
                            float sum40 = (67.5 >= sum38 ? 1.0 : 0.0) * (sum38 + 1.0) + 161.0;
                            float product17 = sum39 * sum39;
                            float product18 = sum40 * sum40;
                            float product19 = product17 * product15;
                            float product20 = product17 * product16;
                            float product21 = product18 * product15;
                            float product22 = product18 * product16;
                            float2 sum41 = sum37 + float2(0.0, -1.0);

                            product23 = sum37 * sum37;
                            product24 = sum37 * product23 * (sum37 * (sum37 * 6.0 - 15.0) + 10.0);
                            sum42 = sum37 * 30.0 - 60.0;

                            float value129 = floor(product14);
                            float sum43 = product11 - value129;
                            float sum44 = sum43 - 1.0;
                            float sum45 = value129 - floor(value129 * 0.014492754) * 69.0;
                            float3 ratio1 = rcp(sum45 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio2 = rcp((67.5 >= sum45 ? 1.0 : 0.0) * (sum45 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum46 = frac(ratio1 * product19) - 0.49999;
                            float3 sum47 = frac(ratio1 * product20) - 0.49999;
                            float3 sum48 = frac(ratio1 * product21) - 0.49999;
                            float3 sum49 = frac(ratio1 * product22) - 0.49999;
                            float3 sum50 = frac(ratio2 * product19) - 0.49999;
                            float3 sum51 = frac(ratio2 * product20) - 0.49999;
                            float3 sum52 = frac(ratio2 * product21) - 0.49999;
                            float3 sum53 = frac(ratio2 * product22) - 0.49999;
                            float2 product25 = sum46.xz * sum46.xz;
                            float2 product26 = sum47.xz * sum47.xz;
                            float2 product27 = sum48.xz * sum48.xz;
                            float2 product28 = sum49.xz * sum49.xz;
                            float2 product29 = sum50.xz * sum50.xz;
                            float2 product30 = sum51.xz * sum51.xz;
                            float2 product31 = sum52.xz * sum52.xz;
                            float2 product32 = sum53.xz * sum53.xz;
                            float3 product33 = sum46 * rsqrt(product25.y + (product25.x + sum46.y * sum46.y));
                            float3 product34 = sum47 * rsqrt(product26.y + (product26.x + sum47.y * sum47.y));
                            float3 product36 = sum49 * rsqrt(product28.y + (product28.x + sum49.y * sum49.y));
                            float3 product35 = sum48 * rsqrt(product27.y + (product27.x + sum48.y * sum48.y));
                            float3 product37 = sum50 * rsqrt(product29.y + (product29.x + sum50.y * sum50.y));
                            float3 product38 = sum51 * rsqrt(product30.y + (product30.x + sum51.y * sum51.y));
                            float3 product40 = sum53 * rsqrt(product32.y + (product32.x + sum53.y * sum53.y));
                            float3 product39 = sum52 * rsqrt(product31.y + (product31.x + sum52.y * sum52.y));
                            float3 sum54 = product34 - product33;
                            float3 sum55 = product35 - product33;
                            float3 sum56 = product37 - product33;
                            float3 sum57 = product36 - product35;
                            float3 sum58 = product38 - product37;
                            float3 sum59 = sum58 - sum54;
                            float3 sum60 = product39 - product37;
                            float3 sum61 = product40 - product39 - sum58 - (sum57 - sum54);

                            product41 = sum43 * sum43;
                            product42 = sum43 * product41 * (sum43 * (sum43 * 6.0 - 15.0) + 10.0);
                            sum62 = sum43 * (sum43 * 30.0 - 60.0) + 30.0;

                            float sum63 = product9 - value127;
                            float sum64 = sum63 - 1.0;

                            sum65 = sum43 * product33.z + (sum63 * product33.x + product33.y * sum41.x);

                            float sum66 = sum43 * product35.z + (sum63 * product35.x + product35.y * sum41.y);

                            sum67 = sum44 * product37.z + (sum63 * product37.x + product37.y * sum41.x);

                            float sum68 = sum44 * product39.z + (sum63 * product39.x + product39.y * sum41.y);

                            sum69 = sum43 * product34.z + (sum64 * product34.x + product34.y * sum41.x) - sum65;
                            sum70 = sum66 - sum65;
                            sum71 = sum43 * product36.z + (sum64 * product36.x + product36.y * sum41.y) - sum66 - sum69;

                            float sum72 = sum44 * product38.z + (sum64 * product38.x + product38.y * sum41.x) - sum67;

                            sum73 = sum72 - sum69;
                            sum74 = sum68 - sum67 - sum70;
                            sum75 = sum44 * product40.z + (sum64 * product40.x + product40.y * sum41.y) - sum68 - sum72
                                - sum71;
                            product43 = sum63 * sum63;
                            product44 = sum63 * product43 * (sum63 * (sum63 * 6.0 - 15.0) + 10.0);
                            sum76 = sum63 * (sum63 * 30.0 - 60.0) + 30.0;
                            sum77 = product42 * (product44 * (product24 * sum61 + sum59) + sum56)
                                + (product24 * lerp(sum55, sum60, product42)
                                + (product44 * lerp(sum54, sum57, product24) + product33));
                            product45 = sum75 * product44;
                        }

                        float value130;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value130 = dot(float4(sum101, sum108 * product74, product75 * sum111, product75
                                * (sum116 * product74)), (product70 * sum119).xxxx) + sum120.x;
                        }
                        else
                        {
                            value130 = sum77.x + dot(float4(sum69, sum71 * product24, product42 * sum73, product42
                                * (sum75 * product24)), (sum76 * product43).xxxx);
                        }

                        float value131;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value131 = dot(float4(sum103, product73 * sum108, product75 * sum114, product75
                                * product76), (product71 * (sum33 * sum117 + 30.0)).xxxx) + sum120.y;
                        }
                        else
                        {
                            value131 = dot(float4(sum70, sum71 * product44, product42 * sum74, product42 * product45),
                                ((sum37 * sum42 + 30.0) * product23).xxxx) + sum77.y;
                        }

                        float value132;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value132 = dot(float4(sum105, product73 * sum111, product74 * sum114, product74
                                * product76), (product72 * (sum78 * sum118 + 30.0)).xxxx) + sum120.z;
                        }
                        else
                        {
                            value132 = dot(float4(sum67 - sum65, product44 * sum73, product24 * sum74, product24
                                * product45), (sum62 * product41).xxxx) + sum77.z;
                        }

                        value119 += value118;
                        value121 += value118 * value131 * 1.1547005;
                        value123 *= g_noiseParameters0.w;
                        index += 1;
                        value122 += value118 * value132 * 1.1547005;
                        value120 += value118 * value130 * 1.1547005;
                        value118 *= g_noiseParameters0.z;
                    }

                    float ratio5 = value120 / value119;
                    float value133;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value133 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value133 = ratio5;
                    }

                    float value134;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value134 = ratio5;
                    }
                    else
                    {
                        value134 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value121 / value119;
                    float value135;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value135 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value135 = ratio6;
                    }

                    float value136;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value136 = ratio6;
                    }
                    else
                    {
                        value136 = g_asymmetryInfluence.y;
                    }

                    float ratio7 = value122 / value119;
                    float value137;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value137 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value137 = ratio7;
                    }

                    float value138;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value138 = ratio7;
                    }
                    else
                    {
                        value138 = g_asymmetryInfluence.y;
                    }

                    product4 = ratio5 * value133;
                    product5 = ratio6 * value135;
                    product6 = ratio7 * value137;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        product4 += value139;
                        product5 += value140;
                        product6 += value141;
                    }

                    value142 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio5, ratio6, ratio7)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum5 += value134 * product4 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                    sum6 += value136 * product5 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                    sum7 += value138 * product6 * g_asymmetryInfluence.x + ratio7 * g_noiseParameters1.z;
                }
                else
                {
                    value142 = 1.0;

                    if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 14)
                    {
                        product4 = 0.0;
                    }
                    else if (DirectionModes == 13)
                    {
                        product4 = -1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product4 = -sum23;
                    }

                    if (DirectionModes == 0 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        product5 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        product5 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product5 = -sum24;
                    }

                    if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 13)
                    {
                        product6 = 0.0;
                    }
                    else if (DirectionModes == 14)
                    {
                        product6 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product6 = -sum25;
                    }
                }

                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value144);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value144);
                }

                uint2 sensorDataStaticXy;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value144 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value145 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction = normalize(float3(f16tof32(value145 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value146 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum121 = value146 * direction.yzx - direction * value146.yzx;
                float3 direction1;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction1 = normalize(sum121.xzy);
                }

                float2 sum130;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum130 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value147;
                float2 product78;
                float3 direction2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    direction2 = normalize(sum121.zxy);
                    product78 = direction.xz * direction2.xz;
                    value147 = direction2.y;
                }
                else
                {
                    value147 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product77 = direction * direction2.yzx;
                float sum122 = direction.y * value147 - product77.z;
                float value148;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    value148 = product78.x;
                }
                else
                {
                    value148 = product77.x;
                }

                float sum124 = value148 - product77.y;
                float dotProduct1 = dot(float4(sum5, sum6, sum7, 1.0),
                    float4(direction2.z, sum122, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct3 = dot(float4(sum5, sum6, sum7, 1.0),
                    float4(value147, sum124, direction.z, asfloat(sensorDataStaticXy.x)));
                float value155, dotProduct2;
                float3 direction5, direction6;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum123 = product78.y - product77.x;
                    float sum125, sum127;

                    if (DirectionModes == 2)
                    {
                        sum125 = dotProduct1 - sum23;
                        sum127 = dotProduct3 - sum25;
                    }

                    float3 value149;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct2 = dot(float4(sum5, sum6, sum7, 1.0),
                            float4(direction2.x, sum123, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum126 = dotProduct2 - sum24;

                            value149 = dot(float3(sum125, sum126, sum127), float3(sum125, sum126, sum127)) < 1e-07
                                ? 0.0 : normalize(float3(sum125, sum126, sum127));
                            direction5 = normalize(value149);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        float dotProduct4 = dot(float3(product4, product5, product6),
                            float3(direction2.z, sum122, direction.x));
                        float dotProduct5 = dot(float3(product4, product5, product6),
                            float3(direction2.x, sum123, direction.y));
                        float dotProduct6 = dot(float3(product4, product5, product6),
                            float3(direction2.y, sum124, direction.z));

                        direction6 = normalize(float3(dotProduct4, dotProduct5, dotProduct6));
                        value155 = dot(float3(dotProduct4, dotProduct5, dotProduct6),
                            float3(dotProduct4, dotProduct5, dotProduct6));
                    }
                    else if (DirectionModes == 2)
                    {
                        value155 = dot(value149, value149);
                    }
                }

                if (DirectionModes == 6)
                {
                    value155 = dot(float3(-sum23, -sum24, -sum25), float3(-sum23, -sum24, -sum25));
                }

                bool condition7;
                float value157;
                float2 value158;

                if (DirectionModes != 4)
                {
                    condition7 = value155 < 1e-07;

                    float2 value156;
                    float3 direction4;

                    if (DirectionModes == 6)
                    {
                        direction4 = normalize(float3(-sum23, -sum24, -sum25));
                        value156 = direction4.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                            || DirectionModes == 5)
                        {
                            value156 = direction6.xy;
                        }
                        else
                        {
                            value156 = direction5.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                            || DirectionModes == 5)
                        {
                            value157 = direction6.z;
                        }
                        else
                        {
                            value157 = direction5.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value157 = direction4.x;
                    }

                    value158 = condition7 ? 0.0 : value156;
                }

                float product79, value154;
                float2 sum133;
                float3 direction3;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum128 = min(max(dotProduct1, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum129 = min(max(dotProduct3, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value150 = min(sum130.x, max(floor(sum128 * g_atlasDescHM.grid.x), 0.0));
                    float value151 = min(sum130.y, max(floor(sum129 * g_atlasDescHM.grid.y), 0.0));
                    float sum131 = sum128 * g_atlasDescHM.grid.x - value150;
                    float sum132 = sum129 * g_atlasDescHM.grid.y - value151;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value150 + 0.5) * g_atlasDescHM.grid.z, (value151 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value152 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value153 = floor(atlasIndirectHMSample.x - value152 / g_atlasDescHM.grid.z);
                    float blended = lerp((value153 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value153 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum131);
                    float blended1 = lerp((value152 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value152 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum132);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum133 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product79 = sum133.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product79, 1.0, sum133.y));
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

                        dotProduct2 = atlasTilesHMX + g_terrainOffset;
                    }
                    else
                    {
                        value154 = rsqrt(dot(float3(-sum133.x, 1.0, sum133.y), float3(product79, 1.0, sum133.y)));
                    }
                }

                float value159;

                if (DirectionModes != 4)
                {
                    value159 = value158.y;
                }
                else if (StickToTerrain)
                {
                    value159 = direction3.z;
                }
                else
                {
                    value159 = value154 * 1.0;
                }

                float value160;

                if (DirectionModes != 4)
                {
                    value160 = value158.x;
                }
                else if (StickToTerrain)
                {
                    value160 = direction3.y;
                }
                else
                {
                    value160 = value154 * sum133.y;
                }

                float value161;

                if (DirectionModes != 4)
                {
                    value161 = condition7 ? 0.0 : value157;
                }
                else if (StickToTerrain)
                {
                    value161 = direction3.x;
                }
                else
                {
                    value161 = value154 * product79;
                }

                float product88, value162, value178, product89, product87;
                uint value171;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value143 + 48u);

                    value162 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value163 = value43 * 0x2c9277b5u + 0xac564b05u;
                    uint value164 = (value163 ^ value163 >> (value163 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value165 = value164 ^ value164 >> 22u;
                    float particleCurvesX = asfloat((value165 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value162 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product80 = value142 * blended3;
                    uint value166 = (g_syncVelocityAndInertia ? value43 : value165) * 0x2c9277b5u + 0xac564b05u;
                    uint value167 = (value166 ^ value166 >> (value166 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value168 = value167 >> 22u;
                    uint value169 = value165 * 0x2c9277b5u + 0xac564b05u;
                    uint value170 = (value169 ^ value169 >> (value169 >> 28u) + 4u) * 0x108ef2d9u;

                    value171 = value170 ^ value170 >> 22u;

                    float3 product81 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value167 ^ value168) >> 9u) + 0x3f800000u) - 1.0));
                    float product82 = value159 * product80;
                    float product83 = value160 * product80;
                    float value172;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value172 = product83;
                    }
                    else
                    {
                        value172 = product82;
                    }

                    float product84 = value161 * product80;
                    float value173;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value173 = product83;
                    }
                    else
                    {
                        value173 = product84;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product84 = product82;
                        }
                        else
                        {
                            product84 = product83;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value174 = value171 * 0x2c9277b5u + 0xac564b05u;
                        uint value175 = (value174 ^ value174 >> (value174 >> 28u) + 4u) * 0x108ef2d9u;

                        value171 = value175 ^ value175 >> 22u;

                        float sum134 = asfloat((value171 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product85 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum134;

                        dotProduct1 += product85.x;
                        dotProduct3 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum134;
                        dotProduct2 += product85.y;
                    }

                    value178 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product88 = value173 + product81.x;
                    product89 = product84 + product81.z;
                    product87 = value172 + product81.y;
                }
                else
                {
                    uint value176 = value43 * 0x2c9277b5u + 0xac564b05u;
                    uint value177 = (value176 ^ value176 >> (value176 >> 28u) + 4u) * 0x108ef2d9u;

                    value171 = value177 ^ value177 >> 22u;

                    float particleCurvesX1 = asfloat((value171 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product86 = value142 * blended4;

                    product87 = product86 * value159;
                    product88 = product86 * value160;
                    product89 = product86 * value161;
                    value178 = 1.0;
                    value162 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next = product89;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product89 = product87;
                        }
                        else
                        {
                            product89 = product88;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product87 = product88;
                        }

                        product88 = next;
                    }
                }

                uint value179 = value171 * 0x2c9277b5u + 0xac564b05u;
                uint value180 = (value179 ^ value179 >> (value179 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value180 ^ value180 >> 22u;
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
                        float3(value162 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct7 = dot(float3(product88, product87, product89),
                    float3(product88, product87, product89));

                if (0.5 < g_survivability.z)
                {
                    uint value181 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value182 = (value181 ^ value181 >> (value181 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value182 ^ value182 >> 22u;
                    float blended6 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct7 < blended6 * blended6)
                    {
                        uint previous2;

                        g_counters.InterlockedAdd(value2, 1u, previous2);
                        g_deadList[previous2] = deadListValue;
                    }
                    else
                    {
                        uint value183 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value184 = deadListValue * g_particleStride;
                        uint3 value185 = value184 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value185.x,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        g_particles.Store3(value185.z, uint3(asuint(product88), asuint(product87), asuint(product89)));
                        g_particles.Store(value185.y, (value183 << 20)
                            | (uint(min(float(value183) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value178 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value162 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value186 = g_syncVelocityAndSize ? value43 : value171;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value187 = uint(g_behaviourFields[index3].w);
                            bool condition9 = value187 == g_fieldOffsets[1].z;
                            uint value188 = (condition8 && condition9 ? value186 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value189 = (value188 ^ value188 >> (value188 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value189 ^ value189 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value184 + value187,
                                asuint((condition9 ? value178 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value190 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value191 = (value190 ^ value190 >> (value190 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value191 ^ value191 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value193 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value192 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value194 = value193.x * value193.y + value192.x;
                            uint value195 = value193.y * value194 + value193.x;
                            uint value196 = value194 * value195 + value193.y;
                            uint value197 = value195 >> 16u ^ value195;
                            uint value198 = value196 >> 16u ^ value196;
                            uint value199 = value197 * value198 + (value194 >> 16u ^ value194);
                            uint value200 = value198 * value199 + value197;
                            uint value201 = value199 >> 9u;
                            uint value202 = value200 >> 9u;
                            uint value203 = value199 * value200 + value198 >> 9u;
                            float3 value204 = g_randomAxis
                                ? float3(asfloat(value201 + 0x3f800000u) - 1.0, asfloat(value202 + 0x3f800000u) - 1.0,
                                asfloat(value203 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value205 = (value192.y ^ value192.y >> (value192.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value206 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value207 = (value205 ^ value205 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value208 = (value207 ^ value207 >> (value207 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum135 = asfloat(((value208 ^ value208 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum135);
                            uint3 value209 = f32tof16(dot(value204, value204) < 1e-07 ? 0.5 : normalize(value204) * 0.5
                                + 0.5);
                            uint2 value210 = value209.xy << uint2(17u, 6u);

                            g_particles.Store2(value184 + g_fieldOffsets[0].w,
                                uint2(((value210.y & 0x1ffc00u & 0x1fffffu) | (value210.x & 0xffe00000u))
                                + (value209.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value206.x, value206.y, sum135))));
                        }

                        float4 value211;

                        if (condition)
                        {
                            g_particles.Store3(value184 + g_fieldOffsets[2].z, asuint(value17));

                            float product90 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product91 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value211 = g_injectAlbedoColor
                                ? float4(product90 * 0.003921569, product91 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value211 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value184 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value211 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value162, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value212 = uint4(value211 * 255.0);

                            g_particles.Store(value184 + g_fieldOffsets[2].w, (value212.w & 255u)
                                | (((value212.x << 24) | ((((value212.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value212.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value213 = f32tof16(normalize(float3(product88, product87, product89)) * 0.5 + 0.5);
                            uint2 value214 = value213.xy << uint2(17u, 6u);

                            g_particles.Store(value184 + g_fieldOffsets[3].z,
                                ((value214.y & 0x1ffc00u & 0x1fffffu) | (value214.x & 0xffe00000u))
                                + (value213.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value215 = uint(min(blended5, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value216 = deadListValue * g_particleStride;
                    uint3 value217 = value216 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value217.x,
                        uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    g_particles.Store3(value217.z, uint3(asuint(product88), asuint(product87), asuint(product89)));
                    g_particles.Store(value217.y, (value215 << 20)
                        | (uint(min(float(value215) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value178 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value162 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition10 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value218 = g_syncVelocityAndSize ? value43 : value171;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value219 = uint(g_behaviourFields[index4].w);
                        bool condition11 = value219 == g_fieldOffsets[1].z;
                        uint value220 = (condition10 && condition11 ? value218 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value221 = (value220 ^ value220 >> (value220 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value221 ^ value221 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value216 + value219,
                            asuint((condition11 ? value178 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value222 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value223 = (value222 ^ value222 >> (value222 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value223 ^ value223 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value225 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value224 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value226 = value225.x * value225.y + value224.x;
                        uint value227 = value225.y * value226 + value225.x;
                        uint value228 = value226 * value227 + value225.y;
                        uint value229 = value227 >> 16u ^ value227;
                        uint value230 = value228 >> 16u ^ value228;
                        uint value231 = value229 * value230 + (value226 >> 16u ^ value226);
                        uint value232 = value230 * value231 + value229;
                        uint value233 = value231 >> 9u;
                        uint value234 = value232 >> 9u;
                        uint value235 = value231 * value232 + value230 >> 9u;
                        float3 value236 = g_randomAxis
                            ? float3(asfloat(value233 + 0x3f800000u) - 1.0, asfloat(value234 + 0x3f800000u) - 1.0,
                            asfloat(value235 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value237 = (value224.y ^ value224.y >> (value224.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value238 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value239 = (value237 ^ value237 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value240 = (value239 ^ value239 >> (value239 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum136 = asfloat(((value240 ^ value240 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum136);
                        uint3 value241 = f32tof16(dot(value236, value236) < 1e-07 ? 0.5 : normalize(value236) * 0.5
                            + 0.5);
                        uint2 value242 = value241.xy << uint2(17u, 6u);

                        g_particles.Store2(value216 + g_fieldOffsets[0].w,
                            uint2(((value242.y & 0x1ffc00u & 0x1fffffu) | (value242.x & 0xffe00000u))
                            + (value241.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value238.x, value238.y, sum136))));
                    }

                    float4 value243;

                    if (condition)
                    {
                        g_particles.Store3(value216 + g_fieldOffsets[2].z, asuint(value17));

                        float product92 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product93 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value243 = g_injectAlbedoColor
                            ? float4(product92 * 0.003921569, product93 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value243 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value216 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value243 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value162, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value244 = uint4(value243 * 255.0);

                        g_particles.Store(value216 + g_fieldOffsets[2].w, (value244.w & 255u)
                            | (((value244.x << 24) | ((((value244.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value244.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value245 = f32tof16(normalize(float3(product88, product87, product89)) * 0.5 + 0.5);
                        uint2 value246 = value245.xy << uint2(17u, 6u);

                        g_particles.Store(value216 + g_fieldOffsets[3].z,
                            ((value246.y & 0x1ffc00u & 0x1fffffu) | (value246.x & 0xffe00000u))
                            + (value245.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value247 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value248 = (value247 ^ value247 >> (value247 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value248 ^ value248 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value249 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value249, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value249, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value250 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value252 = (value250 ^ value250 >> (value250 >> 28u) + 4u) * 0x108ef2d9u;
                uint value253 = ((value252 ^ value252 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value254 = (value253 ^ value253 >> (value253 >> 28u) + 4u) * 0x108ef2d9u;
                uint value255 = value254 ^ value254 >> 22u;
                bool condition12 = g_fieldOffsets[2].z != 0u;
                float value263;
                float3 value264;

                if (condition12)
                {
                    uint value256 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value257 = uint(float(uint(g_particleTime)) * 10024.0 + float(value255)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value258 = (value257 ^ value257 >> (value257 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value259 = value258 >> 22u;
                    uint value260 = uint(float(value256)
                        * (asfloat(((value258 ^ value259) >> 9u) + 0x3f800000u) - 1.0));
                    uint value261 = value255 * 0x2c9277b5u + 0xac564b05u;
                    uint value262 = (value261 ^ value261 >> (value261 >> 28u) + 4u) * 0x108ef2d9u;

                    value255 = value262 ^ value262 >> 22u;
                    value263 = g_meshSamplesStatic[value260].normal.w;
                    value264 = mul(float4(g_meshSamplesStatic[value260].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value263 = 0.0;
                    value264 = 0.0;
                }

                float3 sum137 = g_epicenterOffsetModifier + g_cuboidParams0.xyz;
                float3 value265 = max(g_emitterSizeModifier * g_cuboidParams1.xyz, 0.0);
                uint value267 = value255 * 0x2c9277b5u + 0xac564b05u;
                uint value275 = (value267 ^ value267 >> (value267 >> 28u) + 4u) * 0x108ef2d9u;
                uint value276 = value275 ^ value275 >> 22u;
                uint value390 = groupID.x << 5u;
                uint value391 = value390 + 32u;
                float sum151, sum152, sum153;
                uint value305;
                uint3 value251;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value251 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value296 = value251.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value297 = value296.y * value296.z + value296.x;
                    uint value298 = value296.z * value297 + value296.y;
                    uint value299 = value297 * value298 + value296.z;
                    uint value300 = value298 >> 16u ^ value298;
                    uint value301 = value299 >> 16u ^ value299;
                    uint value302 = value300 * value301 + (value297 >> 16u ^ value297);
                    uint value303 = value301 * value302 + value300;
                    float sum145 = asfloat((value302 >> 9u) + 0x3f800000u) - 1.0;
                    float sum146 = asfloat((value303 >> 9u) + 0x3f800000u) - 1.0;
                    float sum147 = asfloat((value302 * value303 + value301 >> 9u) + 0x3f800000u) - 1.0;
                    uint value304 = (value296.w ^ value296.w >> (value296.w >> 28u) + 4u) * 0x108ef2d9u;

                    value305 = value304 ^ value304 >> 22u;

                    uint2 value306 = (value305 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value307 = value306.x * value306.y + (value305 * 0x19660du + 0x3c6ef35fu);
                    uint value308 = value306.y * value307 + value306.x;
                    uint value309 = value307 * value308 + value306.y;
                    uint value310 = value308 >> 16u ^ value308;
                    uint value311 = value309 >> 16u ^ value309;
                    uint value312 = value310 * value311 + (value307 >> 16u ^ value307);
                    uint value313 = value311 * value312 + value310;
                    float sum148 = asfloat((value312 >> 9u) + 0x3f800000u) - 1.5;
                    float sum149 = asfloat((value313 >> 9u) + 0x3f800000u) - 1.5;
                    float sum150 = asfloat((value312 * value313 + value311 >> 9u) + 0x3f800000u) - 1.5;

                    sum151 = sum145 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum148 ? 1 : 0) + (sum148 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum152 = sum146 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum149 ? 1 : 0) + (sum149 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum153 = sum147 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum150 ? 1 : 0) + (sum150 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                bool condition14, condition15;
                float value291;
                uint value290, value278;
                uint2 value277;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 0)
                {
                    value278 = (value276 + 1u) * 0x19660du + 0x3c6ef35fu;
                    value277 = value276 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);

                    uint value289 = (value277.y ^ value277.y >> (value277.y >> 28u) + 4u) * 0x108ef2d9u;

                    value290 = value289 ^ value289 >> 22u;

                    if (PositioningModes == 0)
                    {
                        float2 product94 = value265.yz * value265.x;
                        float sum138 = product94.y + product94.x;
                        float sum139 = asfloat((value276 >> 9u) + 0x3f800000u) - 1.0;
                        bool condition13 = 0.5 >= sum139;
                        float dotProduct8 = dot((sum139 + (condition13 ? -0.0 : -0.5)).xx,
                            (value265.y * value265.z + sum138).xx);

                        condition14 = sum138 >= dotProduct8;
                        value291 = condition13 ? 1.0 : 0.0;
                        condition15 = product94.x >= dotProduct8;
                    }
                }

                uint value273, value274, value279, value272;

                if (PositioningModes == 1)
                {
                    uint2 value266 = (value255 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value268 = value266.x * value266.y + (value255 * 0x19660du + 0x3c6ef35fu);
                    uint value269 = value266.y * value268 + value266.x;
                    uint value270 = value268 * value269 + value266.y;
                    uint value271 = value269 >> 16u ^ value269;

                    value272 = value270 >> 16u ^ value270;
                    value273 = value271 * value272 + (value268 >> 16u ^ value268);
                    value274 = value272 * value273 + value271;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value279 = (value276 + 2u) * 0x19660du + 0x3c6ef35fu;
                    }
                }
                else
                {
                    value279 = 0x19660du;
                }

                float sum140, value292, sum141;
                uint value284, value285, value286, value287, value288;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 0)
                {
                    uint value280 = value278 * value279 + value277.x;
                    uint value281 = value280 * value279 + value278;
                    uint value283 = value281 >> 16u ^ value281;

                    if (PositioningModes == 1)
                    {
                        uint value282 = value280 * value281 + value279;

                        value284 = value282 >> 16u ^ value282;
                    }
                    else
                    {
                        value284 = 0x19660du;
                    }

                    value285 = value283 * value284 + (value280 >> 16u ^ value280);
                    value286 = value285 * value284 + value283;
                    value287 = value285 >> (PositioningModes == 0 ? 16u : 9u);
                    value288 = value286 >> (PositioningModes == 0 ? 16u : 9u);

                    if (PositioningModes == 0)
                    {
                        sum140 = asfloat(((value287 ^ value285) >> 9u) + 0x3f800000u) - 1.0;
                        sum141 = asfloat(((value288 ^ value286) >> 9u) + 0x3f800000u) - 1.0;
                        value292 = (condition14 ? sum140 : value291) - 0.5;
                    }
                }

                float value293;

                if (PositioningModes == 1)
                {
                    value292 = asfloat((value273 >> 9u) + 0x3f800000u) - 1.5;
                }
                else
                {
                    value293 = (condition15 ? sum141 : condition14 ? value291 : sum140) - 0.5;
                }

                float value294;

                if (PositioningModes == 1)
                {
                    value293 = asfloat((value274 >> 9u) + 0x3f800000u) - 1.5;
                }
                else
                {
                    value294 = (condition15 ? value291 : sum141) - 0.5;
                }

                if (PositioningModes == 1)
                {
                    value294 = asfloat((value273 * value274 + value272 >> 9u) + 0x3f800000u) - 1.5;
                }

                float sum142 = value292 * value265.x + sum137.x;
                float sum143 = value293 * value265.y + sum137.y;
                float sum144 = value294 * value265.z + sum137.z;
                float value323, sum157, sum154, product99, value325, product98, product100, value324, sum155, sum156,
                    sum159, sum158;
                uint value334, value335, value333;

                if (DirectionModes == 11)
                {
                    float3 ratio8 = rcp(value265);
                    float product95 = ratio8.x * (value265.x * value292);
                    float product96 = ratio8.y * (value265.y * value293);
                    float product97 = ratio8.z * (value265.z * value294);
                    float value295 = max(abs(product97), max(abs(product96), abs(product95)));
                    bool condition16 = 0.0 < sum142;
                    bool condition17 = 0.0 < sum143;
                    bool condition18 = 0.0 < sum144;

                    product98 = float((value295 == abs(product95) ? 1 : 0)
                        * ((condition16 ? 1 : 0) + (sum142 < 0.0 ? -1 : 0)));
                    product99 = float((value295 == abs(product96) ? 1 : 0)
                        * ((condition17 ? 1 : 0) + (sum143 < 0.0 ? -1 : 0)));
                    product100 = float((value295 == abs(product97) ? 1 : 0)
                        * ((condition18 ? 1 : 0) + (sum144 < 0.0 ? -1 : 0)));
                }
                else
                {
                    uint value336;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint2 value315 = (value290 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value314 = value290 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value316 = value315.x * value315.y + value314.x;
                        uint value317 = value315.y * value316 + value315.x;
                        uint value318 = value316 * value317 + value315.y;
                        uint value319 = value317 >> 16u ^ value317;
                        uint value320 = value318 >> 16u ^ value318;
                        uint value321 = value319 * value320 + (value316 >> 16u ^ value316);
                        uint value322 = value320 * value321 + value319;

                        sum154 = asfloat((value321 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                        sum155 = asfloat((value322 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                        sum156 = asfloat((value321 * value322 + value320 >> 9u) + 0x3f800000u)
                            + (PositioningModes == 0 ? -1.0 : -1.5);

                        uint value326 = (value314.y ^ value314.y >> (value314.y >> 28u) + 4u) * 0x108ef2d9u;

                        value290 = value326 ^ value326 >> 22u;

                        if (PositioningModes == 0)
                        {
                            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5
                                || DirectionModes == 6)
                            {
                                uint2 value328 = (value290 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                                uint2 value327 = value290 * uint2(0x19660du, 0x2c9277b5u)
                                    + uint2(0x3c6ef35fu, 0xac564b05u);
                                uint value329 = value328.x * value328.y + value327.x;
                                uint value330 = value328.y * value329 + value328.x;
                                uint value331 = value329 * value330 + value328.y;
                                uint value332 = value330 >> 16u ^ value330;

                                value333 = value331 >> 16u ^ value331;
                                value334 = value332 * value333 + (value329 >> 16u ^ value329);
                                value335 = value333 * value334 + value332;
                                value336 = (value327.y ^ value327.y >> (value327.y >> 28u) + 4u) * 0x108ef2d9u;
                            }

                            value323 = sum154;
                        }
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value323 = asfloat(value287 + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value324 = sum155;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value324 = asfloat(value288 + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value325 = sum156;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 1)
                    {
                        value325 = asfloat((value285 * value286 + value284 >> 9u) + 0x3f800000u) - 1.0;
                    }

                    if (DirectionModes == 3)
                    {
                        sum157 = value323 * 2.0 - 1.0;
                        sum158 = value324 * 2.0 - 1.0;
                        sum159 = value325 * 2.0 - 1.0;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value290 = value336 ^ value336 >> 22u;
                    }
                }

                float sum160, sum162, sum161;
                float3 value339;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14) && PositioningModes == 1)
                {
                    value290 = value276;
                }
                else
                {
                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        sum154 = asfloat((value334 >> 9u) + 0x3f800000u) - 1.5;
                        sum155 = asfloat((value335 >> 9u) + 0x3f800000u) - 1.5;
                        sum156 = asfloat((value334 * value335 + value333 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    float sum163, value337, sum164, sum165;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        sum160 = value323 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum154 ? 1 : 0) + (sum154 < 0.0 ? -1 : 0)) + sum151;
                        sum161 = value324 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum155 ? 1 : 0) + (sum155 < 0.0 ? -1 : 0)) + sum152;
                        sum162 = value325 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum156 ? 1 : 0) + (sum156 < 0.0 ? -1 : 0)) + sum153;

                        if (DirectionModes == 1)
                        {
                            sum163 = sum142 - sum160;
                            sum164 = sum143 - sum161;
                            sum165 = sum144 - sum162;
                            value337 = dot(float3(sum163, sum164, sum165), float3(sum163, sum164, sum165));
                        }
                    }
                    else if (DirectionModes == 3)
                    {
                        value337 = dot(float3(sum157, sum158, sum159), float3(sum157, sum158, sum159));
                    }

                    float3 value338;

                    if (DirectionModes == 1)
                    {
                        value338 = normalize(float3(sum163, sum164, sum165));
                    }
                    else if (DirectionModes == 3)
                    {
                        value338 = normalize(float3(sum157, sum158, sum159));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value339 = value337 < 1e-07 ? 0.0 : value338;
                        product98 = value339.x;
                        product99 = value339.y;
                        product100 = value339.z;
                    }
                }

                float value389;

                if (g_asymmetryEnabled)
                {
                    float value387, value386, value388;
                    uint value363, value345, value362, value347, value346;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value340 = value251 * 0x19660du + 0x3c6ef35fu;
                        uint value341 = value340.y * value340.z + value340.x;
                        uint value342 = value340.z * value341 + value340.y;
                        uint value343 = value341 * value342 + value340.z;
                        uint value344 = value342 >> 16u ^ value342;

                        value345 = value343 >> 16u ^ value343;
                        value346 = value344 * value345 + (value341 >> 16u ^ value341);
                        value347 = value345 * value346 + value344;
                    }
                    else
                    {
                        uint value356;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value348 = value305 * 0x2c9277b5u + 0xac564b05u;
                            uint value349 = (value348 ^ value348 >> (value348 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value350 = value349 ^ value349 >> 22u;
                            uint2 value351 = (value350 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value352 = value351.x * value351.y + (value350 * 0x19660du + 0x3c6ef35fu);
                            uint value353 = value351.y * value352 + value351.x;
                            uint value354 = value352 * value353 + value351.y;
                            uint value355 = value353 >> 16u ^ value353;

                            value356 = value354 >> 16u ^ value354;
                            value346 = value355 * value356 + (value352 >> 16u ^ value352);
                            value347 = value356 * value346 + value355;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value386 = value339.x;
                        }
                        else if (DirectionModes == 11)
                        {
                            value386 = product98;
                        }
                        else if (DirectionModes == 12 || DirectionModes == 14)
                        {
                            value386 = 0.0;
                        }
                        else if (DirectionModes == 13)
                        {
                            value386 = -1.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value386 = -sum160;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value387 = value339.y;
                        }
                        else if (DirectionModes == 11)
                        {
                            value387 = product99;
                        }
                        else if (DirectionModes == 12)
                        {
                            value387 = 1.0;
                        }
                        else if (DirectionModes >= 13)
                        {
                            value387 = 0.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value387 = -sum161;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3)
                        {
                            value388 = value339.z;
                        }
                        else if (DirectionModes == 11)
                        {
                            value388 = product100;
                        }
                        else if (DirectionModes == 12 || DirectionModes == 13)
                        {
                            value388 = 0.0;
                        }
                        else if (DirectionModes == 14)
                        {
                            value388 = 1.0;
                        }
                        else if (DirectionModes == 5)
                        {
                            value388 = -sum162;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                        {
                            uint3 value357 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value358 = value357.y * value357.z + value357.x;
                            uint value359 = value357.z * value358 + value357.y;
                            uint value360 = value358 * value359 + value357.z;
                            uint value361 = value359 >> 16u ^ value359;

                            value362 = value360 >> 16u ^ value360;
                            value363 = value361 * value362 + (value358 >> 16u ^ value358);
                            value347 = value362 * value363 + value361;
                        }
                        else
                        {
                            value363 = value346 * value347 + value356;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value363 = value346 * value347 + value345;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        value346 = value363 * value347 + value362;
                    }

                    float product101 = g_noiseParameters1.x * (asfloat((value363 >> 9u) + 0x3f800000u) - 1.0);
                    float sum166 = g_noiseParameters1.x * (asfloat((value347 >> 9u) + 0x3f800000u) - 1.0) + sum143;
                    float product102 = g_noiseParameters1.x * (asfloat((value346 >> 9u) + 0x3f800000u) - 1.0);
                    float value364;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        value364 = product101;
                    }
                    else
                    {
                        value364 = product102;
                        product102 = product101;
                    }

                    float sum167 = value364 + sum142;
                    float sum168 = product102 + sum144;
                    float value365 = 1.0;
                    float value366 = 0.0;
                    float value367 = 0.0;
                    float value370 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value368 = 0.0;
                    float value369 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product103 = sum167 * value370;
                        float product104 = sum166 * value370;
                        float product105 = sum168 * value370;
                        float product106 = sum167 * value370;
                        float product107 = sum166 * value370;
                        float product108 = sum168 * value370;
                        float sum170, sum174, product117, product118, sum179, sum202, sum204, sum211, product139,
                            sum251, product165, product168, sum254, product170, sum206, sum207, sum238, sum240, sum242,
                            sum208, sum210, sum245, sum248, sum212, sum253, product137, product164, product138, sum213,
                            product167, sum256, sum215, product135, product166, product136, sum199, product169, sum255;
                        float3 sum214, sum257;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value371 = floor(product103);
                            float value372 = floor(product104);
                            float value373 = floor(product105);
                            float sum169 = product106 - value371;

                            sum170 = product107 - value372;
                            sum215 = product108 - value373;

                            float sum216 = sum215 - 1.0;
                            float sum217 = value371 - floor(value371 * 0.014492754) * 69.0;
                            float sum218 = value372 - floor(value372 * 0.014492754) * 69.0;
                            float sum219 = value373 - floor(value373 * 0.014492754) * 69.0;
                            float sum220 = sum217 + 50.0;
                            float sum221 = sum218 + 161.0;
                            float sum222 = (67.5 >= sum217 ? 1.0 : 0.0) * (sum217 + 1.0) + 50.0;
                            float sum223 = (67.5 >= sum218 ? 1.0 : 0.0) * (sum218 + 1.0) + 161.0;
                            float product140 = sum220 * sum220;
                            float product141 = sum221 * sum221;
                            float product142 = sum222 * sum222;
                            float product143 = sum223 * sum223;
                            float product144 = product141 * product140;
                            float product145 = product141 * product142;
                            float product146 = product143 * product140;
                            float product147 = product143 * product142;
                            float3 ratio11 = rcp(sum219 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio12 = rcp((67.5 >= sum219 ? 1.0 : 0.0) * (sum219 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum224 = frac(ratio11 * product144) - 0.49999;
                            float3 sum225 = frac(ratio11 * product145) - 0.49999;
                            float3 sum226 = frac(ratio11 * product146) - 0.49999;
                            float3 sum227 = frac(ratio11 * product147) - 0.49999;
                            float3 sum228 = frac(ratio12 * product144) - 0.49999;
                            float3 sum229 = frac(ratio12 * product145) - 0.49999;
                            float3 sum230 = frac(ratio12 * product146) - 0.49999;
                            float3 sum231 = frac(ratio12 * product147) - 0.49999;
                            float2 product148 = sum224.xz * sum224.xz;
                            float2 product149 = sum225.xz * sum225.xz;
                            float2 product150 = sum226.xz * sum226.xz;
                            float2 product151 = sum227.xz * sum227.xz;
                            float2 product152 = sum228.xz * sum228.xz;
                            float2 product153 = sum229.xz * sum229.xz;
                            float2 product154 = sum230.xz * sum230.xz;
                            float2 product155 = sum231.xz * sum231.xz;
                            float3 product156 = sum224 * rsqrt(product148.y + (product148.x + sum224.y * sum224.y));
                            float3 product157 = sum225 * rsqrt(product149.y + (product149.x + sum225.y * sum225.y));
                            float3 product159 = sum227 * rsqrt(product151.y + (product151.x + sum227.y * sum227.y));
                            float3 product158 = sum226 * rsqrt(product150.y + (product150.x + sum226.y * sum226.y));
                            float3 product160 = sum228 * rsqrt(product152.y + (product152.x + sum228.y * sum228.y));
                            float3 product161 = sum229 * rsqrt(product153.y + (product153.x + sum229.y * sum229.y));
                            float3 product163 = sum231 * rsqrt(product155.y + (product155.x + sum231.y * sum231.y));
                            float3 product162 = sum230 * rsqrt(product154.y + (product154.x + sum230.y * sum230.y));
                            float sum232 = sum169 - 1.0;
                            float2 sum233 = sum170 + float2(0.0, -1.0);
                            float sum234 = sum215 * product156.z + (sum169 * product156.x + product156.y * sum233.x);
                            float sum235 = sum215 * product158.z + (sum169 * product158.x + product158.y * sum233.y);
                            float sum236 = sum216 * product160.z + (sum169 * product160.x + product160.y * sum233.x);
                            float sum237 = sum216 * product162.z + (sum169 * product162.x + product162.y * sum233.y);

                            sum238 = sum215 * product157.z + (sum232 * product157.x + product157.y * sum233.x) - sum234;

                            float3 sum239 = product157 - product156;

                            sum240 = sum235 - sum234;

                            float3 sum241 = product158 - product156;

                            sum242 = sum236 - sum234;

                            float3 sum243 = product160 - product156;
                            float3 sum244 = product159 - product158;

                            sum245 = sum215 * product159.z + (sum232 * product159.x + product159.y * sum233.y) - sum235
                                - sum238;

                            float3 sum246 = product161 - product160;
                            float sum247 = sum216 * product161.z + (sum232 * product161.x + product161.y * sum233.x)
                                - sum236;

                            sum248 = sum247 - sum238;

                            float3 sum249 = sum246 - sum239;
                            float3 sum250 = product162 - product160;

                            sum251 = sum237 - sum236 - sum240;

                            float3 sum252 = product163 - product162 - sum246 - (sum244 - sum239);

                            sum253 = sum216 * product163.z + (sum232 * product163.x + product163.y * sum233.y) - sum237
                                - sum247 - sum245;
                            product164 = sum169 * sum169;
                            product165 = sum170 * sum170;
                            product166 = sum215 * sum215;
                            product167 = sum169 * product164 * (sum169 * (sum169 * 6.0 - 15.0) + 10.0);
                            product168 = sum170 * product165 * (sum170 * (sum170 * 6.0 - 15.0) + 10.0);
                            product169 = sum215 * product166 * (sum215 * (sum215 * 6.0 - 15.0) + 10.0);
                            sum254 = sum170 * 30.0 - 60.0;
                            sum255 = sum215 * 30.0 - 60.0;
                            sum256 = sum169 * (sum169 * 30.0 - 60.0) + 30.0;
                            sum257 = product169 * (product167 * (product168 * sum252 + sum249) + sum243)
                                + (product168 * lerp(sum241, sum250, product169)
                                + (product167 * lerp(sum239, sum244, product168) + product156));
                            product170 = sum253 * product167;
                        }
                        else
                        {
                            float value374 = floor(product106);
                            float sum171 = value374 - floor(value374 * 0.014492754) * 69.0;
                            float sum172 = sum171 + 50.0;
                            float sum173 = (67.5 >= sum171 ? 1.0 : 0.0) * (sum171 + 1.0) + 50.0;
                            float product109 = sum172 * sum172;
                            float product110 = sum173 * sum173;
                            float value375 = floor(product107);

                            sum174 = product104 - value375;

                            float sum175 = value375 - floor(value375 * 0.014492754) * 69.0;
                            float sum176 = sum175 + 161.0;
                            float sum177 = (67.5 >= sum175 ? 1.0 : 0.0) * (sum175 + 1.0) + 161.0;
                            float product111 = sum176 * sum176;
                            float product112 = sum177 * sum177;
                            float product113 = product111 * product109;
                            float product114 = product111 * product110;
                            float product115 = product112 * product109;
                            float product116 = product112 * product110;
                            float2 sum178 = sum174 + float2(0.0, -1.0);

                            product117 = sum174 * sum174;
                            product118 = sum174 * product117 * (sum174 * (sum174 * 6.0 - 15.0) + 10.0);
                            sum179 = sum174 * 30.0 - 60.0;

                            float value376 = floor(product108);
                            float sum180 = product105 - value376;
                            float sum181 = sum180 - 1.0;
                            float sum182 = value376 - floor(value376 * 0.014492754) * 69.0;
                            float3 ratio9 = rcp(sum182 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum182 ? 1.0 : 0.0) * (sum182 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum183 = frac(ratio9 * product113) - 0.49999;
                            float3 sum184 = frac(ratio9 * product114) - 0.49999;
                            float3 sum185 = frac(ratio9 * product115) - 0.49999;
                            float3 sum186 = frac(ratio9 * product116) - 0.49999;
                            float3 sum187 = frac(ratio10 * product113) - 0.49999;
                            float3 sum188 = frac(ratio10 * product114) - 0.49999;
                            float3 sum189 = frac(ratio10 * product115) - 0.49999;
                            float3 sum190 = frac(ratio10 * product116) - 0.49999;
                            float2 product119 = sum183.xz * sum183.xz;
                            float2 product120 = sum184.xz * sum184.xz;
                            float2 product121 = sum185.xz * sum185.xz;
                            float2 product122 = sum186.xz * sum186.xz;
                            float2 product123 = sum187.xz * sum187.xz;
                            float2 product124 = sum188.xz * sum188.xz;
                            float2 product125 = sum189.xz * sum189.xz;
                            float2 product126 = sum190.xz * sum190.xz;
                            float3 product127 = sum183 * rsqrt(product119.y + (product119.x + sum183.y * sum183.y));
                            float3 product128 = sum184 * rsqrt(product120.y + (product120.x + sum184.y * sum184.y));
                            float3 product130 = sum186 * rsqrt(product122.y + (product122.x + sum186.y * sum186.y));
                            float3 product129 = sum185 * rsqrt(product121.y + (product121.x + sum185.y * sum185.y));
                            float3 product131 = sum187 * rsqrt(product123.y + (product123.x + sum187.y * sum187.y));
                            float3 product132 = sum188 * rsqrt(product124.y + (product124.x + sum188.y * sum188.y));
                            float3 product134 = sum190 * rsqrt(product126.y + (product126.x + sum190.y * sum190.y));
                            float3 product133 = sum189 * rsqrt(product125.y + (product125.x + sum189.y * sum189.y));
                            float3 sum191 = product128 - product127;
                            float3 sum192 = product129 - product127;
                            float3 sum193 = product131 - product127;
                            float3 sum194 = product130 - product129;
                            float3 sum195 = product132 - product131;
                            float3 sum196 = sum195 - sum191;
                            float3 sum197 = product133 - product131;
                            float3 sum198 = product134 - product133 - sum195 - (sum194 - sum191);

                            product135 = sum180 * sum180;
                            product136 = sum180 * product135 * (sum180 * (sum180 * 6.0 - 15.0) + 10.0);
                            sum199 = sum180 * (sum180 * 30.0 - 60.0) + 30.0;

                            float sum200 = product103 - value374;
                            float sum201 = sum200 - 1.0;

                            sum202 = sum180 * product127.z + (sum200 * product127.x + product127.y * sum178.x);

                            float sum203 = sum180 * product129.z + (sum200 * product129.x + product129.y * sum178.y);

                            sum204 = sum181 * product131.z + (sum200 * product131.x + product131.y * sum178.x);

                            float sum205 = sum181 * product133.z + (sum200 * product133.x + product133.y * sum178.y);

                            sum206 = sum180 * product128.z + (sum201 * product128.x + product128.y * sum178.x) - sum202;
                            sum207 = sum203 - sum202;
                            sum208 = sum180 * product130.z + (sum201 * product130.x + product130.y * sum178.y) - sum203
                                - sum206;

                            float sum209 = sum181 * product132.z + (sum201 * product132.x + product132.y * sum178.x)
                                - sum204;

                            sum210 = sum209 - sum206;
                            sum211 = sum205 - sum204 - sum207;
                            sum212 = sum181 * product134.z + (sum201 * product134.x + product134.y * sum178.y) - sum205
                                - sum209 - sum208;
                            product137 = sum200 * sum200;
                            product138 = sum200 * product137 * (sum200 * (sum200 * 6.0 - 15.0) + 10.0);
                            sum213 = sum200 * (sum200 * 30.0 - 60.0) + 30.0;
                            sum214 = product136 * (product138 * (product118 * sum198 + sum196) + sum193)
                                + (product118 * lerp(sum192, sum197, product136)
                                + (product138 * lerp(sum191, sum194, product118) + product127));
                            product139 = sum212 * product138;
                        }

                        float value377;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value377 = dot(float4(sum238, sum245 * product168, product169 * sum248, product169
                                * (sum253 * product168)), (product164 * sum256).xxxx) + sum257.x;
                        }
                        else
                        {
                            value377 = sum214.x + dot(float4(sum206, sum208 * product118, product136 * sum210,
                                product136 * (sum212 * product118)), (sum213 * product137).xxxx);
                        }

                        float value378;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value378 = dot(float4(sum240, product167 * sum245, product169 * sum251, product169
                                * product170), (product165 * (sum170 * sum254 + 30.0)).xxxx) + sum257.y;
                        }
                        else
                        {
                            value378 = dot(float4(sum207, sum208 * product138, product136 * sum211, product136
                                * product139), ((sum174 * sum179 + 30.0) * product117).xxxx) + sum214.y;
                        }

                        float value379;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value379 = dot(float4(sum242, product167 * sum248, product168 * sum251, product168
                                * product170), (product166 * (sum215 * sum255 + 30.0)).xxxx) + sum257.z;
                        }
                        else
                        {
                            value379 = dot(float4(sum204 - sum202, product138 * sum210, product118 * sum211, product118
                                * product139), (sum199 * product135).xxxx) + sum214.z;
                        }

                        value366 += value365;
                        value367 += value365 * value377 * 1.1547005;
                        value370 *= g_noiseParameters0.w;
                        index5 += 1;
                        value368 += value365 * value378 * 1.1547005;
                        value369 += value365 * value379 * 1.1547005;
                        value365 *= g_noiseParameters0.z;
                    }

                    float ratio13 = value367 / value366;
                    float value380;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value380 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value380 = ratio13;
                    }

                    float value381;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value381 = ratio13;
                    }
                    else
                    {
                        value381 = g_asymmetryInfluence.y;
                    }

                    float ratio14 = value368 / value366;
                    float value382;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value382 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value382 = ratio14;
                    }

                    float value383;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value383 = ratio14;
                    }
                    else
                    {
                        value383 = g_asymmetryInfluence.y;
                    }

                    float ratio15 = value369 / value366;
                    float value384;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value384 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value384 = ratio15;
                    }

                    float value385;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value385 = ratio15;
                    }
                    else
                    {
                        value385 = g_asymmetryInfluence.y;
                    }

                    product98 = ratio13 * value380;
                    product99 = ratio14 * value382;
                    product100 = ratio15 * value384;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        product98 += value386;
                        product99 += value387;
                        product100 += value388;
                    }

                    value389 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio13, ratio14, ratio15)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum142 += value381 * product98 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                    sum143 += value383 * product99 * g_asymmetryInfluence.x + ratio14 * g_noiseParameters1.z;
                    sum144 += value385 * product100 * g_asymmetryInfluence.x + ratio15 * g_noiseParameters1.z;
                }
                else
                {
                    value389 = 1.0;

                    if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 14)
                    {
                        product98 = 0.0;
                    }
                    else if (DirectionModes == 13)
                    {
                        product98 = -1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product98 = -sum160;
                    }

                    if (DirectionModes == 0 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        product99 = 0.0;
                    }
                    else if (DirectionModes == 12)
                    {
                        product99 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product99 = -sum161;
                    }

                    if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 13)
                    {
                        product100 = 0.0;
                    }
                    else if (DirectionModes == 14)
                    {
                        product100 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product100 = -sum162;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value391);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value391);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value391 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value392 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction7 = normalize(float3(f16tof32(value392 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value393 = abs(direction7.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum258 = value393 * direction7.yzx - direction7 * value393.yzx;
                float3 direction8;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction8 = normalize(sum258.xzy);
                }

                float2 sum267;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum267 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value394;
                float2 product172;
                float3 direction9;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    direction9 = normalize(sum258.zxy);
                    product172 = direction7.xz * direction9.xz;
                    value394 = direction9.y;
                }
                else
                {
                    value394 = direction8.x;
                    direction9 = direction8.yyz;
                }

                float3 product171 = direction7 * direction9.yzx;
                float sum259 = direction7.y * value394 - product171.z;
                float value395;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    value395 = product172.x;
                }
                else
                {
                    value395 = product171.x;
                }

                float sum261 = value395 - product171.y;
                float dotProduct9 = dot(float4(sum142, sum143, sum144, 1.0),
                    float4(direction9.z, sum259, direction7.x, asfloat(sensorDataStaticX1)));
                float dotProduct11 = dot(float4(sum142, sum143, sum144, 1.0),
                    float4(value394, sum261, direction7.z, asfloat(sensorDataStaticXy1.x)));
                float value402, dotProduct10;
                float3 direction12, direction13;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                    || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum260 = product172.y - product171.x;
                    float sum262, sum264;

                    if (DirectionModes == 2)
                    {
                        sum262 = dotProduct9 - sum160;
                        sum264 = dotProduct11 - sum162;
                    }

                    float3 value396;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct10 = dot(float4(sum142, sum143, sum144, 1.0),
                            float4(direction9.x, sum260, direction7.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum263 = dotProduct10 - sum161;

                            value396 = dot(float3(sum262, sum263, sum264), float3(sum262, sum263, sum264)) < 1e-07
                                ? 0.0 : normalize(float3(sum262, sum263, sum264));
                            direction12 = normalize(value396);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        float dotProduct12 = dot(float3(product98, product99, product100),
                            float3(direction9.z, sum259, direction7.x));
                        float dotProduct13 = dot(float3(product98, product99, product100),
                            float3(direction9.x, sum260, direction7.y));
                        float dotProduct14 = dot(float3(product98, product99, product100),
                            float3(direction9.y, sum261, direction7.z));

                        direction13 = normalize(float3(dotProduct12, dotProduct13, dotProduct14));
                        value402 = dot(float3(dotProduct12, dotProduct13, dotProduct14),
                            float3(dotProduct12, dotProduct13, dotProduct14));
                    }
                    else if (DirectionModes == 2)
                    {
                        value402 = dot(value396, value396);
                    }
                }

                if (DirectionModes == 6)
                {
                    value402 = dot(float3(-sum160, -sum161, -sum162), float3(-sum160, -sum161, -sum162));
                }

                bool condition19;
                float value404;
                float2 value405;

                if (DirectionModes != 4)
                {
                    condition19 = value402 < 1e-07;

                    float2 value403;
                    float3 direction11;

                    if (DirectionModes == 6)
                    {
                        direction11 = normalize(float3(-sum160, -sum161, -sum162));
                        value403 = direction11.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                            || DirectionModes == 5)
                        {
                            value403 = direction13.xy;
                        }
                        else
                        {
                            value403 = direction12.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14
                            || DirectionModes == 5)
                        {
                            value404 = direction13.z;
                        }
                        else
                        {
                            value404 = direction12.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value404 = direction11.x;
                    }

                    value405 = condition19 ? 0.0 : value403;
                }

                float product173, value401;
                float2 sum270;
                float3 direction10;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum265 = min(max(dotProduct9, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum266 = min(max(dotProduct11, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value397 = min(sum267.x, max(floor(sum265 * g_atlasDescHM.grid.x), 0.0));
                    float value398 = min(sum267.y, max(floor(sum266 * g_atlasDescHM.grid.y), 0.0));
                    float sum268 = sum265 * g_atlasDescHM.grid.x - value397;
                    float sum269 = sum266 * g_atlasDescHM.grid.y - value398;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value397 + 0.5) * g_atlasDescHM.grid.z, (value398 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value399 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value400 = floor(atlasIndirectHMSample1.x - value399 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value400 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value400 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum268);
                    float blended10 = lerp((value399 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value399 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum269);
                    float atlasTilesHMX1;
                    float2 blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum270 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product173 = sum270.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction10 = normalize(float3(product173, 1.0, sum270.y));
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

                        dotProduct10 = atlasTilesHMX1 + g_terrainOffset;
                    }
                    else
                    {
                        value401 = rsqrt(dot(float3(-sum270.x, 1.0, sum270.y), float3(product173, 1.0, sum270.y)));
                    }
                }

                float value406;

                if (DirectionModes != 4)
                {
                    value406 = value405.y;
                }
                else if (StickToTerrain)
                {
                    value406 = direction10.z;
                }
                else
                {
                    value406 = value401 * 1.0;
                }

                float value407;

                if (DirectionModes != 4)
                {
                    value407 = value405.x;
                }
                else if (StickToTerrain)
                {
                    value407 = direction10.y;
                }
                else
                {
                    value407 = value401 * sum270.y;
                }

                float value408;

                if (DirectionModes != 4)
                {
                    value408 = condition19 ? 0.0 : value404;
                }
                else if (StickToTerrain)
                {
                    value408 = direction10.x;
                }
                else
                {
                    value408 = value401 * product173;
                }

                float product182, value409, value425, product183, product181;
                uint value418;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value390 + 48u);

                    value409 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value410 = value290 * 0x2c9277b5u + 0xac564b05u;
                    uint value411 = (value410 ^ value410 >> (value410 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value412 = value411 ^ value411 >> 22u;
                    float particleCurvesX5 = asfloat((value412 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value409 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product174 = value389 * blended12;
                    uint value413 = (g_syncVelocityAndInertia ? value290 : value412) * 0x2c9277b5u + 0xac564b05u;
                    uint value414 = (value413 ^ value413 >> (value413 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value415 = value414 >> 22u;
                    uint value416 = value412 * 0x2c9277b5u + 0xac564b05u;
                    uint value417 = (value416 ^ value416 >> (value416 >> 28u) + 4u) * 0x108ef2d9u;

                    value418 = value417 ^ value417 >> 22u;

                    float3 product175 = direction7
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value414 ^ value415) >> 9u) + 0x3f800000u) - 1.0));
                    float product176 = value406 * product174;
                    float product177 = value407 * product174;
                    float value419;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value419 = product177;
                    }
                    else
                    {
                        value419 = product176;
                    }

                    float product178 = value408 * product174;
                    float value420;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                    {
                        value420 = product177;
                    }
                    else
                    {
                        value420 = product178;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product178 = product176;
                        }
                        else
                        {
                            product178 = product177;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value421 = value418 * 0x2c9277b5u + 0xac564b05u;
                        uint value422 = (value421 ^ value421 >> (value421 >> 28u) + 4u) * 0x108ef2d9u;

                        value418 = value422 ^ value422 >> 22u;

                        float sum271 = asfloat((value418 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product179 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum271;

                        dotProduct9 += product179.x;
                        dotProduct11 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum271;
                        dotProduct10 += product179.y;
                    }

                    value425 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product182 = value420 + product175.x;
                    product183 = product178 + product175.z;
                    product181 = value419 + product175.y;
                }
                else
                {
                    uint value423 = value290 * 0x2c9277b5u + 0xac564b05u;
                    uint value424 = (value423 ^ value423 >> (value423 >> 28u) + 4u) * 0x108ef2d9u;

                    value418 = value424 ^ value424 >> 22u;

                    float particleCurvesX6 = asfloat((value418 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product180 = value389 * blended13;

                    product181 = product180 * value406;
                    product182 = product180 * value407;
                    product183 = product180 * value408;
                    value425 = 1.0;
                    value409 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next1 = product183;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product183 = product181;
                        }
                        else
                        {
                            product183 = product182;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product181 = product182;
                        }

                        product182 = next1;
                    }
                }

                uint value426 = value418 * 0x2c9277b5u + 0xac564b05u;
                uint value427 = (value426 ^ value426 >> (value426 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value427 ^ value427 >> 22u;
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
                        float3(value409 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct15 = dot(float3(product182, product181, product183),
                    float3(product182, product181, product183));

                if (0.5 < g_survivability.z)
                {
                    uint value428 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value429 = (value428 ^ value428 >> (value428 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value429 ^ value429 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct15 < blended15 * blended15)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value249, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value430 = uint(min(blended14, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value431 = deadListValue1 * g_particleStride;
                        uint3 value432 = value431 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value432.x,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        g_particles.Store3(value432.z,
                            uint3(asuint(product182), asuint(product181), asuint(product183)));
                        g_particles.Store(value432.y, (value430 << 20)
                            | (uint(min(float(value430) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value425 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value409 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition20 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value433 = g_syncVelocityAndSize ? value290 : value418;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value434 = uint(g_behaviourFields[index8].w);
                            bool condition21 = value434 == g_fieldOffsets[1].z;
                            uint value435 = (condition20 && condition21 ? value433 : index7) * 0x2c9277b5u
                                + 0xac564b05u;
                            uint value436 = (value435 ^ value435 >> (value435 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value436 ^ value436 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value431 + value434,
                                asuint((condition21 ? value425 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value437 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value438 = (value437 ^ value437 >> (value437 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value438 ^ value438 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value440 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value439 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value441 = value440.x * value440.y + value439.x;
                            uint value442 = value440.y * value441 + value440.x;
                            uint value443 = value441 * value442 + value440.y;
                            uint value444 = value442 >> 16u ^ value442;
                            uint value445 = value443 >> 16u ^ value443;
                            uint value446 = value444 * value445 + (value441 >> 16u ^ value441);
                            uint value447 = value445 * value446 + value444;
                            uint value448 = value446 >> 9u;
                            uint value449 = value447 >> 9u;
                            uint value450 = value446 * value447 + value445 >> 9u;
                            float3 value451 = g_randomAxis
                                ? float3(asfloat(value448 + 0x3f800000u) - 1.0, asfloat(value449 + 0x3f800000u) - 1.0,
                                asfloat(value450 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value452 = (value439.y ^ value439.y >> (value439.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value453 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value454 = (value452 ^ value452 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value455 = (value454 ^ value454 >> (value454 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum272 = asfloat(((value455 ^ value455 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum272);
                            uint3 value456 = f32tof16(dot(value451, value451) < 1e-07 ? 0.5 : normalize(value451) * 0.5
                                + 0.5);
                            uint2 value457 = value456.xy << uint2(17u, 6u);

                            g_particles.Store2(value431 + g_fieldOffsets[0].w,
                                uint2(((value457.y & 0x1ffc00u & 0x1fffffu) | (value457.x & 0xffe00000u))
                                + (value456.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value453.x, value453.y, sum272))));
                        }

                        float4 value458;

                        if (condition12)
                        {
                            g_particles.Store3(value431 + g_fieldOffsets[2].z, asuint(value264));

                            float product184 = float(asuint(value263) >> 24u) * g_colorModifier.x;
                            float2 product185 = float2(asuint(value263) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value458 = g_injectAlbedoColor
                                ? float4(product184 * 0.003921569, product185 * 0.003921569,
                                float(asuint(value263) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value458 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value431 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value458 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value409, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value459 = uint4(value458 * 255.0);

                            g_particles.Store(value431 + g_fieldOffsets[2].w, (value459.w & 255u)
                                | (((value459.x << 24) | ((((value459.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value459.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value460 = f32tof16(normalize(float3(product182, product181, product183)) * 0.5
                                + 0.5);
                            uint2 value461 = value460.xy << uint2(17u, 6u);

                            g_particles.Store(value431 + g_fieldOffsets[3].z,
                                ((value461.y & 0x1ffc00u & 0x1fffffu) | (value461.x & 0xffe00000u))
                                + (value460.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value462 = uint(min(blended14, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value463 = deadListValue1 * g_particleStride;
                    uint3 value464 = value463 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value464.x,
                        uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    g_particles.Store3(value464.z, uint3(asuint(product182), asuint(product181), asuint(product183)));
                    g_particles.Store(value464.y, (value462 << 20)
                        | (uint(min(float(value462) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value425 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value409 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition22 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value465 = g_syncVelocityAndSize ? value290 : value418;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value466 = uint(g_behaviourFields[index9].w);
                        bool condition23 = value466 == g_fieldOffsets[1].z;
                        uint value467 = (condition22 && condition23 ? value465 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value468 = (value467 ^ value467 >> (value467 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value468 ^ value468 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value463 + value466,
                            asuint((condition23 ? value425 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value469 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value470 = (value469 ^ value469 >> (value469 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value470 ^ value470 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value472 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value471 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value473 = value472.x * value472.y + value471.x;
                        uint value474 = value472.y * value473 + value472.x;
                        uint value475 = value473 * value474 + value472.y;
                        uint value476 = value474 >> 16u ^ value474;
                        uint value477 = value475 >> 16u ^ value475;
                        uint value478 = value476 * value477 + (value473 >> 16u ^ value473);
                        uint value479 = value477 * value478 + value476;
                        uint value480 = value478 >> 9u;
                        uint value481 = value479 >> 9u;
                        uint value482 = value478 * value479 + value477 >> 9u;
                        float3 value483 = g_randomAxis
                            ? float3(asfloat(value480 + 0x3f800000u) - 1.0, asfloat(value481 + 0x3f800000u) - 1.0,
                            asfloat(value482 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value484 = (value471.y ^ value471.y >> (value471.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value485 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value486 = (value484 ^ value484 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value487 = (value486 ^ value486 >> (value486 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum273 = asfloat(((value487 ^ value487 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum273);
                        uint3 value488 = f32tof16(dot(value483, value483) < 1e-07 ? 0.5 : normalize(value483) * 0.5
                            + 0.5);
                        uint2 value489 = value488.xy << uint2(17u, 6u);

                        g_particles.Store2(value463 + g_fieldOffsets[0].w,
                            uint2(((value489.y & 0x1ffc00u & 0x1fffffu) | (value489.x & 0xffe00000u))
                            + (value488.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value485.x, value485.y, sum273))));
                    }

                    float4 value490;

                    if (condition12)
                    {
                        g_particles.Store3(value463 + g_fieldOffsets[2].z, asuint(value264));

                        float product186 = float(asuint(value263) >> 24u) * g_colorModifier.x;
                        float2 product187 = float2(asuint(value263) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value490 = g_injectAlbedoColor
                            ? float4(product186 * 0.003921569, product187 * 0.003921569, float(asuint(value263) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value490 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value463 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value490 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value409, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value491 = uint4(value490 * 255.0);

                        g_particles.Store(value463 + g_fieldOffsets[2].w, (value491.w & 255u)
                            | (((value491.x << 24) | ((((value491.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value491.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value492 = f32tof16(normalize(float3(product182, product181, product183)) * 0.5 + 0.5);
                        uint2 value493 = value492.xy << uint2(17u, 6u);

                        g_particles.Store(value463 + g_fieldOffsets[3].z,
                            ((value493.y & 0x1ffc00u & 0x1fffffu) | (value493.x & 0xffe00000u))
                            + (value492.z >> 5u & 1023u));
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

            float3 sum = g_epicenterOffsetModifier + g_cuboidParams0.xyz;
            float3 value16 = max(g_emitterSizeModifier * g_cuboidParams1.xyz, 0.0);
            uint value18 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value26 = (value18 ^ value18 >> (value18 >> 28u) + 4u) * 0x108ef2d9u;
            uint value27 = value26 ^ value26 >> 22u;
            uint value30 = value27 * 0x2c9277b5u + 0xac564b05u;
            uint value40 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;
            uint value41 = value40 ^ value40 >> 22u;
            uint value66 = value41 * 0x2c9277b5u + 0xac564b05u;
            uint value74 = (value66 ^ value66 >> (value66 >> 28u) + 4u) * 0x108ef2d9u;
            uint value75 = value74 ^ value74 >> 22u;
            uint value77 = value75 * 0x2c9277b5u + 0xac564b05u;
            uint value88 = (value77 ^ value77 >> (value77 >> 28u) + 4u) * 0x108ef2d9u;
            uint value89 = value88 ^ value88 >> 22u;
            uint value154 = value89 * 0x2c9277b5u + 0xac564b05u;
            uint value155 = (value154 ^ value154 >> (value154 >> 28u) + 4u) * 0x108ef2d9u;
            uint value156 = value155 ^ value155 >> 22u;
            uint value157;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value157 = g_syncVelocityAndInertia ? value41 : value75;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value157 = g_syncVelocityAndInertia ? value89 : value156;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value157 = g_syncVelocityAndInertia ? value75 : value89;
            }
            else
            {
                value157 = g_syncVelocityAndInertia ? value27 : value41;
            }

            uint value158 = value157 * 0x2c9277b5u + 0xac564b05u;
            uint value159 = (value158 ^ value158 >> (value158 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product78 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value159 ^ value159 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum14, sum15, sum16;
            uint value56, value83, value84, value82;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value47 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value48 = value47.y * value47.z + value47.x;
                uint value49 = value47.z * value48 + value47.y;
                uint value50 = value48 * value49 + value47.z;
                uint value51 = value49 >> 16u ^ value49;
                uint value52 = value50 >> 16u ^ value50;
                uint value53 = value51 * value52 + (value48 >> 16u ^ value48);
                uint value54 = value52 * value53 + value51;
                float sum8 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.0;
                float sum9 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.0;
                float sum10 = asfloat((value53 * value54 + value52 >> 9u) + 0x3f800000u) - 1.0;
                uint value55 = (value47.w ^ value47.w >> (value47.w >> 28u) + 4u) * 0x108ef2d9u;

                value56 = value55 ^ value55 >> 22u;

                uint2 value57 = (value56 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value58 = value57.x * value57.y + (value56 * 0x19660du + 0x3c6ef35fu);
                uint value59 = value57.y * value58 + value57.x;
                uint value60 = value58 * value59 + value57.y;
                uint value61 = value59 >> 16u ^ value59;
                uint value62 = value60 >> 16u ^ value60;
                uint value63 = value61 * value62 + (value58 >> 16u ^ value58);
                uint value64 = value62 * value63 + value61;
                float sum11 = asfloat((value63 >> 9u) + 0x3f800000u) - 1.5;
                float sum12 = asfloat((value64 >> 9u) + 0x3f800000u) - 1.5;
                float sum13 = asfloat((value63 * value64 + value62 >> 9u) + 0x3f800000u) - 1.5;

                sum14 = sum8 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum15 = sum9 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum12 ? 1 : 0) + (sum12 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum16 = sum10 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum13 ? 1 : 0) + (sum13 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                if (PositioningModes == 0)
                {
                    uint2 value76 = (value75 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value78 = value76.x * value76.y + (value75 * 0x19660du + 0x3c6ef35fu);
                    uint value79 = value76.y * value78 + value76.x;
                    uint value80 = value78 * value79 + value76.y;
                    uint value81 = value79 >> 16u ^ value79;

                    value82 = value80 >> 16u ^ value80;
                    value83 = value81 * value82 + (value78 >> 16u ^ value78);
                    value84 = value82 * value83 + value81;
                }
            }

            bool condition2, condition3;
            float value42;

            if (PositioningModes == 0)
            {
                float2 product = value16.yz * value16.x;
                float sum1 = product.y + product.x;
                float sum2 = asfloat((value27 >> 9u) + 0x3f800000u) - 1.0;
                bool condition1 = 0.5 >= sum2;
                float dotProduct = dot((sum2 + (condition1 ? -0.0 : -0.5)).xx, (value16.y * value16.z + sum1).xx);

                condition2 = sum1 >= dotProduct;
                value42 = condition1 ? 1.0 : 0.0;
                condition3 = product.x >= dotProduct;
            }

            uint value29, index1, value28;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                value28 = (value27 + 1u) * 0x19660du + 0x3c6ef35fu;

                uint value160 = value156 * 0x2c9277b5u + 0xac564b05u;
                uint value161 = (value160 ^ value160 >> (value160 >> 28u) + 4u) * 0x108ef2d9u;

                index1 = value161 ^ value161 >> 22u;

                if (PositioningModes == 1)
                {
                    value29 = (value27 + 2u) * 0x19660du + 0x3c6ef35fu;
                }
            }

            uint value24, value25, value23;

            if (PositioningModes == 1)
            {
                uint2 value17 = (value6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value19 = value17.x * value17.y + (value6 * 0x19660du + 0x3c6ef35fu);
                uint value20 = value17.y * value19 + value17.x;
                uint value21 = value19 * value20 + value17.y;
                uint value22 = value20 >> 16u ^ value20;

                value23 = value21 >> 16u ^ value21;
                value24 = value22 * value23 + (value19 >> 16u ^ value19);
                value25 = value23 * value24 + value22;
            }
            else
            {
                value29 = 0x19660du;
            }

            float sum3, value43, sum4;
            uint value35, value36, value37, value38, value39;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                uint value31 = value28 * value29 + (value27 * 0x19660du + 0x3c6ef35fu);
                uint value32 = value31 * value29 + value28;
                uint value34 = value32 >> 16u ^ value32;

                if (PositioningModes == 1)
                {
                    uint value33 = value31 * value32 + value29;

                    value35 = value33 >> 16u ^ value33;
                }
                else
                {
                    value35 = 0x19660du;
                }

                value36 = value34 * value35 + (value31 >> 16u ^ value31);
                value37 = value36 * value35 + value34;
                value38 = value36 >> (PositioningModes == 0 ? 16u : 9u);
                value39 = value37 >> (PositioningModes == 0 ? 16u : 9u);

                if (PositioningModes == 0)
                {
                    sum3 = asfloat(((value38 ^ value36) >> 9u) + 0x3f800000u) - 1.0;
                    sum4 = asfloat(((value39 ^ value37) >> 9u) + 0x3f800000u) - 1.0;
                    value43 = (condition2 ? sum3 : value42) - 0.5;
                }
            }

            float value44;

            if (PositioningModes == 1)
            {
                value43 = asfloat((value24 >> 9u) + 0x3f800000u) - 1.5;
            }
            else
            {
                value44 = (condition3 ? sum4 : condition2 ? value42 : sum3) - 0.5;
            }

            float value45;

            if (PositioningModes == 1)
            {
                value44 = asfloat((value25 >> 9u) + 0x3f800000u) - 1.5;
            }
            else
            {
                value45 = (condition3 ? value42 : sum4) - 0.5;
            }

            if (PositioningModes == 1)
            {
                value45 = asfloat((value24 * value25 + value23 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum5 = value43 * value16.x + sum.x;
            float sum6 = value44 * value16.y + sum.y;
            float sum7 = value45 * value16.z + sum.z;
            float sum17, sum20, value87, product6, sum19, product5, product4, sum18, value85, value86, sum22, sum21;
            uint value164;

            if (DirectionModes == 11)
            {
                float3 ratio = rcp(value16);
                float product1 = ratio.x * (value16.x * value43);
                float product2 = ratio.y * (value16.y * value44);
                float product3 = ratio.z * (value16.z * value45);
                float value46 = max(abs(product3), max(abs(product2), abs(product1)));
                bool condition4 = 0.0 < sum5;
                bool condition5 = 0.0 < sum6;
                bool condition6 = 0.0 < sum7;

                product4 = float((value46 == abs(product1) ? 1 : 0) * ((condition4 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0)));
                product5 = float((value46 == abs(product2) ? 1 : 0) * ((condition5 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0)));
                product6 = float((value46 == abs(product3) ? 1 : 0) * ((condition6 ? 1 : 0) + (sum7 < 0.0 ? -1 : 0)));
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value65 = (value41 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value67 = value65.x * value65.y + (value41 * 0x19660du + 0x3c6ef35fu);
                    uint value68 = value65.y * value67 + value65.x;
                    uint value69 = value67 * value68 + value65.y;
                    uint value70 = value68 >> 16u ^ value68;
                    uint value71 = value69 >> 16u ^ value69;
                    uint value72 = value70 * value71 + (value67 >> 16u ^ value67);
                    uint value73 = value71 * value72 + value70;

                    sum17 = asfloat((value72 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                    sum18 = asfloat((value73 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                    sum19 = asfloat((value72 * value73 + value71 >> 9u) + 0x3f800000u)
                        + (PositioningModes == 0 ? -1.0 : -1.5);

                    uint value162 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value163 = (value162 ^ value162 >> (value162 >> 28u) + 4u) * 0x108ef2d9u;

                    value164 = value163 ^ value163 >> 22u;

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value85 = asfloat((value83 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value85 = sum17;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value86 = asfloat((value84 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value86 = sum18;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value87 = asfloat((value83 * value84 + value82 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value87 = sum19;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        uint value167 = value164 * 0x2c9277b5u + 0xac564b05u;
                        uint value168 = (value167 ^ value167 >> (value167 >> 28u) + 4u) * 0x108ef2d9u;

                        index1 = value168 ^ value168 >> 22u;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 1)
                {
                    sum17 = asfloat(value38 + 0x3f800000u) - 1.0;
                    sum18 = asfloat(value39 + 0x3f800000u) - 1.0;
                    sum19 = asfloat((value36 * value37 + value35 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum20 = sum17 * 2.0 - 1.0;
                    sum21 = sum18 * 2.0 - 1.0;
                    sum22 = sum19 * 2.0 - 1.0;
                }
            }

            uint value165;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value165 = index1;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value165 = value164;
            }
            else
            {
                value165 = value156;
            }

            uint value166;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value166 = value156;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value166 = value164;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value166 = index1;
            }
            else
            {
                value166 = value89;
            }

            uint value169, value170;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value169 = value75;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value169 = value89;
            }
            else if (PositioningModes == 1)
            {
                value169 = value41;
            }
            else
            {
                value169 = index1;
                value170 = index1;
            }

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || PositioningModes == 1)
            {
                value170 = value165;
            }

            float sum127 = asfloat((value169 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX = asfloat((value165 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX1;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || PositioningModes == 1)
            {
                particleCurvesX1 = sum127;
            }
            else
            {
                particleCurvesX1 = particleCurvesX;
                particleCurvesX = sum127;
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

            float sum23, sum26, value90, sum27, sum28, sum25, sum24;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                sum23 = sum17 * abs(g_randomizeEpicenterDir.x)
                    * float((0.0 < value85 ? 1 : 0) + (value85 < 0.0 ? -1 : 0)) + sum14;
                sum24 = sum18 * abs(g_randomizeEpicenterDir.y)
                    * float((0.0 < value86 ? 1 : 0) + (value86 < 0.0 ? -1 : 0)) + sum15;
                sum25 = sum19 * abs(g_randomizeEpicenterDir.z)
                    * float((0.0 < value87 ? 1 : 0) + (value87 < 0.0 ? -1 : 0)) + sum16;

                if (DirectionModes == 1)
                {
                    sum26 = sum5 - sum23;
                    sum27 = sum6 - sum24;
                    sum28 = sum7 - sum25;
                    value90 = dot(float3(sum26, sum27, sum28), float3(sum26, sum27, sum28));
                }
            }
            else if (DirectionModes == 3)
            {
                value90 = dot(float3(sum20, sum21, sum22), float3(sum20, sum21, sum22));
            }

            float3 value91;

            if (DirectionModes == 1)
            {
                value91 = normalize(float3(sum26, sum27, sum28));
            }
            else if (DirectionModes == 3)
            {
                value91 = normalize(float3(sum20, sum21, sum22));
            }

            float3 value92;

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                value92 = value90 < 1e-07 ? 0.0 : value91;
                product4 = value92.x;
                product5 = value92.y;
                product6 = value92.z;
            }

            float value142;

            if (g_asymmetryEnabled)
            {
                float value140, value139, value141;
                uint value116, value98, value115, value100, value99;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value93 = value2 * 0x19660du + 0x3c6ef35fu;
                    uint value94 = value93.y * value93.z + value93.x;
                    uint value95 = value93.z * value94 + value93.y;
                    uint value96 = value94 * value95 + value93.z;
                    uint value97 = value95 >> 16u ^ value95;

                    value98 = value96 >> 16u ^ value96;
                    value99 = value97 * value98 + (value94 >> 16u ^ value94);
                    value100 = value98 * value99 + value97;
                }
                else
                {
                    uint value109;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value101 = value56 * 0x2c9277b5u + 0xac564b05u;
                        uint value102 = (value101 ^ value101 >> (value101 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value103 = value102 ^ value102 >> 22u;
                        uint2 value104 = (value103 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value105 = value104.x * value104.y + (value103 * 0x19660du + 0x3c6ef35fu);
                        uint value106 = value104.y * value105 + value104.x;
                        uint value107 = value105 * value106 + value104.y;
                        uint value108 = value106 >> 16u ^ value106;

                        value109 = value107 >> 16u ^ value107;
                        value99 = value108 * value109 + (value105 >> 16u ^ value105);
                        value100 = value109 * value99 + value108;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value139 = value92.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value139 = product4;
                    }
                    else if (DirectionModes == 12 || DirectionModes == 14)
                    {
                        value139 = 0.0;
                    }
                    else if (DirectionModes == 13)
                    {
                        value139 = -1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value139 = -sum23;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value140 = value92.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        value140 = product5;
                    }
                    else if (DirectionModes == 12)
                    {
                        value140 = 1.0;
                    }
                    else if (DirectionModes >= 13)
                    {
                        value140 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value140 = -sum24;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value141 = value92.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value141 = product6;
                    }
                    else if (DirectionModes == 12 || DirectionModes == 13)
                    {
                        value141 = 0.0;
                    }
                    else if (DirectionModes == 14)
                    {
                        value141 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value141 = -sum25;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        uint3 value110 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value111 = value110.y * value110.z + value110.x;
                        uint value112 = value110.z * value111 + value110.y;
                        uint value113 = value111 * value112 + value110.z;
                        uint value114 = value112 >> 16u ^ value112;

                        value115 = value113 >> 16u ^ value113;
                        value116 = value114 * value115 + (value111 >> 16u ^ value111);
                        value100 = value115 * value116 + value114;
                    }
                    else
                    {
                        value116 = value99 * value100 + value109;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value116 = value99 * value100 + value98;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                {
                    value99 = value116 * value100 + value115;
                }

                float product7 = g_noiseParameters1.x * (asfloat((value116 >> 9u) + 0x3f800000u) - 1.0);
                float sum29 = g_noiseParameters1.x * (asfloat((value100 >> 9u) + 0x3f800000u) - 1.0) + sum6;
                float product8 = g_noiseParameters1.x * (asfloat((value99 >> 9u) + 0x3f800000u) - 1.0);
                float value117;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                {
                    value117 = product7;
                }
                else
                {
                    value117 = product8;
                    product8 = product7;
                }

                float sum30 = value117 + sum5;
                float sum31 = product8 + sum7;
                float value118 = 1.0;
                float value119 = 0.0;
                float value120 = g_noiseParameters0.y;
                float value122 = 0.0;
                int index = 0;
                float value123 = 0.0;
                float value121 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product9 = value120 * sum30;
                    float product10 = value120 * sum29;
                    float product11 = value120 * sum31;
                    float product12 = sum30 * value120;
                    float product13 = sum29 * value120;
                    float product14 = sum31 * value120;
                    float sum33, sum37, product41, product24, sum42, sum74, product45, sum114, product72, product74,
                        sum117, product76, sum69, sum70, sum101, sum103, sum105, sum71, sum73, sum108, sum111, sum78,
                        sum75, sum116, product23, product71, product44, sum76, product73, sum119, product43, product70,
                        sum65, sum67, product42, sum62, product75, sum118;
                    float3 sum77, sum120;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value124 = floor(product9);
                        float value125 = floor(product10);
                        float value126 = floor(product11);
                        float sum32 = product12 - value124;

                        sum33 = product13 - value125;
                        sum78 = product14 - value126;

                        float sum79 = sum78 - 1.0;
                        float sum80 = value124 - floor(value124 * 0.014492754) * 69.0;
                        float sum81 = value125 - floor(value125 * 0.014492754) * 69.0;
                        float sum82 = value126 - floor(value126 * 0.014492754) * 69.0;
                        float sum83 = sum80 + 50.0;
                        float sum84 = sum81 + 161.0;
                        float sum85 = (67.5 >= sum80 ? 1.0 : 0.0) * (sum80 + 1.0) + 50.0;
                        float sum86 = (67.5 >= sum81 ? 1.0 : 0.0) * (sum81 + 1.0) + 161.0;
                        float product46 = sum83 * sum83;
                        float product47 = sum84 * sum84;
                        float product48 = sum85 * sum85;
                        float product49 = sum86 * sum86;
                        float product50 = product47 * product46;
                        float product51 = product47 * product48;
                        float product52 = product49 * product46;
                        float product53 = product49 * product48;
                        float3 ratio3 = rcp(sum82 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio4 = rcp((67.5 >= sum82 ? 1.0 : 0.0) * (sum82 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum87 = frac(ratio3 * product50) - 0.49999;
                        float3 sum88 = frac(ratio3 * product51) - 0.49999;
                        float3 sum89 = frac(ratio3 * product52) - 0.49999;
                        float3 sum90 = frac(ratio3 * product53) - 0.49999;
                        float3 sum91 = frac(ratio4 * product50) - 0.49999;
                        float3 sum92 = frac(ratio4 * product51) - 0.49999;
                        float3 sum93 = frac(ratio4 * product52) - 0.49999;
                        float3 sum94 = frac(ratio4 * product53) - 0.49999;
                        float2 product54 = sum87.xz * sum87.xz;
                        float2 product55 = sum88.xz * sum88.xz;
                        float2 product56 = sum89.xz * sum89.xz;
                        float2 product57 = sum90.xz * sum90.xz;
                        float2 product58 = sum91.xz * sum91.xz;
                        float2 product59 = sum92.xz * sum92.xz;
                        float2 product60 = sum93.xz * sum93.xz;
                        float2 product61 = sum94.xz * sum94.xz;
                        float3 product62 = sum87 * rsqrt(product54.y + (product54.x + sum87.y * sum87.y));
                        float3 product63 = sum88 * rsqrt(product55.y + (product55.x + sum88.y * sum88.y));
                        float3 product65 = sum90 * rsqrt(product57.y + (product57.x + sum90.y * sum90.y));
                        float3 product64 = sum89 * rsqrt(product56.y + (product56.x + sum89.y * sum89.y));
                        float3 product66 = sum91 * rsqrt(product58.y + (product58.x + sum91.y * sum91.y));
                        float3 product67 = sum92 * rsqrt(product59.y + (product59.x + sum92.y * sum92.y));
                        float3 product69 = sum94 * rsqrt(product61.y + (product61.x + sum94.y * sum94.y));
                        float3 product68 = sum93 * rsqrt(product60.y + (product60.x + sum93.y * sum93.y));
                        float sum95 = sum32 - 1.0;
                        float2 sum96 = sum33 + float2(0.0, -1.0);
                        float sum97 = sum78 * product62.z + (sum32 * product62.x + product62.y * sum96.x);
                        float sum98 = sum78 * product64.z + (sum32 * product64.x + product64.y * sum96.y);
                        float sum99 = sum79 * product66.z + (sum32 * product66.x + product66.y * sum96.x);
                        float sum100 = sum79 * product68.z + (sum32 * product68.x + product68.y * sum96.y);

                        sum101 = sum78 * product63.z + (sum95 * product63.x + product63.y * sum96.x) - sum97;

                        float3 sum102 = product63 - product62;

                        sum103 = sum98 - sum97;

                        float3 sum104 = product64 - product62;

                        sum105 = sum99 - sum97;

                        float3 sum106 = product66 - product62;
                        float3 sum107 = product65 - product64;

                        sum108 = sum78 * product65.z + (sum95 * product65.x + product65.y * sum96.y) - sum98 - sum101;

                        float3 sum109 = product67 - product66;
                        float sum110 = sum79 * product67.z + (sum95 * product67.x + product67.y * sum96.x) - sum99;

                        sum111 = sum110 - sum101;

                        float3 sum112 = sum109 - sum102;
                        float3 sum113 = product68 - product66;

                        sum114 = sum100 - sum99 - sum103;

                        float3 sum115 = product69 - product68 - sum109 - (sum107 - sum102);

                        sum116 = sum79 * product69.z + (sum95 * product69.x + product69.y * sum96.y) - sum100 - sum110
                            - sum108;
                        product70 = sum32 * sum32;
                        product71 = sum33 * sum33;
                        product72 = sum78 * sum78;
                        product73 = sum32 * product70 * (sum32 * (sum32 * 6.0 - 15.0) + 10.0);
                        product74 = sum33 * product71 * (sum33 * (sum33 * 6.0 - 15.0) + 10.0);
                        product75 = sum78 * product72 * (sum78 * (sum78 * 6.0 - 15.0) + 10.0);
                        sum117 = sum33 * 30.0 - 60.0;
                        sum118 = sum78 * 30.0 - 60.0;
                        sum119 = sum32 * (sum32 * 30.0 - 60.0) + 30.0;
                        sum120 = product75 * (product73 * (product74 * sum115 + sum112) + sum106)
                            + (product74 * lerp(sum104, sum113, product75)
                            + (product73 * lerp(sum102, sum107, product74) + product62));
                        product76 = sum116 * product73;
                    }
                    else
                    {
                        float value127 = floor(product12);
                        float sum34 = value127 - floor(value127 * 0.014492754) * 69.0;
                        float sum35 = sum34 + 50.0;
                        float sum36 = (67.5 >= sum34 ? 1.0 : 0.0) * (sum34 + 1.0) + 50.0;
                        float product15 = sum35 * sum35;
                        float product16 = sum36 * sum36;
                        float value128 = floor(product13);

                        sum37 = product10 - value128;

                        float sum38 = value128 - floor(value128 * 0.014492754) * 69.0;
                        float sum39 = sum38 + 161.0;
                        float sum40 = (67.5 >= sum38 ? 1.0 : 0.0) * (sum38 + 1.0) + 161.0;
                        float product17 = sum39 * sum39;
                        float product18 = sum40 * sum40;
                        float product19 = product17 * product15;
                        float product20 = product17 * product16;
                        float product21 = product18 * product15;
                        float product22 = product18 * product16;
                        float2 sum41 = sum37 + float2(0.0, -1.0);

                        product23 = sum37 * sum37;
                        product24 = sum37 * product23 * (sum37 * (sum37 * 6.0 - 15.0) + 10.0);
                        sum42 = sum37 * 30.0 - 60.0;

                        float value129 = floor(product14);
                        float sum43 = product11 - value129;
                        float sum44 = sum43 - 1.0;
                        float sum45 = value129 - floor(value129 * 0.014492754) * 69.0;
                        float3 ratio1 = rcp(sum45 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio2 = rcp((67.5 >= sum45 ? 1.0 : 0.0) * (sum45 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum46 = frac(ratio1 * product19) - 0.49999;
                        float3 sum47 = frac(ratio1 * product20) - 0.49999;
                        float3 sum48 = frac(ratio1 * product21) - 0.49999;
                        float3 sum49 = frac(ratio1 * product22) - 0.49999;
                        float3 sum50 = frac(ratio2 * product19) - 0.49999;
                        float3 sum51 = frac(ratio2 * product20) - 0.49999;
                        float3 sum52 = frac(ratio2 * product21) - 0.49999;
                        float3 sum53 = frac(ratio2 * product22) - 0.49999;
                        float2 product25 = sum46.xz * sum46.xz;
                        float2 product26 = sum47.xz * sum47.xz;
                        float2 product27 = sum48.xz * sum48.xz;
                        float2 product28 = sum49.xz * sum49.xz;
                        float2 product29 = sum50.xz * sum50.xz;
                        float2 product30 = sum51.xz * sum51.xz;
                        float2 product31 = sum52.xz * sum52.xz;
                        float2 product32 = sum53.xz * sum53.xz;
                        float3 product33 = sum46 * rsqrt(product25.y + (product25.x + sum46.y * sum46.y));
                        float3 product34 = sum47 * rsqrt(product26.y + (product26.x + sum47.y * sum47.y));
                        float3 product36 = sum49 * rsqrt(product28.y + (product28.x + sum49.y * sum49.y));
                        float3 product35 = sum48 * rsqrt(product27.y + (product27.x + sum48.y * sum48.y));
                        float3 product37 = sum50 * rsqrt(product29.y + (product29.x + sum50.y * sum50.y));
                        float3 product38 = sum51 * rsqrt(product30.y + (product30.x + sum51.y * sum51.y));
                        float3 product40 = sum53 * rsqrt(product32.y + (product32.x + sum53.y * sum53.y));
                        float3 product39 = sum52 * rsqrt(product31.y + (product31.x + sum52.y * sum52.y));
                        float3 sum54 = product34 - product33;
                        float3 sum55 = product35 - product33;
                        float3 sum56 = product37 - product33;
                        float3 sum57 = product36 - product35;
                        float3 sum58 = product38 - product37;
                        float3 sum59 = sum58 - sum54;
                        float3 sum60 = product39 - product37;
                        float3 sum61 = product40 - product39 - sum58 - (sum57 - sum54);

                        product41 = sum43 * sum43;
                        product42 = sum43 * product41 * (sum43 * (sum43 * 6.0 - 15.0) + 10.0);
                        sum62 = sum43 * (sum43 * 30.0 - 60.0) + 30.0;

                        float sum63 = product9 - value127;
                        float sum64 = sum63 - 1.0;

                        sum65 = sum43 * product33.z + (sum63 * product33.x + product33.y * sum41.x);

                        float sum66 = sum43 * product35.z + (sum63 * product35.x + product35.y * sum41.y);

                        sum67 = sum44 * product37.z + (sum63 * product37.x + product37.y * sum41.x);

                        float sum68 = sum44 * product39.z + (sum63 * product39.x + product39.y * sum41.y);

                        sum69 = sum43 * product34.z + (sum64 * product34.x + product34.y * sum41.x) - sum65;
                        sum70 = sum66 - sum65;
                        sum71 = sum43 * product36.z + (sum64 * product36.x + product36.y * sum41.y) - sum66 - sum69;

                        float sum72 = sum44 * product38.z + (sum64 * product38.x + product38.y * sum41.x) - sum67;

                        sum73 = sum72 - sum69;
                        sum74 = sum68 - sum67 - sum70;
                        sum75 = sum44 * product40.z + (sum64 * product40.x + product40.y * sum41.y) - sum68 - sum72
                            - sum71;
                        product43 = sum63 * sum63;
                        product44 = sum63 * product43 * (sum63 * (sum63 * 6.0 - 15.0) + 10.0);
                        sum76 = sum63 * (sum63 * 30.0 - 60.0) + 30.0;
                        sum77 = product42 * (product44 * (product24 * sum61 + sum59) + sum56)
                            + (product24 * lerp(sum55, sum60, product42)
                            + (product44 * lerp(sum54, sum57, product24) + product33));
                        product45 = sum75 * product44;
                    }

                    float value130;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value130 = sum120.x + dot(float4(sum101, sum108 * product74, product75 * sum111, product75
                            * (sum116 * product74)), (sum119 * product70).xxxx);
                    }
                    else
                    {
                        value130 = dot(float4(sum69, sum71 * product24, product42 * sum73, product42
                            * (sum75 * product24)), (sum76 * product43).xxxx) + sum77.x;
                    }

                    float value131;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value131 = dot(float4(sum103, sum108 * product73, product75 * sum114, product75 * product76),
                            ((sum33 * sum117 + 30.0) * product71).xxxx) + sum120.y;
                    }
                    else
                    {
                        value131 = dot(float4(sum70, sum71 * product44, product42 * sum74, product42 * product45),
                            ((sum37 * sum42 + 30.0) * product23).xxxx) + sum77.y;
                    }

                    float value132;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value132 = dot(float4(sum105, product73 * sum111, product74 * sum114, product74 * product76),
                            ((sum78 * sum118 + 30.0) * product72).xxxx) + sum120.z;
                    }
                    else
                    {
                        value132 = dot(float4(sum67 - sum65, sum73 * product44, product24 * sum74, product24
                            * product45), (sum62 * product41).xxxx) + sum77.z;
                    }

                    value119 += value118;
                    value120 *= g_noiseParameters0.w;
                    value122 += value118 * value131 * 1.1547005;
                    index += 1;
                    value123 += value118 * value132 * 1.1547005;
                    value121 += value118 * value130 * 1.1547005;
                    value118 *= g_noiseParameters0.z;
                }

                float ratio5 = value121 / value119;
                float value133;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value133 = g_asymmetryInfluence.y;
                }
                else
                {
                    value133 = ratio5;
                }

                float value134;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value134 = ratio5;
                }
                else
                {
                    value134 = g_asymmetryInfluence.y;
                }

                float ratio6 = value122 / value119;
                float value135;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value135 = g_asymmetryInfluence.y;
                }
                else
                {
                    value135 = ratio6;
                }

                float value136;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value136 = ratio6;
                }
                else
                {
                    value136 = g_asymmetryInfluence.y;
                }

                float ratio7 = value123 / value119;
                float value137;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value137 = g_asymmetryInfluence.y;
                }
                else
                {
                    value137 = ratio7;
                }

                float value138;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value138 = ratio7;
                }
                else
                {
                    value138 = g_asymmetryInfluence.y;
                }

                product4 = ratio5 * value133;
                product5 = ratio6 * value135;
                product6 = ratio7 * value137;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    product4 += value139;
                    product5 += value140;
                    product6 += value141;
                }

                value142 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio5, ratio6, ratio7)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum5 += value134 * product4 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                sum6 += value136 * product5 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                sum7 += value138 * product6 * g_asymmetryInfluence.x + ratio7 * g_noiseParameters1.z;
            }
            else
            {
                value142 = 1.0;

                if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 14)
                {
                    product4 = 0.0;
                }
                else if (DirectionModes == 13)
                {
                    product4 = -1.0;
                }
                else if (DirectionModes == 5)
                {
                    product4 = -sum23;
                }

                if (DirectionModes == 0 || DirectionModes == 13 || DirectionModes == 14)
                {
                    product5 = 0.0;
                }
                else if (DirectionModes == 12)
                {
                    product5 = 1.0;
                }
                else if (DirectionModes == 5)
                {
                    product5 = -sum24;
                }

                if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 13)
                {
                    product6 = 0.0;
                }
                else if (DirectionModes == 14)
                {
                    product6 = 1.0;
                }
                else if (DirectionModes == 5)
                {
                    product6 = -sum25;
                }
            }

            float product79 = value142 * blended2;
            float transformed1, sum122;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum122 = transformed1 - sum24;
                }
            }

            float blended1, product77, value146, value148, blended;
            float2 sum125, transformed;
            float3 value147, transformed2;
            float4 atlasTilesHMSample;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum121 = transformed.x - sum23;
                    float sum126 = transformed.y - sum25;

                    value147 = dot(float3(sum121, sum122, sum126), float3(sum121, sum122, sum126)) < 1e-07 ? 0.0
                        : normalize(float3(sum121, sum122, sum126));
                }
                else
                {
                    float2 sum123 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value143 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum123 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum124 = sum123 * g_atlasDescHM.grid.xy - value143;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4((value143 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value144 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value145 = floor(atlasIndirectHMSample.x - value144 / g_atlasDescHM.grid.z);

                    blended = lerp((value145 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value145 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum124.x);
                    blended1 = lerp((value144 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                        ((value144 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                        sum124.y);
                    atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended, blended1));
                    sum125 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                    product77 = sum125.x * -1.0;
                    value146 = rsqrt(dot(float3(-sum125.x, 1.0, sum125.y), float3(product77, 1.0, sum125.y)));
                }
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                transformed2 = mul(float3(product4, product5, product6), (float3x3)g_emitterModel);
                value148 = dot(transformed2, transformed2);
            }

            float3 value149;

            if (DirectionModes == 2)
            {
                value148 = dot(value147, value147);
            }
            else if (DirectionModes == 6)
            {
                value148 = dot(float3(-sum23, -sum24, -sum25), float3(-sum23, -sum24, -sum25));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                value149 = normalize(transformed2);
            }

            if (DirectionModes == 2)
            {
                value149 = normalize(value147).zyx;
            }
            else if (DirectionModes == 6)
            {
                value149 = normalize(float3(-sum23, -sum24, -sum25)).yzx;
            }

            float value151;
            float3 value150;

            if (DirectionModes != 4)
            {
                value150 = value148 < 1e-07 ? 0.0 : value149;
                value151 = value150.x;
            }
            else
            {
                value151 = value146 * sum125.y;
            }

            float value152;

            if (DirectionModes != 4)
            {
                value152 = value150.y;
            }
            else
            {
                value152 = value146 * 1.0;
            }

            float value153;

            if (DirectionModes != 4)
            {
                value153 = value150.z;
            }
            else
            {
                value153 = value146 * product77;
            }

            float product80 = value151 * product79;
            float product81 = value152 * product79;
            float value171;

            if (DirectionModes != 6)
            {
                value171 = product81;
            }
            else
            {
                value171 = product80;
            }

            float sum128 = value171 + product78.y;
            float product82 = value153 * product79;
            float value172;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                value172 = product80;
            }
            else
            {
                value172 = product82;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product82 = product80;
                }
                else
                {
                    product82 = product81;
                }
            }

            float sum129 = value172 + product78.x;
            float sum130 = product82 + product78.z;
            float dotProduct1 = dot(float3(sum129, sum128, sum130), float3(sum129, sum128, sum130));

            if (0.5 < g_survivability.z)
            {
                uint value173 = value170 * 0x2c9277b5u + 0xac564b05u;
                uint value174 = (value173 ^ value173 >> (value173 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value174 ^ value174 >> 22u;
                float blended4 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended4 * blended4)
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
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        transformed = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).xz;
                    }

                    float3 value178 = g_continuousPosition ? (asfloat((value166 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum135 = transformed + value178.xz;
                    uint value179 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value180 = deadListValue * g_particleStride;
                    uint3 value181 = value180 + g_fieldOffsets[0].xyz;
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

                    bool condition7 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value182;

                    if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                        && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0))
                    {
                        value182 = g_syncVelocityAndSize ? value41 : value156;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value182 = g_syncVelocityAndSize ? value89 : value164;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value182 = g_syncVelocityAndSize ? value75 : index1;
                    }
                    else
                    {
                        value182 = g_syncVelocityAndSize ? value27 : value89;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum131 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value175 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum131 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum132 = sum131 * g_atlasDescHM.grid.xy - value175;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value175 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value176 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value177 = floor(atlasIndirectHMSample1.x - value176 / g_atlasDescHM.grid.z);
                            float sum133 = value176 + 1.0;
                            float product83 = (value177 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product84 = (value176 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum134 = (value177 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product83, (sum134 - 0.5) * g_atlasDescHM.tex.x, sum132.x),
                                lerp(product84, (sum133 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum132.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX = lerp(blended5.y, blended5.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed1 = atlasTilesHMX + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        transformed1 = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).y;
                    }

                    float sum136 = transformed1 + value178.y;

                    g_particles.Store3(value181.x, uint3(asuint(sum135.x), asuint(sum136), asuint(sum135.y)));
                    g_particles.Store3(value181.z, uint3(asuint(sum129), asuint(sum128), asuint(sum130)));
                    g_particles.Store(value181.y, (value179 << 20)
                        | (uint(min(float(value179) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value183 = uint(g_behaviourFields[index3].w);
                        bool condition8 = value183 == g_fieldOffsets[1].z;
                        uint value184 = (condition7 && condition8 ? value182 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value185 = (value184 ^ value184 >> (value184 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value185 ^ value185 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value180 + value183,
                            asuint((condition8 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value186 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value187 = (value186 ^ value186 >> (value186 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value187 ^ value187 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value180 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value189 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value188 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value190 = value189.x * value189.y + value188.x;
                        uint value191 = value189.y * value190 + value189.x;
                        uint value192 = value190 * value191 + value189.y;
                        uint value193 = value191 >> 16u ^ value191;
                        uint value194 = value192 >> 16u ^ value192;
                        uint value195 = value193 * value194 + (value190 >> 16u ^ value190);
                        uint value196 = value194 * value195 + value193;
                        uint value197 = value195 >> 9u;
                        uint value198 = value196 >> 9u;
                        uint value199 = value195 * value196 + value194 >> 9u;
                        float3 value200 = g_randomAxis
                            ? float3(asfloat(value197 + 0x3f800000u) - 1.0, asfloat(value198 + 0x3f800000u) - 1.0,
                            asfloat(value199 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value201 = (value188.y ^ value188.y >> (value188.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value202 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value203 = (value201 ^ value201 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value204 = (value203 ^ value203 >> (value203 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum137 = asfloat(((value204 ^ value204 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum137);
                        uint3 value205 = f32tof16(dot(value200, value200) < 1e-07 ? 0.5 : normalize(value200) * 0.5
                            + 0.5);
                        uint2 value206 = value205.xy << uint2(17u, 6u);

                        g_particles.Store2(value180 + g_fieldOffsets[0].w,
                            uint2(((value206.y & 0x1ffc00u & 0x1fffffu) | (value206.x & 0xffe00000u))
                            + (value205.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value202.x, value202.y, sum137))));
                    }

                    float4 value207;

                    if (condition)
                    {
                        g_particles.Store3(value180 + g_fieldOffsets[2].z, asuint(value15));

                        float product85 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product86 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value207 = g_injectAlbedoColor
                            ? float4(product85 * 0.003921569, product86 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value207 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value180 + g_fieldOffsets[3].y,
                            uint3(asuint(sum135.x), asuint(sum136), asuint(sum135.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value207 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value208 = uint4(value207 * 255.0);

                        g_particles.Store(value180 + g_fieldOffsets[2].w, (value208.w & 255u)
                            | (((value208.x << 24) | ((((value208.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value208.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value209 = f32tof16(normalize(float3(sum129, sum128, sum130)) * 0.5 + 0.5);
                        uint2 value210 = value209.xy << uint2(17u, 6u);

                        g_particles.Store(value180 + g_fieldOffsets[3].z,
                            ((value210.y & 0x1ffc00u & 0x1fffffu) | (value210.x & 0xffe00000u))
                            + (value209.z >> 5u & 1023u));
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
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    transformed = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).xz;
                }

                float3 value214 = g_continuousPosition ? (asfloat((value166 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum142 = transformed + value214.xz;
                uint value215 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value216 = deadListValue * g_particleStride;
                uint3 value217 = value216 + g_fieldOffsets[0].xyz;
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

                bool condition9 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value218;

                if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                    && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
                {
                    value218 = g_syncVelocityAndSize ? value41 : value156;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    value218 = g_syncVelocityAndSize ? value89 : value164;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    value218 = g_syncVelocityAndSize ? value75 : index1;
                }
                else
                {
                    value218 = g_syncVelocityAndSize ? value27 : value89;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum138 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value211 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum138 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum139 = sum138 * g_atlasDescHM.grid.xy - value211;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value211 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value212 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value213 = floor(atlasIndirectHMSample2.x - value212 / g_atlasDescHM.grid.z);
                        float sum140 = value212 + 1.0;
                        float product87 = (value213 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product88 = (value212 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum141 = (value213 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product87, (sum141 - 0.5) * g_atlasDescHM.tex.x, sum139.x),
                            lerp(product88, (sum140 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum139.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX1 = lerp(blended7.y, blended7.x, frac(blended1 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed1 = atlasTilesHMX1 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    transformed1 = mul(float4(float3(sum5, sum6, sum7), 1.0), g_emitterModel).y;
                }

                float sum143 = transformed1 + value214.y;

                g_particles.Store3(value217.x, uint3(asuint(sum142.x), asuint(sum143), asuint(sum142.y)));
                g_particles.Store3(value217.z, uint3(asuint(sum129), asuint(sum128), asuint(sum130)));
                g_particles.Store(value217.y, (value215 << 20)
                    | (uint(min(float(value215) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index1 = value164;
                }
                else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14) && PositioningModes == 1)
                {
                    index1 = value156;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value219 = uint(g_behaviourFields[index4].w);
                    bool condition10 = value219 == g_fieldOffsets[1].z;
                    uint value220 = (condition9 && condition10 ? value218 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value221 = (value220 ^ value220 >> (value220 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value221 ^ value221 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value216 + value219,
                        asuint((condition10 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value222 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value223 = (value222 ^ value222 >> (value222 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value223 ^ value223 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value216 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value225 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value224 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value226 = value225.x * value225.y + value224.x;
                    uint value227 = value225.y * value226 + value225.x;
                    uint value228 = value226 * value227 + value225.y;
                    uint value229 = value227 >> 16u ^ value227;
                    uint value230 = value228 >> 16u ^ value228;
                    uint value231 = value229 * value230 + (value226 >> 16u ^ value226);
                    uint value232 = value230 * value231 + value229;
                    uint value233 = value231 >> 9u;
                    uint value234 = value232 >> 9u;
                    uint value235 = value231 * value232 + value230 >> 9u;
                    float3 value236 = g_randomAxis
                        ? float3(asfloat(value233 + 0x3f800000u) - 1.0, asfloat(value234 + 0x3f800000u) - 1.0,
                        asfloat(value235 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value237 = (value224.y ^ value224.y >> (value224.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value238 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value239 = (value237 ^ value237 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value240 = (value239 ^ value239 >> (value239 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum144 = asfloat(((value240 ^ value240 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum144);
                    uint3 value241 = f32tof16(dot(value236, value236) < 1e-07 ? 0.5 : normalize(value236) * 0.5 + 0.5);
                    uint2 value242 = value241.xy << uint2(17u, 6u);

                    g_particles.Store2(value216 + g_fieldOffsets[0].w,
                        uint2(((value242.y & 0x1ffc00u & 0x1fffffu) | (value242.x & 0xffe00000u))
                        + (value241.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value238.x, value238.y, sum144))));
                }

                float4 value243;

                if (condition)
                {
                    g_particles.Store3(value216 + g_fieldOffsets[2].z, asuint(value15));

                    float product89 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product90 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value243 = g_injectAlbedoColor
                        ? float4(product89 * 0.003921569, product90 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value243 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value216 + g_fieldOffsets[3].y,
                        uint3(asuint(sum142.x), asuint(sum143), asuint(sum142.y)));
                }

                if (g_useEmitterGradient)
                {
                    value243 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value244 = uint4(value243 * 255.0);

                    g_particles.Store(value216 + g_fieldOffsets[2].w, (value244.w & 255u)
                        | (((value244.x << 24) | ((((value244.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value244.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value245 = f32tof16(normalize(float3(sum129, sum128, sum130)) * 0.5 + 0.5);
                    uint2 value246 = value245.xy << uint2(17u, 6u);

                    g_particles.Store(value216 + g_fieldOffsets[3].z,
                        ((value246.y & 0x1ffc00u & 0x1fffffu) | (value246.x & 0xffe00000u))
                        + (value245.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value247 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value247, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value247, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value248 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value250 = (value248 ^ value248 >> (value248 >> 28u) + 4u) * 0x108ef2d9u;
            uint value251 = ((value250 ^ value250 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value252 = (value251 ^ value251 >> (value251 >> 28u) + 4u) * 0x108ef2d9u;
            uint value253 = value252 ^ value252 >> 22u;
            bool condition11 = g_fieldOffsets[2].z != 0u;
            float value261;
            float3 value262;

            if (condition11)
            {
                uint value254 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value255 = uint(float(uint(g_particleTime)) * 10024.0 + float(value253)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value256 = (value255 ^ value255 >> (value255 >> 28u) + 4u) * 0x108ef2d9u;
                uint value257 = value256 >> 22u;
                uint value258 = uint(float(value254) * (asfloat(((value256 ^ value257) >> 9u) + 0x3f800000u) - 1.0));
                uint value259 = value253 * 0x2c9277b5u + 0xac564b05u;
                uint value260 = (value259 ^ value259 >> (value259 >> 28u) + 4u) * 0x108ef2d9u;

                value253 = value260 ^ value260 >> 22u;
                value261 = g_meshSamplesStatic[value258].normal.w;
                value262 = mul(float4(g_meshSamplesStatic[value258].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value261 = 0.0;
                value262 = 0.0;
            }

            float3 sum145 = g_epicenterOffsetModifier + g_cuboidParams0.xyz;
            float3 value263 = max(g_emitterSizeModifier * g_cuboidParams1.xyz, 0.0);
            uint value265 = value253 * 0x2c9277b5u + 0xac564b05u;
            uint value273 = (value265 ^ value265 >> (value265 >> 28u) + 4u) * 0x108ef2d9u;
            uint value274 = value273 ^ value273 >> 22u;
            uint value277 = value274 * 0x2c9277b5u + 0xac564b05u;
            uint value287 = (value277 ^ value277 >> (value277 >> 28u) + 4u) * 0x108ef2d9u;
            uint value288 = value287 ^ value287 >> 22u;
            uint value313 = value288 * 0x2c9277b5u + 0xac564b05u;
            uint value321 = (value313 ^ value313 >> (value313 >> 28u) + 4u) * 0x108ef2d9u;
            uint value322 = value321 ^ value321 >> 22u;
            uint value324 = value322 * 0x2c9277b5u + 0xac564b05u;
            uint value335 = (value324 ^ value324 >> (value324 >> 28u) + 4u) * 0x108ef2d9u;
            uint value336 = value335 ^ value335 >> 22u;
            uint value401 = value336 * 0x2c9277b5u + 0xac564b05u;
            uint value402 = (value401 ^ value401 >> (value401 >> 28u) + 4u) * 0x108ef2d9u;
            uint value403 = value402 ^ value402 >> 22u;
            uint value404;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value404 = g_syncVelocityAndInertia ? value288 : value322;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value404 = g_syncVelocityAndInertia ? value336 : value403;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value404 = g_syncVelocityAndInertia ? value322 : value336;
            }
            else
            {
                value404 = g_syncVelocityAndInertia ? value274 : value288;
            }

            uint value405 = value404 * 0x2c9277b5u + 0xac564b05u;
            uint value406 = (value405 ^ value405 >> (value405 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product169 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value406 ^ value406 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum159, sum160, sum161;
            uint value303, value330, value331, value329;
            uint3 value249;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value249 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value294 = value249.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value295 = value294.y * value294.z + value294.x;
                uint value296 = value294.z * value295 + value294.y;
                uint value297 = value295 * value296 + value294.z;
                uint value298 = value296 >> 16u ^ value296;
                uint value299 = value297 >> 16u ^ value297;
                uint value300 = value298 * value299 + (value295 >> 16u ^ value295);
                uint value301 = value299 * value300 + value298;
                float sum153 = asfloat((value300 >> 9u) + 0x3f800000u) - 1.0;
                float sum154 = asfloat((value301 >> 9u) + 0x3f800000u) - 1.0;
                float sum155 = asfloat((value300 * value301 + value299 >> 9u) + 0x3f800000u) - 1.0;
                uint value302 = (value294.w ^ value294.w >> (value294.w >> 28u) + 4u) * 0x108ef2d9u;

                value303 = value302 ^ value302 >> 22u;

                uint2 value304 = (value303 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value305 = value304.x * value304.y + (value303 * 0x19660du + 0x3c6ef35fu);
                uint value306 = value304.y * value305 + value304.x;
                uint value307 = value305 * value306 + value304.y;
                uint value308 = value306 >> 16u ^ value306;
                uint value309 = value307 >> 16u ^ value307;
                uint value310 = value308 * value309 + (value305 >> 16u ^ value305);
                uint value311 = value309 * value310 + value308;
                float sum156 = asfloat((value310 >> 9u) + 0x3f800000u) - 1.5;
                float sum157 = asfloat((value311 >> 9u) + 0x3f800000u) - 1.5;
                float sum158 = asfloat((value310 * value311 + value309 >> 9u) + 0x3f800000u) - 1.5;

                sum159 = sum153 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum156 ? 1 : 0) + (sum156 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum160 = sum154 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum157 ? 1 : 0) + (sum157 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum161 = sum155 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum158 ? 1 : 0) + (sum158 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                if (PositioningModes == 0)
                {
                    uint2 value323 = (value322 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value325 = value323.x * value323.y + (value322 * 0x19660du + 0x3c6ef35fu);
                    uint value326 = value323.y * value325 + value323.x;
                    uint value327 = value325 * value326 + value323.y;
                    uint value328 = value326 >> 16u ^ value326;

                    value329 = value327 >> 16u ^ value327;
                    value330 = value328 * value329 + (value325 >> 16u ^ value325);
                    value331 = value329 * value330 + value328;
                }
            }

            bool condition13, condition14;
            float value289;

            if (PositioningModes == 0)
            {
                float2 product91 = value263.yz * value263.x;
                float sum146 = product91.y + product91.x;
                float sum147 = asfloat((value274 >> 9u) + 0x3f800000u) - 1.0;
                bool condition12 = 0.5 >= sum147;
                float dotProduct2 = dot((sum147 + (condition12 ? -0.0 : -0.5)).xx,
                    (value263.y * value263.z + sum146).xx);

                condition13 = sum146 >= dotProduct2;
                value289 = condition12 ? 1.0 : 0.0;
                condition14 = product91.x >= dotProduct2;
            }

            uint value276, index6, value275;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                value275 = (value274 + 1u) * 0x19660du + 0x3c6ef35fu;

                uint value407 = value403 * 0x2c9277b5u + 0xac564b05u;
                uint value408 = (value407 ^ value407 >> (value407 >> 28u) + 4u) * 0x108ef2d9u;

                index6 = value408 ^ value408 >> 22u;

                if (PositioningModes == 1)
                {
                    value276 = (value274 + 2u) * 0x19660du + 0x3c6ef35fu;
                }
            }

            uint value271, value272, value270;

            if (PositioningModes == 1)
            {
                uint2 value264 = (value253 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value266 = value264.x * value264.y + (value253 * 0x19660du + 0x3c6ef35fu);
                uint value267 = value264.y * value266 + value264.x;
                uint value268 = value266 * value267 + value264.y;
                uint value269 = value267 >> 16u ^ value267;

                value270 = value268 >> 16u ^ value268;
                value271 = value269 * value270 + (value266 >> 16u ^ value266);
                value272 = value270 * value271 + value269;
            }
            else
            {
                value276 = 0x19660du;
            }

            float sum148, value290, sum149;
            uint value282, value283, value284, value285, value286;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 0)
            {
                uint value278 = value275 * value276 + (value274 * 0x19660du + 0x3c6ef35fu);
                uint value279 = value278 * value276 + value275;
                uint value281 = value279 >> 16u ^ value279;

                if (PositioningModes == 1)
                {
                    uint value280 = value278 * value279 + value276;

                    value282 = value280 >> 16u ^ value280;
                }
                else
                {
                    value282 = 0x19660du;
                }

                value283 = value281 * value282 + (value278 >> 16u ^ value278);
                value284 = value283 * value282 + value281;
                value285 = value283 >> (PositioningModes == 0 ? 16u : 9u);
                value286 = value284 >> (PositioningModes == 0 ? 16u : 9u);

                if (PositioningModes == 0)
                {
                    sum148 = asfloat(((value285 ^ value283) >> 9u) + 0x3f800000u) - 1.0;
                    sum149 = asfloat(((value286 ^ value284) >> 9u) + 0x3f800000u) - 1.0;
                    value290 = (condition13 ? sum148 : value289) - 0.5;
                }
            }

            float value291;

            if (PositioningModes == 1)
            {
                value290 = asfloat((value271 >> 9u) + 0x3f800000u) - 1.5;
            }
            else
            {
                value291 = (condition14 ? sum149 : condition13 ? value289 : sum148) - 0.5;
            }

            float value292;

            if (PositioningModes == 1)
            {
                value291 = asfloat((value272 >> 9u) + 0x3f800000u) - 1.5;
            }
            else
            {
                value292 = (condition14 ? value289 : sum149) - 0.5;
            }

            if (PositioningModes == 1)
            {
                value292 = asfloat((value271 * value272 + value270 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum150 = value290 * value263.x + sum145.x;
            float sum151 = value291 * value263.y + sum145.y;
            float sum152 = value292 * value263.z + sum145.z;
            float sum162, sum165, value332, product96, sum164, product95, product97, sum163, value333, value334,
                sum167, sum166;
            uint value411;

            if (DirectionModes == 11)
            {
                float3 ratio8 = rcp(value263);
                float product92 = ratio8.x * (value263.x * value290);
                float product93 = ratio8.y * (value263.y * value291);
                float product94 = ratio8.z * (value263.z * value292);
                float value293 = max(abs(product94), max(abs(product93), abs(product92)));
                bool condition15 = 0.0 < sum150;
                bool condition16 = 0.0 < sum151;
                bool condition17 = 0.0 < sum152;

                product95 = float((value293 == abs(product92) ? 1 : 0)
                    * ((condition15 ? 1 : 0) + (sum150 < 0.0 ? -1 : 0)));
                product96 = float((value293 == abs(product93) ? 1 : 0)
                    * ((condition16 ? 1 : 0) + (sum151 < 0.0 ? -1 : 0)));
                product97 = float((value293 == abs(product94) ? 1 : 0)
                    * ((condition17 ? 1 : 0) + (sum152 < 0.0 ? -1 : 0)));
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 0
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint2 value312 = (value288 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value314 = value312.x * value312.y + (value288 * 0x19660du + 0x3c6ef35fu);
                    uint value315 = value312.y * value314 + value312.x;
                    uint value316 = value314 * value315 + value312.y;
                    uint value317 = value315 >> 16u ^ value315;
                    uint value318 = value316 >> 16u ^ value316;
                    uint value319 = value317 * value318 + (value314 >> 16u ^ value314);
                    uint value320 = value318 * value319 + value317;

                    sum162 = asfloat((value319 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                    sum163 = asfloat((value320 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.0 : -1.5);
                    sum164 = asfloat((value319 * value320 + value318 >> 9u) + 0x3f800000u)
                        + (PositioningModes == 0 ? -1.0 : -1.5);

                    uint value409 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value410 = (value409 ^ value409 >> (value409 >> 28u) + 4u) * 0x108ef2d9u;

                    value411 = value410 ^ value410 >> 22u;

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value332 = asfloat((value330 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value332 = sum162;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value333 = asfloat((value331 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value333 = sum163;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value334 = asfloat((value330 * value331 + value329 >> 9u) + 0x3f800000u) - 1.5;
                    }
                    else if (PositioningModes == 1)
                    {
                        value334 = sum164;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        uint value414 = value411 * 0x2c9277b5u + 0xac564b05u;
                        uint value415 = (value414 ^ value414 >> (value414 >> 28u) + 4u) * 0x108ef2d9u;

                        index6 = value415 ^ value415 >> 22u;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 1)
                {
                    sum162 = asfloat(value285 + 0x3f800000u) - 1.0;
                    sum163 = asfloat(value286 + 0x3f800000u) - 1.0;
                    sum164 = asfloat((value283 * value284 + value282 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum165 = sum162 * 2.0 - 1.0;
                    sum166 = sum163 * 2.0 - 1.0;
                    sum167 = sum164 * 2.0 - 1.0;
                }
            }

            uint value412;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value412 = index6;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value412 = value411;
            }
            else
            {
                value412 = value403;
            }

            uint value413;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value413 = value403;
            }
            else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value413 = value411;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                value413 = index6;
            }
            else
            {
                value413 = value336;
            }

            uint value416, value417;

            if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
            {
                value416 = value322;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 1)
            {
                value416 = value336;
            }
            else if (PositioningModes == 1)
            {
                value416 = value288;
            }
            else
            {
                value416 = index6;
                value417 = index6;
            }

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || PositioningModes == 1)
            {
                value417 = value412;
            }

            float sum272 = asfloat((value416 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX6 = asfloat((value412 >> 9u) + 0x3f800000u) - 1.0;
            float particleCurvesX7;

            if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || PositioningModes == 1)
            {
                particleCurvesX7 = sum272;
            }
            else
            {
                particleCurvesX7 = particleCurvesX6;
                particleCurvesX6 = sum272;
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

            float sum168, sum171, value337, sum172, sum173, sum170, sum169;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                sum168 = sum162 * abs(g_randomizeEpicenterDir.x)
                    * float((0.0 < value332 ? 1 : 0) + (value332 < 0.0 ? -1 : 0)) + sum159;
                sum169 = sum163 * abs(g_randomizeEpicenterDir.y)
                    * float((0.0 < value333 ? 1 : 0) + (value333 < 0.0 ? -1 : 0)) + sum160;
                sum170 = sum164 * abs(g_randomizeEpicenterDir.z)
                    * float((0.0 < value334 ? 1 : 0) + (value334 < 0.0 ? -1 : 0)) + sum161;

                if (DirectionModes == 1)
                {
                    sum171 = sum150 - sum168;
                    sum172 = sum151 - sum169;
                    sum173 = sum152 - sum170;
                    value337 = dot(float3(sum171, sum172, sum173), float3(sum171, sum172, sum173));
                }
            }
            else if (DirectionModes == 3)
            {
                value337 = dot(float3(sum165, sum166, sum167), float3(sum165, sum166, sum167));
            }

            float3 value338;

            if (DirectionModes == 1)
            {
                value338 = normalize(float3(sum171, sum172, sum173));
            }
            else if (DirectionModes == 3)
            {
                value338 = normalize(float3(sum165, sum166, sum167));
            }

            float3 value339;

            if (DirectionModes == 1 || DirectionModes == 3)
            {
                value339 = value337 < 1e-07 ? 0.0 : value338;
                product95 = value339.x;
                product96 = value339.y;
                product97 = value339.z;
            }

            float value389;

            if (g_asymmetryEnabled)
            {
                float value387, value386, value388;
                uint value363, value345, value362, value347, value346;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value340 = value249 * 0x19660du + 0x3c6ef35fu;
                    uint value341 = value340.y * value340.z + value340.x;
                    uint value342 = value340.z * value341 + value340.y;
                    uint value343 = value341 * value342 + value340.z;
                    uint value344 = value342 >> 16u ^ value342;

                    value345 = value343 >> 16u ^ value343;
                    value346 = value344 * value345 + (value341 >> 16u ^ value341);
                    value347 = value345 * value346 + value344;
                }
                else
                {
                    uint value356;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value348 = value303 * 0x2c9277b5u + 0xac564b05u;
                        uint value349 = (value348 ^ value348 >> (value348 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value350 = value349 ^ value349 >> 22u;
                        uint2 value351 = (value350 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value352 = value351.x * value351.y + (value350 * 0x19660du + 0x3c6ef35fu);
                        uint value353 = value351.y * value352 + value351.x;
                        uint value354 = value352 * value353 + value351.y;
                        uint value355 = value353 >> 16u ^ value353;

                        value356 = value354 >> 16u ^ value354;
                        value346 = value355 * value356 + (value352 >> 16u ^ value352);
                        value347 = value356 * value346 + value355;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value386 = value339.x;
                    }
                    else if (DirectionModes == 11)
                    {
                        value386 = product95;
                    }
                    else if (DirectionModes == 12 || DirectionModes == 14)
                    {
                        value386 = 0.0;
                    }
                    else if (DirectionModes == 13)
                    {
                        value386 = -1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value386 = -sum168;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value387 = value339.y;
                    }
                    else if (DirectionModes == 11)
                    {
                        value387 = product96;
                    }
                    else if (DirectionModes == 12)
                    {
                        value387 = 1.0;
                    }
                    else if (DirectionModes >= 13)
                    {
                        value387 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value387 = -sum169;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3)
                    {
                        value388 = value339.z;
                    }
                    else if (DirectionModes == 11)
                    {
                        value388 = product97;
                    }
                    else if (DirectionModes == 12 || DirectionModes == 13)
                    {
                        value388 = 0.0;
                    }
                    else if (DirectionModes == 14)
                    {
                        value388 = 1.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        value388 = -sum170;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                    {
                        uint3 value357 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value358 = value357.y * value357.z + value357.x;
                        uint value359 = value357.z * value358 + value357.y;
                        uint value360 = value358 * value359 + value357.z;
                        uint value361 = value359 >> 16u ^ value359;

                        value362 = value360 >> 16u ^ value360;
                        value363 = value361 * value362 + (value358 >> 16u ^ value358);
                        value347 = value362 * value363 + value361;
                    }
                    else
                    {
                        value363 = value346 * value347 + value356;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value363 = value346 * value347 + value345;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                {
                    value346 = value363 * value347 + value362;
                }

                float product98 = g_noiseParameters1.x * (asfloat((value363 >> 9u) + 0x3f800000u) - 1.0);
                float sum174 = g_noiseParameters1.x * (asfloat((value347 >> 9u) + 0x3f800000u) - 1.0) + sum151;
                float product99 = g_noiseParameters1.x * (asfloat((value346 >> 9u) + 0x3f800000u) - 1.0);
                float value364;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14)
                {
                    value364 = product98;
                }
                else
                {
                    value364 = product99;
                    product99 = product98;
                }

                float sum175 = value364 + sum150;
                float sum176 = product99 + sum152;
                float value365 = 1.0;
                float value366 = 0.0;
                float value367 = g_noiseParameters0.y;
                float value368 = 0.0;
                int index5 = 0;
                float value369 = 0.0;
                float value370 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product100 = value367 * sum175;
                    float product101 = value367 * sum174;
                    float product102 = value367 * sum176;
                    float product103 = sum175 * value367;
                    float product104 = sum174 * value367;
                    float product105 = sum176 * value367;
                    float sum178, sum182, product114, product115, sum187, sum210, sum212, sum219, product136, sum259,
                        product162, product165, sum262, product167, sum214, sum215, sum246, sum248, sum250, sum216,
                        sum218, sum253, sum256, sum220, sum261, product134, product161, product135, sum221, product164,
                        sum264, sum223, product132, product163, product133, sum207, product166, sum263;
                    float3 sum222, sum265;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value371 = floor(product100);
                        float value372 = floor(product101);
                        float value373 = floor(product102);
                        float sum177 = product103 - value371;

                        sum178 = product104 - value372;
                        sum223 = product105 - value373;

                        float sum224 = sum223 - 1.0;
                        float sum225 = value371 - floor(value371 * 0.014492754) * 69.0;
                        float sum226 = value372 - floor(value372 * 0.014492754) * 69.0;
                        float sum227 = value373 - floor(value373 * 0.014492754) * 69.0;
                        float sum228 = sum225 + 50.0;
                        float sum229 = sum226 + 161.0;
                        float sum230 = (67.5 >= sum225 ? 1.0 : 0.0) * (sum225 + 1.0) + 50.0;
                        float sum231 = (67.5 >= sum226 ? 1.0 : 0.0) * (sum226 + 1.0) + 161.0;
                        float product137 = sum228 * sum228;
                        float product138 = sum229 * sum229;
                        float product139 = sum230 * sum230;
                        float product140 = sum231 * sum231;
                        float product141 = product138 * product137;
                        float product142 = product138 * product139;
                        float product143 = product140 * product137;
                        float product144 = product140 * product139;
                        float3 ratio11 = rcp(sum227 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio12 = rcp((67.5 >= sum227 ? 1.0 : 0.0) * (sum227 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum232 = frac(ratio11 * product141) - 0.49999;
                        float3 sum233 = frac(ratio11 * product142) - 0.49999;
                        float3 sum234 = frac(ratio11 * product143) - 0.49999;
                        float3 sum235 = frac(ratio11 * product144) - 0.49999;
                        float3 sum236 = frac(ratio12 * product141) - 0.49999;
                        float3 sum237 = frac(ratio12 * product142) - 0.49999;
                        float3 sum238 = frac(ratio12 * product143) - 0.49999;
                        float3 sum239 = frac(ratio12 * product144) - 0.49999;
                        float2 product145 = sum232.xz * sum232.xz;
                        float2 product146 = sum233.xz * sum233.xz;
                        float2 product147 = sum234.xz * sum234.xz;
                        float2 product148 = sum235.xz * sum235.xz;
                        float2 product149 = sum236.xz * sum236.xz;
                        float2 product150 = sum237.xz * sum237.xz;
                        float2 product151 = sum238.xz * sum238.xz;
                        float2 product152 = sum239.xz * sum239.xz;
                        float3 product153 = sum232 * rsqrt(product145.y + (product145.x + sum232.y * sum232.y));
                        float3 product154 = sum233 * rsqrt(product146.y + (product146.x + sum233.y * sum233.y));
                        float3 product156 = sum235 * rsqrt(product148.y + (product148.x + sum235.y * sum235.y));
                        float3 product155 = sum234 * rsqrt(product147.y + (product147.x + sum234.y * sum234.y));
                        float3 product157 = sum236 * rsqrt(product149.y + (product149.x + sum236.y * sum236.y));
                        float3 product158 = sum237 * rsqrt(product150.y + (product150.x + sum237.y * sum237.y));
                        float3 product160 = sum239 * rsqrt(product152.y + (product152.x + sum239.y * sum239.y));
                        float3 product159 = sum238 * rsqrt(product151.y + (product151.x + sum238.y * sum238.y));
                        float sum240 = sum177 - 1.0;
                        float2 sum241 = sum178 + float2(0.0, -1.0);
                        float sum242 = sum223 * product153.z + (sum177 * product153.x + product153.y * sum241.x);
                        float sum243 = sum223 * product155.z + (sum177 * product155.x + product155.y * sum241.y);
                        float sum244 = sum224 * product157.z + (sum177 * product157.x + product157.y * sum241.x);
                        float sum245 = sum224 * product159.z + (sum177 * product159.x + product159.y * sum241.y);

                        sum246 = sum223 * product154.z + (sum240 * product154.x + product154.y * sum241.x) - sum242;

                        float3 sum247 = product154 - product153;

                        sum248 = sum243 - sum242;

                        float3 sum249 = product155 - product153;

                        sum250 = sum244 - sum242;

                        float3 sum251 = product157 - product153;
                        float3 sum252 = product156 - product155;

                        sum253 = sum223 * product156.z + (sum240 * product156.x + product156.y * sum241.y) - sum243
                            - sum246;

                        float3 sum254 = product158 - product157;
                        float sum255 = sum224 * product158.z + (sum240 * product158.x + product158.y * sum241.x)
                            - sum244;

                        sum256 = sum255 - sum246;

                        float3 sum257 = sum254 - sum247;
                        float3 sum258 = product159 - product157;

                        sum259 = sum245 - sum244 - sum248;

                        float3 sum260 = product160 - product159 - sum254 - (sum252 - sum247);

                        sum261 = sum224 * product160.z + (sum240 * product160.x + product160.y * sum241.y) - sum245
                            - sum255 - sum253;
                        product161 = sum177 * sum177;
                        product162 = sum178 * sum178;
                        product163 = sum223 * sum223;
                        product164 = sum177 * product161 * (sum177 * (sum177 * 6.0 - 15.0) + 10.0);
                        product165 = sum178 * product162 * (sum178 * (sum178 * 6.0 - 15.0) + 10.0);
                        product166 = sum223 * product163 * (sum223 * (sum223 * 6.0 - 15.0) + 10.0);
                        sum262 = sum178 * 30.0 - 60.0;
                        sum263 = sum223 * 30.0 - 60.0;
                        sum264 = sum177 * (sum177 * 30.0 - 60.0) + 30.0;
                        sum265 = product166 * (product164 * (product165 * sum260 + sum257) + sum251)
                            + (product165 * lerp(sum249, sum258, product166)
                            + (product164 * lerp(sum247, sum252, product165) + product153));
                        product167 = sum261 * product164;
                    }
                    else
                    {
                        float value374 = floor(product103);
                        float sum179 = value374 - floor(value374 * 0.014492754) * 69.0;
                        float sum180 = sum179 + 50.0;
                        float sum181 = (67.5 >= sum179 ? 1.0 : 0.0) * (sum179 + 1.0) + 50.0;
                        float product106 = sum180 * sum180;
                        float product107 = sum181 * sum181;
                        float value375 = floor(product104);

                        sum182 = product101 - value375;

                        float sum183 = value375 - floor(value375 * 0.014492754) * 69.0;
                        float sum184 = sum183 + 161.0;
                        float sum185 = (67.5 >= sum183 ? 1.0 : 0.0) * (sum183 + 1.0) + 161.0;
                        float product108 = sum184 * sum184;
                        float product109 = sum185 * sum185;
                        float product110 = product108 * product106;
                        float product111 = product108 * product107;
                        float product112 = product109 * product106;
                        float product113 = product109 * product107;
                        float2 sum186 = sum182 + float2(0.0, -1.0);

                        product114 = sum182 * sum182;
                        product115 = sum182 * product114 * (sum182 * (sum182 * 6.0 - 15.0) + 10.0);
                        sum187 = sum182 * 30.0 - 60.0;

                        float value376 = floor(product105);
                        float sum188 = product102 - value376;
                        float sum189 = sum188 - 1.0;
                        float sum190 = value376 - floor(value376 * 0.014492754) * 69.0;
                        float3 ratio9 = rcp(sum190 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum190 ? 1.0 : 0.0) * (sum190 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum191 = frac(ratio9 * product110) - 0.49999;
                        float3 sum192 = frac(ratio9 * product111) - 0.49999;
                        float3 sum193 = frac(ratio9 * product112) - 0.49999;
                        float3 sum194 = frac(ratio9 * product113) - 0.49999;
                        float3 sum195 = frac(ratio10 * product110) - 0.49999;
                        float3 sum196 = frac(ratio10 * product111) - 0.49999;
                        float3 sum197 = frac(ratio10 * product112) - 0.49999;
                        float3 sum198 = frac(ratio10 * product113) - 0.49999;
                        float2 product116 = sum191.xz * sum191.xz;
                        float2 product117 = sum192.xz * sum192.xz;
                        float2 product118 = sum193.xz * sum193.xz;
                        float2 product119 = sum194.xz * sum194.xz;
                        float2 product120 = sum195.xz * sum195.xz;
                        float2 product121 = sum196.xz * sum196.xz;
                        float2 product122 = sum197.xz * sum197.xz;
                        float2 product123 = sum198.xz * sum198.xz;
                        float3 product124 = sum191 * rsqrt(product116.y + (product116.x + sum191.y * sum191.y));
                        float3 product125 = sum192 * rsqrt(product117.y + (product117.x + sum192.y * sum192.y));
                        float3 product127 = sum194 * rsqrt(product119.y + (product119.x + sum194.y * sum194.y));
                        float3 product126 = sum193 * rsqrt(product118.y + (product118.x + sum193.y * sum193.y));
                        float3 product128 = sum195 * rsqrt(product120.y + (product120.x + sum195.y * sum195.y));
                        float3 product129 = sum196 * rsqrt(product121.y + (product121.x + sum196.y * sum196.y));
                        float3 product131 = sum198 * rsqrt(product123.y + (product123.x + sum198.y * sum198.y));
                        float3 product130 = sum197 * rsqrt(product122.y + (product122.x + sum197.y * sum197.y));
                        float3 sum199 = product125 - product124;
                        float3 sum200 = product126 - product124;
                        float3 sum201 = product128 - product124;
                        float3 sum202 = product127 - product126;
                        float3 sum203 = product129 - product128;
                        float3 sum204 = sum203 - sum199;
                        float3 sum205 = product130 - product128;
                        float3 sum206 = product131 - product130 - sum203 - (sum202 - sum199);

                        product132 = sum188 * sum188;
                        product133 = sum188 * product132 * (sum188 * (sum188 * 6.0 - 15.0) + 10.0);
                        sum207 = sum188 * (sum188 * 30.0 - 60.0) + 30.0;

                        float sum208 = product100 - value374;
                        float sum209 = sum208 - 1.0;

                        sum210 = sum188 * product124.z + (sum208 * product124.x + product124.y * sum186.x);

                        float sum211 = sum188 * product126.z + (sum208 * product126.x + product126.y * sum186.y);

                        sum212 = sum189 * product128.z + (sum208 * product128.x + product128.y * sum186.x);

                        float sum213 = sum189 * product130.z + (sum208 * product130.x + product130.y * sum186.y);

                        sum214 = sum188 * product125.z + (sum209 * product125.x + product125.y * sum186.x) - sum210;
                        sum215 = sum211 - sum210;
                        sum216 = sum188 * product127.z + (sum209 * product127.x + product127.y * sum186.y) - sum211
                            - sum214;

                        float sum217 = sum189 * product129.z + (sum209 * product129.x + product129.y * sum186.x)
                            - sum212;

                        sum218 = sum217 - sum214;
                        sum219 = sum213 - sum212 - sum215;
                        sum220 = sum189 * product131.z + (sum209 * product131.x + product131.y * sum186.y) - sum213
                            - sum217 - sum216;
                        product134 = sum208 * sum208;
                        product135 = sum208 * product134 * (sum208 * (sum208 * 6.0 - 15.0) + 10.0);
                        sum221 = sum208 * (sum208 * 30.0 - 60.0) + 30.0;
                        sum222 = product133 * (product135 * (product115 * sum206 + sum204) + sum201)
                            + (product115 * lerp(sum200, sum205, product133)
                            + (product135 * lerp(sum199, sum202, product115) + product124));
                        product136 = sum220 * product135;
                    }

                    float value377;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value377 = sum265.x + dot(float4(sum246, sum253 * product165, product166 * sum256, product166
                            * (sum261 * product165)), (sum264 * product161).xxxx);
                    }
                    else
                    {
                        value377 = dot(float4(sum214, sum216 * product115, product133 * sum218, product133
                            * (sum220 * product115)), (sum221 * product134).xxxx) + sum222.x;
                    }

                    float value378;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value378 = dot(float4(sum248, sum253 * product164, product166 * sum259, product166
                            * product167), ((sum178 * sum262 + 30.0) * product162).xxxx) + sum265.y;
                    }
                    else
                    {
                        value378 = dot(float4(sum215, sum216 * product135, product133 * sum219, product133
                            * product136), ((sum182 * sum187 + 30.0) * product114).xxxx) + sum222.y;
                    }

                    float value379;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value379 = dot(float4(sum250, product164 * sum256, product165 * sum259, product165
                            * product167), ((sum223 * sum263 + 30.0) * product163).xxxx) + sum265.z;
                    }
                    else
                    {
                        value379 = dot(float4(sum212 - sum210, sum218 * product135, product115 * sum219, product115
                            * product136), (sum207 * product132).xxxx) + sum222.z;
                    }

                    value366 += value365;
                    value367 *= g_noiseParameters0.w;
                    value368 += value365 * value377 * 1.1547005;
                    index5 += 1;
                    value369 += value365 * value378 * 1.1547005;
                    value370 += value365 * value379 * 1.1547005;
                    value365 *= g_noiseParameters0.z;
                }

                float ratio13 = value368 / value366;
                float value380;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value380 = g_asymmetryInfluence.y;
                }
                else
                {
                    value380 = ratio13;
                }

                float value381;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value381 = ratio13;
                }
                else
                {
                    value381 = g_asymmetryInfluence.y;
                }

                float ratio14 = value369 / value366;
                float value382;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value382 = g_asymmetryInfluence.y;
                }
                else
                {
                    value382 = ratio14;
                }

                float value383;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value383 = ratio14;
                }
                else
                {
                    value383 = g_asymmetryInfluence.y;
                }

                float ratio15 = value370 / value366;
                float value384;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value384 = g_asymmetryInfluence.y;
                }
                else
                {
                    value384 = ratio15;
                }

                float value385;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    value385 = ratio15;
                }
                else
                {
                    value385 = g_asymmetryInfluence.y;
                }

                product95 = ratio13 * value380;
                product96 = ratio14 * value382;
                product97 = ratio15 * value384;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
                {
                    product95 += value386;
                    product96 += value387;
                    product97 += value388;
                }

                value389 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio13, ratio14, ratio15)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum150 += value381 * product95 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                sum151 += value383 * product96 * g_asymmetryInfluence.x + ratio14 * g_noiseParameters1.z;
                sum152 += value385 * product97 * g_asymmetryInfluence.x + ratio15 * g_noiseParameters1.z;
            }
            else
            {
                value389 = 1.0;

                if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 14)
                {
                    product95 = 0.0;
                }
                else if (DirectionModes == 13)
                {
                    product95 = -1.0;
                }
                else if (DirectionModes == 5)
                {
                    product95 = -sum168;
                }

                if (DirectionModes == 0 || DirectionModes == 13 || DirectionModes == 14)
                {
                    product96 = 0.0;
                }
                else if (DirectionModes == 12)
                {
                    product96 = 1.0;
                }
                else if (DirectionModes == 5)
                {
                    product96 = -sum169;
                }

                if (DirectionModes == 0 || DirectionModes == 12 || DirectionModes == 13)
                {
                    product97 = 0.0;
                }
                else if (DirectionModes == 14)
                {
                    product97 = 1.0;
                }
                else if (DirectionModes == 5)
                {
                    product97 = -sum170;
                }
            }

            float product170 = value389 * blended11;
            float transformed4, sum267;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum267 = transformed4 - sum169;
                }
            }

            float blended10, product168, value393, value395, blended9;
            float2 sum270, transformed3;
            float3 value394, transformed5;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum266 = transformed3.x - sum168;
                    float sum271 = transformed3.y - sum170;

                    value394 = dot(float3(sum266, sum267, sum271), float3(sum266, sum267, sum271)) < 1e-07 ? 0.0
                        : normalize(float3(sum266, sum267, sum271));
                }
                else
                {
                    float2 sum268 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value390 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum268 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum269 = sum268 * g_atlasDescHM.grid.xy - value390;
                    float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value390 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value391 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                    float value392 = floor(atlasIndirectHMSample3.x - value391 / g_atlasDescHM.grid.z);

                    blended9 = lerp((value392 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value392 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum269.x);
                    blended10 = lerp((value391 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value391 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum269.y);
                    atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended9, blended10));
                    sum270 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                    product168 = sum270.x * -1.0;
                    value393 = rsqrt(dot(float3(-sum270.x, 1.0, sum270.y), float3(product168, 1.0, sum270.y)));
                }
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                transformed5 = mul(float3(product95, product96, product97), (float3x3)g_emitterModel);
                value395 = dot(transformed5, transformed5);
            }

            float3 value396;

            if (DirectionModes == 2)
            {
                value395 = dot(value394, value394);
            }
            else if (DirectionModes == 6)
            {
                value395 = dot(float3(-sum168, -sum169, -sum170), float3(-sum168, -sum169, -sum170));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                value396 = normalize(transformed5);
            }

            if (DirectionModes == 2)
            {
                value396 = normalize(value394).zyx;
            }
            else if (DirectionModes == 6)
            {
                value396 = normalize(float3(-sum168, -sum169, -sum170)).yzx;
            }

            float value398;
            float3 value397;

            if (DirectionModes != 4)
            {
                value397 = value395 < 1e-07 ? 0.0 : value396;
                value398 = value397.x;
            }
            else
            {
                value398 = value393 * sum270.y;
            }

            float value399;

            if (DirectionModes != 4)
            {
                value399 = value397.y;
            }
            else
            {
                value399 = value393 * 1.0;
            }

            float value400;

            if (DirectionModes != 4)
            {
                value400 = value397.z;
            }
            else
            {
                value400 = value393 * product168;
            }

            float product171 = value398 * product170;
            float product172 = value399 * product170;
            float value418;

            if (DirectionModes != 6)
            {
                value418 = product172;
            }
            else
            {
                value418 = product171;
            }

            float sum273 = value418 + product169.y;
            float product173 = value400 * product170;
            float value419;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5)
            {
                value419 = product171;
            }
            else
            {
                value419 = product173;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product173 = product171;
                }
                else
                {
                    product173 = product172;
                }
            }

            float sum274 = value419 + product169.x;
            float sum275 = product173 + product169.z;
            float dotProduct3 = dot(float3(sum274, sum273, sum275), float3(sum274, sum273, sum275));

            if (0.5 < g_survivability.z)
            {
                uint value420 = value417 * 0x2c9277b5u + 0xac564b05u;
                uint value421 = (value420 ^ value420 >> (value420 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value421 ^ value421 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct3 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value247, 1u, previous7);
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
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        transformed3 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).xz;
                    }

                    float3 value425 = g_continuousPosition ? (asfloat((value413 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum280 = transformed3 + value425.xz;
                    uint value426 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value427 = deadListValue1 * g_particleStride;
                    uint3 value428 = value427 + g_fieldOffsets[0].xyz;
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

                    bool condition18 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value429;

                    if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                        && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0))
                    {
                        value429 = g_syncVelocityAndSize ? value288 : value403;
                    }
                    else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 0)
                    {
                        value429 = g_syncVelocityAndSize ? value336 : value411;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value429 = g_syncVelocityAndSize ? value322 : index6;
                    }
                    else
                    {
                        value429 = g_syncVelocityAndSize ? value274 : value336;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum276 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value422 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum276 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum277 = sum276 * g_atlasDescHM.grid.xy - value422;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value422 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value423 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value424 = floor(atlasIndirectHMSample4.x - value423 / g_atlasDescHM.grid.z);
                            float sum278 = value423 + 1.0;
                            float product174 = (value424 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product175 = (value423 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum279 = (value424 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product174, (sum279 - 0.5) * g_atlasDescHM.tex.x, sum277.x),
                                lerp(product175, (sum278 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum277.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX2 = lerp(blended14.y, blended14.x,
                                frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed4 = atlasTilesHMX2 + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        transformed4 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).y;
                    }

                    float sum281 = transformed4 + value425.y;

                    g_particles.Store3(value428.x, uint3(asuint(sum280.x), asuint(sum281), asuint(sum280.y)));
                    g_particles.Store3(value428.z, uint3(asuint(sum274), asuint(sum273), asuint(sum275)));
                    g_particles.Store(value428.y, (value426 << 20)
                        | (uint(min(float(value426) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value430 = uint(g_behaviourFields[index8].w);
                        bool condition19 = value430 == g_fieldOffsets[1].z;
                        uint value431 = (condition18 && condition19 ? value429 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value432 = (value431 ^ value431 >> (value431 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value432 ^ value432 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value427 + value430,
                            asuint((condition19 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value433 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value434 = (value433 ^ value433 >> (value433 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value434 ^ value434 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value427 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value436 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value435 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value437 = value436.x * value436.y + value435.x;
                        uint value438 = value436.y * value437 + value436.x;
                        uint value439 = value437 * value438 + value436.y;
                        uint value440 = value438 >> 16u ^ value438;
                        uint value441 = value439 >> 16u ^ value439;
                        uint value442 = value440 * value441 + (value437 >> 16u ^ value437);
                        uint value443 = value441 * value442 + value440;
                        uint value444 = value442 >> 9u;
                        uint value445 = value443 >> 9u;
                        uint value446 = value442 * value443 + value441 >> 9u;
                        float3 value447 = g_randomAxis
                            ? float3(asfloat(value444 + 0x3f800000u) - 1.0, asfloat(value445 + 0x3f800000u) - 1.0,
                            asfloat(value446 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value448 = (value435.y ^ value435.y >> (value435.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value449 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value450 = (value448 ^ value448 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value451 = (value450 ^ value450 >> (value450 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum282 = asfloat(((value451 ^ value451 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum282);
                        uint3 value452 = f32tof16(dot(value447, value447) < 1e-07 ? 0.5 : normalize(value447) * 0.5
                            + 0.5);
                        uint2 value453 = value452.xy << uint2(17u, 6u);

                        g_particles.Store2(value427 + g_fieldOffsets[0].w,
                            uint2(((value453.y & 0x1ffc00u & 0x1fffffu) | (value453.x & 0xffe00000u))
                            + (value452.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value449.x, value449.y, sum282))));
                    }

                    float4 value454;

                    if (condition11)
                    {
                        g_particles.Store3(value427 + g_fieldOffsets[2].z, asuint(value262));

                        float product176 = float(asuint(value261) >> 24u) * g_colorModifier.x;
                        float2 product177 = float2(asuint(value261) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value454 = g_injectAlbedoColor
                            ? float4(product176 * 0.003921569, product177 * 0.003921569, float(asuint(value261) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value454 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value427 + g_fieldOffsets[3].y,
                            uint3(asuint(sum280.x), asuint(sum281), asuint(sum280.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value454 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value455 = uint4(value454 * 255.0);

                        g_particles.Store(value427 + g_fieldOffsets[2].w, (value455.w & 255u)
                            | (((value455.x << 24) | ((((value455.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value455.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value456 = f32tof16(normalize(float3(sum274, sum273, sum275)) * 0.5 + 0.5);
                        uint2 value457 = value456.xy << uint2(17u, 6u);

                        g_particles.Store(value427 + g_fieldOffsets[3].z,
                            ((value457.y & 0x1ffc00u & 0x1fffffu) | (value457.x & 0xffe00000u))
                            + (value456.z >> 5u & 1023u));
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
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    transformed3 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).xz;
                }

                float3 value461 = g_continuousPosition ? (asfloat((value413 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum287 = transformed3 + value461.xz;
                uint value462 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value463 = deadListValue1 * g_particleStride;
                uint3 value464 = value463 + g_fieldOffsets[0].xyz;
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

                bool condition20 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value465;

                if (DirectionModes != 1 && DirectionModes != 2 && DirectionModes != 5 && DirectionModes != 6
                    && (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0))
                {
                    value465 = g_syncVelocityAndSize ? value288 : value403;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 0)
                {
                    value465 = g_syncVelocityAndSize ? value336 : value411;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    value465 = g_syncVelocityAndSize ? value322 : index6;
                }
                else
                {
                    value465 = g_syncVelocityAndSize ? value274 : value336;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum283 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value458 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum283 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum284 = sum283 * g_atlasDescHM.grid.xy - value458;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value458 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value459 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value460 = floor(atlasIndirectHMSample5.x - value459 / g_atlasDescHM.grid.z);
                        float sum285 = value459 + 1.0;
                        float product178 = (value460 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product179 = (value459 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum286 = (value460 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product178, (sum286 - 0.5) * g_atlasDescHM.tex.x, sum284.x),
                            lerp(product179, (sum285 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum284.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX3 = lerp(blended16.y, blended16.x, frac(blended10 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed4 = atlasTilesHMX3 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 13 || DirectionModes == 14 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    transformed4 = mul(float4(float3(sum150, sum151, sum152), 1.0), g_emitterModel).y;
                }

                float sum288 = transformed4 + value461.y;

                g_particles.Store3(value464.x, uint3(asuint(sum287.x), asuint(sum288), asuint(sum287.y)));
                g_particles.Store3(value464.z, uint3(asuint(sum274), asuint(sum273), asuint(sum275)));
                g_particles.Store(value464.y, (value462 << 20)
                    | (uint(min(float(value462) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index6 = value411;
                }
                else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 13 || DirectionModes == 14) && PositioningModes == 1)
                {
                    index6 = value403;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value466 = uint(g_behaviourFields[index9].w);
                    bool condition21 = value466 == g_fieldOffsets[1].z;
                    uint value467 = (condition20 && condition21 ? value465 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value468 = (value467 ^ value467 >> (value467 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value468 ^ value468 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value463 + value466,
                        asuint((condition21 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value469 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value470 = (value469 ^ value469 >> (value469 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value470 ^ value470 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value463 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value472 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value471 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value473 = value472.x * value472.y + value471.x;
                    uint value474 = value472.y * value473 + value472.x;
                    uint value475 = value473 * value474 + value472.y;
                    uint value476 = value474 >> 16u ^ value474;
                    uint value477 = value475 >> 16u ^ value475;
                    uint value478 = value476 * value477 + (value473 >> 16u ^ value473);
                    uint value479 = value477 * value478 + value476;
                    uint value480 = value478 >> 9u;
                    uint value481 = value479 >> 9u;
                    uint value482 = value478 * value479 + value477 >> 9u;
                    float3 value483 = g_randomAxis
                        ? float3(asfloat(value480 + 0x3f800000u) - 1.0, asfloat(value481 + 0x3f800000u) - 1.0,
                        asfloat(value482 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value484 = (value471.y ^ value471.y >> (value471.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value485 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value486 = (value484 ^ value484 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value487 = (value486 ^ value486 >> (value486 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum289 = asfloat(((value487 ^ value487 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum289);
                    uint3 value488 = f32tof16(dot(value483, value483) < 1e-07 ? 0.5 : normalize(value483) * 0.5 + 0.5);
                    uint2 value489 = value488.xy << uint2(17u, 6u);

                    g_particles.Store2(value463 + g_fieldOffsets[0].w,
                        uint2(((value489.y & 0x1ffc00u & 0x1fffffu) | (value489.x & 0xffe00000u))
                        + (value488.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value485.x, value485.y, sum289))));
                }

                float4 value490;

                if (condition11)
                {
                    g_particles.Store3(value463 + g_fieldOffsets[2].z, asuint(value262));

                    float product180 = float(asuint(value261) >> 24u) * g_colorModifier.x;
                    float2 product181 = float2(asuint(value261) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value490 = g_injectAlbedoColor
                        ? float4(product180 * 0.003921569, product181 * 0.003921569, float(asuint(value261) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value490 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value463 + g_fieldOffsets[3].y,
                        uint3(asuint(sum287.x), asuint(sum288), asuint(sum287.y)));
                }

                if (g_useEmitterGradient)
                {
                    value490 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value491 = uint4(value490 * 255.0);

                    g_particles.Store(value463 + g_fieldOffsets[2].w, (value491.w & 255u)
                        | (((value491.x << 24) | ((((value491.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value491.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value492 = f32tof16(normalize(float3(sum274, sum273, sum275)) * 0.5 + 0.5);
                    uint2 value493 = value492.xy << uint2(17u, 6u);

                    g_particles.Store(value463 + g_fieldOffsets[3].z,
                        ((value493.y & 0x1ffc00u & 0x1fffffu) | (value493.x & 0xffe00000u))
                        + (value492.z >> 5u & 1023u));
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

