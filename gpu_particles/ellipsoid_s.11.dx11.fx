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
float4 g_ellipsoidParams0 < bool exposed = true; string groupName = "Ellipsoid parameters"; string xyzName = "Center"; >;
float4 g_ellipsoidParams1 < bool exposed = true; string groupName = "Ellipsoid parameters"; string xyzName = "Lengths along axes"; > = float4(1.0, 1.0, 1.0, 0.0);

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
('Uniformly over ellipsoid', 0);
('Uniformly inside ellipsoid', 1);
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

                float3 sum = g_epicenterOffsetModifier + g_ellipsoidParams0.xyz;
                float3 value18 = max(g_emitterSizeModifier * g_ellipsoidParams1.xyz, 0.0);
                uint value19 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
                uint value21 = value20 ^ value20 >> 22u;
                float sum1 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
                uint value23 = value21 * 0x2c9277b5u + 0xac564b05u;
                uint value24 = (value23 ^ value23 >> (value23 >> 28u) + 4u) * 0x108ef2d9u;
                uint value25 = value24 ^ value24 >> 22u;
                float product1 = (asfloat((value25 >> 9u) + 0x3f800000u) - 1.0)
                    * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
                float value30 = sin(product1);
                float value31 = cos(product1);
                uint value140 = groupID.x << 5u;
                uint value141 = value140 + 32u;
                float sum8, sum9, sum10;
                uint value43;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value34 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value35 = value34.y * value34.z + value34.x;
                    uint value36 = value34.z * value35 + value34.y;
                    uint value37 = value35 * value36 + value34.z;
                    uint value38 = value36 >> 16u ^ value36;
                    uint value39 = value37 >> 16u ^ value37;
                    uint value40 = value38 * value39 + (value35 >> 16u ^ value35);
                    uint value41 = value39 * value40 + value38;
                    float sum2 = asfloat((value40 >> 9u) + 0x3f800000u) - 1.0;
                    float sum3 = asfloat((value41 >> 9u) + 0x3f800000u) - 1.0;
                    float sum4 = asfloat((value40 * value41 + value39 >> 9u) + 0x3f800000u) - 1.0;
                    uint value42 = (value34.w ^ value34.w >> (value34.w >> 28u) + 4u) * 0x108ef2d9u;

                    value43 = value42 ^ value42 >> 22u;

                    uint2 value44 = (value43 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value45 = value44.x * value44.y + (value43 * 0x19660du + 0x3c6ef35fu);
                    uint value46 = value44.y * value45 + value44.x;
                    uint value47 = value45 * value46 + value44.y;
                    uint value48 = value46 >> 16u ^ value46;
                    uint value49 = value47 >> 16u ^ value47;
                    uint value50 = value48 * value49 + (value45 >> 16u ^ value45);
                    uint value51 = value49 * value50 + value48;
                    float sum5 = asfloat((value50 >> 9u) + 0x3f800000u) - 1.5;
                    float sum6 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.5;
                    float sum7 = asfloat((value50 * value51 + value49 >> 9u) + 0x3f800000u) - 1.5;

                    sum8 = sum2 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                        + g_directionParams0.x;
                    sum9 = sum3 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                        + g_directionParams0.y;
                    sum10 = sum4 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum7 ? 1 : 0) + (sum7 < 0.0 ? -1 : 0))
                        + g_directionParams0.z;
                }

                float value22, product2, product3;
                uint value28;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    uint value26 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value27 = (value26 ^ value26 >> (value26 >> 28u) + 4u) * 0x108ef2d9u;

                    value28 = value27 ^ value27 >> 22u;

                    if (PositioningModes == 1)
                    {
                        value22 = sqrt(sum1);
                        product2 = (asfloat((value28 >> 9u) + 0x3f800000u) - 1.0) * 3.1415927;
                        product3 = value22 * sin(product2);
                    }
                }

                float value32;

                if (PositioningModes == 0)
                {
                    product3 = value18.y;
                    value32 = value31;
                }
                else
                {
                    value32 = value22 * cos(product2);
                }

                float sum13 = sum.z + value18.z * value32;
                float product, value29;
                uint value58, value59, value57;

                if (PositioningModes == 0)
                {
                    product = sum1 * 6.2831855;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value52 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value53 = value52.x * value52.y + (value25 * 0x19660du + 0x3c6ef35fu);
                        uint value54 = value52.y * value53 + value52.x;
                        uint value55 = value53 * value54 + value52.y;
                        uint value56 = value54 >> 16u ^ value54;

                        value57 = value55 >> 16u ^ value55;
                        value58 = value56 * value57 + (value53 >> 16u ^ value53);
                        value59 = value57 * value58 + value56;
                    }

                    value29 = sin(product);
                }
                else
                {
                    value29 = value18.y;
                }

                float value33;

                if (PositioningModes == 0)
                {
                    value33 = cos(product) * (value18.x * value30);
                }
                else
                {
                    value33 = value18.x * (value31 * product3);
                }

                float sum11 = sum.x + value33;
                float sum12 = sum.y + value29 * (product3 * value30);
                float sum14, value75, sum25, sum24, sum15, sum17, value76, value74, sum26, sum22, sum27, sum23;
                float3 value64;
                uint value80, value86, value87, value85;

                if (DirectionModes >= 11)
                {
                    float3 product4 = value18 * value18;

                    sum14 = product4.x * sum11 - sum.x;
                    sum15 = product4.y * sum12 - sum.y;
                    sum17 = product4.z * sum13 - sum.z;

                    if (DirectionModes == 12)
                    {
                        float sum16 = 0.0 - 1.0;
                        float3 value60 = dot(float3(sum14, sum17, sum15), float3(sum14, sum17, sum15)) < 1e-07 ? 0.0
                            : normalize(float3(sum14, sum17, sum15));
                        float sum18 = value60.x - value60.z * 0.0;
                        float sum19 = value60.z * 0.0 - value60.y;
                        float2 value61 = dot(float2(sum18, sum19), float2(sum18, sum19)) < 1e-07 ? 0.0
                            : normalize(float2(sum18, sum19));
                        bool condition1 = value60.z >= 0.1;
                        float dotProduct = dot(value60.xzy, float3(sum11, sum12, sum13));
                        float2 product5 = value60.yz * value61.y;
                        float sum20 = value61.x * value60.x - product5.x;
                        float value62 = sum20 < 0.0001 ? 0.0 : rcp(sum20);
                        float product6 = value62
                            * (value61.y * -dotProduct - value60.x * -dot(value61.yx, float2(sum11, sum13)));
                        float product7 = value62 * product5.y;
                        float value63 = value60.x < 0.0001 ? 0.0 : rcp(value60.x);
                        float sum21 = value60.y * product6 - dotProduct;

                        value64 = condition1 ? normalize(float3(-(value63 * -(value60.y * product7 + value60.z))
                            - value63 * sum21, sum16, product6 - product7)) : 0.0;
                    }
                }
                else
                {
                    if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                    {
                        uint2 value66 = (value28 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value65 = value28 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value67 = value66.x * value66.y + value65.x;
                        uint value68 = value66.y * value67 + value66.x;
                        uint value69 = value67 * value68 + value66.y;
                        uint value70 = value68 >> 16u ^ value68;
                        uint value71 = value69 >> 16u ^ value69;
                        uint value72 = value70 * value71 + (value67 >> 16u ^ value67);
                        uint value73 = value71 * value72 + value70;

                        sum22 = asfloat((value72 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum24 = asfloat((value73 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum26 = asfloat((value72 * value73 + value71 >> 9u) + 0x3f800000u)
                            + (PositioningModes == 0 ? -1.5 : -1.0);

                        uint value77 = (value65.y ^ value65.y >> (value65.y >> 28u) + 4u) * 0x108ef2d9u;

                        value25 = value77 ^ value77 >> 22u;

                        if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                            && PositioningModes == 1)
                        {
                            uint2 value79 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value78 = value25 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);

                            value80 = (value78.y ^ value78.y >> (value78.y >> 28u) + 4u) * 0x108ef2d9u;

                            uint value81 = value79.x * value79.y + value78.x;
                            uint value82 = value79.y * value81 + value79.x;
                            uint value83 = value81 * value82 + value79.y;
                            uint value84 = value82 >> 16u ^ value82;

                            value85 = value83 >> 16u ^ value83;
                            value86 = value84 * value85 + (value81 >> 16u ^ value81);
                            value87 = value85 * value86 + value84;
                        }
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value74 = asfloat((value58 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value74 = sum22;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value75 = asfloat((value59 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value75 = sum24;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value76 = asfloat((value58 * value59 + value57 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value76 = sum26;
                    }

                    if (DirectionModes == 3)
                    {
                        sum23 = value74 * 2.0 - 1.0;
                        sum25 = value75 * 2.0 - 1.0;
                        sum27 = value76 * 2.0 - 1.0;
                    }
                }

                float sum29, sum31, value88, sum32, sum33, sum30, sum28;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value25 = value28;
                }
                else
                {
                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 1)
                    {
                        value25 = value80 ^ value80 >> 22u;
                        sum22 = asfloat((value86 >> 9u) + 0x3f800000u) - 1.5;
                        sum24 = asfloat((value87 >> 9u) + 0x3f800000u) - 1.5;
                        sum26 = asfloat((value86 * value87 + value85 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        sum28 = value74 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum22 ? 1 : 0) + (sum22 < 0.0 ? -1 : 0)) + sum8;
                        sum29 = value75 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum9;
                        sum30 = value76 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum26 ? 1 : 0) + (sum26 < 0.0 ? -1 : 0)) + sum10;

                        if (DirectionModes == 1)
                        {
                            sum31 = sum11 - sum28;
                            sum32 = sum12 - sum29;
                            sum33 = sum13 - sum30;
                            value88 = dot(float3(sum31, sum32, sum33), float3(sum31, sum32, sum33));
                        }
                    }
                }

                float3 value89;

                if (DirectionModes == 3)
                {
                    value88 = dot(float3(sum23, sum25, sum27), float3(sum23, sum25, sum27));
                }
                else if (DirectionModes == 11)
                {
                    value88 = dot(float3(sum14, sum15, sum17), float3(sum14, sum15, sum17));
                }
                else if (DirectionModes == 1)
                {
                    value89 = normalize(float3(sum31, sum32, sum33));
                }

                if (DirectionModes == 3)
                {
                    value89 = normalize(float3(sum23, sum25, sum27));
                }
                else if (DirectionModes == 11)
                {
                    value89 = normalize(float3(sum14, sum15, sum17));
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    value64 = value88 < 1e-07 ? 0.0 : value89;
                }

                float product80, value139, product78, product79;

                if (g_asymmetryEnabled)
                {
                    float value137, value138, value136;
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
                            uint value98 = value43 * 0x2c9277b5u + 0xac564b05u;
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

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value136 = value64.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value136 = -sum28;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value137 = value64.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value137 = -sum29;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value138 = value64.z;
                        }
                        else if (DirectionModes == 5)
                        {
                            value138 = -sum30;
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

                    float product8 = g_noiseParameters1.x * (asfloat((value113 >> 9u) + 0x3f800000u) - 1.0);
                    float sum34 = g_noiseParameters1.x * (asfloat((value97 >> 9u) + 0x3f800000u) - 1.0) + sum12;
                    float product9 = g_noiseParameters1.x * (asfloat((value96 >> 9u) + 0x3f800000u) - 1.0);
                    float value114;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value114 = product8;
                    }
                    else
                    {
                        value114 = product9;
                        product9 = product8;
                    }

                    float sum35 = value114 + sum11;
                    float sum36 = product9 + sum13;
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
                        float product10 = sum35 * value120;
                        float product11 = sum34 * value120;
                        float product12 = sum36 * value120;
                        float product13 = sum35 * value120;
                        float product14 = sum34 * value120;
                        float product15 = sum36 * value120;
                        float sum38, sum42, product42, product25, sum47, sum79, product46, sum119, product73,
                            product75, sum122, product77, sum74, sum75, sum106, sum108, sum110, sum76, sum78, sum113,
                            sum116, sum83, sum80, sum121, product24, product72, product44, product45, sum81, product71,
                            product74, sum124, product43, sum67, product76, sum123, sum70, sum72;
                        float3 sum82, sum125;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value121 = floor(product10);
                            float value122 = floor(product11);
                            float value123 = floor(product12);
                            float sum37 = product13 - value121;

                            sum38 = product14 - value122;
                            sum83 = product15 - value123;

                            float sum84 = sum83 - 1.0;
                            float sum85 = value121 - floor(value121 * 0.014492754) * 69.0;
                            float sum86 = value122 - floor(value122 * 0.014492754) * 69.0;
                            float sum87 = value123 - floor(value123 * 0.014492754) * 69.0;
                            float sum88 = sum85 + 50.0;
                            float sum89 = sum86 + 161.0;
                            float sum90 = (67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0) + 50.0;
                            float sum91 = (67.5 >= sum86 ? 1.0 : 0.0) * (sum86 + 1.0) + 161.0;
                            float product47 = sum88 * sum88;
                            float product48 = sum89 * sum89;
                            float product49 = sum90 * sum90;
                            float product50 = sum91 * sum91;
                            float product51 = product48 * product47;
                            float product52 = product48 * product49;
                            float product53 = product50 * product47;
                            float product54 = product50 * product49;
                            float3 ratio2 = rcp(sum87 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio3 = rcp((67.5 >= sum87 ? 1.0 : 0.0) * (sum87 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum92 = frac(ratio2 * product51) - 0.49999;
                            float3 sum93 = frac(ratio2 * product52) - 0.49999;
                            float3 sum94 = frac(ratio2 * product53) - 0.49999;
                            float3 sum95 = frac(ratio2 * product54) - 0.49999;
                            float3 sum96 = frac(ratio3 * product51) - 0.49999;
                            float3 sum97 = frac(ratio3 * product52) - 0.49999;
                            float3 sum98 = frac(ratio3 * product53) - 0.49999;
                            float3 sum99 = frac(ratio3 * product54) - 0.49999;
                            float2 product55 = sum92.xz * sum92.xz;
                            float2 product56 = sum93.xz * sum93.xz;
                            float2 product57 = sum94.xz * sum94.xz;
                            float2 product58 = sum95.xz * sum95.xz;
                            float2 product59 = sum96.xz * sum96.xz;
                            float2 product60 = sum97.xz * sum97.xz;
                            float2 product61 = sum98.xz * sum98.xz;
                            float2 product62 = sum99.xz * sum99.xz;
                            float3 product63 = sum92 * rsqrt(product55.y + (product55.x + sum92.y * sum92.y));
                            float3 product64 = sum93 * rsqrt(product56.y + (product56.x + sum93.y * sum93.y));
                            float3 product66 = sum95 * rsqrt(product58.y + (product58.x + sum95.y * sum95.y));
                            float3 product65 = sum94 * rsqrt(product57.y + (product57.x + sum94.y * sum94.y));
                            float3 product67 = sum96 * rsqrt(product59.y + (product59.x + sum96.y * sum96.y));
                            float3 product68 = sum97 * rsqrt(product60.y + (product60.x + sum97.y * sum97.y));
                            float3 product70 = sum99 * rsqrt(product62.y + (product62.x + sum99.y * sum99.y));
                            float3 product69 = sum98 * rsqrt(product61.y + (product61.x + sum98.y * sum98.y));
                            float sum100 = sum37 - 1.0;
                            float2 sum101 = sum38 + float2(0.0, -1.0);
                            float sum102 = sum83 * product63.z + (sum37 * product63.x + product63.y * sum101.x);
                            float sum103 = sum83 * product65.z + (sum37 * product65.x + product65.y * sum101.y);
                            float sum104 = sum84 * product67.z + (sum37 * product67.x + product67.y * sum101.x);
                            float sum105 = sum84 * product69.z + (sum37 * product69.x + product69.y * sum101.y);

                            sum106 = sum83 * product64.z + (sum100 * product64.x + product64.y * sum101.x) - sum102;

                            float3 sum107 = product64 - product63;

                            sum108 = sum103 - sum102;

                            float3 sum109 = product65 - product63;

                            sum110 = sum104 - sum102;

                            float3 sum111 = product67 - product63;
                            float3 sum112 = product66 - product65;

                            sum113 = sum83 * product66.z + (sum100 * product66.x + product66.y * sum101.y) - sum103
                                - sum106;

                            float3 sum114 = product68 - product67;
                            float sum115 = sum84 * product68.z + (sum100 * product68.x + product68.y * sum101.x)
                                - sum104;

                            sum116 = sum115 - sum106;

                            float3 sum117 = sum114 - sum107;
                            float3 sum118 = product69 - product67;

                            sum119 = sum105 - sum104 - sum108;

                            float3 sum120 = product70 - product69 - sum114 - (sum112 - sum107);

                            sum121 = sum84 * product70.z + (sum100 * product70.x + product70.y * sum101.y) - sum105
                                - sum115 - sum113;
                            product71 = sum37 * sum37;
                            product72 = sum38 * sum38;
                            product73 = sum83 * sum83;
                            product74 = sum37 * product71 * (sum37 * (sum37 * 6.0 - 15.0) + 10.0);
                            product75 = sum38 * product72 * (sum38 * (sum38 * 6.0 - 15.0) + 10.0);
                            product76 = sum83 * product73 * (sum83 * (sum83 * 6.0 - 15.0) + 10.0);
                            sum122 = sum38 * 30.0 - 60.0;
                            sum123 = sum83 * 30.0 - 60.0;
                            sum124 = sum37 * (sum37 * 30.0 - 60.0) + 30.0;
                            sum125 = product76 * (product74 * (product75 * sum120 + sum117) + sum111)
                                + (product75 * lerp(sum109, sum118, product76)
                                + (product74 * lerp(sum107, sum112, product75) + product63));
                            product77 = sum121 * product74;
                        }
                        else
                        {
                            float value124 = floor(product13);
                            float sum39 = value124 - floor(value124 * 0.014492754) * 69.0;
                            float sum40 = sum39 + 50.0;
                            float sum41 = (67.5 >= sum39 ? 1.0 : 0.0) * (sum39 + 1.0) + 50.0;
                            float product16 = sum40 * sum40;
                            float product17 = sum41 * sum41;
                            float value125 = floor(product14);

                            sum42 = product11 - value125;

                            float sum43 = value125 - floor(value125 * 0.014492754) * 69.0;
                            float sum44 = sum43 + 161.0;
                            float sum45 = (67.5 >= sum43 ? 1.0 : 0.0) * (sum43 + 1.0) + 161.0;
                            float product18 = sum44 * sum44;
                            float product19 = sum45 * sum45;
                            float product20 = product18 * product16;
                            float product21 = product18 * product17;
                            float product22 = product19 * product16;
                            float product23 = product19 * product17;
                            float2 sum46 = sum42 + float2(0.0, -1.0);

                            product24 = sum42 * sum42;
                            product25 = sum42 * product24 * (sum42 * (sum42 * 6.0 - 15.0) + 10.0);
                            sum47 = sum42 * 30.0 - 60.0;

                            float value126 = floor(product15);
                            float sum48 = product12 - value126;
                            float sum49 = sum48 - 1.0;
                            float sum50 = value126 - floor(value126 * 0.014492754) * 69.0;
                            float3 ratio = rcp(sum50 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio1 = rcp((67.5 >= sum50 ? 1.0 : 0.0) * (sum50 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum51 = frac(ratio * product20) - 0.49999;
                            float3 sum52 = frac(ratio * product21) - 0.49999;
                            float3 sum53 = frac(ratio * product22) - 0.49999;
                            float3 sum54 = frac(ratio * product23) - 0.49999;
                            float3 sum55 = frac(ratio1 * product20) - 0.49999;
                            float3 sum56 = frac(ratio1 * product21) - 0.49999;
                            float3 sum57 = frac(ratio1 * product22) - 0.49999;
                            float3 sum58 = frac(ratio1 * product23) - 0.49999;
                            float2 product26 = sum51.xz * sum51.xz;
                            float2 product27 = sum52.xz * sum52.xz;
                            float2 product28 = sum53.xz * sum53.xz;
                            float2 product29 = sum54.xz * sum54.xz;
                            float2 product30 = sum55.xz * sum55.xz;
                            float2 product31 = sum56.xz * sum56.xz;
                            float2 product32 = sum57.xz * sum57.xz;
                            float2 product33 = sum58.xz * sum58.xz;
                            float3 product34 = sum51 * rsqrt(product26.y + (product26.x + sum51.y * sum51.y));
                            float3 product35 = sum52 * rsqrt(product27.y + (product27.x + sum52.y * sum52.y));
                            float3 product37 = sum54 * rsqrt(product29.y + (product29.x + sum54.y * sum54.y));
                            float3 product36 = sum53 * rsqrt(product28.y + (product28.x + sum53.y * sum53.y));
                            float3 product38 = sum55 * rsqrt(product30.y + (product30.x + sum55.y * sum55.y));
                            float3 product39 = sum56 * rsqrt(product31.y + (product31.x + sum56.y * sum56.y));
                            float3 product41 = sum58 * rsqrt(product33.y + (product33.x + sum58.y * sum58.y));
                            float3 product40 = sum57 * rsqrt(product32.y + (product32.x + sum57.y * sum57.y));
                            float3 sum59 = product35 - product34;
                            float3 sum60 = product36 - product34;
                            float3 sum61 = product38 - product34;
                            float3 sum62 = product37 - product36;
                            float3 sum63 = product39 - product38;
                            float3 sum64 = sum63 - sum59;
                            float3 sum65 = product40 - product38;
                            float3 sum66 = product41 - product40 - sum63 - (sum62 - sum59);

                            product42 = sum48 * sum48;
                            product43 = sum48 * product42 * (sum48 * (sum48 * 6.0 - 15.0) + 10.0);
                            sum67 = sum48 * (sum48 * 30.0 - 60.0) + 30.0;

                            float sum68 = product10 - value124;
                            float sum69 = sum68 - 1.0;

                            sum70 = sum48 * product34.z + (sum68 * product34.x + product34.y * sum46.x);

                            float sum71 = sum48 * product36.z + (sum68 * product36.x + product36.y * sum46.y);

                            sum72 = sum49 * product38.z + (sum68 * product38.x + product38.y * sum46.x);

                            float sum73 = sum49 * product40.z + (sum68 * product40.x + product40.y * sum46.y);

                            sum74 = sum48 * product35.z + (sum69 * product35.x + product35.y * sum46.x) - sum70;
                            sum75 = sum71 - sum70;
                            sum76 = sum48 * product37.z + (sum69 * product37.x + product37.y * sum46.y) - sum71 - sum74;

                            float sum77 = sum49 * product39.z + (sum69 * product39.x + product39.y * sum46.x) - sum72;

                            sum78 = sum77 - sum74;
                            sum79 = sum73 - sum72 - sum75;
                            sum80 = sum49 * product41.z + (sum69 * product41.x + product41.y * sum46.y) - sum73 - sum77
                                - sum76;
                            product44 = sum68 * sum68;
                            product45 = sum68 * product44 * (sum68 * (sum68 * 6.0 - 15.0) + 10.0);
                            sum81 = sum68 * (sum68 * 30.0 - 60.0) + 30.0;
                            sum82 = product43 * (product45 * (product25 * sum66 + sum64) + sum61)
                                + (product25 * lerp(sum60, sum65, product43)
                                + (product45 * lerp(sum59, sum62, product25) + product34));
                            product46 = sum80 * product45;
                        }

                        float value127;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value127 = dot(float4(sum106, sum113 * product75, product76 * sum116, product76
                                * (sum121 * product75)), (product71 * sum124).xxxx) + sum125.x;
                        }
                        else
                        {
                            value127 = dot(float4(sum74, sum76 * product25, product43 * sum78, product43
                                * (sum80 * product25)), (product44 * sum81).xxxx) + sum82.x;
                        }

                        float value128;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value128 = dot(float4(sum108, product74 * sum113, product76 * sum119, product76
                                * product77), (product72 * (sum38 * sum122 + 30.0)).xxxx) + sum125.y;
                        }
                        else
                        {
                            value128 = dot(float4(sum75, product45 * sum76, product43 * sum79, product43 * product46),
                                (product24 * (sum42 * sum47 + 30.0)).xxxx) + sum82.y;
                        }

                        float value129;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value129 = dot(float4(sum110, product74 * sum116, product75 * sum119, product75
                                * product77), (product73 * (sum83 * sum123 + 30.0)).xxxx) + sum125.z;
                        }
                        else
                        {
                            value129 = dot(float4(sum72 - sum70, product45 * sum78, product25 * sum79, product25
                                * product46), (product42 * sum67).xxxx) + sum82.z;
                        }

                        value116 += value115;
                        value118 += value115 * value128 * 1.1547005;
                        value120 *= g_noiseParameters0.w;
                        index += 1;
                        value119 += value115 * value129 * 1.1547005;
                        value117 += value115 * value127 * 1.1547005;
                        value115 *= g_noiseParameters0.z;
                    }

                    float ratio4 = value117 / value116;
                    float value130;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value130 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value130 = ratio4;
                    }

                    float value131;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value131 = ratio4;
                    }
                    else
                    {
                        value131 = g_asymmetryInfluence.y;
                    }

                    float ratio5 = value118 / value116;
                    float value132;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value132 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value132 = ratio5;
                    }

                    float value133;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value133 = ratio5;
                    }
                    else
                    {
                        value133 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value119 / value116;
                    float value134;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value134 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value134 = ratio6;
                    }

                    float value135;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value135 = ratio6;
                    }
                    else
                    {
                        value135 = g_asymmetryInfluence.y;
                    }

                    product78 = ratio4 * value130;
                    product79 = ratio5 * value132;
                    product80 = ratio6 * value134;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product78 += value136;
                        product79 += value137;
                        product80 += value138;
                    }

                    value139 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum11 += value131 * product78 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                    sum12 += value133 * product79 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                    sum13 += value135 * product80 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                }
                else
                {
                    value139 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product79 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product79 = -sum29;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product79 = value64.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product80 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product80 = -sum30;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product80 = value64.z;
                    }

                    if (DirectionModes == 0)
                    {
                        product78 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product78 = -sum28;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product78 = value64.x;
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
                float3 direction = normalize(float3(f16tof32(value142 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value143 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum126 = value143 * direction.yzx - direction * value143.yzx;
                float3 direction1;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction1 = normalize(sum126.xzy);
                }

                float2 sum135;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum135 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value144;
                float2 product82;
                float3 direction2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction2 = normalize(sum126.zxy);
                    product82 = direction.xz * direction2.xz;
                    value144 = direction2.y;
                }
                else
                {
                    value144 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product81 = direction * direction2.yzx;
                float sum127 = direction.y * value144 - product81.z;
                float value145;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value145 = product82.x;
                }
                else
                {
                    value145 = product81.x;
                }

                float sum129 = value145 - product81.y;
                float dotProduct1 = dot(float4(sum11, sum12, sum13, 1.0),
                    float4(direction2.z, sum127, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct3 = dot(float4(sum11, sum12, sum13, 1.0),
                    float4(value144, sum129, direction.z, asfloat(sensorDataStaticXy.x)));
                float value152, dotProduct2;
                float3 direction5, direction6;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum128 = product82.y - product81.x;
                    float sum130, sum132;

                    if (DirectionModes == 2)
                    {
                        sum130 = dotProduct1 - sum28;
                        sum132 = dotProduct3 - sum30;
                    }

                    float3 value146;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct2 = dot(float4(sum11, sum12, sum13, 1.0),
                            float4(direction2.x, sum128, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum131 = dotProduct2 - sum29;

                            value146 = dot(float3(sum130, sum131, sum132), float3(sum130, sum131, sum132)) < 1e-07
                                ? 0.0 : normalize(float3(sum130, sum131, sum132));
                            direction5 = normalize(value146);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct4 = dot(float3(product78, product79, product80),
                            float3(direction2.z, sum127, direction.x));
                        float dotProduct5 = dot(float3(product78, product79, product80),
                            float3(direction2.x, sum128, direction.y));
                        float dotProduct6 = dot(float3(product78, product79, product80),
                            float3(direction2.y, sum129, direction.z));

                        direction6 = normalize(float3(dotProduct4, dotProduct5, dotProduct6));
                        value152 = dot(float3(dotProduct4, dotProduct5, dotProduct6),
                            float3(dotProduct4, dotProduct5, dotProduct6));
                    }
                    else if (DirectionModes == 2)
                    {
                        value152 = dot(value146, value146);
                    }
                }

                if (DirectionModes == 6)
                {
                    value152 = dot(float3(-sum28, -sum29, -sum30), float3(-sum28, -sum29, -sum30));
                }

                bool condition2;
                float value154;
                float2 value155;

                if (DirectionModes != 4)
                {
                    condition2 = value152 < 1e-07;

                    float2 value153;
                    float3 direction4;

                    if (DirectionModes == 6)
                    {
                        direction4 = normalize(float3(-sum28, -sum29, -sum30));
                        value153 = direction4.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value153 = direction6.xy;
                        }
                        else
                        {
                            value153 = direction5.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value154 = direction6.z;
                        }
                        else
                        {
                            value154 = direction5.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value154 = direction4.x;
                    }

                    value155 = condition2 ? 0.0 : value153;
                }

                float product83, value151;
                float2 sum138;
                float3 direction3;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum133 = min(max(dotProduct1, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum134 = min(max(dotProduct3, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value147 = min(sum135.x, max(floor(sum133 * g_atlasDescHM.grid.x), 0.0));
                    float value148 = min(sum135.y, max(floor(sum134 * g_atlasDescHM.grid.y), 0.0));
                    float sum136 = sum133 * g_atlasDescHM.grid.x - value147;
                    float sum137 = sum134 * g_atlasDescHM.grid.y - value148;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value147 + 0.5) * g_atlasDescHM.grid.z, (value148 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value149 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value150 = floor(atlasIndirectHMSample.x - value149 / g_atlasDescHM.grid.z);
                    float blended = lerp((value150 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value150 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum136);
                    float blended1 = lerp((value149 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value149 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum137);
                    float atlasTilesHMX;
                    float2 blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum138 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product83 = sum138.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product83, 1.0, sum138.y));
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
                        value151 = rsqrt(dot(float3(-sum138.x, 1.0, sum138.y), float3(product83, 1.0, sum138.y)));
                    }
                }

                float value156;

                if (DirectionModes != 4)
                {
                    value156 = value155.y;
                }
                else if (StickToTerrain)
                {
                    value156 = direction3.z;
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
                    value157 = direction3.y;
                }
                else
                {
                    value157 = value151 * sum138.y;
                }

                float value158;

                if (DirectionModes != 4)
                {
                    value158 = condition2 ? 0.0 : value154;
                }
                else if (StickToTerrain)
                {
                    value158 = direction3.x;
                }
                else
                {
                    value158 = value151 * product83;
                }

                float product92, value159, value175, product93, product91;
                uint value168;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value140 + 48u);

                    value159 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value160 = value25 * 0x2c9277b5u + 0xac564b05u;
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

                    float product84 = value139 * blended3;
                    uint value163 = (g_syncVelocityAndInertia ? value25 : value162) * 0x2c9277b5u + 0xac564b05u;
                    uint value164 = (value163 ^ value163 >> (value163 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value165 = value164 >> 22u;
                    uint value166 = value162 * 0x2c9277b5u + 0xac564b05u;
                    uint value167 = (value166 ^ value166 >> (value166 >> 28u) + 4u) * 0x108ef2d9u;

                    value168 = value167 ^ value167 >> 22u;

                    float3 product85 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value164 ^ value165) >> 9u) + 0x3f800000u) - 1.0));
                    float product86 = value156 * product84;
                    float product87 = value157 * product84;
                    float value169;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value169 = product87;
                    }
                    else
                    {
                        value169 = product86;
                    }

                    float product88 = value158 * product84;
                    float value170;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value170 = product87;
                    }
                    else
                    {
                        value170 = product88;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product88 = product86;
                        }
                        else
                        {
                            product88 = product87;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value171 = value168 * 0x2c9277b5u + 0xac564b05u;
                        uint value172 = (value171 ^ value171 >> (value171 >> 28u) + 4u) * 0x108ef2d9u;

                        value168 = value172 ^ value172 >> 22u;

                        float sum139 = asfloat((value168 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product89 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum139;

                        dotProduct1 += product89.x;
                        dotProduct3 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum139;
                        dotProduct2 += product89.y;
                    }

                    value175 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product92 = value170 + product85.x;
                    product93 = product88 + product85.z;
                    product91 = value169 + product85.y;
                }
                else
                {
                    uint value173 = value25 * 0x2c9277b5u + 0xac564b05u;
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

                    float product90 = value139 * blended4;

                    product91 = product90 * value156;
                    product92 = product90 * value157;
                    product93 = product90 * value158;
                    value175 = 1.0;
                    value159 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next = product93;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product93 = product91;
                        }
                        else
                        {
                            product93 = product92;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product91 = product92;
                        }

                        product92 = next;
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

                float dotProduct7 = dot(float3(product92, product91, product93),
                    float3(product92, product91, product93));

                if (0.5 < g_survivability.z)
                {
                    uint value178 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value179 = (value178 ^ value178 >> (value178 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value179 ^ value179 >> 22u;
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
                        uint value180 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value181 = deadListValue * g_particleStride;
                        uint3 value182 = value181 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value182.x,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        g_particles.Store3(value182.z, uint3(asuint(product92), asuint(product91), asuint(product93)));
                        g_particles.Store(value182.y, (value180 << 20)
                            | (uint(min(float(value180) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value175 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition3 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value183 = g_syncVelocityAndSize ? value25 : value168;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value184 = uint(g_behaviourFields[index3].w);
                            bool condition4 = value184 == g_fieldOffsets[1].z;
                            uint value185 = (condition3 && condition4 ? value183 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value186 = (value185 ^ value185 >> (value185 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value186 ^ value186 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value181 + value184,
                                asuint((condition4 ? value175 : 1.0)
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
                            float sum140 = asfloat(((value205 ^ value205 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum140);
                            uint3 value206 = f32tof16(dot(value201, value201) < 1e-07 ? 0.5 : normalize(value201) * 0.5
                                + 0.5);
                            uint2 value207 = value206.xy << uint2(17u, 6u);

                            g_particles.Store2(value181 + g_fieldOffsets[0].w,
                                uint2(((value207.y & 0x1ffc00u & 0x1fffffu) | (value207.x & 0xffe00000u))
                                + (value206.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value203.x, value203.y, sum140))));
                        }

                        float4 value208;

                        if (condition)
                        {
                            g_particles.Store3(value181 + g_fieldOffsets[2].z, asuint(value17));

                            float product94 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product95 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value208 = g_injectAlbedoColor
                                ? float4(product94 * 0.003921569, product95 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value208 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value181 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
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
                            uint3 value210 = f32tof16(normalize(float3(product92, product91, product93)) * 0.5 + 0.5);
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

                    g_particles.Store3(value214.x,
                        uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    g_particles.Store3(value214.z, uint3(asuint(product92), asuint(product91), asuint(product93)));
                    g_particles.Store(value214.y, (value212 << 20)
                        | (uint(min(float(value212) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value175 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value159 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition5 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value215 = g_syncVelocityAndSize ? value25 : value168;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value216 = uint(g_behaviourFields[index4].w);
                        bool condition6 = value216 == g_fieldOffsets[1].z;
                        uint value217 = (condition5 && condition6 ? value215 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value218 = (value217 ^ value217 >> (value217 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value218 ^ value218 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value213 + value216,
                            asuint((condition6 ? value175 : 1.0)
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
                        float sum141 = asfloat(((value237 ^ value237 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum141);
                        uint3 value238 = f32tof16(dot(value233, value233) < 1e-07 ? 0.5 : normalize(value233) * 0.5
                            + 0.5);
                        uint2 value239 = value238.xy << uint2(17u, 6u);

                        g_particles.Store2(value213 + g_fieldOffsets[0].w,
                            uint2(((value239.y & 0x1ffc00u & 0x1fffffu) | (value239.x & 0xffe00000u))
                            + (value238.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value235.x, value235.y, sum141))));
                    }

                    float4 value240;

                    if (condition)
                    {
                        g_particles.Store3(value213 + g_fieldOffsets[2].z, asuint(value17));

                        float product96 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product97 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value240 = g_injectAlbedoColor
                            ? float4(product96 * 0.003921569, product97 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value240 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value213 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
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
                        uint3 value242 = f32tof16(normalize(float3(product92, product91, product93)) * 0.5 + 0.5);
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
                bool condition7 = g_fieldOffsets[2].z != 0u;
                float value260;
                float3 value261;

                if (condition7)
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

                float3 sum142 = g_epicenterOffsetModifier + g_ellipsoidParams0.xyz;
                float3 value262 = max(g_emitterSizeModifier * g_ellipsoidParams1.xyz, 0.0);
                uint value263 = value252 * 0x2c9277b5u + 0xac564b05u;
                uint value264 = (value263 ^ value263 >> (value263 >> 28u) + 4u) * 0x108ef2d9u;
                uint value265 = value264 ^ value264 >> 22u;
                float sum143 = asfloat((value265 >> 9u) + 0x3f800000u) - 1.0;
                uint value267 = value265 * 0x2c9277b5u + 0xac564b05u;
                uint value268 = (value267 ^ value267 >> (value267 >> 28u) + 4u) * 0x108ef2d9u;
                uint value269 = value268 ^ value268 >> 22u;
                float product99 = (asfloat((value269 >> 9u) + 0x3f800000u) - 1.0)
                    * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
                float value274 = sin(product99);
                float value275 = cos(product99);
                uint value384 = groupID.x << 5u;
                uint value385 = value384 + 32u;
                float sum150, sum151, sum152;
                uint value287;
                uint3 value248;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value248 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value278 = value248.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value279 = value278.y * value278.z + value278.x;
                    uint value280 = value278.z * value279 + value278.y;
                    uint value281 = value279 * value280 + value278.z;
                    uint value282 = value280 >> 16u ^ value280;
                    uint value283 = value281 >> 16u ^ value281;
                    uint value284 = value282 * value283 + (value279 >> 16u ^ value279);
                    uint value285 = value283 * value284 + value282;
                    float sum144 = asfloat((value284 >> 9u) + 0x3f800000u) - 1.0;
                    float sum145 = asfloat((value285 >> 9u) + 0x3f800000u) - 1.0;
                    float sum146 = asfloat((value284 * value285 + value283 >> 9u) + 0x3f800000u) - 1.0;
                    uint value286 = (value278.w ^ value278.w >> (value278.w >> 28u) + 4u) * 0x108ef2d9u;

                    value287 = value286 ^ value286 >> 22u;

                    uint2 value288 = (value287 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value289 = value288.x * value288.y + (value287 * 0x19660du + 0x3c6ef35fu);
                    uint value290 = value288.y * value289 + value288.x;
                    uint value291 = value289 * value290 + value288.y;
                    uint value292 = value290 >> 16u ^ value290;
                    uint value293 = value291 >> 16u ^ value291;
                    uint value294 = value292 * value293 + (value289 >> 16u ^ value289);
                    uint value295 = value293 * value294 + value292;
                    float sum147 = asfloat((value294 >> 9u) + 0x3f800000u) - 1.5;
                    float sum148 = asfloat((value295 >> 9u) + 0x3f800000u) - 1.5;
                    float sum149 = asfloat((value294 * value295 + value293 >> 9u) + 0x3f800000u) - 1.5;

                    sum150 = sum144 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum147 ? 1 : 0) + (sum147 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum151 = sum145 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum148 ? 1 : 0) + (sum148 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum152 = sum146 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum149 ? 1 : 0) + (sum149 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float value266, product100, product101;
                uint value272;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    uint value270 = value269 * 0x2c9277b5u + 0xac564b05u;
                    uint value271 = (value270 ^ value270 >> (value270 >> 28u) + 4u) * 0x108ef2d9u;

                    value272 = value271 ^ value271 >> 22u;

                    if (PositioningModes == 1)
                    {
                        value266 = sqrt(sum143);
                        product100 = (asfloat((value272 >> 9u) + 0x3f800000u) - 1.0) * 3.1415927;
                        product101 = value266 * sin(product100);
                    }
                }

                float value276;

                if (PositioningModes == 0)
                {
                    product101 = value262.y;
                    value276 = value275;
                }
                else
                {
                    value276 = value266 * cos(product100);
                }

                float sum155 = sum142.z + value262.z * value276;
                float product98, value273;
                uint value302, value303, value301;

                if (PositioningModes == 0)
                {
                    product98 = sum143 * 6.2831855;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value296 = (value269 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value297 = value296.x * value296.y + (value269 * 0x19660du + 0x3c6ef35fu);
                        uint value298 = value296.y * value297 + value296.x;
                        uint value299 = value297 * value298 + value296.y;
                        uint value300 = value298 >> 16u ^ value298;

                        value301 = value299 >> 16u ^ value299;
                        value302 = value300 * value301 + (value297 >> 16u ^ value297);
                        value303 = value301 * value302 + value300;
                    }

                    value273 = sin(product98);
                }
                else
                {
                    value273 = value262.y;
                }

                float value277;

                if (PositioningModes == 0)
                {
                    value277 = cos(product98) * (value262.x * value274);
                }
                else
                {
                    value277 = value262.x * (value275 * product101);
                }

                float sum153 = sum142.x + value277;
                float sum154 = sum142.y + value273 * (product101 * value274);
                float sum156, value318, sum165, sum164, sum157, sum159, value319, value320, sum166, sum168, sum167,
                    sum169;
                float3 value308;
                uint value324, value330, value331, value329;

                if (DirectionModes >= 11)
                {
                    float3 product102 = value262 * value262;

                    sum156 = product102.x * sum153 - sum142.x;
                    sum157 = product102.y * sum154 - sum142.y;
                    sum159 = product102.z * sum155 - sum142.z;

                    if (DirectionModes == 12)
                    {
                        float sum158 = 0.0 - 1.0;
                        float3 value304 = dot(float3(sum156, sum159, sum157), float3(sum156, sum159, sum157)) < 1e-07
                            ? 0.0 : normalize(float3(sum156, sum159, sum157));
                        float sum160 = value304.x - value304.z * 0.0;
                        float sum161 = value304.z * 0.0 - value304.y;
                        float2 value305 = dot(float2(sum160, sum161), float2(sum160, sum161)) < 1e-07 ? 0.0
                            : normalize(float2(sum160, sum161));
                        bool condition8 = value304.z >= 0.1;
                        float dotProduct8 = dot(value304.xzy, float3(sum153, sum154, sum155));
                        float2 product103 = value304.yz * value305.y;
                        float sum162 = value305.x * value304.x - product103.x;
                        float value306 = sum162 < 0.0001 ? 0.0 : rcp(sum162);
                        float product104 = value306
                            * (value305.y * -dotProduct8 - value304.x * -dot(value305.yx, float2(sum153, sum155)));
                        float product105 = value306 * product103.y;
                        float value307 = value304.x < 0.0001 ? 0.0 : rcp(value304.x);
                        float sum163 = value304.y * product104 - dotProduct8;

                        value308 = condition8 ? normalize(float3(-(value307 * -(value304.y * product105 + value304.z))
                            - value307 * sum163, sum158, product104 - product105)) : 0.0;
                    }
                }
                else
                {
                    if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                    {
                        uint2 value310 = (value272 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value309 = value272 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value311 = value310.x * value310.y + value309.x;
                        uint value312 = value310.y * value311 + value310.x;
                        uint value313 = value311 * value312 + value310.y;
                        uint value314 = value312 >> 16u ^ value312;
                        uint value315 = value313 >> 16u ^ value313;
                        uint value316 = value314 * value315 + (value311 >> 16u ^ value311);
                        uint value317 = value315 * value316 + value314;

                        sum164 = asfloat((value316 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum166 = asfloat((value317 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum168 = asfloat((value316 * value317 + value315 >> 9u) + 0x3f800000u)
                            + (PositioningModes == 0 ? -1.5 : -1.0);

                        uint value321 = (value309.y ^ value309.y >> (value309.y >> 28u) + 4u) * 0x108ef2d9u;

                        value269 = value321 ^ value321 >> 22u;

                        if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                            && PositioningModes == 1)
                        {
                            uint2 value323 = (value269 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value322 = value269 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);

                            value324 = (value322.y ^ value322.y >> (value322.y >> 28u) + 4u) * 0x108ef2d9u;

                            uint value325 = value323.x * value323.y + value322.x;
                            uint value326 = value323.y * value325 + value323.x;
                            uint value327 = value325 * value326 + value323.y;
                            uint value328 = value326 >> 16u ^ value326;

                            value329 = value327 >> 16u ^ value327;
                            value330 = value328 * value329 + (value325 >> 16u ^ value325);
                            value331 = value329 * value330 + value328;
                        }
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value318 = asfloat((value302 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value318 = sum164;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value319 = asfloat((value303 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value319 = sum166;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value320 = asfloat((value302 * value303 + value301 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value320 = sum168;
                    }

                    if (DirectionModes == 3)
                    {
                        sum165 = value318 * 2.0 - 1.0;
                        sum167 = value319 * 2.0 - 1.0;
                        sum169 = value320 * 2.0 - 1.0;
                    }
                }

                float sum170, sum173, value332, sum174, sum175, sum171, sum172;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value269 = value272;
                }
                else
                {
                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 1)
                    {
                        value269 = value324 ^ value324 >> 22u;
                        sum164 = asfloat((value330 >> 9u) + 0x3f800000u) - 1.5;
                        sum166 = asfloat((value331 >> 9u) + 0x3f800000u) - 1.5;
                        sum168 = asfloat((value330 * value331 + value329 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        sum170 = value318 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum164 ? 1 : 0) + (sum164 < 0.0 ? -1 : 0)) + sum150;
                        sum171 = value319 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum166 ? 1 : 0) + (sum166 < 0.0 ? -1 : 0)) + sum151;
                        sum172 = value320 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum168 ? 1 : 0) + (sum168 < 0.0 ? -1 : 0)) + sum152;

                        if (DirectionModes == 1)
                        {
                            sum173 = sum153 - sum170;
                            sum174 = sum154 - sum171;
                            sum175 = sum155 - sum172;
                            value332 = dot(float3(sum173, sum174, sum175), float3(sum173, sum174, sum175));
                        }
                    }
                }

                float3 value333;

                if (DirectionModes == 3)
                {
                    value332 = dot(float3(sum165, sum167, sum169), float3(sum165, sum167, sum169));
                }
                else if (DirectionModes == 11)
                {
                    value332 = dot(float3(sum156, sum157, sum159), float3(sum156, sum157, sum159));
                }
                else if (DirectionModes == 1)
                {
                    value333 = normalize(float3(sum173, sum174, sum175));
                }

                if (DirectionModes == 3)
                {
                    value333 = normalize(float3(sum165, sum167, sum169));
                }
                else if (DirectionModes == 11)
                {
                    value333 = normalize(float3(sum156, sum157, sum159));
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    value308 = value332 < 1e-07 ? 0.0 : value333;
                }

                float product176, value383, product177, product178;

                if (g_asymmetryEnabled)
                {
                    float value380, value381, value382;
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
                            uint value342 = value287 * 0x2c9277b5u + 0xac564b05u;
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

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value380 = value308.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value380 = -sum170;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value381 = value308.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value381 = -sum171;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value382 = value308.z;
                        }
                        else if (DirectionModes == 5)
                        {
                            value382 = -sum172;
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

                    float product106 = g_noiseParameters1.x * (asfloat((value357 >> 9u) + 0x3f800000u) - 1.0);
                    float sum176 = g_noiseParameters1.x * (asfloat((value341 >> 9u) + 0x3f800000u) - 1.0) + sum154;
                    float product107 = g_noiseParameters1.x * (asfloat((value340 >> 9u) + 0x3f800000u) - 1.0);
                    float value358;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value358 = product106;
                    }
                    else
                    {
                        value358 = product107;
                        product107 = product106;
                    }

                    float sum177 = value358 + sum153;
                    float sum178 = product107 + sum155;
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
                        float product108 = sum177 * value364;
                        float product109 = sum176 * value364;
                        float product110 = sum178 * value364;
                        float product111 = sum177 * value364;
                        float product112 = sum176 * value364;
                        float product113 = sum178 * value364;
                        float sum180, sum184, product122, product123, sum189, sum212, sum214, sum221, product144,
                            sum261, product170, product173, sum264, product175, sum216, sum217, sum248, sum250, sum252,
                            sum218, sum220, sum255, sum258, sum222, sum263, product142, product169, sum225, product143,
                            sum223, product172, sum266, product140, product171, product141, sum209, product174, sum265;
                        float3 sum224, sum267;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            float value365 = floor(product108);
                            float value366 = floor(product109);
                            float value367 = floor(product110);
                            float sum179 = product111 - value365;

                            sum180 = product112 - value366;
                            sum225 = product113 - value367;

                            float sum226 = sum225 - 1.0;
                            float sum227 = value365 - floor(value365 * 0.014492754) * 69.0;
                            float sum228 = value366 - floor(value366 * 0.014492754) * 69.0;
                            float sum229 = value367 - floor(value367 * 0.014492754) * 69.0;
                            float sum230 = sum227 + 50.0;
                            float sum231 = sum228 + 161.0;
                            float sum232 = (67.5 >= sum227 ? 1.0 : 0.0) * (sum227 + 1.0) + 50.0;
                            float sum233 = (67.5 >= sum228 ? 1.0 : 0.0) * (sum228 + 1.0) + 161.0;
                            float product145 = sum230 * sum230;
                            float product146 = sum231 * sum231;
                            float product147 = sum232 * sum232;
                            float product148 = sum233 * sum233;
                            float product149 = product146 * product145;
                            float product150 = product146 * product147;
                            float product151 = product148 * product145;
                            float product152 = product148 * product147;
                            float3 ratio9 = rcp(sum229 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum229 ? 1.0 : 0.0) * (sum229 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum234 = frac(ratio9 * product149) - 0.49999;
                            float3 sum235 = frac(ratio9 * product150) - 0.49999;
                            float3 sum236 = frac(ratio9 * product151) - 0.49999;
                            float3 sum237 = frac(ratio9 * product152) - 0.49999;
                            float3 sum238 = frac(ratio10 * product149) - 0.49999;
                            float3 sum239 = frac(ratio10 * product150) - 0.49999;
                            float3 sum240 = frac(ratio10 * product151) - 0.49999;
                            float3 sum241 = frac(ratio10 * product152) - 0.49999;
                            float2 product153 = sum234.xz * sum234.xz;
                            float2 product154 = sum235.xz * sum235.xz;
                            float2 product155 = sum236.xz * sum236.xz;
                            float2 product156 = sum237.xz * sum237.xz;
                            float2 product157 = sum238.xz * sum238.xz;
                            float2 product158 = sum239.xz * sum239.xz;
                            float2 product159 = sum240.xz * sum240.xz;
                            float2 product160 = sum241.xz * sum241.xz;
                            float3 product161 = sum234 * rsqrt(product153.y + (product153.x + sum234.y * sum234.y));
                            float3 product162 = sum235 * rsqrt(product154.y + (product154.x + sum235.y * sum235.y));
                            float3 product164 = sum237 * rsqrt(product156.y + (product156.x + sum237.y * sum237.y));
                            float3 product163 = sum236 * rsqrt(product155.y + (product155.x + sum236.y * sum236.y));
                            float3 product165 = sum238 * rsqrt(product157.y + (product157.x + sum238.y * sum238.y));
                            float3 product166 = sum239 * rsqrt(product158.y + (product158.x + sum239.y * sum239.y));
                            float3 product168 = sum241 * rsqrt(product160.y + (product160.x + sum241.y * sum241.y));
                            float3 product167 = sum240 * rsqrt(product159.y + (product159.x + sum240.y * sum240.y));
                            float sum242 = sum179 - 1.0;
                            float2 sum243 = sum180 + float2(0.0, -1.0);
                            float sum244 = sum225 * product161.z + (sum179 * product161.x + product161.y * sum243.x);
                            float sum245 = sum225 * product163.z + (sum179 * product163.x + product163.y * sum243.y);
                            float sum246 = sum226 * product165.z + (sum179 * product165.x + product165.y * sum243.x);
                            float sum247 = sum226 * product167.z + (sum179 * product167.x + product167.y * sum243.y);

                            sum248 = sum225 * product162.z + (sum242 * product162.x + product162.y * sum243.x) - sum244;

                            float3 sum249 = product162 - product161;

                            sum250 = sum245 - sum244;

                            float3 sum251 = product163 - product161;

                            sum252 = sum246 - sum244;

                            float3 sum253 = product165 - product161;
                            float3 sum254 = product164 - product163;

                            sum255 = sum225 * product164.z + (sum242 * product164.x + product164.y * sum243.y) - sum245
                                - sum248;

                            float3 sum256 = product166 - product165;
                            float sum257 = sum226 * product166.z + (sum242 * product166.x + product166.y * sum243.x)
                                - sum246;

                            sum258 = sum257 - sum248;

                            float3 sum259 = sum256 - sum249;
                            float3 sum260 = product167 - product165;

                            sum261 = sum247 - sum246 - sum250;

                            float3 sum262 = product168 - product167 - sum256 - (sum254 - sum249);

                            sum263 = sum226 * product168.z + (sum242 * product168.x + product168.y * sum243.y) - sum247
                                - sum257 - sum255;
                            product169 = sum179 * sum179;
                            product170 = sum180 * sum180;
                            product171 = sum225 * sum225;
                            product172 = sum179 * product169 * (sum179 * (sum179 * 6.0 - 15.0) + 10.0);
                            product173 = sum180 * product170 * (sum180 * (sum180 * 6.0 - 15.0) + 10.0);
                            product174 = sum225 * product171 * (sum225 * (sum225 * 6.0 - 15.0) + 10.0);
                            sum264 = sum180 * 30.0 - 60.0;
                            sum265 = sum225 * 30.0 - 60.0;
                            sum266 = sum179 * (sum179 * 30.0 - 60.0) + 30.0;
                            sum267 = product174 * (product172 * (product173 * sum262 + sum259) + sum253)
                                + (product173 * lerp(sum251, sum260, product174)
                                + (product172 * lerp(sum249, sum254, product173) + product161));
                            product175 = sum263 * product172;
                        }
                        else
                        {
                            float value368 = floor(product111);
                            float sum181 = value368 - floor(value368 * 0.014492754) * 69.0;
                            float sum182 = sum181 + 50.0;
                            float sum183 = (67.5 >= sum181 ? 1.0 : 0.0) * (sum181 + 1.0) + 50.0;
                            float product114 = sum182 * sum182;
                            float product115 = sum183 * sum183;
                            float value369 = floor(product112);

                            sum184 = product109 - value369;

                            float sum185 = value369 - floor(value369 * 0.014492754) * 69.0;
                            float sum186 = sum185 + 161.0;
                            float sum187 = (67.5 >= sum185 ? 1.0 : 0.0) * (sum185 + 1.0) + 161.0;
                            float product116 = sum186 * sum186;
                            float product117 = sum187 * sum187;
                            float product118 = product116 * product114;
                            float product119 = product116 * product115;
                            float product120 = product117 * product114;
                            float product121 = product117 * product115;
                            float2 sum188 = sum184 + float2(0.0, -1.0);

                            product122 = sum184 * sum184;
                            product123 = sum184 * product122 * (sum184 * (sum184 * 6.0 - 15.0) + 10.0);
                            sum189 = sum184 * 30.0 - 60.0;

                            float value370 = floor(product113);
                            float sum190 = product110 - value370;
                            float sum191 = sum190 - 1.0;
                            float sum192 = value370 - floor(value370 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum192 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum192 ? 1.0 : 0.0) * (sum192 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum193 = frac(ratio7 * product118) - 0.49999;
                            float3 sum194 = frac(ratio7 * product119) - 0.49999;
                            float3 sum195 = frac(ratio7 * product120) - 0.49999;
                            float3 sum196 = frac(ratio7 * product121) - 0.49999;
                            float3 sum197 = frac(ratio8 * product118) - 0.49999;
                            float3 sum198 = frac(ratio8 * product119) - 0.49999;
                            float3 sum199 = frac(ratio8 * product120) - 0.49999;
                            float3 sum200 = frac(ratio8 * product121) - 0.49999;
                            float2 product124 = sum193.xz * sum193.xz;
                            float2 product125 = sum194.xz * sum194.xz;
                            float2 product126 = sum195.xz * sum195.xz;
                            float2 product127 = sum196.xz * sum196.xz;
                            float2 product128 = sum197.xz * sum197.xz;
                            float2 product129 = sum198.xz * sum198.xz;
                            float2 product130 = sum199.xz * sum199.xz;
                            float2 product131 = sum200.xz * sum200.xz;
                            float3 product132 = sum193 * rsqrt(product124.y + (product124.x + sum193.y * sum193.y));
                            float3 product133 = sum194 * rsqrt(product125.y + (product125.x + sum194.y * sum194.y));
                            float3 product135 = sum196 * rsqrt(product127.y + (product127.x + sum196.y * sum196.y));
                            float3 product134 = sum195 * rsqrt(product126.y + (product126.x + sum195.y * sum195.y));
                            float3 product136 = sum197 * rsqrt(product128.y + (product128.x + sum197.y * sum197.y));
                            float3 product137 = sum198 * rsqrt(product129.y + (product129.x + sum198.y * sum198.y));
                            float3 product139 = sum200 * rsqrt(product131.y + (product131.x + sum200.y * sum200.y));
                            float3 product138 = sum199 * rsqrt(product130.y + (product130.x + sum199.y * sum199.y));
                            float3 sum201 = product133 - product132;
                            float3 sum202 = product134 - product132;
                            float3 sum203 = product136 - product132;
                            float3 sum204 = product135 - product134;
                            float3 sum205 = product137 - product136;
                            float3 sum206 = sum205 - sum201;
                            float3 sum207 = product138 - product136;
                            float3 sum208 = product139 - product138 - sum205 - (sum204 - sum201);

                            product140 = sum190 * sum190;
                            product141 = sum190 * product140 * (sum190 * (sum190 * 6.0 - 15.0) + 10.0);
                            sum209 = sum190 * (sum190 * 30.0 - 60.0) + 30.0;

                            float sum210 = product108 - value368;
                            float sum211 = sum210 - 1.0;

                            sum212 = sum190 * product132.z + (sum210 * product132.x + product132.y * sum188.x);

                            float sum213 = sum190 * product134.z + (sum210 * product134.x + product134.y * sum188.y);

                            sum214 = sum191 * product136.z + (sum210 * product136.x + product136.y * sum188.x);

                            float sum215 = sum191 * product138.z + (sum210 * product138.x + product138.y * sum188.y);

                            sum216 = sum190 * product133.z + (sum211 * product133.x + product133.y * sum188.x) - sum212;
                            sum217 = sum213 - sum212;
                            sum218 = sum190 * product135.z + (sum211 * product135.x + product135.y * sum188.y) - sum213
                                - sum216;

                            float sum219 = sum191 * product137.z + (sum211 * product137.x + product137.y * sum188.x)
                                - sum214;

                            sum220 = sum219 - sum216;
                            sum221 = sum215 - sum214 - sum217;
                            sum222 = sum191 * product139.z + (sum211 * product139.x + product139.y * sum188.y) - sum215
                                - sum219 - sum218;
                            product142 = sum210 * sum210;
                            product143 = sum210 * product142 * (sum210 * (sum210 * 6.0 - 15.0) + 10.0);
                            sum223 = sum210 * (sum210 * 30.0 - 60.0) + 30.0;
                            sum224 = product141 * (product143 * (product123 * sum208 + sum206) + sum203)
                                + (product123 * lerp(sum202, sum207, product141)
                                + (product143 * lerp(sum201, sum204, product123) + product132));
                            product144 = sum222 * product143;
                        }

                        float value371;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value371 = dot(float4(sum248, sum255 * product173, product174 * sum258, product174
                                * (sum263 * product173)), (product169 * sum266).xxxx) + sum267.x;
                        }
                        else
                        {
                            value371 = dot(float4(sum216, sum218 * product123, product141 * sum220, product141
                                * (sum222 * product123)), (product142 * sum223).xxxx) + sum224.x;
                        }

                        float value372;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value372 = dot(float4(sum250, product172 * sum255, product174 * sum261, product174
                                * product175), (product170 * (sum180 * sum264 + 30.0)).xxxx) + sum267.y;
                        }
                        else
                        {
                            value372 = dot(float4(sum217, product143 * sum218, product141 * sum221, product141
                                * product144), (product122 * (sum184 * sum189 + 30.0)).xxxx) + sum224.y;
                        }

                        float value373;

                        if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0
                            && PositioningModes == 1)
                        {
                            value373 = dot(float4(sum252, product172 * sum258, product173 * sum261, product173
                                * product175), (product171 * (sum225 * sum265 + 30.0)).xxxx) + sum267.z;
                        }
                        else
                        {
                            value373 = dot(float4(sum214 - sum212, product143 * sum220, product123 * sum221, product123
                                * product144), (product140 * sum209).xxxx) + sum224.z;
                        }

                        value360 += value359;
                        value361 += value359 * value371 * 1.1547005;
                        value364 *= g_noiseParameters0.w;
                        index5 += 1;
                        value362 += value359 * value372 * 1.1547005;
                        value363 += value359 * value373 * 1.1547005;
                        value359 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value361 / value360;
                    float value374;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value374 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value374 = ratio11;
                    }

                    float value375;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value375 = ratio11;
                    }
                    else
                    {
                        value375 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value362 / value360;
                    float value376;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value376 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value376 = ratio12;
                    }

                    float value377;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value377 = ratio12;
                    }
                    else
                    {
                        value377 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value363 / value360;
                    float value378;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value378 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value378 = ratio13;
                    }

                    float value379;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value379 = ratio13;
                    }
                    else
                    {
                        value379 = g_asymmetryInfluence.y;
                    }

                    product176 = ratio11 * value374;
                    product177 = ratio12 * value376;
                    product178 = ratio13 * value378;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product176 += value380;
                        product177 += value381;
                        product178 += value382;
                    }

                    value383 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum153 += value375 * product176 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                    sum154 += value377 * product177 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
                    sum155 += value379 * product178 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                }
                else
                {
                    value383 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product176 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product176 = -sum170;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product176 = value308.x;
                    }

                    if (DirectionModes == 0)
                    {
                        product177 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product177 = -sum171;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product177 = value308.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product178 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product178 = -sum172;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product178 = value308.z;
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
                float3 direction7 = normalize(float3(f16tof32(value386 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value387 = abs(direction7.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum268 = value387 * direction7.yzx - direction7 * value387.yzx;
                float3 direction8;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction8 = normalize(sum268.xzy);
                }

                float2 sum277;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum277 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value388;
                float2 product180;
                float3 direction9;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction9 = normalize(sum268.zxy);
                    product180 = direction7.xz * direction9.xz;
                    value388 = direction9.y;
                }
                else
                {
                    value388 = direction8.x;
                    direction9 = direction8.yyz;
                }

                float3 product179 = direction7 * direction9.yzx;
                float sum269 = direction7.y * value388 - product179.z;
                float value389;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value389 = product180.x;
                }
                else
                {
                    value389 = product179.x;
                }

                float sum271 = value389 - product179.y;
                float dotProduct9 = dot(float4(sum153, sum154, sum155, 1.0),
                    float4(direction9.z, sum269, direction7.x, asfloat(sensorDataStaticX1)));
                float dotProduct11 = dot(float4(sum153, sum154, sum155, 1.0),
                    float4(value388, sum271, direction7.z, asfloat(sensorDataStaticXy1.x)));
                float value396, dotProduct10;
                float3 direction12, direction13;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum270 = product180.y - product179.x;
                    float sum272, sum274;

                    if (DirectionModes == 2)
                    {
                        sum272 = dotProduct9 - sum170;
                        sum274 = dotProduct11 - sum172;
                    }

                    float3 value390;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct10 = dot(float4(sum153, sum154, sum155, 1.0),
                            float4(direction9.x, sum270, direction7.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum273 = dotProduct10 - sum171;

                            value390 = dot(float3(sum272, sum273, sum274), float3(sum272, sum273, sum274)) < 1e-07
                                ? 0.0 : normalize(float3(sum272, sum273, sum274));
                            direction12 = normalize(value390);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct12 = dot(float3(product176, product177, product178),
                            float3(direction9.z, sum269, direction7.x));
                        float dotProduct13 = dot(float3(product176, product177, product178),
                            float3(direction9.x, sum270, direction7.y));
                        float dotProduct14 = dot(float3(product176, product177, product178),
                            float3(direction9.y, sum271, direction7.z));

                        direction13 = normalize(float3(dotProduct12, dotProduct13, dotProduct14));
                        value396 = dot(float3(dotProduct12, dotProduct13, dotProduct14),
                            float3(dotProduct12, dotProduct13, dotProduct14));
                    }
                    else if (DirectionModes == 2)
                    {
                        value396 = dot(value390, value390);
                    }
                }

                if (DirectionModes == 6)
                {
                    value396 = dot(float3(-sum170, -sum171, -sum172), float3(-sum170, -sum171, -sum172));
                }

                bool condition9;
                float value398;
                float2 value399;

                if (DirectionModes != 4)
                {
                    condition9 = value396 < 1e-07;

                    float2 value397;
                    float3 direction11;

                    if (DirectionModes == 6)
                    {
                        direction11 = normalize(float3(-sum170, -sum171, -sum172));
                        value397 = direction11.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value397 = direction13.xy;
                        }
                        else
                        {
                            value397 = direction12.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value398 = direction13.z;
                        }
                        else
                        {
                            value398 = direction12.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value398 = direction11.x;
                    }

                    value399 = condition9 ? 0.0 : value397;
                }

                float product181, value395;
                float2 sum280;
                float3 direction10;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum275 = min(max(dotProduct9, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum276 = min(max(dotProduct11, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value391 = min(sum277.x, max(floor(sum275 * g_atlasDescHM.grid.x), 0.0));
                    float value392 = min(sum277.y, max(floor(sum276 * g_atlasDescHM.grid.y), 0.0));
                    float sum278 = sum275 * g_atlasDescHM.grid.x - value391;
                    float sum279 = sum276 * g_atlasDescHM.grid.y - value392;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value391 + 0.5) * g_atlasDescHM.grid.z, (value392 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value393 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value394 = floor(atlasIndirectHMSample1.x - value393 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value394 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value394 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum278);
                    float blended10 = lerp((value393 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value393 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum279);
                    float atlasTilesHMX1;
                    float2 blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum280 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product181 = sum280.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction10 = normalize(float3(product181, 1.0, sum280.y));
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
                        value395 = rsqrt(dot(float3(-sum280.x, 1.0, sum280.y), float3(product181, 1.0, sum280.y)));
                    }
                }

                float value400;

                if (DirectionModes != 4)
                {
                    value400 = value399.y;
                }
                else if (StickToTerrain)
                {
                    value400 = direction10.z;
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
                    value401 = direction10.y;
                }
                else
                {
                    value401 = value395 * sum280.y;
                }

                float value402;

                if (DirectionModes != 4)
                {
                    value402 = condition9 ? 0.0 : value398;
                }
                else if (StickToTerrain)
                {
                    value402 = direction10.x;
                }
                else
                {
                    value402 = value395 * product181;
                }

                float product190, value403, value419, product191, product189;
                uint value412;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value384 + 48u);

                    value403 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value404 = value269 * 0x2c9277b5u + 0xac564b05u;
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

                    float product182 = value383 * blended12;
                    uint value407 = (g_syncVelocityAndInertia ? value269 : value406) * 0x2c9277b5u + 0xac564b05u;
                    uint value408 = (value407 ^ value407 >> (value407 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value409 = value408 >> 22u;
                    uint value410 = value406 * 0x2c9277b5u + 0xac564b05u;
                    uint value411 = (value410 ^ value410 >> (value410 >> 28u) + 4u) * 0x108ef2d9u;

                    value412 = value411 ^ value411 >> 22u;

                    float3 product183 = direction7
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value408 ^ value409) >> 9u) + 0x3f800000u) - 1.0));
                    float product184 = value400 * product182;
                    float product185 = value401 * product182;
                    float value413;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value413 = product185;
                    }
                    else
                    {
                        value413 = product184;
                    }

                    float product186 = value402 * product182;
                    float value414;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value414 = product185;
                    }
                    else
                    {
                        value414 = product186;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product186 = product184;
                        }
                        else
                        {
                            product186 = product185;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value415 = value412 * 0x2c9277b5u + 0xac564b05u;
                        uint value416 = (value415 ^ value415 >> (value415 >> 28u) + 4u) * 0x108ef2d9u;

                        value412 = value416 ^ value416 >> 22u;

                        float sum281 = asfloat((value412 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product187 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum281;

                        dotProduct9 += product187.x;
                        dotProduct11 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum281;
                        dotProduct10 += product187.y;
                    }

                    value419 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product190 = value414 + product183.x;
                    product191 = product186 + product183.z;
                    product189 = value413 + product183.y;
                }
                else
                {
                    uint value417 = value269 * 0x2c9277b5u + 0xac564b05u;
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

                    float product188 = value383 * blended13;

                    product189 = product188 * value400;
                    product190 = product188 * value401;
                    product191 = product188 * value402;
                    value419 = 1.0;
                    value403 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next1 = product191;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product191 = product189;
                        }
                        else
                        {
                            product191 = product190;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product189 = product190;
                        }

                        product190 = next1;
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

                float dotProduct15 = dot(float3(product190, product189, product191),
                    float3(product190, product189, product191));

                if (0.5 < g_survivability.z)
                {
                    uint value422 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value423 = (value422 ^ value422 >> (value422 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value423 ^ value423 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct15 < blended15 * blended15)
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
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        g_particles.Store3(value426.z,
                            uint3(asuint(product190), asuint(product189), asuint(product191)));
                        g_particles.Store(value426.y, (value424 << 20)
                            | (uint(min(float(value424) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value419 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition10 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value427 = g_syncVelocityAndSize ? value269 : value412;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value428 = uint(g_behaviourFields[index8].w);
                            bool condition11 = value428 == g_fieldOffsets[1].z;
                            uint value429 = (condition10 && condition11 ? value427 : index7) * 0x2c9277b5u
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
                                asuint((condition11 ? value419 : 1.0)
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
                            float sum282 = asfloat(((value449 ^ value449 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum282);
                            uint3 value450 = f32tof16(dot(value445, value445) < 1e-07 ? 0.5 : normalize(value445) * 0.5
                                + 0.5);
                            uint2 value451 = value450.xy << uint2(17u, 6u);

                            g_particles.Store2(value425 + g_fieldOffsets[0].w,
                                uint2(((value451.y & 0x1ffc00u & 0x1fffffu) | (value451.x & 0xffe00000u))
                                + (value450.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value447.x, value447.y, sum282))));
                        }

                        float4 value452;

                        if (condition7)
                        {
                            g_particles.Store3(value425 + g_fieldOffsets[2].z, asuint(value261));

                            float product192 = float(asuint(value260) >> 24u) * g_colorModifier.x;
                            float2 product193 = float2(asuint(value260) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value452 = g_injectAlbedoColor
                                ? float4(product192 * 0.003921569, product193 * 0.003921569,
                                float(asuint(value260) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value452 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value425 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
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
                            uint3 value454 = f32tof16(normalize(float3(product190, product189, product191)) * 0.5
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
                        uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    g_particles.Store3(value458.z, uint3(asuint(product190), asuint(product189), asuint(product191)));
                    g_particles.Store(value458.y, (value456 << 20)
                        | (uint(min(float(value456) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value419 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value403 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition12 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value459 = g_syncVelocityAndSize ? value269 : value412;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value460 = uint(g_behaviourFields[index9].w);
                        bool condition13 = value460 == g_fieldOffsets[1].z;
                        uint value461 = (condition12 && condition13 ? value459 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value462 = (value461 ^ value461 >> (value461 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value462 ^ value462 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value457 + value460,
                            asuint((condition13 ? value419 : 1.0)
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
                        float sum283 = asfloat(((value481 ^ value481 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum283);
                        uint3 value482 = f32tof16(dot(value477, value477) < 1e-07 ? 0.5 : normalize(value477) * 0.5
                            + 0.5);
                        uint2 value483 = value482.xy << uint2(17u, 6u);

                        g_particles.Store2(value457 + g_fieldOffsets[0].w,
                            uint2(((value483.y & 0x1ffc00u & 0x1fffffu) | (value483.x & 0xffe00000u))
                            + (value482.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value479.x, value479.y, sum283))));
                    }

                    float4 value484;

                    if (condition7)
                    {
                        g_particles.Store3(value457 + g_fieldOffsets[2].z, asuint(value261));

                        float product194 = float(asuint(value260) >> 24u) * g_colorModifier.x;
                        float2 product195 = float2(asuint(value260) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value484 = g_injectAlbedoColor
                            ? float4(product194 * 0.003921569, product195 * 0.003921569, float(asuint(value260) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value484 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value457 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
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
                        uint3 value486 = f32tof16(normalize(float3(product190, product189, product191)) * 0.5 + 0.5);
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

            float3 sum = g_epicenterOffsetModifier + g_ellipsoidParams0.xyz;
            float3 value16 = max(g_emitterSizeModifier * g_ellipsoidParams1.xyz, 0.0);
            uint value17 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value18 = (value17 ^ value17 >> (value17 >> 28u) + 4u) * 0x108ef2d9u;
            uint value19 = value18 ^ value18 >> 22u;
            float sum1 = asfloat((value19 >> 9u) + 0x3f800000u) - 1.0;
            uint value21 = value19 * 0x2c9277b5u + 0xac564b05u;
            uint value22 = (value21 ^ value21 >> (value21 >> 28u) + 4u) * 0x108ef2d9u;
            uint value23 = value22 ^ value22 >> 22u;
            float product1 = (asfloat((value23 >> 9u) + 0x3f800000u) - 1.0)
                * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
            float value25 = sin(product1);
            float value26 = cos(product1);
            uint value46 = value23 * 0x2c9277b5u + 0xac564b05u;
            uint value54 = (value46 ^ value46 >> (value46 >> 28u) + 4u) * 0x108ef2d9u;
            uint value55 = value54 ^ value54 >> 22u;
            uint value64 = value55 * 0x2c9277b5u + 0xac564b05u;
            uint value72 = (value64 ^ value64 >> (value64 >> 28u) + 4u) * 0x108ef2d9u;
            uint value73 = value72 ^ value72 >> 22u;
            uint value75 = value73 * 0x2c9277b5u + 0xac564b05u;
            uint value149 = (value75 ^ value75 >> (value75 >> 28u) + 4u) * 0x108ef2d9u;
            uint value150 = value149 ^ value149 >> 22u;
            uint value151 = value150 * 0x2c9277b5u + 0xac564b05u;
            uint value152 = (value151 ^ value151 >> (value151 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value152 ^ value152 >> 22u;
            uint value153;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value153 = value150;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value153 = value73;
            }
            else
            {
                value153 = index1;
            }

            float particleCurvesX = asfloat((value153 >> 9u) + 0x3f800000u) - 1.0;
            uint value154;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value154 = g_syncVelocityAndInertia ? value23 : value55;
            }
            else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
            {
                value154 = g_syncVelocityAndInertia ? value73 : value150;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value154 = g_syncVelocityAndInertia ? value55 : value73;
            }
            else
            {
                value154 = g_syncVelocityAndInertia ? value150 : index1;
            }

            uint value155 = value154 * 0x2c9277b5u + 0xac564b05u;
            uint value156 = (value155 ^ value155 >> (value155 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product83 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value156 ^ value156 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum9, sum10, sum11;
            uint value36, value81, value82, value80;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value27 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value28 = value27.y * value27.z + value27.x;
                uint value29 = value27.z * value28 + value27.y;
                uint value30 = value28 * value29 + value27.z;
                uint value31 = value29 >> 16u ^ value29;
                uint value32 = value30 >> 16u ^ value30;
                uint value33 = value31 * value32 + (value28 >> 16u ^ value28);
                uint value34 = value32 * value33 + value31;
                float sum3 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.0;
                float sum4 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.0;
                float sum5 = asfloat((value33 * value34 + value32 >> 9u) + 0x3f800000u) - 1.0;
                uint value35 = (value27.w ^ value27.w >> (value27.w >> 28u) + 4u) * 0x108ef2d9u;

                value36 = value35 ^ value35 >> 22u;

                uint2 value37 = (value36 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value38 = value37.x * value37.y + (value36 * 0x19660du + 0x3c6ef35fu);
                uint value39 = value37.y * value38 + value37.x;
                uint value40 = value38 * value39 + value37.y;
                uint value41 = value39 >> 16u ^ value39;
                uint value42 = value40 >> 16u ^ value40;
                uint value43 = value41 * value42 + (value38 >> 16u ^ value38);
                uint value44 = value42 * value43 + value41;
                float sum6 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.5;
                float sum7 = asfloat((value44 >> 9u) + 0x3f800000u) - 1.5;
                float sum8 = asfloat((value43 * value44 + value42 >> 9u) + 0x3f800000u) - 1.5;

                sum9 = sum3 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum10 = sum4 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum7 ? 1 : 0) + (sum7 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum11 = sum5 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum8 ? 1 : 0) + (sum8 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                if (PositioningModes == 1)
                {
                    uint2 value74 = (value73 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value76 = value74.x * value74.y + (value73 * 0x19660du + 0x3c6ef35fu);
                    uint value77 = value74.y * value76 + value74.x;
                    uint value78 = value76 * value77 + value74.y;
                    uint value79 = value77 >> 16u ^ value77;

                    value80 = value78 >> 16u ^ value78;
                    value81 = value79 * value80 + (value76 >> 16u ^ value76);
                    value82 = value80 * value81 + value79;
                }
            }

            float value20;

            if (PositioningModes == 1)
            {
                value20 = sqrt(sum1);
            }

            float sum2, sum12;
            float3 product2;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                || PositioningModes == 1)
            {
                sum12 = asfloat((value55 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes >= 11)
                {
                    product2 = value16 * value16;

                    if (DirectionModes == 12)
                    {
                        sum2 = 0.0 - 1.0;
                    }
                }
            }

            float particleCurvesX1;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                particleCurvesX1 = particleCurvesX;
            }
            else
            {
                particleCurvesX1 = sum12;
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

            float product, value24, product3, product4;
            uint value52, value53, value51;

            if (PositioningModes == 0)
            {
                product = sum1 * 6.2831855;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value45 = (value23 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value47 = value45.x * value45.y + (value23 * 0x19660du + 0x3c6ef35fu);
                    uint value48 = value45.y * value47 + value45.x;
                    uint value49 = value47 * value48 + value45.y;
                    uint value50 = value48 >> 16u ^ value48;

                    value51 = value49 >> 16u ^ value49;
                    value52 = value50 * value51 + (value47 >> 16u ^ value47);
                    value53 = value51 * value52 + value50;
                }

                value24 = sin(product);
            }
            else
            {
                value24 = value16.y;
                product3 = sum12 * 3.1415927;
                product4 = value20 * sin(product3);
            }

            float value56;

            if (PositioningModes == 0)
            {
                product4 = value16.y;
                value56 = value26;
            }
            else
            {
                value56 = value20 * cos(product3);
            }

            float value57;

            if (PositioningModes == 0)
            {
                value57 = cos(product) * (value16.x * value25);
            }
            else
            {
                value57 = value16.x * (value26 * product4);
            }

            float sum13 = sum.x + value57;
            float sum14 = sum.y + value24 * (product4 * value25);
            float sum15 = sum.z + value16.z * value56;
            float sum16, sum23, sum24, value84, sum17, sum18, sum25, sum27, value85, value83, sum26, sum28;
            float3 value62;

            if (DirectionModes >= 11)
            {
                sum16 = product2.x * sum13 - sum.x;
                sum17 = product2.y * sum14 - sum.y;
                sum18 = product2.z * sum15 - sum.z;

                if (DirectionModes == 12)
                {
                    float3 value58 = dot(float3(sum16, sum18, sum17), float3(sum16, sum18, sum17)) < 1e-07 ? 0.0
                        : normalize(float3(sum16, sum18, sum17));
                    float sum19 = value58.x - value58.z * 0.0;
                    float sum20 = value58.z * 0.0 - value58.y;
                    float2 value59 = dot(float2(sum19, sum20), float2(sum19, sum20)) < 1e-07 ? 0.0
                        : normalize(float2(sum19, sum20));
                    bool condition1 = value58.z >= 0.1;
                    float dotProduct = dot(value58.xzy, float3(sum13, sum14, sum15));
                    float2 product5 = value58.yz * value59.y;
                    float sum21 = value59.x * value58.x - product5.x;
                    float value60 = sum21 < 0.0001 ? 0.0 : rcp(sum21);
                    float product6 = value60
                        * (value59.y * -dotProduct - value58.x * -dot(value59.yx, float2(sum13, sum15)));
                    float product7 = value60 * product5.y;
                    float value61 = value58.x < 0.0001 ? 0.0 : rcp(value58.x);
                    float sum22 = value58.y * product6 - dotProduct;

                    value62 = condition1 ? normalize(float3(-(value61 * -(value58.y * product7 + value58.z)) - value61
                        * sum22, sum2, product6 - product7)) : 0.0;
                }
            }
            else
            {
                if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                {
                    uint2 value63 = (value55 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value65 = value63.x * value63.y + (value55 * 0x19660du + 0x3c6ef35fu);
                    uint value66 = value63.y * value65 + value63.x;
                    uint value67 = value65 * value66 + value63.y;
                    uint value68 = value66 >> 16u ^ value66;
                    uint value69 = value67 >> 16u ^ value67;
                    uint value70 = value68 * value69 + (value65 >> 16u ^ value65);
                    uint value71 = value69 * value70 + value68;

                    sum23 = asfloat((value70 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum25 = asfloat((value71 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum27 = asfloat((value70 * value71 + value69 >> 9u) + 0x3f800000u)
                        + (PositioningModes == 0 ? -1.5 : -1.0);

                    if (PositioningModes == 0)
                    {
                        value83 = sum23;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value83 = asfloat((value81 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value84 = sum25;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value84 = asfloat((value82 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value85 = sum27;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value85 = asfloat((value81 * value82 + value80 >> 9u) + 0x3f800000u) - 1.5;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    sum23 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.0;
                    sum25 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.0;
                    sum27 = asfloat((value52 * value53 + value51 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum24 = sum23 * 2.0 - 1.0;
                    sum26 = sum25 * 2.0 - 1.0;
                    sum28 = sum27 * 2.0 - 1.0;
                }
            }

            float sum29, sum30, value86, sum32, sum34, sum31, sum33;
            uint value161;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                uint value159 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value160 = (value159 ^ value159 >> (value159 >> 28u) + 4u) * 0x108ef2d9u;

                value161 = value160 ^ value160 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum29 = sum23 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < value83 ? 1 : 0) + (value83 < 0.0 ? -1 : 0)) + sum9;
                    sum31 = sum25 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < value84 ? 1 : 0) + (value84 < 0.0 ? -1 : 0)) + sum10;
                    sum33 = sum27 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < value85 ? 1 : 0) + (value85 < 0.0 ? -1 : 0)) + sum11;

                    if (DirectionModes == 1)
                    {
                        sum30 = sum13 - sum29;
                        sum32 = sum14 - sum31;
                        sum34 = sum15 - sum33;
                        value86 = dot(float3(sum30, sum32, sum34), float3(sum30, sum32, sum34));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value86 = dot(float3(sum24, sum26, sum28), float3(sum24, sum26, sum28));
                }
            }

            float3 value87;

            if (DirectionModes == 11)
            {
                value86 = dot(float3(sum16, sum17, sum18), float3(sum16, sum17, sum18));
            }
            else if (DirectionModes == 1)
            {
                value87 = normalize(float3(sum30, sum32, sum34));
            }
            else if (DirectionModes == 3)
            {
                value87 = normalize(float3(sum24, sum26, sum28));
            }

            if (DirectionModes == 11)
            {
                value87 = normalize(float3(sum16, sum17, sum18));
            }

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                value62 = value86 < 1e-07 ? 0.0 : value87;
            }

            float product80, value137, product78, product79;

            if (g_asymmetryEnabled)
            {
                float value134, value135, value136;
                uint value111, value93, value110, value95, value94;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value88 = value2 * 0x19660du + 0x3c6ef35fu;
                    uint value89 = value88.y * value88.z + value88.x;
                    uint value90 = value88.z * value89 + value88.y;
                    uint value91 = value89 * value90 + value88.z;
                    uint value92 = value90 >> 16u ^ value90;

                    value93 = value91 >> 16u ^ value91;
                    value94 = value92 * value93 + (value89 >> 16u ^ value89);
                    value95 = value93 * value94 + value92;
                }
                else
                {
                    uint value104;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value96 = value36 * 0x2c9277b5u + 0xac564b05u;
                        uint value97 = (value96 ^ value96 >> (value96 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value98 = value97 ^ value97 >> 22u;
                        uint2 value99 = (value98 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value100 = value99.x * value99.y + (value98 * 0x19660du + 0x3c6ef35fu);
                        uint value101 = value99.y * value100 + value99.x;
                        uint value102 = value100 * value101 + value99.y;
                        uint value103 = value101 >> 16u ^ value101;

                        value104 = value102 >> 16u ^ value102;
                        value94 = value103 * value104 + (value100 >> 16u ^ value100);
                        value95 = value104 * value94 + value103;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value134 = value62.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value134 = -sum29;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value135 = value62.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value135 = -sum31;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value136 = value62.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        value136 = -sum33;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value105 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value106 = value105.y * value105.z + value105.x;
                        uint value107 = value105.z * value106 + value105.y;
                        uint value108 = value106 * value107 + value105.z;
                        uint value109 = value107 >> 16u ^ value107;

                        value110 = value108 >> 16u ^ value108;
                        value111 = value109 * value110 + (value106 >> 16u ^ value106);
                        value95 = value110 * value111 + value109;
                    }
                    else
                    {
                        value111 = value94 * value95 + value104;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value111 = value94 * value95 + value93;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value94 = value111 * value95 + value110;
                }

                float product8 = g_noiseParameters1.x * (asfloat((value111 >> 9u) + 0x3f800000u) - 1.0);
                float sum35 = g_noiseParameters1.x * (asfloat((value95 >> 9u) + 0x3f800000u) - 1.0) + sum14;
                float product9 = g_noiseParameters1.x * (asfloat((value94 >> 9u) + 0x3f800000u) - 1.0);
                float value112;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value112 = product8;
                }
                else
                {
                    value112 = product9;
                    product9 = product8;
                }

                float sum36 = value112 + sum13;
                float sum37 = product9 + sum15;
                float value113 = 1.0;
                float value114 = 0.0;
                float value115 = g_noiseParameters0.y;
                float value117 = 0.0;
                int index = 0;
                float value118 = 0.0;
                float value116 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product10 = value115 * sum36;
                    float product11 = value115 * sum35;
                    float product12 = value115 * sum37;
                    float product13 = sum36 * value115;
                    float product14 = sum35 * value115;
                    float product15 = sum37 * value115;
                    float sum39, sum43, product42, product25, sum48, sum80, product46, sum120, product73, product75,
                        sum123, product77, sum75, sum76, sum107, sum109, sum111, sum77, sum79, sum114, sum117, sum84,
                        sum81, sum122, product24, product72, product44, product45, sum82, product71, product74, sum125,
                        product43, sum68, product76, sum124, sum71, sum73;
                    float3 sum83, sum126;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value119 = floor(product10);
                        float value120 = floor(product11);
                        float value121 = floor(product12);
                        float sum38 = product13 - value119;

                        sum39 = product14 - value120;
                        sum84 = product15 - value121;

                        float sum85 = sum84 - 1.0;
                        float sum86 = value119 - floor(value119 * 0.014492754) * 69.0;
                        float sum87 = value120 - floor(value120 * 0.014492754) * 69.0;
                        float sum88 = value121 - floor(value121 * 0.014492754) * 69.0;
                        float sum89 = sum86 + 50.0;
                        float sum90 = sum87 + 161.0;
                        float sum91 = (67.5 >= sum86 ? 1.0 : 0.0) * (sum86 + 1.0) + 50.0;
                        float sum92 = (67.5 >= sum87 ? 1.0 : 0.0) * (sum87 + 1.0) + 161.0;
                        float product47 = sum89 * sum89;
                        float product48 = sum90 * sum90;
                        float product49 = sum91 * sum91;
                        float product50 = sum92 * sum92;
                        float product51 = product48 * product47;
                        float product52 = product48 * product49;
                        float product53 = product50 * product47;
                        float product54 = product50 * product49;
                        float3 ratio2 = rcp(sum88 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio3 = rcp((67.5 >= sum88 ? 1.0 : 0.0) * (sum88 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum93 = frac(ratio2 * product51) - 0.49999;
                        float3 sum94 = frac(ratio2 * product52) - 0.49999;
                        float3 sum95 = frac(ratio2 * product53) - 0.49999;
                        float3 sum96 = frac(ratio2 * product54) - 0.49999;
                        float3 sum97 = frac(ratio3 * product51) - 0.49999;
                        float3 sum98 = frac(ratio3 * product52) - 0.49999;
                        float3 sum99 = frac(ratio3 * product53) - 0.49999;
                        float3 sum100 = frac(ratio3 * product54) - 0.49999;
                        float2 product55 = sum93.xz * sum93.xz;
                        float2 product56 = sum94.xz * sum94.xz;
                        float2 product57 = sum95.xz * sum95.xz;
                        float2 product58 = sum96.xz * sum96.xz;
                        float2 product59 = sum97.xz * sum97.xz;
                        float2 product60 = sum98.xz * sum98.xz;
                        float2 product61 = sum99.xz * sum99.xz;
                        float2 product62 = sum100.xz * sum100.xz;
                        float3 product63 = sum93 * rsqrt(product55.y + (product55.x + sum93.y * sum93.y));
                        float3 product64 = sum94 * rsqrt(product56.y + (product56.x + sum94.y * sum94.y));
                        float3 product66 = sum96 * rsqrt(product58.y + (product58.x + sum96.y * sum96.y));
                        float3 product65 = sum95 * rsqrt(product57.y + (product57.x + sum95.y * sum95.y));
                        float3 product67 = sum97 * rsqrt(product59.y + (product59.x + sum97.y * sum97.y));
                        float3 product68 = sum98 * rsqrt(product60.y + (product60.x + sum98.y * sum98.y));
                        float3 product70 = sum100 * rsqrt(product62.y + (product62.x + sum100.y * sum100.y));
                        float3 product69 = sum99 * rsqrt(product61.y + (product61.x + sum99.y * sum99.y));
                        float sum101 = sum38 - 1.0;
                        float2 sum102 = sum39 + float2(0.0, -1.0);
                        float sum103 = sum84 * product63.z + (sum38 * product63.x + product63.y * sum102.x);
                        float sum104 = sum84 * product65.z + (sum38 * product65.x + product65.y * sum102.y);
                        float sum105 = sum85 * product67.z + (sum38 * product67.x + product67.y * sum102.x);
                        float sum106 = sum85 * product69.z + (sum38 * product69.x + product69.y * sum102.y);

                        sum107 = sum84 * product64.z + (sum101 * product64.x + product64.y * sum102.x) - sum103;

                        float3 sum108 = product64 - product63;

                        sum109 = sum104 - sum103;

                        float3 sum110 = product65 - product63;

                        sum111 = sum105 - sum103;

                        float3 sum112 = product67 - product63;
                        float3 sum113 = product66 - product65;

                        sum114 = sum84 * product66.z + (sum101 * product66.x + product66.y * sum102.y) - sum104
                            - sum107;

                        float3 sum115 = product68 - product67;
                        float sum116 = sum85 * product68.z + (sum101 * product68.x + product68.y * sum102.x) - sum105;

                        sum117 = sum116 - sum107;

                        float3 sum118 = sum115 - sum108;
                        float3 sum119 = product69 - product67;

                        sum120 = sum106 - sum105 - sum109;

                        float3 sum121 = product70 - product69 - sum115 - (sum113 - sum108);

                        sum122 = sum85 * product70.z + (sum101 * product70.x + product70.y * sum102.y) - sum106
                            - sum116 - sum114;
                        product71 = sum38 * sum38;
                        product72 = sum39 * sum39;
                        product73 = sum84 * sum84;
                        product74 = sum38 * product71 * (sum38 * (sum38 * 6.0 - 15.0) + 10.0);
                        product75 = sum39 * product72 * (sum39 * (sum39 * 6.0 - 15.0) + 10.0);
                        product76 = sum84 * product73 * (sum84 * (sum84 * 6.0 - 15.0) + 10.0);
                        sum123 = sum39 * 30.0 - 60.0;
                        sum124 = sum84 * 30.0 - 60.0;
                        sum125 = sum38 * (sum38 * 30.0 - 60.0) + 30.0;
                        sum126 = product76 * (product74 * (product75 * sum121 + sum118) + sum112)
                            + (product75 * lerp(sum110, sum119, product76)
                            + (product74 * lerp(sum108, sum113, product75) + product63));
                        product77 = sum122 * product74;
                    }
                    else
                    {
                        float value122 = floor(product13);
                        float sum40 = value122 - floor(value122 * 0.014492754) * 69.0;
                        float sum41 = sum40 + 50.0;
                        float sum42 = (67.5 >= sum40 ? 1.0 : 0.0) * (sum40 + 1.0) + 50.0;
                        float product16 = sum41 * sum41;
                        float product17 = sum42 * sum42;
                        float value123 = floor(product14);

                        sum43 = product11 - value123;

                        float sum44 = value123 - floor(value123 * 0.014492754) * 69.0;
                        float sum45 = sum44 + 161.0;
                        float sum46 = (67.5 >= sum44 ? 1.0 : 0.0) * (sum44 + 1.0) + 161.0;
                        float product18 = sum45 * sum45;
                        float product19 = sum46 * sum46;
                        float product20 = product18 * product16;
                        float product21 = product18 * product17;
                        float product22 = product19 * product16;
                        float product23 = product19 * product17;
                        float2 sum47 = sum43 + float2(0.0, -1.0);

                        product24 = sum43 * sum43;
                        product25 = sum43 * product24 * (sum43 * (sum43 * 6.0 - 15.0) + 10.0);
                        sum48 = sum43 * 30.0 - 60.0;

                        float value124 = floor(product15);
                        float sum49 = product12 - value124;
                        float sum50 = sum49 - 1.0;
                        float sum51 = value124 - floor(value124 * 0.014492754) * 69.0;
                        float3 ratio = rcp(sum51 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio1 = rcp((67.5 >= sum51 ? 1.0 : 0.0) * (sum51 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum52 = frac(ratio * product20) - 0.49999;
                        float3 sum53 = frac(ratio * product21) - 0.49999;
                        float3 sum54 = frac(ratio * product22) - 0.49999;
                        float3 sum55 = frac(ratio * product23) - 0.49999;
                        float3 sum56 = frac(ratio1 * product20) - 0.49999;
                        float3 sum57 = frac(ratio1 * product21) - 0.49999;
                        float3 sum58 = frac(ratio1 * product22) - 0.49999;
                        float3 sum59 = frac(ratio1 * product23) - 0.49999;
                        float2 product26 = sum52.xz * sum52.xz;
                        float2 product27 = sum53.xz * sum53.xz;
                        float2 product28 = sum54.xz * sum54.xz;
                        float2 product29 = sum55.xz * sum55.xz;
                        float2 product30 = sum56.xz * sum56.xz;
                        float2 product31 = sum57.xz * sum57.xz;
                        float2 product32 = sum58.xz * sum58.xz;
                        float2 product33 = sum59.xz * sum59.xz;
                        float3 product34 = sum52 * rsqrt(product26.y + (product26.x + sum52.y * sum52.y));
                        float3 product35 = sum53 * rsqrt(product27.y + (product27.x + sum53.y * sum53.y));
                        float3 product37 = sum55 * rsqrt(product29.y + (product29.x + sum55.y * sum55.y));
                        float3 product36 = sum54 * rsqrt(product28.y + (product28.x + sum54.y * sum54.y));
                        float3 product38 = sum56 * rsqrt(product30.y + (product30.x + sum56.y * sum56.y));
                        float3 product39 = sum57 * rsqrt(product31.y + (product31.x + sum57.y * sum57.y));
                        float3 product41 = sum59 * rsqrt(product33.y + (product33.x + sum59.y * sum59.y));
                        float3 product40 = sum58 * rsqrt(product32.y + (product32.x + sum58.y * sum58.y));
                        float3 sum60 = product35 - product34;
                        float3 sum61 = product36 - product34;
                        float3 sum62 = product38 - product34;
                        float3 sum63 = product37 - product36;
                        float3 sum64 = product39 - product38;
                        float3 sum65 = sum64 - sum60;
                        float3 sum66 = product40 - product38;
                        float3 sum67 = product41 - product40 - sum64 - (sum63 - sum60);

                        product42 = sum49 * sum49;
                        product43 = sum49 * product42 * (sum49 * (sum49 * 6.0 - 15.0) + 10.0);
                        sum68 = sum49 * (sum49 * 30.0 - 60.0) + 30.0;

                        float sum69 = product10 - value122;
                        float sum70 = sum69 - 1.0;

                        sum71 = sum49 * product34.z + (sum69 * product34.x + product34.y * sum47.x);

                        float sum72 = sum49 * product36.z + (sum69 * product36.x + product36.y * sum47.y);

                        sum73 = sum50 * product38.z + (sum69 * product38.x + product38.y * sum47.x);

                        float sum74 = sum50 * product40.z + (sum69 * product40.x + product40.y * sum47.y);

                        sum75 = sum49 * product35.z + (sum70 * product35.x + product35.y * sum47.x) - sum71;
                        sum76 = sum72 - sum71;
                        sum77 = sum49 * product37.z + (sum70 * product37.x + product37.y * sum47.y) - sum72 - sum75;

                        float sum78 = sum50 * product39.z + (sum70 * product39.x + product39.y * sum47.x) - sum73;

                        sum79 = sum78 - sum75;
                        sum80 = sum74 - sum73 - sum76;
                        sum81 = sum50 * product41.z + (sum70 * product41.x + product41.y * sum47.y) - sum74 - sum78
                            - sum77;
                        product44 = sum69 * sum69;
                        product45 = sum69 * product44 * (sum69 * (sum69 * 6.0 - 15.0) + 10.0);
                        sum82 = sum69 * (sum69 * 30.0 - 60.0) + 30.0;
                        sum83 = product43 * (product45 * (product25 * sum67 + sum65) + sum62)
                            + (product25 * lerp(sum61, sum66, product43)
                            + (product45 * lerp(sum60, sum63, product25) + product34));
                        product46 = sum81 * product45;
                    }

                    float value125;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value125 = sum126.x + dot(float4(sum107, sum114 * product75, product76 * sum117, product76
                            * (sum122 * product75)), (sum125 * product71).xxxx);
                    }
                    else
                    {
                        value125 = dot(float4(sum75, sum77 * product25, product43 * sum79, product43
                            * (sum81 * product25)), (sum82 * product44).xxxx) + sum83.x;
                    }

                    float value126;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value126 = dot(float4(sum109, sum114 * product74, product76 * sum120, product76 * product77),
                            ((sum39 * sum123 + 30.0) * product72).xxxx) + sum126.y;
                    }
                    else
                    {
                        value126 = dot(float4(sum76, sum77 * product45, product43 * sum80, product43 * product46),
                            ((sum43 * sum48 + 30.0) * product24).xxxx) + sum83.y;
                    }

                    float value127;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value127 = dot(float4(sum111, product74 * sum117, product75 * sum120, product75 * product77),
                            ((sum84 * sum124 + 30.0) * product73).xxxx) + sum126.z;
                    }
                    else
                    {
                        value127 = dot(float4(sum73 - sum71, sum79 * product45, product25 * sum80, product25
                            * product46), (sum68 * product42).xxxx) + sum83.z;
                    }

                    value114 += value113;
                    value115 *= g_noiseParameters0.w;
                    value117 += value113 * value126 * 1.1547005;
                    index += 1;
                    value118 += value113 * value127 * 1.1547005;
                    value116 += value113 * value125 * 1.1547005;
                    value113 *= g_noiseParameters0.z;
                }

                float ratio4 = value116 / value114;
                float value128;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value128 = g_asymmetryInfluence.y;
                }
                else
                {
                    value128 = ratio4;
                }

                float value129;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value129 = ratio4;
                }
                else
                {
                    value129 = g_asymmetryInfluence.y;
                }

                float ratio5 = value117 / value114;
                float value130;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value130 = g_asymmetryInfluence.y;
                }
                else
                {
                    value130 = ratio5;
                }

                float value131;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value131 = ratio5;
                }
                else
                {
                    value131 = g_asymmetryInfluence.y;
                }

                float ratio6 = value118 / value114;
                float value132;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value132 = g_asymmetryInfluence.y;
                }
                else
                {
                    value132 = ratio6;
                }

                float value133;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value133 = ratio6;
                }
                else
                {
                    value133 = g_asymmetryInfluence.y;
                }

                product78 = ratio4 * value128;
                product79 = ratio5 * value130;
                product80 = ratio6 * value132;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product78 += value134;
                    product79 += value135;
                    product80 += value136;
                }

                value137 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum13 += value129 * product78 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                sum14 += value131 * product79 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                sum15 += value133 * product80 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
            }
            else
            {
                value137 = 1.0;

                if (DirectionModes == 0)
                {
                    product78 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product78 = -sum29;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product78 = value62.x;
                }

                if (DirectionModes == 0)
                {
                    product79 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product79 = -sum31;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product79 = value62.y;
                }

                if (DirectionModes == 0)
                {
                    product80 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product80 = -sum33;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product80 = value62.z;
                }
            }

            float product82 = value137 * blended2;
            float transformed1, sum128;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum128 = transformed1 - sum31;
                }
            }

            float2 transformed;
            float3 value142;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum127 = transformed.x - sum29;
                    float sum132 = transformed.y - sum33;

                    value142 = dot(float3(sum127, sum128, sum132), float3(sum127, sum128, sum132)) < 1e-07 ? 0.0
                        : normalize(float3(sum127, sum128, sum132));
                }
            }

            uint value164, value167;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 1
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value162 = value161 * 0x2c9277b5u + 0xac564b05u;
                uint value163 = (value162 ^ value162 >> (value162 >> 28u) + 4u) * 0x108ef2d9u;

                index1 = value163 ^ value163 >> 22u;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    uint value165 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value166 = (value165 ^ value165 >> (value165 >> 28u) + 4u) * 0x108ef2d9u;

                    value167 = value166 ^ value166 >> 22u;
                }
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value164 = value150;
            }

            float blended1, product81, value141, blended;
            float2 sum131;
            float4 atlasTilesHMSample;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value164 = value161;
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    value164 = index1;
                }

                if (DirectionModes == 4)
                {
                    float2 sum129 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value138 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum129 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum130 = sum129 * g_atlasDescHM.grid.xy - value138;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4((value138 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value139 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value140 = floor(atlasIndirectHMSample.x - value139 / g_atlasDescHM.grid.z);

                    blended = lerp((value140 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value140 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum130.x);
                    blended1 = lerp((value139 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                        ((value139 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                        sum130.y);
                    atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended, blended1));
                    sum131 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                    product81 = sum131.x * -1.0;
                    value141 = rsqrt(dot(float3(-sum131.x, 1.0, sum131.y), float3(product81, 1.0, sum131.y)));
                }
            }

            float value143;
            float3 transformed2;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed2 = mul(float3(product78, product79, product80), (float3x3)g_emitterModel);
                value143 = dot(transformed2, transformed2);
            }
            else if (DirectionModes == 2)
            {
                value143 = dot(value142, value142);
            }
            else if (DirectionModes == 6)
            {
                value143 = dot(float3(-sum29, -sum31, -sum33), float3(-sum29, -sum31, -sum33));
            }

            float3 value144;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value144 = normalize(transformed2);
            }
            else if (DirectionModes == 2)
            {
                value144 = normalize(value142).zyx;
            }
            else if (DirectionModes == 6)
            {
                value144 = normalize(float3(-sum29, -sum31, -sum33)).yzx;
            }

            float value146;
            float3 value145;

            if (DirectionModes != 4)
            {
                value145 = value143 < 1e-07 ? 0.0 : value144;
                value146 = value145.x;
            }
            else
            {
                value146 = value141 * sum131.y;
            }

            float value147;

            if (DirectionModes != 4)
            {
                value147 = value145.y;
            }
            else
            {
                value147 = value141 * 1.0;
            }

            float value148;

            if (DirectionModes != 4)
            {
                value148 = value145.z;
            }
            else
            {
                value148 = value141 * product81;
            }

            float product84 = value146 * product82;
            float product85 = value147 * product82;
            float value157;

            if (DirectionModes != 6)
            {
                value157 = product85;
            }
            else
            {
                value157 = product84;
            }

            float sum133 = value157 + product83.y;
            float product86 = value148 * product82;
            float value158;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value158 = product84;
            }
            else
            {
                value158 = product86;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product86 = product84;
                }
                else
                {
                    product86 = product85;
                }
            }

            float sum134 = value158 + product83.x;
            float sum135 = product86 + product83.z;
            float dotProduct1 = dot(float3(sum134, sum133, sum135), float3(sum134, sum133, sum135));
            uint value168;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value167 = index1;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value167 = value161;
            }
            else if (PositioningModes == 0)
            {
                value168 = index1;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                value168 = value167;
                particleCurvesX = asfloat((value167 >> 9u) + 0x3f800000u) - 1.0;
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

            if (0.5 < g_survivability.z)
            {
                uint value169 = value168 * 0x2c9277b5u + 0xac564b05u;
                uint value170 = (value169 ^ value169 >> (value169 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value170 ^ value170 >> 22u;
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
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).xz;
                    }

                    float3 value174 = g_continuousPosition ? (asfloat((value164 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum140 = transformed + value174.xz;
                    uint value175 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value176 = deadListValue * g_particleStride;
                    uint3 value177 = value176 + g_fieldOffsets[0].xyz;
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

                    bool condition2 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value178;

                    if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value178 = g_syncVelocityAndSize ? value23 : value150;
                    }
                    else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0)
                    {
                        value178 = g_syncVelocityAndSize ? value73 : value161;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value178 = g_syncVelocityAndSize ? value55 : index1;
                    }
                    else
                    {
                        value178 = g_syncVelocityAndSize ? value150 : index1;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum136 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value171 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum136 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum137 = sum136 * g_atlasDescHM.grid.xy - value171;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value171 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value172 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value173 = floor(atlasIndirectHMSample1.x - value172 / g_atlasDescHM.grid.z);
                            float sum138 = value172 + 1.0;
                            float product87 = (value173 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product88 = (value172 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum139 = (value173 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product87, (sum139 - 0.5) * g_atlasDescHM.tex.x, sum137.x),
                                lerp(product88, (sum138 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum137.y)), 0.0, 0.0)).x;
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
                        transformed1 = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).y;
                    }

                    float sum141 = transformed1 + value174.y;

                    g_particles.Store3(value177.x, uint3(asuint(sum140.x), asuint(sum141), asuint(sum140.y)));
                    g_particles.Store3(value177.z, uint3(asuint(sum134), asuint(sum133), asuint(sum135)));
                    g_particles.Store(value177.y, (value175 << 20)
                        | (uint(min(float(value175) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value179 = uint(g_behaviourFields[index3].w);
                        bool condition3 = value179 == g_fieldOffsets[1].z;
                        uint value180 = (condition2 && condition3 ? value178 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value181 = (value180 ^ value180 >> (value180 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value181 ^ value181 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value176 + value179,
                            asuint((condition3 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value182 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value183 = (value182 ^ value182 >> (value182 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value183 ^ value183 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value176 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value185 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value184 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value186 = value185.x * value185.y + value184.x;
                        uint value187 = value185.y * value186 + value185.x;
                        uint value188 = value186 * value187 + value185.y;
                        uint value189 = value187 >> 16u ^ value187;
                        uint value190 = value188 >> 16u ^ value188;
                        uint value191 = value189 * value190 + (value186 >> 16u ^ value186);
                        uint value192 = value190 * value191 + value189;
                        uint value193 = value191 >> 9u;
                        uint value194 = value192 >> 9u;
                        uint value195 = value191 * value192 + value190 >> 9u;
                        float3 value196 = g_randomAxis
                            ? float3(asfloat(value193 + 0x3f800000u) - 1.0, asfloat(value194 + 0x3f800000u) - 1.0,
                            asfloat(value195 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value197 = (value184.y ^ value184.y >> (value184.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value198 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value199 = (value197 ^ value197 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value200 = (value199 ^ value199 >> (value199 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum142 = asfloat(((value200 ^ value200 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum142);
                        uint3 value201 = f32tof16(dot(value196, value196) < 1e-07 ? 0.5 : normalize(value196) * 0.5
                            + 0.5);
                        uint2 value202 = value201.xy << uint2(17u, 6u);

                        g_particles.Store2(value176 + g_fieldOffsets[0].w,
                            uint2(((value202.y & 0x1ffc00u & 0x1fffffu) | (value202.x & 0xffe00000u))
                            + (value201.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value198.x, value198.y, sum142))));
                    }

                    float4 value203;

                    if (condition)
                    {
                        g_particles.Store3(value176 + g_fieldOffsets[2].z, asuint(value15));

                        float product89 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product90 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value203 = g_injectAlbedoColor
                            ? float4(product89 * 0.003921569, product90 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value203 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value176 + g_fieldOffsets[3].y,
                            uint3(asuint(sum140.x), asuint(sum141), asuint(sum140.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value203 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value204 = uint4(value203 * 255.0);

                        g_particles.Store(value176 + g_fieldOffsets[2].w, (value204.w & 255u)
                            | (((value204.x << 24) | ((((value204.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value204.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value205 = f32tof16(normalize(float3(sum134, sum133, sum135)) * 0.5 + 0.5);
                        uint2 value206 = value205.xy << uint2(17u, 6u);

                        g_particles.Store(value176 + g_fieldOffsets[3].z,
                            ((value206.y & 0x1ffc00u & 0x1fffffu) | (value206.x & 0xffe00000u))
                            + (value205.z >> 5u & 1023u));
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
                    transformed = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).xz;
                }

                float3 value210 = g_continuousPosition ? (asfloat((value164 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum147 = transformed + value210.xz;
                uint value211 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value212 = deadListValue * g_particleStride;
                uint3 value213 = value212 + g_fieldOffsets[0].xyz;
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

                bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value214;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 0)
                {
                    value214 = g_syncVelocityAndSize ? value23 : value150;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value214 = g_syncVelocityAndSize ? value73 : value161;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value214 = g_syncVelocityAndSize ? value55 : index1;
                }
                else
                {
                    value214 = g_syncVelocityAndSize ? value150 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum143 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value207 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum143 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum144 = sum143 * g_atlasDescHM.grid.xy - value207;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value207 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value208 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value209 = floor(atlasIndirectHMSample2.x - value208 / g_atlasDescHM.grid.z);
                        float sum145 = value208 + 1.0;
                        float product91 = (value209 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product92 = (value208 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum146 = (value209 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product91, (sum146 - 0.5) * g_atlasDescHM.tex.x, sum144.x),
                            lerp(product92, (sum145 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum144.y)), 0.0, 0.0)).x;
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
                    transformed1 = mul(float4(float3(sum13, sum14, sum15), 1.0), g_emitterModel).y;
                }

                float sum148 = transformed1 + value210.y;

                g_particles.Store3(value213.x, uint3(asuint(sum147.x), asuint(sum148), asuint(sum147.y)));
                g_particles.Store3(value213.z, uint3(asuint(sum134), asuint(sum133), asuint(sum135)));
                g_particles.Store(value213.y, (value211 << 20)
                    | (uint(min(float(value211) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index1 = value161;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index1 = value167;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value215 = uint(g_behaviourFields[index4].w);
                    bool condition5 = value215 == g_fieldOffsets[1].z;
                    uint value216 = (condition4 && condition5 ? value214 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value217 = (value216 ^ value216 >> (value216 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value217 ^ value217 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value212 + value215,
                        asuint((condition5 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value218 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value219 = (value218 ^ value218 >> (value218 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value219 ^ value219 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value212 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value221 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value220 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value222 = value221.x * value221.y + value220.x;
                    uint value223 = value221.y * value222 + value221.x;
                    uint value224 = value222 * value223 + value221.y;
                    uint value225 = value223 >> 16u ^ value223;
                    uint value226 = value224 >> 16u ^ value224;
                    uint value227 = value225 * value226 + (value222 >> 16u ^ value222);
                    uint value228 = value226 * value227 + value225;
                    uint value229 = value227 >> 9u;
                    uint value230 = value228 >> 9u;
                    uint value231 = value227 * value228 + value226 >> 9u;
                    float3 value232 = g_randomAxis
                        ? float3(asfloat(value229 + 0x3f800000u) - 1.0, asfloat(value230 + 0x3f800000u) - 1.0,
                        asfloat(value231 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value233 = (value220.y ^ value220.y >> (value220.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value234 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value235 = (value233 ^ value233 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value236 = (value235 ^ value235 >> (value235 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum149 = asfloat(((value236 ^ value236 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum149);
                    uint3 value237 = f32tof16(dot(value232, value232) < 1e-07 ? 0.5 : normalize(value232) * 0.5 + 0.5);
                    uint2 value238 = value237.xy << uint2(17u, 6u);

                    g_particles.Store2(value212 + g_fieldOffsets[0].w,
                        uint2(((value238.y & 0x1ffc00u & 0x1fffffu) | (value238.x & 0xffe00000u))
                        + (value237.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value234.x, value234.y, sum149))));
                }

                float4 value239;

                if (condition)
                {
                    g_particles.Store3(value212 + g_fieldOffsets[2].z, asuint(value15));

                    float product93 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product94 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value239 = g_injectAlbedoColor
                        ? float4(product93 * 0.003921569, product94 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value239 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value212 + g_fieldOffsets[3].y,
                        uint3(asuint(sum147.x), asuint(sum148), asuint(sum147.y)));
                }

                if (g_useEmitterGradient)
                {
                    value239 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value240 = uint4(value239 * 255.0);

                    g_particles.Store(value212 + g_fieldOffsets[2].w, (value240.w & 255u)
                        | (((value240.x << 24) | ((((value240.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value240.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value241 = f32tof16(normalize(float3(sum134, sum133, sum135)) * 0.5 + 0.5);
                    uint2 value242 = value241.xy << uint2(17u, 6u);

                    g_particles.Store(value212 + g_fieldOffsets[3].z,
                        ((value242.y & 0x1ffc00u & 0x1fffffu) | (value242.x & 0xffe00000u))
                        + (value241.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value243 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value243, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value243, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value244 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value246 = (value244 ^ value244 >> (value244 >> 28u) + 4u) * 0x108ef2d9u;
            uint value247 = ((value246 ^ value246 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value248 = (value247 ^ value247 >> (value247 >> 28u) + 4u) * 0x108ef2d9u;
            uint value249 = value248 ^ value248 >> 22u;
            bool condition6 = g_fieldOffsets[2].z != 0u;
            float value257;
            float3 value258;

            if (condition6)
            {
                uint value250 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value251 = uint(float(uint(g_particleTime)) * 10024.0 + float(value249)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value252 = (value251 ^ value251 >> (value251 >> 28u) + 4u) * 0x108ef2d9u;
                uint value253 = value252 >> 22u;
                uint value254 = uint(float(value250) * (asfloat(((value252 ^ value253) >> 9u) + 0x3f800000u) - 1.0));
                uint value255 = value249 * 0x2c9277b5u + 0xac564b05u;
                uint value256 = (value255 ^ value255 >> (value255 >> 28u) + 4u) * 0x108ef2d9u;

                value249 = value256 ^ value256 >> 22u;
                value257 = g_meshSamplesStatic[value254].normal.w;
                value258 = mul(float4(g_meshSamplesStatic[value254].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value257 = 0.0;
                value258 = 0.0;
            }

            float3 sum150 = g_epicenterOffsetModifier + g_ellipsoidParams0.xyz;
            float3 value259 = max(g_emitterSizeModifier * g_ellipsoidParams1.xyz, 0.0);
            uint value260 = value249 * 0x2c9277b5u + 0xac564b05u;
            uint value261 = (value260 ^ value260 >> (value260 >> 28u) + 4u) * 0x108ef2d9u;
            uint value262 = value261 ^ value261 >> 22u;
            float sum151 = asfloat((value262 >> 9u) + 0x3f800000u) - 1.0;
            uint value264 = value262 * 0x2c9277b5u + 0xac564b05u;
            uint value265 = (value264 ^ value264 >> (value264 >> 28u) + 4u) * 0x108ef2d9u;
            uint value266 = value265 ^ value265 >> 22u;
            float product96 = (asfloat((value266 >> 9u) + 0x3f800000u) - 1.0)
                * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
            float value268 = sin(product96);
            float value269 = cos(product96);
            uint value289 = value266 * 0x2c9277b5u + 0xac564b05u;
            uint value297 = (value289 ^ value289 >> (value289 >> 28u) + 4u) * 0x108ef2d9u;
            uint value298 = value297 ^ value297 >> 22u;
            uint value307 = value298 * 0x2c9277b5u + 0xac564b05u;
            uint value315 = (value307 ^ value307 >> (value307 >> 28u) + 4u) * 0x108ef2d9u;
            uint value316 = value315 ^ value315 >> 22u;
            uint value318 = value316 * 0x2c9277b5u + 0xac564b05u;
            uint value392 = (value318 ^ value318 >> (value318 >> 28u) + 4u) * 0x108ef2d9u;
            uint value393 = value392 ^ value392 >> 22u;
            uint value394 = value393 * 0x2c9277b5u + 0xac564b05u;
            uint value395 = (value394 ^ value394 >> (value394 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value395 ^ value395 >> 22u;
            uint value396;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value396 = value393;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value396 = value316;
            }
            else
            {
                value396 = index6;
            }

            float particleCurvesX6 = asfloat((value396 >> 9u) + 0x3f800000u) - 1.0;
            uint value397;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value397 = g_syncVelocityAndInertia ? value266 : value298;
            }
            else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
            {
                value397 = g_syncVelocityAndInertia ? value316 : value393;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value397 = g_syncVelocityAndInertia ? value298 : value316;
            }
            else
            {
                value397 = g_syncVelocityAndInertia ? value393 : index6;
            }

            uint value398 = value397 * 0x2c9277b5u + 0xac564b05u;
            uint value399 = (value398 ^ value398 >> (value398 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product178 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value399 ^ value399 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum159, sum160, sum161;
            uint value279, value324, value325, value323;
            uint3 value245;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value245 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value270 = value245.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value271 = value270.y * value270.z + value270.x;
                uint value272 = value270.z * value271 + value270.y;
                uint value273 = value271 * value272 + value270.z;
                uint value274 = value272 >> 16u ^ value272;
                uint value275 = value273 >> 16u ^ value273;
                uint value276 = value274 * value275 + (value271 >> 16u ^ value271);
                uint value277 = value275 * value276 + value274;
                float sum153 = asfloat((value276 >> 9u) + 0x3f800000u) - 1.0;
                float sum154 = asfloat((value277 >> 9u) + 0x3f800000u) - 1.0;
                float sum155 = asfloat((value276 * value277 + value275 >> 9u) + 0x3f800000u) - 1.0;
                uint value278 = (value270.w ^ value270.w >> (value270.w >> 28u) + 4u) * 0x108ef2d9u;

                value279 = value278 ^ value278 >> 22u;

                uint2 value280 = (value279 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value281 = value280.x * value280.y + (value279 * 0x19660du + 0x3c6ef35fu);
                uint value282 = value280.y * value281 + value280.x;
                uint value283 = value281 * value282 + value280.y;
                uint value284 = value282 >> 16u ^ value282;
                uint value285 = value283 >> 16u ^ value283;
                uint value286 = value284 * value285 + (value281 >> 16u ^ value281);
                uint value287 = value285 * value286 + value284;
                float sum156 = asfloat((value286 >> 9u) + 0x3f800000u) - 1.5;
                float sum157 = asfloat((value287 >> 9u) + 0x3f800000u) - 1.5;
                float sum158 = asfloat((value286 * value287 + value285 >> 9u) + 0x3f800000u) - 1.5;

                sum159 = sum153 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum156 ? 1 : 0) + (sum156 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum160 = sum154 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum157 ? 1 : 0) + (sum157 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum161 = sum155 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum158 ? 1 : 0) + (sum158 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                if (PositioningModes == 1)
                {
                    uint2 value317 = (value316 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value319 = value317.x * value317.y + (value316 * 0x19660du + 0x3c6ef35fu);
                    uint value320 = value317.y * value319 + value317.x;
                    uint value321 = value319 * value320 + value317.y;
                    uint value322 = value320 >> 16u ^ value320;

                    value323 = value321 >> 16u ^ value321;
                    value324 = value322 * value323 + (value319 >> 16u ^ value319);
                    value325 = value323 * value324 + value322;
                }
            }

            float value263;

            if (PositioningModes == 1)
            {
                value263 = sqrt(sum151);
            }

            float sum152, sum162;
            float3 product97;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                || PositioningModes == 1)
            {
                sum162 = asfloat((value298 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes >= 11)
                {
                    product97 = value259 * value259;

                    if (DirectionModes == 12)
                    {
                        sum152 = 0.0 - 1.0;
                    }
                }
            }

            float particleCurvesX7;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                particleCurvesX7 = particleCurvesX6;
            }
            else
            {
                particleCurvesX7 = sum162;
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

            float product95, value267, product98, product99;
            uint value295, value296, value294;

            if (PositioningModes == 0)
            {
                product95 = sum151 * 6.2831855;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value288 = (value266 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value290 = value288.x * value288.y + (value266 * 0x19660du + 0x3c6ef35fu);
                    uint value291 = value288.y * value290 + value288.x;
                    uint value292 = value290 * value291 + value288.y;
                    uint value293 = value291 >> 16u ^ value291;

                    value294 = value292 >> 16u ^ value292;
                    value295 = value293 * value294 + (value290 >> 16u ^ value290);
                    value296 = value294 * value295 + value293;
                }

                value267 = sin(product95);
            }
            else
            {
                value267 = value259.y;
                product98 = sum162 * 3.1415927;
                product99 = value263 * sin(product98);
            }

            float value299;

            if (PositioningModes == 0)
            {
                product99 = value259.y;
                value299 = value269;
            }
            else
            {
                value299 = value263 * cos(product98);
            }

            float value300;

            if (PositioningModes == 0)
            {
                value300 = cos(product95) * (value259.x * value268);
            }
            else
            {
                value300 = value259.x * (value269 * product99);
            }

            float sum163 = sum150.x + value300;
            float sum164 = sum150.y + value267 * (product99 * value268);
            float sum165 = sum150.z + value259.z * value299;
            float sum166, sum173, sum174, value326, sum167, sum168, sum175, sum177, value327, value328, sum176, sum178;
            float3 value305;

            if (DirectionModes >= 11)
            {
                sum166 = product97.x * sum163 - sum150.x;
                sum167 = product97.y * sum164 - sum150.y;
                sum168 = product97.z * sum165 - sum150.z;

                if (DirectionModes == 12)
                {
                    float3 value301 = dot(float3(sum166, sum168, sum167), float3(sum166, sum168, sum167)) < 1e-07 ? 0.0
                        : normalize(float3(sum166, sum168, sum167));
                    float sum169 = value301.x - value301.z * 0.0;
                    float sum170 = value301.z * 0.0 - value301.y;
                    float2 value302 = dot(float2(sum169, sum170), float2(sum169, sum170)) < 1e-07 ? 0.0
                        : normalize(float2(sum169, sum170));
                    bool condition7 = value301.z >= 0.1;
                    float dotProduct2 = dot(value301.xzy, float3(sum163, sum164, sum165));
                    float2 product100 = value301.yz * value302.y;
                    float sum171 = value302.x * value301.x - product100.x;
                    float value303 = sum171 < 0.0001 ? 0.0 : rcp(sum171);
                    float product101 = value303
                        * (value302.y * -dotProduct2 - value301.x * -dot(value302.yx, float2(sum163, sum165)));
                    float product102 = value303 * product100.y;
                    float value304 = value301.x < 0.0001 ? 0.0 : rcp(value301.x);
                    float sum172 = value301.y * product101 - dotProduct2;

                    value305 = condition7 ? normalize(float3(-(value304 * -(value301.y * product102 + value301.z))
                        - value304 * sum172, sum152, product101 - product102)) : 0.0;
                }
            }
            else
            {
                if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                {
                    uint2 value306 = (value298 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value308 = value306.x * value306.y + (value298 * 0x19660du + 0x3c6ef35fu);
                    uint value309 = value306.y * value308 + value306.x;
                    uint value310 = value308 * value309 + value306.y;
                    uint value311 = value309 >> 16u ^ value309;
                    uint value312 = value310 >> 16u ^ value310;
                    uint value313 = value311 * value312 + (value308 >> 16u ^ value308);
                    uint value314 = value312 * value313 + value311;

                    sum173 = asfloat((value313 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum175 = asfloat((value314 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum177 = asfloat((value313 * value314 + value312 >> 9u) + 0x3f800000u)
                        + (PositioningModes == 0 ? -1.5 : -1.0);

                    if (PositioningModes == 0)
                    {
                        value326 = sum173;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value326 = asfloat((value324 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value327 = sum175;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value327 = asfloat((value325 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value328 = sum177;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value328 = asfloat((value324 * value325 + value323 >> 9u) + 0x3f800000u) - 1.5;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    sum173 = asfloat((value295 >> 9u) + 0x3f800000u) - 1.0;
                    sum175 = asfloat((value296 >> 9u) + 0x3f800000u) - 1.0;
                    sum177 = asfloat((value295 * value296 + value294 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum174 = sum173 * 2.0 - 1.0;
                    sum176 = sum175 * 2.0 - 1.0;
                    sum178 = sum177 * 2.0 - 1.0;
                }
            }

            float sum179, sum180, value329, sum182, sum184, sum181, sum183;
            uint value404;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                uint value402 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value403 = (value402 ^ value402 >> (value402 >> 28u) + 4u) * 0x108ef2d9u;

                value404 = value403 ^ value403 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum179 = sum173 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < value326 ? 1 : 0) + (value326 < 0.0 ? -1 : 0)) + sum159;
                    sum181 = sum175 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < value327 ? 1 : 0) + (value327 < 0.0 ? -1 : 0)) + sum160;
                    sum183 = sum177 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < value328 ? 1 : 0) + (value328 < 0.0 ? -1 : 0)) + sum161;

                    if (DirectionModes == 1)
                    {
                        sum180 = sum163 - sum179;
                        sum182 = sum164 - sum181;
                        sum184 = sum165 - sum183;
                        value329 = dot(float3(sum180, sum182, sum184), float3(sum180, sum182, sum184));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value329 = dot(float3(sum174, sum176, sum178), float3(sum174, sum176, sum178));
                }
            }

            float3 value330;

            if (DirectionModes == 11)
            {
                value329 = dot(float3(sum166, sum167, sum168), float3(sum166, sum167, sum168));
            }
            else if (DirectionModes == 1)
            {
                value330 = normalize(float3(sum180, sum182, sum184));
            }
            else if (DirectionModes == 3)
            {
                value330 = normalize(float3(sum174, sum176, sum178));
            }

            if (DirectionModes == 11)
            {
                value330 = normalize(float3(sum166, sum167, sum168));
            }

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                value305 = value329 < 1e-07 ? 0.0 : value330;
            }

            float product173, value380, product174, product175;

            if (g_asymmetryEnabled)
            {
                float value377, value378, value379;
                uint value354, value336, value353, value338, value337;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value331 = value245 * 0x19660du + 0x3c6ef35fu;
                    uint value332 = value331.y * value331.z + value331.x;
                    uint value333 = value331.z * value332 + value331.y;
                    uint value334 = value332 * value333 + value331.z;
                    uint value335 = value333 >> 16u ^ value333;

                    value336 = value334 >> 16u ^ value334;
                    value337 = value335 * value336 + (value332 >> 16u ^ value332);
                    value338 = value336 * value337 + value335;
                }
                else
                {
                    uint value347;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value339 = value279 * 0x2c9277b5u + 0xac564b05u;
                        uint value340 = (value339 ^ value339 >> (value339 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value341 = value340 ^ value340 >> 22u;
                        uint2 value342 = (value341 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value343 = value342.x * value342.y + (value341 * 0x19660du + 0x3c6ef35fu);
                        uint value344 = value342.y * value343 + value342.x;
                        uint value345 = value343 * value344 + value342.y;
                        uint value346 = value344 >> 16u ^ value344;

                        value347 = value345 >> 16u ^ value345;
                        value337 = value346 * value347 + (value343 >> 16u ^ value343);
                        value338 = value347 * value337 + value346;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value377 = value305.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value377 = -sum179;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value378 = value305.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value378 = -sum181;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value379 = value305.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        value379 = -sum183;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value348 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value349 = value348.y * value348.z + value348.x;
                        uint value350 = value348.z * value349 + value348.y;
                        uint value351 = value349 * value350 + value348.z;
                        uint value352 = value350 >> 16u ^ value350;

                        value353 = value351 >> 16u ^ value351;
                        value354 = value352 * value353 + (value349 >> 16u ^ value349);
                        value338 = value353 * value354 + value352;
                    }
                    else
                    {
                        value354 = value337 * value338 + value347;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value354 = value337 * value338 + value336;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value337 = value354 * value338 + value353;
                }

                float product103 = g_noiseParameters1.x * (asfloat((value354 >> 9u) + 0x3f800000u) - 1.0);
                float sum185 = g_noiseParameters1.x * (asfloat((value338 >> 9u) + 0x3f800000u) - 1.0) + sum164;
                float product104 = g_noiseParameters1.x * (asfloat((value337 >> 9u) + 0x3f800000u) - 1.0);
                float value355;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value355 = product103;
                }
                else
                {
                    value355 = product104;
                    product104 = product103;
                }

                float sum186 = value355 + sum163;
                float sum187 = product104 + sum165;
                float value356 = 1.0;
                float value357 = 0.0;
                float value358 = g_noiseParameters0.y;
                float value359 = 0.0;
                int index5 = 0;
                float value360 = 0.0;
                float value361 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product105 = value358 * sum186;
                    float product106 = value358 * sum185;
                    float product107 = value358 * sum187;
                    float product108 = sum186 * value358;
                    float product109 = sum185 * value358;
                    float product110 = sum187 * value358;
                    float sum189, sum193, product119, product120, sum198, sum221, sum223, sum230, product141, sum270,
                        product167, product170, sum273, product172, sum225, sum226, sum257, sum259, sum261, sum227,
                        sum229, sum264, sum267, sum231, sum272, product139, product166, sum234, product140, sum232,
                        product169, sum275, product137, product168, product138, sum218, product171, sum274;
                    float3 sum233, sum276;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value362 = floor(product105);
                        float value363 = floor(product106);
                        float value364 = floor(product107);
                        float sum188 = product108 - value362;

                        sum189 = product109 - value363;
                        sum234 = product110 - value364;

                        float sum235 = sum234 - 1.0;
                        float sum236 = value362 - floor(value362 * 0.014492754) * 69.0;
                        float sum237 = value363 - floor(value363 * 0.014492754) * 69.0;
                        float sum238 = value364 - floor(value364 * 0.014492754) * 69.0;
                        float sum239 = sum236 + 50.0;
                        float sum240 = sum237 + 161.0;
                        float sum241 = (67.5 >= sum236 ? 1.0 : 0.0) * (sum236 + 1.0) + 50.0;
                        float sum242 = (67.5 >= sum237 ? 1.0 : 0.0) * (sum237 + 1.0) + 161.0;
                        float product142 = sum239 * sum239;
                        float product143 = sum240 * sum240;
                        float product144 = sum241 * sum241;
                        float product145 = sum242 * sum242;
                        float product146 = product143 * product142;
                        float product147 = product143 * product144;
                        float product148 = product145 * product142;
                        float product149 = product145 * product144;
                        float3 ratio9 = rcp(sum238 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum238 ? 1.0 : 0.0) * (sum238 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum243 = frac(ratio9 * product146) - 0.49999;
                        float3 sum244 = frac(ratio9 * product147) - 0.49999;
                        float3 sum245 = frac(ratio9 * product148) - 0.49999;
                        float3 sum246 = frac(ratio9 * product149) - 0.49999;
                        float3 sum247 = frac(ratio10 * product146) - 0.49999;
                        float3 sum248 = frac(ratio10 * product147) - 0.49999;
                        float3 sum249 = frac(ratio10 * product148) - 0.49999;
                        float3 sum250 = frac(ratio10 * product149) - 0.49999;
                        float2 product150 = sum243.xz * sum243.xz;
                        float2 product151 = sum244.xz * sum244.xz;
                        float2 product152 = sum245.xz * sum245.xz;
                        float2 product153 = sum246.xz * sum246.xz;
                        float2 product154 = sum247.xz * sum247.xz;
                        float2 product155 = sum248.xz * sum248.xz;
                        float2 product156 = sum249.xz * sum249.xz;
                        float2 product157 = sum250.xz * sum250.xz;
                        float3 product158 = sum243 * rsqrt(product150.y + (product150.x + sum243.y * sum243.y));
                        float3 product159 = sum244 * rsqrt(product151.y + (product151.x + sum244.y * sum244.y));
                        float3 product161 = sum246 * rsqrt(product153.y + (product153.x + sum246.y * sum246.y));
                        float3 product160 = sum245 * rsqrt(product152.y + (product152.x + sum245.y * sum245.y));
                        float3 product162 = sum247 * rsqrt(product154.y + (product154.x + sum247.y * sum247.y));
                        float3 product163 = sum248 * rsqrt(product155.y + (product155.x + sum248.y * sum248.y));
                        float3 product165 = sum250 * rsqrt(product157.y + (product157.x + sum250.y * sum250.y));
                        float3 product164 = sum249 * rsqrt(product156.y + (product156.x + sum249.y * sum249.y));
                        float sum251 = sum188 - 1.0;
                        float2 sum252 = sum189 + float2(0.0, -1.0);
                        float sum253 = sum234 * product158.z + (sum188 * product158.x + product158.y * sum252.x);
                        float sum254 = sum234 * product160.z + (sum188 * product160.x + product160.y * sum252.y);
                        float sum255 = sum235 * product162.z + (sum188 * product162.x + product162.y * sum252.x);
                        float sum256 = sum235 * product164.z + (sum188 * product164.x + product164.y * sum252.y);

                        sum257 = sum234 * product159.z + (sum251 * product159.x + product159.y * sum252.x) - sum253;

                        float3 sum258 = product159 - product158;

                        sum259 = sum254 - sum253;

                        float3 sum260 = product160 - product158;

                        sum261 = sum255 - sum253;

                        float3 sum262 = product162 - product158;
                        float3 sum263 = product161 - product160;

                        sum264 = sum234 * product161.z + (sum251 * product161.x + product161.y * sum252.y) - sum254
                            - sum257;

                        float3 sum265 = product163 - product162;
                        float sum266 = sum235 * product163.z + (sum251 * product163.x + product163.y * sum252.x)
                            - sum255;

                        sum267 = sum266 - sum257;

                        float3 sum268 = sum265 - sum258;
                        float3 sum269 = product164 - product162;

                        sum270 = sum256 - sum255 - sum259;

                        float3 sum271 = product165 - product164 - sum265 - (sum263 - sum258);

                        sum272 = sum235 * product165.z + (sum251 * product165.x + product165.y * sum252.y) - sum256
                            - sum266 - sum264;
                        product166 = sum188 * sum188;
                        product167 = sum189 * sum189;
                        product168 = sum234 * sum234;
                        product169 = sum188 * product166 * (sum188 * (sum188 * 6.0 - 15.0) + 10.0);
                        product170 = sum189 * product167 * (sum189 * (sum189 * 6.0 - 15.0) + 10.0);
                        product171 = sum234 * product168 * (sum234 * (sum234 * 6.0 - 15.0) + 10.0);
                        sum273 = sum189 * 30.0 - 60.0;
                        sum274 = sum234 * 30.0 - 60.0;
                        sum275 = sum188 * (sum188 * 30.0 - 60.0) + 30.0;
                        sum276 = product171 * (product169 * (product170 * sum271 + sum268) + sum262)
                            + (product170 * lerp(sum260, sum269, product171)
                            + (product169 * lerp(sum258, sum263, product170) + product158));
                        product172 = sum272 * product169;
                    }
                    else
                    {
                        float value365 = floor(product108);
                        float sum190 = value365 - floor(value365 * 0.014492754) * 69.0;
                        float sum191 = sum190 + 50.0;
                        float sum192 = (67.5 >= sum190 ? 1.0 : 0.0) * (sum190 + 1.0) + 50.0;
                        float product111 = sum191 * sum191;
                        float product112 = sum192 * sum192;
                        float value366 = floor(product109);

                        sum193 = product106 - value366;

                        float sum194 = value366 - floor(value366 * 0.014492754) * 69.0;
                        float sum195 = sum194 + 161.0;
                        float sum196 = (67.5 >= sum194 ? 1.0 : 0.0) * (sum194 + 1.0) + 161.0;
                        float product113 = sum195 * sum195;
                        float product114 = sum196 * sum196;
                        float product115 = product113 * product111;
                        float product116 = product113 * product112;
                        float product117 = product114 * product111;
                        float product118 = product114 * product112;
                        float2 sum197 = sum193 + float2(0.0, -1.0);

                        product119 = sum193 * sum193;
                        product120 = sum193 * product119 * (sum193 * (sum193 * 6.0 - 15.0) + 10.0);
                        sum198 = sum193 * 30.0 - 60.0;

                        float value367 = floor(product110);
                        float sum199 = product107 - value367;
                        float sum200 = sum199 - 1.0;
                        float sum201 = value367 - floor(value367 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum201 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum201 ? 1.0 : 0.0) * (sum201 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum202 = frac(ratio7 * product115) - 0.49999;
                        float3 sum203 = frac(ratio7 * product116) - 0.49999;
                        float3 sum204 = frac(ratio7 * product117) - 0.49999;
                        float3 sum205 = frac(ratio7 * product118) - 0.49999;
                        float3 sum206 = frac(ratio8 * product115) - 0.49999;
                        float3 sum207 = frac(ratio8 * product116) - 0.49999;
                        float3 sum208 = frac(ratio8 * product117) - 0.49999;
                        float3 sum209 = frac(ratio8 * product118) - 0.49999;
                        float2 product121 = sum202.xz * sum202.xz;
                        float2 product122 = sum203.xz * sum203.xz;
                        float2 product123 = sum204.xz * sum204.xz;
                        float2 product124 = sum205.xz * sum205.xz;
                        float2 product125 = sum206.xz * sum206.xz;
                        float2 product126 = sum207.xz * sum207.xz;
                        float2 product127 = sum208.xz * sum208.xz;
                        float2 product128 = sum209.xz * sum209.xz;
                        float3 product129 = sum202 * rsqrt(product121.y + (product121.x + sum202.y * sum202.y));
                        float3 product130 = sum203 * rsqrt(product122.y + (product122.x + sum203.y * sum203.y));
                        float3 product132 = sum205 * rsqrt(product124.y + (product124.x + sum205.y * sum205.y));
                        float3 product131 = sum204 * rsqrt(product123.y + (product123.x + sum204.y * sum204.y));
                        float3 product133 = sum206 * rsqrt(product125.y + (product125.x + sum206.y * sum206.y));
                        float3 product134 = sum207 * rsqrt(product126.y + (product126.x + sum207.y * sum207.y));
                        float3 product136 = sum209 * rsqrt(product128.y + (product128.x + sum209.y * sum209.y));
                        float3 product135 = sum208 * rsqrt(product127.y + (product127.x + sum208.y * sum208.y));
                        float3 sum210 = product130 - product129;
                        float3 sum211 = product131 - product129;
                        float3 sum212 = product133 - product129;
                        float3 sum213 = product132 - product131;
                        float3 sum214 = product134 - product133;
                        float3 sum215 = sum214 - sum210;
                        float3 sum216 = product135 - product133;
                        float3 sum217 = product136 - product135 - sum214 - (sum213 - sum210);

                        product137 = sum199 * sum199;
                        product138 = sum199 * product137 * (sum199 * (sum199 * 6.0 - 15.0) + 10.0);
                        sum218 = sum199 * (sum199 * 30.0 - 60.0) + 30.0;

                        float sum219 = product105 - value365;
                        float sum220 = sum219 - 1.0;

                        sum221 = sum199 * product129.z + (sum219 * product129.x + product129.y * sum197.x);

                        float sum222 = sum199 * product131.z + (sum219 * product131.x + product131.y * sum197.y);

                        sum223 = sum200 * product133.z + (sum219 * product133.x + product133.y * sum197.x);

                        float sum224 = sum200 * product135.z + (sum219 * product135.x + product135.y * sum197.y);

                        sum225 = sum199 * product130.z + (sum220 * product130.x + product130.y * sum197.x) - sum221;
                        sum226 = sum222 - sum221;
                        sum227 = sum199 * product132.z + (sum220 * product132.x + product132.y * sum197.y) - sum222
                            - sum225;

                        float sum228 = sum200 * product134.z + (sum220 * product134.x + product134.y * sum197.x)
                            - sum223;

                        sum229 = sum228 - sum225;
                        sum230 = sum224 - sum223 - sum226;
                        sum231 = sum200 * product136.z + (sum220 * product136.x + product136.y * sum197.y) - sum224
                            - sum228 - sum227;
                        product139 = sum219 * sum219;
                        product140 = sum219 * product139 * (sum219 * (sum219 * 6.0 - 15.0) + 10.0);
                        sum232 = sum219 * (sum219 * 30.0 - 60.0) + 30.0;
                        sum233 = product138 * (product140 * (product120 * sum217 + sum215) + sum212)
                            + (product120 * lerp(sum211, sum216, product138)
                            + (product140 * lerp(sum210, sum213, product120) + product129));
                        product141 = sum231 * product140;
                    }

                    float value368;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value368 = sum276.x + dot(float4(sum257, sum264 * product170, product171 * sum267, product171
                            * (sum272 * product170)), (sum275 * product166).xxxx);
                    }
                    else
                    {
                        value368 = dot(float4(sum225, sum227 * product120, product138 * sum229, product138
                            * (sum231 * product120)), (sum232 * product139).xxxx) + sum233.x;
                    }

                    float value369;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value369 = dot(float4(sum259, sum264 * product169, product171 * sum270, product171
                            * product172), ((sum189 * sum273 + 30.0) * product167).xxxx) + sum276.y;
                    }
                    else
                    {
                        value369 = dot(float4(sum226, sum227 * product140, product138 * sum230, product138
                            * product141), ((sum193 * sum198 + 30.0) * product119).xxxx) + sum233.y;
                    }

                    float value370;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value370 = dot(float4(sum261, product169 * sum267, product170 * sum270, product170
                            * product172), ((sum234 * sum274 + 30.0) * product168).xxxx) + sum276.z;
                    }
                    else
                    {
                        value370 = dot(float4(sum223 - sum221, sum229 * product140, product120 * sum230, product120
                            * product141), (sum218 * product137).xxxx) + sum233.z;
                    }

                    value357 += value356;
                    value358 *= g_noiseParameters0.w;
                    value359 += value356 * value368 * 1.1547005;
                    index5 += 1;
                    value360 += value356 * value369 * 1.1547005;
                    value361 += value356 * value370 * 1.1547005;
                    value356 *= g_noiseParameters0.z;
                }

                float ratio11 = value359 / value357;
                float value371;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value371 = g_asymmetryInfluence.y;
                }
                else
                {
                    value371 = ratio11;
                }

                float value372;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value372 = ratio11;
                }
                else
                {
                    value372 = g_asymmetryInfluence.y;
                }

                float ratio12 = value360 / value357;
                float value373;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value373 = g_asymmetryInfluence.y;
                }
                else
                {
                    value373 = ratio12;
                }

                float value374;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value374 = ratio12;
                }
                else
                {
                    value374 = g_asymmetryInfluence.y;
                }

                float ratio13 = value361 / value357;
                float value375;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value375 = g_asymmetryInfluence.y;
                }
                else
                {
                    value375 = ratio13;
                }

                float value376;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value376 = ratio13;
                }
                else
                {
                    value376 = g_asymmetryInfluence.y;
                }

                product173 = ratio11 * value371;
                product174 = ratio12 * value373;
                product175 = ratio13 * value375;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product173 += value377;
                    product174 += value378;
                    product175 += value379;
                }

                value380 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum163 += value372 * product173 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                sum164 += value374 * product174 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
                sum165 += value376 * product175 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
            }
            else
            {
                value380 = 1.0;

                if (DirectionModes == 0)
                {
                    product173 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product173 = -sum179;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product173 = value305.x;
                }

                if (DirectionModes == 0)
                {
                    product174 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product174 = -sum181;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product174 = value305.y;
                }

                if (DirectionModes == 0)
                {
                    product175 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product175 = -sum183;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product175 = value305.z;
                }
            }

            float product177 = value380 * blended11;
            float transformed4, sum278;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum278 = transformed4 - sum181;
                }
            }

            float2 transformed3;
            float3 value385;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum277 = transformed3.x - sum179;
                    float sum282 = transformed3.y - sum183;

                    value385 = dot(float3(sum277, sum278, sum282), float3(sum277, sum278, sum282)) < 1e-07 ? 0.0
                        : normalize(float3(sum277, sum278, sum282));
                }
            }

            uint value407, value410;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 && PositioningModes == 1
                || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value405 = value404 * 0x2c9277b5u + 0xac564b05u;
                uint value406 = (value405 ^ value405 >> (value405 >> 28u) + 4u) * 0x108ef2d9u;

                index6 = value406 ^ value406 >> 22u;

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    uint value408 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value409 = (value408 ^ value408 >> (value408 >> 28u) + 4u) * 0x108ef2d9u;

                    value410 = value409 ^ value409 >> 22u;
                }
            }
            else if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value407 = value393;
            }

            float blended10, product176, value384, blended9;
            float2 sum281;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value407 = value404;
            }
            else
            {
                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    value407 = index6;
                }

                if (DirectionModes == 4)
                {
                    float2 sum279 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value381 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum279 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum280 = sum279 * g_atlasDescHM.grid.xy - value381;
                    float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value381 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value382 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                    float value383 = floor(atlasIndirectHMSample3.x - value382 / g_atlasDescHM.grid.z);

                    blended9 = lerp((value383 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                        ((value383 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                        sum280.x);
                    blended10 = lerp((value382 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value382 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum280.y);
                    atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                        float2(blended9, blended10));
                    sum281 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                    product176 = sum281.x * -1.0;
                    value384 = rsqrt(dot(float3(-sum281.x, 1.0, sum281.y), float3(product176, 1.0, sum281.y)));
                }
            }

            float value386;
            float3 transformed5;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed5 = mul(float3(product173, product174, product175), (float3x3)g_emitterModel);
                value386 = dot(transformed5, transformed5);
            }
            else if (DirectionModes == 2)
            {
                value386 = dot(value385, value385);
            }
            else if (DirectionModes == 6)
            {
                value386 = dot(float3(-sum179, -sum181, -sum183), float3(-sum179, -sum181, -sum183));
            }

            float3 value387;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value387 = normalize(transformed5);
            }
            else if (DirectionModes == 2)
            {
                value387 = normalize(value385).zyx;
            }
            else if (DirectionModes == 6)
            {
                value387 = normalize(float3(-sum179, -sum181, -sum183)).yzx;
            }

            float value389;
            float3 value388;

            if (DirectionModes != 4)
            {
                value388 = value386 < 1e-07 ? 0.0 : value387;
                value389 = value388.x;
            }
            else
            {
                value389 = value384 * sum281.y;
            }

            float value390;

            if (DirectionModes != 4)
            {
                value390 = value388.y;
            }
            else
            {
                value390 = value384 * 1.0;
            }

            float value391;

            if (DirectionModes != 4)
            {
                value391 = value388.z;
            }
            else
            {
                value391 = value384 * product176;
            }

            float product179 = value389 * product177;
            float product180 = value390 * product177;
            float value400;

            if (DirectionModes != 6)
            {
                value400 = product180;
            }
            else
            {
                value400 = product179;
            }

            float sum283 = value400 + product178.y;
            float product181 = value391 * product177;
            float value401;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value401 = product179;
            }
            else
            {
                value401 = product181;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product181 = product179;
                }
                else
                {
                    product181 = product180;
                }
            }

            float sum284 = value401 + product178.x;
            float sum285 = product181 + product178.z;
            float dotProduct3 = dot(float3(sum284, sum283, sum285), float3(sum284, sum283, sum285));
            uint value411;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value410 = index6;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value410 = value404;
            }
            else if (PositioningModes == 0)
            {
                value411 = index6;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                value411 = value410;
                particleCurvesX6 = asfloat((value410 >> 9u) + 0x3f800000u) - 1.0;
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

            if (0.5 < g_survivability.z)
            {
                uint value412 = value411 * 0x2c9277b5u + 0xac564b05u;
                uint value413 = (value412 ^ value412 >> (value412 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value413 ^ value413 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct3 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value243, 1u, previous7);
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
                        transformed3 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).xz;
                    }

                    float3 value417 = g_continuousPosition ? (asfloat((value407 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum290 = transformed3 + value417.xz;
                    uint value418 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value419 = deadListValue1 * g_particleStride;
                    uint3 value420 = value419 + g_fieldOffsets[0].xyz;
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

                    bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value421;

                    if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value421 = g_syncVelocityAndSize ? value266 : value393;
                    }
                    else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0)
                    {
                        value421 = g_syncVelocityAndSize ? value316 : value404;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value421 = g_syncVelocityAndSize ? value298 : index6;
                    }
                    else
                    {
                        value421 = g_syncVelocityAndSize ? value393 : index6;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum286 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value414 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum286 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum287 = sum286 * g_atlasDescHM.grid.xy - value414;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value414 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value415 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value416 = floor(atlasIndirectHMSample4.x - value415 / g_atlasDescHM.grid.z);
                            float sum288 = value415 + 1.0;
                            float product182 = (value416 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product183 = (value415 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum289 = (value416 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product182, (sum289 - 0.5) * g_atlasDescHM.tex.x, sum287.x),
                                lerp(product183, (sum288 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum287.y)), 0.0, 0.0)).x;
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
                        transformed4 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).y;
                    }

                    float sum291 = transformed4 + value417.y;

                    g_particles.Store3(value420.x, uint3(asuint(sum290.x), asuint(sum291), asuint(sum290.y)));
                    g_particles.Store3(value420.z, uint3(asuint(sum284), asuint(sum283), asuint(sum285)));
                    g_particles.Store(value420.y, (value418 << 20)
                        | (uint(min(float(value418) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value422 = uint(g_behaviourFields[index8].w);
                        bool condition9 = value422 == g_fieldOffsets[1].z;
                        uint value423 = (condition8 && condition9 ? value421 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value424 = (value423 ^ value423 >> (value423 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value424 ^ value424 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value419 + value422,
                            asuint((condition9 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value425 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value426 = (value425 ^ value425 >> (value425 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value426 ^ value426 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value419 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value428 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value427 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value429 = value428.x * value428.y + value427.x;
                        uint value430 = value428.y * value429 + value428.x;
                        uint value431 = value429 * value430 + value428.y;
                        uint value432 = value430 >> 16u ^ value430;
                        uint value433 = value431 >> 16u ^ value431;
                        uint value434 = value432 * value433 + (value429 >> 16u ^ value429);
                        uint value435 = value433 * value434 + value432;
                        uint value436 = value434 >> 9u;
                        uint value437 = value435 >> 9u;
                        uint value438 = value434 * value435 + value433 >> 9u;
                        float3 value439 = g_randomAxis
                            ? float3(asfloat(value436 + 0x3f800000u) - 1.0, asfloat(value437 + 0x3f800000u) - 1.0,
                            asfloat(value438 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value440 = (value427.y ^ value427.y >> (value427.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value441 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value442 = (value440 ^ value440 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value443 = (value442 ^ value442 >> (value442 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum292 = asfloat(((value443 ^ value443 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum292);
                        uint3 value444 = f32tof16(dot(value439, value439) < 1e-07 ? 0.5 : normalize(value439) * 0.5
                            + 0.5);
                        uint2 value445 = value444.xy << uint2(17u, 6u);

                        g_particles.Store2(value419 + g_fieldOffsets[0].w,
                            uint2(((value445.y & 0x1ffc00u & 0x1fffffu) | (value445.x & 0xffe00000u))
                            + (value444.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value441.x, value441.y, sum292))));
                    }

                    float4 value446;

                    if (condition6)
                    {
                        g_particles.Store3(value419 + g_fieldOffsets[2].z, asuint(value258));

                        float product184 = float(asuint(value257) >> 24u) * g_colorModifier.x;
                        float2 product185 = float2(asuint(value257) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value446 = g_injectAlbedoColor
                            ? float4(product184 * 0.003921569, product185 * 0.003921569, float(asuint(value257) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value446 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value419 + g_fieldOffsets[3].y,
                            uint3(asuint(sum290.x), asuint(sum291), asuint(sum290.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value446 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value447 = uint4(value446 * 255.0);

                        g_particles.Store(value419 + g_fieldOffsets[2].w, (value447.w & 255u)
                            | (((value447.x << 24) | ((((value447.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value447.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value448 = f32tof16(normalize(float3(sum284, sum283, sum285)) * 0.5 + 0.5);
                        uint2 value449 = value448.xy << uint2(17u, 6u);

                        g_particles.Store(value419 + g_fieldOffsets[3].z,
                            ((value449.y & 0x1ffc00u & 0x1fffffu) | (value449.x & 0xffe00000u))
                            + (value448.z >> 5u & 1023u));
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
                    transformed3 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).xz;
                }

                float3 value453 = g_continuousPosition ? (asfloat((value407 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum297 = transformed3 + value453.xz;
                uint value454 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value455 = deadListValue1 * g_particleStride;
                uint3 value456 = value455 + g_fieldOffsets[0].xyz;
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

                bool condition10 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value457;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 0)
                {
                    value457 = g_syncVelocityAndSize ? value266 : value393;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value457 = g_syncVelocityAndSize ? value316 : value404;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value457 = g_syncVelocityAndSize ? value298 : index6;
                }
                else
                {
                    value457 = g_syncVelocityAndSize ? value393 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum293 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value450 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum293 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum294 = sum293 * g_atlasDescHM.grid.xy - value450;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value450 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value451 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value452 = floor(atlasIndirectHMSample5.x - value451 / g_atlasDescHM.grid.z);
                        float sum295 = value451 + 1.0;
                        float product186 = (value452 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product187 = (value451 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum296 = (value452 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product186, (sum296 - 0.5) * g_atlasDescHM.tex.x, sum294.x),
                            lerp(product187, (sum295 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum294.y)), 0.0, 0.0)).x;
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
                    transformed4 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).y;
                }

                float sum298 = transformed4 + value453.y;

                g_particles.Store3(value456.x, uint3(asuint(sum297.x), asuint(sum298), asuint(sum297.y)));
                g_particles.Store3(value456.z, uint3(asuint(sum284), asuint(sum283), asuint(sum285)));
                g_particles.Store(value456.y, (value454 << 20)
                    | (uint(min(float(value454) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index6 = value404;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index6 = value410;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value458 = uint(g_behaviourFields[index9].w);
                    bool condition11 = value458 == g_fieldOffsets[1].z;
                    uint value459 = (condition10 && condition11 ? value457 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value460 = (value459 ^ value459 >> (value459 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value460 ^ value460 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value455 + value458,
                        asuint((condition11 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value461 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value462 = (value461 ^ value461 >> (value461 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value462 ^ value462 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value455 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value464 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value463 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value465 = value464.x * value464.y + value463.x;
                    uint value466 = value464.y * value465 + value464.x;
                    uint value467 = value465 * value466 + value464.y;
                    uint value468 = value466 >> 16u ^ value466;
                    uint value469 = value467 >> 16u ^ value467;
                    uint value470 = value468 * value469 + (value465 >> 16u ^ value465);
                    uint value471 = value469 * value470 + value468;
                    uint value472 = value470 >> 9u;
                    uint value473 = value471 >> 9u;
                    uint value474 = value470 * value471 + value469 >> 9u;
                    float3 value475 = g_randomAxis
                        ? float3(asfloat(value472 + 0x3f800000u) - 1.0, asfloat(value473 + 0x3f800000u) - 1.0,
                        asfloat(value474 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value476 = (value463.y ^ value463.y >> (value463.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value477 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value478 = (value476 ^ value476 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value479 = (value478 ^ value478 >> (value478 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum299 = asfloat(((value479 ^ value479 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum299);
                    uint3 value480 = f32tof16(dot(value475, value475) < 1e-07 ? 0.5 : normalize(value475) * 0.5 + 0.5);
                    uint2 value481 = value480.xy << uint2(17u, 6u);

                    g_particles.Store2(value455 + g_fieldOffsets[0].w,
                        uint2(((value481.y & 0x1ffc00u & 0x1fffffu) | (value481.x & 0xffe00000u))
                        + (value480.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value477.x, value477.y, sum299))));
                }

                float4 value482;

                if (condition6)
                {
                    g_particles.Store3(value455 + g_fieldOffsets[2].z, asuint(value258));

                    float product188 = float(asuint(value257) >> 24u) * g_colorModifier.x;
                    float2 product189 = float2(asuint(value257) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value482 = g_injectAlbedoColor
                        ? float4(product188 * 0.003921569, product189 * 0.003921569, float(asuint(value257) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value482 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value455 + g_fieldOffsets[3].y,
                        uint3(asuint(sum297.x), asuint(sum298), asuint(sum297.y)));
                }

                if (g_useEmitterGradient)
                {
                    value482 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value483 = uint4(value482 * 255.0);

                    g_particles.Store(value455 + g_fieldOffsets[2].w, (value483.w & 255u)
                        | (((value483.x << 24) | ((((value483.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value483.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value484 = f32tof16(normalize(float3(sum284, sum283, sum285)) * 0.5 + 0.5);
                    uint2 value485 = value484.xy << uint2(17u, 6u);

                    g_particles.Store(value455 + g_fieldOffsets[3].z,
                        ((value485.y & 0x1ffc00u & 0x1fffffu) | (value485.x & 0xffe00000u))
                        + (value484.z >> 5u & 1023u));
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

