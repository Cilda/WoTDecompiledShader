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
float4 g_hemisphereParams0 < bool exposed = true; string groupName = "Hemisphere parameters"; string xyzName = "Center"; >;
float4 g_hemisphereParams1 < bool exposed = true; string groupName = "Hemisphere parameters"; string xyzName = "Lengths along axes"; > = float4(1.0, 1.0, 1.0, 0.0);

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
('Uniformly over hemisphere', 0);
('Uniformly inside hemisphere', 1);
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

                float3 sum = g_epicenterOffsetModifier + g_hemisphereParams0.xyz;
                float3 value18 = max(g_emitterSizeModifier * g_hemisphereParams1.xyz, 0.0);
                uint value19 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
                uint value21 = value20 ^ value20 >> 22u;
                float sum1 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
                uint value23 = value21 * 0x2c9277b5u + 0xac564b05u;
                uint value24 = (value23 ^ value23 >> (value23 >> 28u) + 4u) * 0x108ef2d9u;
                uint value25 = value24 ^ value24 >> 22u;
                float product1 = (asfloat((value25 >> 9u) + 0x3f800000u) - 1.0)
                    * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
                float value26 = sin(product1);
                float value27 = cos(product1);
                uint value140 = groupID.x << 5u;
                uint value141 = value140 + 32u;
                float sum9, sum10, sum11;
                uint value37;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value28 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value29 = value28.y * value28.z + value28.x;
                    uint value30 = value28.z * value29 + value28.y;
                    uint value31 = value29 * value30 + value28.z;
                    uint value32 = value30 >> 16u ^ value30;
                    uint value33 = value31 >> 16u ^ value31;
                    uint value34 = value32 * value33 + (value29 >> 16u ^ value29);
                    uint value35 = value33 * value34 + value32;
                    float sum3 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.0;
                    float sum4 = asfloat((value35 >> 9u) + 0x3f800000u) - 1.0;
                    float sum5 = asfloat((value34 * value35 + value33 >> 9u) + 0x3f800000u) - 1.0;
                    uint value36 = (value28.w ^ value28.w >> (value28.w >> 28u) + 4u) * 0x108ef2d9u;

                    value37 = value36 ^ value36 >> 22u;

                    uint2 value38 = (value37 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value39 = value38.x * value38.y + (value37 * 0x19660du + 0x3c6ef35fu);
                    uint value40 = value38.y * value39 + value38.x;
                    uint value41 = value39 * value40 + value38.y;
                    uint value42 = value40 >> 16u ^ value40;
                    uint value43 = value41 >> 16u ^ value41;
                    uint value44 = value42 * value43 + (value39 >> 16u ^ value39);
                    uint value45 = value43 * value44 + value42;
                    float sum6 = asfloat((value44 >> 9u) + 0x3f800000u) - 1.5;
                    float sum7 = asfloat((value45 >> 9u) + 0x3f800000u) - 1.5;
                    float sum8 = asfloat((value44 * value45 + value43 >> 9u) + 0x3f800000u) - 1.5;

                    sum9 = sum3 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum6 ? 1 : 0) + (sum6 < 0.0 ? -1 : 0))
                        + g_directionParams0.x;
                    sum10 = sum4 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum7 ? 1 : 0) + (sum7 < 0.0 ? -1 : 0))
                        + g_directionParams0.y;
                    sum11 = sum5 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum8 ? 1 : 0) + (sum8 < 0.0 ? -1 : 0))
                        + g_directionParams0.z;
                }

                float value22, product4, product5;
                uint value56;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    uint value47 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value55 = (value47 ^ value47 >> (value47 >> 28u) + 4u) * 0x108ef2d9u;

                    value56 = value55 ^ value55 >> 22u;

                    if (PositioningModes == 1)
                    {
                        value22 = sqrt(sum1);
                        product4 = (asfloat((value56 >> 9u) + 0x3f800000u) - 1.0) * 3.1415927;
                        product5 = value22 * sin(product4);
                    }
                }

                float value57;

                if (PositioningModes == 0)
                {
                    value57 = value27;
                }
                else
                {
                    value57 = value22 * cos(product4);
                }

                float sum14 = sum.z + value18.z * value57;
                float product, value58;
                float2 product2;
                uint value53, value54, value52;

                if (PositioningModes == 0)
                {
                    product = sum1 * 6.2831855;
                    product2 = value18.xy * value26;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value46 = (value25 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value48 = value46.x * value46.y + (value25 * 0x19660du + 0x3c6ef35fu);
                        uint value49 = value46.y * value48 + value46.x;
                        uint value50 = value48 * value49 + value46.y;
                        uint value51 = value49 >> 16u ^ value49;

                        value52 = value50 >> 16u ^ value50;
                        value53 = value51 * value52 + (value48 >> 16u ^ value48);
                        value54 = value52 * value53 + value51;
                    }

                    value58 = cos(product) * product2.x;
                }
                else
                {
                    value58 = value18.x * (value27 * product5);
                }

                float sum12 = sum.x + value58;
                float value59;

                if (PositioningModes == 0)
                {
                    value59 = abs(sin(product) * product2.y);
                }
                else
                {
                    value59 = value18.y * abs(value26 * product5);
                }

                float sum13 = sum.y + value59;
                float sum15, value74, sum23, sum24, sum17, sum16, value75, value76, sum26, sum22, sum25, sum27;
                float3 value64;
                uint value80, value86, value87, value85;

                if (DirectionModes >= 11)
                {
                    float3 product3 = value18 * value18;

                    sum15 = product3.x * sum12 - sum.x;
                    sum16 = product3.y * sum13 - sum.y;
                    sum17 = product3.z * sum14 - sum.z;

                    if (DirectionModes == 12)
                    {
                        float sum2 = 0.0 - 1.0;
                        float3 value60 = dot(float3(sum15, sum17, sum16), float3(sum15, sum17, sum16)) < 1e-07 ? 0.0
                            : normalize(float3(sum15, sum17, sum16));
                        float sum18 = value60.x - value60.z * 0.0;
                        float sum19 = value60.z * 0.0 - value60.y;
                        float2 value61 = dot(float2(sum18, sum19), float2(sum18, sum19)) < 1e-07 ? 0.0
                            : normalize(float2(sum18, sum19));
                        bool condition1 = value60.z >= 0.1;
                        float dotProduct = dot(value60.xzy, float3(sum12, sum13, sum14));
                        float2 product6 = value60.yz * value61.y;
                        float sum20 = value61.x * value60.x - product6.x;
                        float value62 = sum20 < 0.0001 ? 0.0 : rcp(sum20);
                        float product7 = value62
                            * (value61.y * -dotProduct - value60.x * -dot(value61.yx, float2(sum12, sum14)));
                        float product8 = value62 * product6.y;
                        float value63 = value60.x < 0.0001 ? 0.0 : rcp(value60.x);
                        float sum21 = value60.y * product7 - dotProduct;

                        value64 = condition1 ? normalize(float3(-(value63 * -(value60.y * product8 + value60.z))
                            - value63 * sum21, sum2, product7 - product8)) : 0.0;
                    }
                }
                else
                {
                    if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                    {
                        uint2 value66 = (value56 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value65 = value56 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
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
                        value74 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value74 = sum22;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value75 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value75 = sum24;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value76 = asfloat((value53 * value54 + value52 >> 9u) + 0x3f800000u) - 1.0;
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

                float sum28, sum31, value88, sum33, sum32, sum29, sum30;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value25 = value56;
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
                            * float((0.0 < sum22 ? 1 : 0) + (sum22 < 0.0 ? -1 : 0)) + sum9;
                        sum29 = value75 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum24 ? 1 : 0) + (sum24 < 0.0 ? -1 : 0)) + sum10;
                        sum30 = value76 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum26 ? 1 : 0) + (sum26 < 0.0 ? -1 : 0)) + sum11;

                        if (DirectionModes == 1)
                        {
                            sum31 = sum12 - sum28;
                            sum32 = sum13 - sum29;
                            sum33 = sum14 - sum30;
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
                    value88 = dot(float3(sum15, sum16, sum17), float3(sum15, sum16, sum17));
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
                    value89 = normalize(float3(sum15, sum16, sum17));
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    value64 = value88 < 1e-07 ? 0.0 : value89;
                }

                float product81, value139, product79, product80;

                if (g_asymmetryEnabled)
                {
                    float value136, value137, value138;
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
                            uint value98 = value37 * 0x2c9277b5u + 0xac564b05u;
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

                    float product9 = g_noiseParameters1.x * (asfloat((value113 >> 9u) + 0x3f800000u) - 1.0);
                    float sum34 = g_noiseParameters1.x * (asfloat((value97 >> 9u) + 0x3f800000u) - 1.0) + sum13;
                    float product10 = g_noiseParameters1.x * (asfloat((value96 >> 9u) + 0x3f800000u) - 1.0);
                    float value114;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value114 = product9;
                    }
                    else
                    {
                        value114 = product10;
                        product10 = product9;
                    }

                    float sum35 = value114 + sum12;
                    float sum36 = product10 + sum14;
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
                        float product11 = sum35 * value120;
                        float product12 = sum34 * value120;
                        float product13 = sum36 * value120;
                        float product14 = sum35 * value120;
                        float product15 = sum34 * value120;
                        float product16 = sum36 * value120;
                        float sum38, sum42, product43, product26, sum47, sum79, product47, sum119, product74,
                            product76, sum122, product78, sum74, sum75, sum106, sum108, sum110, sum76, sum78, sum113,
                            sum116, sum83, sum80, sum121, product25, product73, product45, product46, sum81, product72,
                            product75, sum124, product44, sum67, product77, sum123, sum70, sum72;
                        float3 sum82, sum125;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            float value121 = floor(product11);
                            float value122 = floor(product12);
                            float value123 = floor(product13);
                            float sum37 = product14 - value121;

                            sum38 = product15 - value122;
                            sum83 = product16 - value123;

                            float sum84 = sum83 - 1.0;
                            float sum85 = value121 - floor(value121 * 0.014492754) * 69.0;
                            float sum86 = value122 - floor(value122 * 0.014492754) * 69.0;
                            float sum87 = value123 - floor(value123 * 0.014492754) * 69.0;
                            float sum88 = sum85 + 50.0;
                            float sum89 = sum86 + 161.0;
                            float sum90 = (67.5 >= sum85 ? 1.0 : 0.0) * (sum85 + 1.0) + 50.0;
                            float sum91 = (67.5 >= sum86 ? 1.0 : 0.0) * (sum86 + 1.0) + 161.0;
                            float product48 = sum88 * sum88;
                            float product49 = sum89 * sum89;
                            float product50 = sum90 * sum90;
                            float product51 = sum91 * sum91;
                            float product52 = product49 * product48;
                            float product53 = product49 * product50;
                            float product54 = product51 * product48;
                            float product55 = product51 * product50;
                            float3 ratio2 = rcp(sum87 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio3 = rcp((67.5 >= sum87 ? 1.0 : 0.0) * (sum87 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum92 = frac(ratio2 * product52) - 0.49999;
                            float3 sum93 = frac(ratio2 * product53) - 0.49999;
                            float3 sum94 = frac(ratio2 * product54) - 0.49999;
                            float3 sum95 = frac(ratio2 * product55) - 0.49999;
                            float3 sum96 = frac(ratio3 * product52) - 0.49999;
                            float3 sum97 = frac(ratio3 * product53) - 0.49999;
                            float3 sum98 = frac(ratio3 * product54) - 0.49999;
                            float3 sum99 = frac(ratio3 * product55) - 0.49999;
                            float2 product56 = sum92.xz * sum92.xz;
                            float2 product57 = sum93.xz * sum93.xz;
                            float2 product58 = sum94.xz * sum94.xz;
                            float2 product59 = sum95.xz * sum95.xz;
                            float2 product60 = sum96.xz * sum96.xz;
                            float2 product61 = sum97.xz * sum97.xz;
                            float2 product62 = sum98.xz * sum98.xz;
                            float2 product63 = sum99.xz * sum99.xz;
                            float3 product64 = sum92 * rsqrt(product56.y + (product56.x + sum92.y * sum92.y));
                            float3 product65 = sum93 * rsqrt(product57.y + (product57.x + sum93.y * sum93.y));
                            float3 product67 = sum95 * rsqrt(product59.y + (product59.x + sum95.y * sum95.y));
                            float3 product66 = sum94 * rsqrt(product58.y + (product58.x + sum94.y * sum94.y));
                            float3 product68 = sum96 * rsqrt(product60.y + (product60.x + sum96.y * sum96.y));
                            float3 product69 = sum97 * rsqrt(product61.y + (product61.x + sum97.y * sum97.y));
                            float3 product71 = sum99 * rsqrt(product63.y + (product63.x + sum99.y * sum99.y));
                            float3 product70 = sum98 * rsqrt(product62.y + (product62.x + sum98.y * sum98.y));
                            float sum100 = sum37 - 1.0;
                            float2 sum101 = sum38 + float2(0.0, -1.0);
                            float sum102 = sum83 * product64.z + (sum37 * product64.x + product64.y * sum101.x);
                            float sum103 = sum83 * product66.z + (sum37 * product66.x + product66.y * sum101.y);
                            float sum104 = sum84 * product68.z + (sum37 * product68.x + product68.y * sum101.x);
                            float sum105 = sum84 * product70.z + (sum37 * product70.x + product70.y * sum101.y);

                            sum106 = sum83 * product65.z + (sum100 * product65.x + product65.y * sum101.x) - sum102;

                            float3 sum107 = product65 - product64;

                            sum108 = sum103 - sum102;

                            float3 sum109 = product66 - product64;

                            sum110 = sum104 - sum102;

                            float3 sum111 = product68 - product64;
                            float3 sum112 = product67 - product66;

                            sum113 = sum83 * product67.z + (sum100 * product67.x + product67.y * sum101.y) - sum103
                                - sum106;

                            float3 sum114 = product69 - product68;
                            float sum115 = sum84 * product69.z + (sum100 * product69.x + product69.y * sum101.x)
                                - sum104;

                            sum116 = sum115 - sum106;

                            float3 sum117 = sum114 - sum107;
                            float3 sum118 = product70 - product68;

                            sum119 = sum105 - sum104 - sum108;

                            float3 sum120 = product71 - product70 - sum114 - (sum112 - sum107);

                            sum121 = sum84 * product71.z + (sum100 * product71.x + product71.y * sum101.y) - sum105
                                - sum115 - sum113;
                            product72 = sum37 * sum37;
                            product73 = sum38 * sum38;
                            product74 = sum83 * sum83;
                            product75 = sum37 * product72 * (sum37 * (sum37 * 6.0 - 15.0) + 10.0);
                            product76 = sum38 * product73 * (sum38 * (sum38 * 6.0 - 15.0) + 10.0);
                            product77 = sum83 * product74 * (sum83 * (sum83 * 6.0 - 15.0) + 10.0);
                            sum122 = sum38 * 30.0 - 60.0;
                            sum123 = sum83 * 30.0 - 60.0;
                            sum124 = sum37 * (sum37 * 30.0 - 60.0) + 30.0;
                            sum125 = product77 * (product75 * (product76 * sum120 + sum117) + sum111)
                                + (product76 * lerp(sum109, sum118, product77)
                                + (product75 * lerp(sum107, sum112, product76) + product64));
                            product78 = sum121 * product75;
                        }
                        else
                        {
                            float value124 = floor(product14);
                            float sum39 = value124 - floor(value124 * 0.014492754) * 69.0;
                            float sum40 = sum39 + 50.0;
                            float sum41 = (67.5 >= sum39 ? 1.0 : 0.0) * (sum39 + 1.0) + 50.0;
                            float product17 = sum40 * sum40;
                            float product18 = sum41 * sum41;
                            float value125 = floor(product15);

                            sum42 = product12 - value125;

                            float sum43 = value125 - floor(value125 * 0.014492754) * 69.0;
                            float sum44 = sum43 + 161.0;
                            float sum45 = (67.5 >= sum43 ? 1.0 : 0.0) * (sum43 + 1.0) + 161.0;
                            float product19 = sum44 * sum44;
                            float product20 = sum45 * sum45;
                            float product21 = product19 * product17;
                            float product22 = product19 * product18;
                            float product23 = product20 * product17;
                            float product24 = product20 * product18;
                            float2 sum46 = sum42 + float2(0.0, -1.0);

                            product25 = sum42 * sum42;
                            product26 = sum42 * product25 * (sum42 * (sum42 * 6.0 - 15.0) + 10.0);
                            sum47 = sum42 * 30.0 - 60.0;

                            float value126 = floor(product16);
                            float sum48 = product13 - value126;
                            float sum49 = sum48 - 1.0;
                            float sum50 = value126 - floor(value126 * 0.014492754) * 69.0;
                            float3 ratio = rcp(sum50 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio1 = rcp((67.5 >= sum50 ? 1.0 : 0.0) * (sum50 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum51 = frac(ratio * product21) - 0.49999;
                            float3 sum52 = frac(ratio * product22) - 0.49999;
                            float3 sum53 = frac(ratio * product23) - 0.49999;
                            float3 sum54 = frac(ratio * product24) - 0.49999;
                            float3 sum55 = frac(ratio1 * product21) - 0.49999;
                            float3 sum56 = frac(ratio1 * product22) - 0.49999;
                            float3 sum57 = frac(ratio1 * product23) - 0.49999;
                            float3 sum58 = frac(ratio1 * product24) - 0.49999;
                            float2 product27 = sum51.xz * sum51.xz;
                            float2 product28 = sum52.xz * sum52.xz;
                            float2 product29 = sum53.xz * sum53.xz;
                            float2 product30 = sum54.xz * sum54.xz;
                            float2 product31 = sum55.xz * sum55.xz;
                            float2 product32 = sum56.xz * sum56.xz;
                            float2 product33 = sum57.xz * sum57.xz;
                            float2 product34 = sum58.xz * sum58.xz;
                            float3 product35 = sum51 * rsqrt(product27.y + (product27.x + sum51.y * sum51.y));
                            float3 product36 = sum52 * rsqrt(product28.y + (product28.x + sum52.y * sum52.y));
                            float3 product38 = sum54 * rsqrt(product30.y + (product30.x + sum54.y * sum54.y));
                            float3 product37 = sum53 * rsqrt(product29.y + (product29.x + sum53.y * sum53.y));
                            float3 product39 = sum55 * rsqrt(product31.y + (product31.x + sum55.y * sum55.y));
                            float3 product40 = sum56 * rsqrt(product32.y + (product32.x + sum56.y * sum56.y));
                            float3 product42 = sum58 * rsqrt(product34.y + (product34.x + sum58.y * sum58.y));
                            float3 product41 = sum57 * rsqrt(product33.y + (product33.x + sum57.y * sum57.y));
                            float3 sum59 = product36 - product35;
                            float3 sum60 = product37 - product35;
                            float3 sum61 = product39 - product35;
                            float3 sum62 = product38 - product37;
                            float3 sum63 = product40 - product39;
                            float3 sum64 = sum63 - sum59;
                            float3 sum65 = product41 - product39;
                            float3 sum66 = product42 - product41 - sum63 - (sum62 - sum59);

                            product43 = sum48 * sum48;
                            product44 = sum48 * product43 * (sum48 * (sum48 * 6.0 - 15.0) + 10.0);
                            sum67 = sum48 * (sum48 * 30.0 - 60.0) + 30.0;

                            float sum68 = product11 - value124;
                            float sum69 = sum68 - 1.0;

                            sum70 = sum48 * product35.z + (sum68 * product35.x + product35.y * sum46.x);

                            float sum71 = sum48 * product37.z + (sum68 * product37.x + product37.y * sum46.y);

                            sum72 = sum49 * product39.z + (sum68 * product39.x + product39.y * sum46.x);

                            float sum73 = sum49 * product41.z + (sum68 * product41.x + product41.y * sum46.y);

                            sum74 = sum48 * product36.z + (sum69 * product36.x + product36.y * sum46.x) - sum70;
                            sum75 = sum71 - sum70;
                            sum76 = sum48 * product38.z + (sum69 * product38.x + product38.y * sum46.y) - sum71 - sum74;

                            float sum77 = sum49 * product40.z + (sum69 * product40.x + product40.y * sum46.x) - sum72;

                            sum78 = sum77 - sum74;
                            sum79 = sum73 - sum72 - sum75;
                            sum80 = sum49 * product42.z + (sum69 * product42.x + product42.y * sum46.y) - sum73 - sum77
                                - sum76;
                            product45 = sum68 * sum68;
                            product46 = sum68 * product45 * (sum68 * (sum68 * 6.0 - 15.0) + 10.0);
                            sum81 = sum68 * (sum68 * 30.0 - 60.0) + 30.0;
                            sum82 = product44 * (product46 * (product26 * sum66 + sum64) + sum61)
                                + (product26 * lerp(sum60, sum65, product44)
                                + (product46 * lerp(sum59, sum62, product26) + product35));
                            product47 = sum80 * product46;
                        }

                        float value127;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value127 = dot(float4(sum106, sum113 * product76, product77 * sum116, product77
                                * (sum121 * product76)), (product72 * sum124).xxxx) + sum125.x;
                        }
                        else
                        {
                            value127 = sum82.x + dot(float4(sum74, sum76 * product26, product44 * sum78, product44
                                * (sum80 * product26)), (sum81 * product45).xxxx);
                        }

                        float value128;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value128 = dot(float4(sum108, product75 * sum113, product77 * sum119, product77
                                * product78), (product73 * (sum38 * sum122 + 30.0)).xxxx) + sum125.y;
                        }
                        else
                        {
                            value128 = dot(float4(sum75, sum76 * product46, product44 * sum79, product44 * product47),
                                ((sum42 * sum47 + 30.0) * product25).xxxx) + sum82.y;
                        }

                        float value129;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value129 = dot(float4(sum110, product75 * sum116, product76 * sum119, product76
                                * product78), (product74 * (sum83 * sum123 + 30.0)).xxxx) + sum125.z;
                        }
                        else
                        {
                            value129 = dot(float4(sum72 - sum70, product46 * sum78, product26 * sum79, product26
                                * product47), (sum67 * product43).xxxx) + sum82.z;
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

                    product79 = ratio4 * value130;
                    product80 = ratio5 * value132;
                    product81 = ratio6 * value134;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product79 += value136;
                        product80 += value137;
                        product81 += value138;
                    }

                    value139 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum12 += value131 * product79 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                    sum14 += value135 * product81 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                    sum13 += value133 * product80 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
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
                        product79 = -sum28;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product79 = value64.x;
                    }

                    if (DirectionModes == 0)
                    {
                        product80 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product80 = -sum29;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product80 = value64.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product81 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product81 = -sum30;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product81 = value64.z;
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
                float2 product83;
                float3 direction2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction2 = normalize(sum126.zxy);
                    product83 = direction.xz * direction2.xz;
                    value144 = direction2.y;
                }
                else
                {
                    value144 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product82 = direction * direction2.yzx;
                float sum127 = direction.y * value144 - product82.z;
                float value145;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value145 = product83.x;
                }
                else
                {
                    value145 = product82.x;
                }

                float sum129 = value145 - product82.y;
                float dotProduct1 = dot(float4(sum12, sum13, sum14, 1.0),
                    float4(direction2.z, sum127, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct3 = dot(float4(sum12, sum13, sum14, 1.0),
                    float4(value144, sum129, direction.z, asfloat(sensorDataStaticXy.x)));
                float dotProduct4, dotProduct5, dotProduct6, dotProduct2;
                float3 value146;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum128 = product83.y - product82.x;
                    float sum130, sum132;

                    if (DirectionModes == 2)
                    {
                        sum130 = dotProduct1 - sum28;
                        sum132 = dotProduct3 - sum30;
                    }

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct2 = dot(float4(sum12, sum13, sum14, 1.0),
                            float4(direction2.x, sum128, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum131 = dotProduct2 - sum29;

                            value146 = dot(float3(sum130, sum131, sum132), float3(sum130, sum131, sum132)) < 1e-07
                                ? 0.0 : normalize(float3(sum130, sum131, sum132));
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        dotProduct4 = dot(float3(product79, product80, product81),
                            float3(direction2.z, sum127, direction.x));
                        dotProduct5 = dot(float3(product79, product80, product81),
                            float3(direction2.x, sum128, direction.y));
                        dotProduct6 = dot(float3(product79, product80, product81),
                            float3(direction2.y, sum129, direction.z));
                    }
                }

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
                    float product84, atlasTilesHMX;
                    float2 sum138, blended2;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended, blended1));

                        sum138 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product84 = sum138.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended2 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product84, 1.0, sum138.y));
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
                        float value151 = rsqrt(dot(float3(-sum138.x, 1.0, sum138.y), float3(product84, 1.0, sum138.y)));

                        dotProduct4 = value151 * product84;
                        dotProduct5 = value151 * 1.0;
                        dotProduct6 = value151 * sum138.y;
                    }
                }

                float value169, value152, value166, value167, value168;
                uint value161;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value140 + 48u);

                    value152 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value153 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value154 = (value153 ^ value153 >> (value153 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value155 = value154 ^ value154 >> 22u;
                    float particleCurvesX = asfloat((value155 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value152 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product85 = value139 * blended3;
                    uint value156 = (g_syncVelocityAndInertia ? value25 : value155) * 0x2c9277b5u + 0xac564b05u;
                    uint value157 = (value156 ^ value156 >> (value156 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value158 = value157 >> 22u;
                    uint value159 = value155 * 0x2c9277b5u + 0xac564b05u;
                    uint value160 = (value159 ^ value159 >> (value159 >> 28u) + 4u) * 0x108ef2d9u;

                    value161 = value160 ^ value160 >> 22u;

                    float3 product86 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value157 ^ value158) >> 9u) + 0x3f800000u) - 1.0));

                    if (DirectionModes == 2)
                    {
                        dotProduct4 = value146.x;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct4 = direction3.x;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct4 = -sum28;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct5 = value146.y;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct5 = direction3.y;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct5 = -sum29;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct6 = value146.z;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct6 = direction3.z;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct6 = -sum30;
                    }

                    if (g_continuousPosition)
                    {
                        uint value162 = value161 * 0x2c9277b5u + 0xac564b05u;
                        uint value163 = (value162 ^ value162 >> (value162 >> 28u) + 4u) * 0x108ef2d9u;

                        value161 = value163 ^ value163 >> 22u;

                        float sum139 = asfloat((value161 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product87 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum139;

                        dotProduct1 += product87.x;
                        dotProduct3 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum139;
                        dotProduct2 += product87.y;
                    }

                    value166 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    value169 = dotProduct6 * product85 + product86.z;
                    value167 = dotProduct4 * product85 + product86.x;
                    value168 = dotProduct5 * product85 + product86.y;
                }
                else
                {
                    uint value164 = value25 * 0x2c9277b5u + 0xac564b05u;
                    uint value165 = (value164 ^ value164 >> (value164 >> 28u) + 4u) * 0x108ef2d9u;

                    value161 = value165 ^ value165 >> 22u;

                    float particleCurvesX1 = asfloat((value161 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product88 = value139 * blended4;

                    if (DirectionModes == 2)
                    {
                        dotProduct4 = value146.x;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct4 = direction3.x;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct4 = -sum28;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct5 = value146.y;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct5 = direction3.y;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct5 = -sum29;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct6 = value146.z;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct6 = direction3.z;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct6 = -sum30;
                    }

                    value166 = 1.0;
                    value169 = product88 * dotProduct6;
                    value152 = g_normalizedEmitterAge;
                    value167 = product88 * dotProduct4;
                    value168 = product88 * dotProduct5;
                }

                uint value170 = value161 * 0x2c9277b5u + 0xac564b05u;
                uint value171 = (value170 ^ value170 >> (value170 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value171 ^ value171 >> 22u;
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
                        float3(value152 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct7 = dot(float3(value167, value168, value169), float3(value167, value168, value169));

                if (0.5 < g_survivability.z)
                {
                    uint value172 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value173 = (value172 ^ value172 >> (value172 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value173 ^ value173 >> 22u;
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
                        uint value174 = uint(min(blended5, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value175 = deadListValue * g_particleStride;
                        uint3 value176 = value175 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value176.x,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        g_particles.Store3(value176.z, uint3(asuint(value167), asuint(value168), asuint(value169)));
                        g_particles.Store(value176.y, (value174 << 20)
                            | (uint(min(float(value174) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value166 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value152 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition2 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value177 = g_syncVelocityAndSize ? value25 : value161;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value178 = uint(g_behaviourFields[index3].w);
                            bool condition3 = value178 == g_fieldOffsets[1].z;
                            uint value179 = (condition2 && condition3 ? value177 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value180 = (value179 ^ value179 >> (value179 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value180 ^ value180 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value175 + value178,
                                asuint((condition3 ? value166 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value181 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value182 = (value181 ^ value181 >> (value181 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value182 ^ value182 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value184 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value183 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value185 = value184.x * value184.y + value183.x;
                            uint value186 = value184.y * value185 + value184.x;
                            uint value187 = value185 * value186 + value184.y;
                            uint value188 = value186 >> 16u ^ value186;
                            uint value189 = value187 >> 16u ^ value187;
                            uint value190 = value188 * value189 + (value185 >> 16u ^ value185);
                            uint value191 = value189 * value190 + value188;
                            uint value192 = value190 >> 9u;
                            uint value193 = value191 >> 9u;
                            uint value194 = value190 * value191 + value189 >> 9u;
                            float3 value195 = g_randomAxis
                                ? float3(asfloat(value192 + 0x3f800000u) - 1.0, asfloat(value193 + 0x3f800000u) - 1.0,
                                asfloat(value194 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value196 = (value183.y ^ value183.y >> (value183.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value197 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value198 = (value196 ^ value196 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value199 = (value198 ^ value198 >> (value198 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum140 = asfloat(((value199 ^ value199 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended7 = lerp(g_fromAngleModifier, g_toAngleModifier, sum140);
                            uint3 value200 = f32tof16(dot(value195, value195) < 1e-07 ? 0.5 : normalize(value195) * 0.5
                                + 0.5);
                            uint2 value201 = value200.xy << uint2(17u, 6u);

                            g_particles.Store2(value175 + g_fieldOffsets[0].w,
                                uint2(((value201.y & 0x1ffc00u & 0x1fffffu) | (value201.x & 0xffe00000u))
                                + (value200.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended7 : lerp(value197.x, value197.y, sum140))));
                        }

                        float4 value202;

                        if (condition)
                        {
                            g_particles.Store3(value175 + g_fieldOffsets[2].z, asuint(value17));

                            float product89 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product90 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value202 = g_injectAlbedoColor
                                ? float4(product89 * 0.003921569, product90 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value202 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value175 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value202 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value152, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value203 = uint4(value202 * 255.0);

                            g_particles.Store(value175 + g_fieldOffsets[2].w, (value203.w & 255u)
                                | (((value203.x << 24) | ((((value203.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value203.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value204 = f32tof16(normalize(float3(value167, value168, value169)) * 0.5 + 0.5);
                            uint2 value205 = value204.xy << uint2(17u, 6u);

                            g_particles.Store(value175 + g_fieldOffsets[3].z,
                                ((value205.y & 0x1ffc00u & 0x1fffffu) | (value205.x & 0xffe00000u))
                                + (value204.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value206 = uint(min(blended5, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value207 = deadListValue * g_particleStride;
                    uint3 value208 = value207 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value208.x,
                        uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    g_particles.Store3(value208.z, uint3(asuint(value167), asuint(value168), asuint(value169)));
                    g_particles.Store(value208.y, (value206 << 20)
                        | (uint(min(float(value206) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value166 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value152 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value209 = g_syncVelocityAndSize ? value25 : value161;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value210 = uint(g_behaviourFields[index4].w);
                        bool condition5 = value210 == g_fieldOffsets[1].z;
                        uint value211 = (condition4 && condition5 ? value209 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value212 = (value211 ^ value211 >> (value211 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value212 ^ value212 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value207 + value210,
                            asuint((condition5 ? value166 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value213 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value214 = (value213 ^ value213 >> (value213 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value214 ^ value214 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value216 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value215 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value217 = value216.x * value216.y + value215.x;
                        uint value218 = value216.y * value217 + value216.x;
                        uint value219 = value217 * value218 + value216.y;
                        uint value220 = value218 >> 16u ^ value218;
                        uint value221 = value219 >> 16u ^ value219;
                        uint value222 = value220 * value221 + (value217 >> 16u ^ value217);
                        uint value223 = value221 * value222 + value220;
                        uint value224 = value222 >> 9u;
                        uint value225 = value223 >> 9u;
                        uint value226 = value222 * value223 + value221 >> 9u;
                        float3 value227 = g_randomAxis
                            ? float3(asfloat(value224 + 0x3f800000u) - 1.0, asfloat(value225 + 0x3f800000u) - 1.0,
                            asfloat(value226 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value228 = (value215.y ^ value215.y >> (value215.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value229 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value230 = (value228 ^ value228 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value231 = (value230 ^ value230 >> (value230 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum141 = asfloat(((value231 ^ value231 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum141);
                        uint3 value232 = f32tof16(dot(value227, value227) < 1e-07 ? 0.5 : normalize(value227) * 0.5
                            + 0.5);
                        uint2 value233 = value232.xy << uint2(17u, 6u);

                        g_particles.Store2(value207 + g_fieldOffsets[0].w,
                            uint2(((value233.y & 0x1ffc00u & 0x1fffffu) | (value233.x & 0xffe00000u))
                            + (value232.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended8 : lerp(value229.x, value229.y, sum141))));
                    }

                    float4 value234;

                    if (condition)
                    {
                        g_particles.Store3(value207 + g_fieldOffsets[2].z, asuint(value17));

                        float product91 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product92 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value234 = g_injectAlbedoColor
                            ? float4(product91 * 0.003921569, product92 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value234 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value207 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value234 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value152, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value235 = uint4(value234 * 255.0);

                        g_particles.Store(value207 + g_fieldOffsets[2].w, (value235.w & 255u)
                            | (((value235.x << 24) | ((((value235.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value235.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value236 = f32tof16(normalize(float3(value167, value168, value169)) * 0.5 + 0.5);
                        uint2 value237 = value236.xy << uint2(17u, 6u);

                        g_particles.Store(value207 + g_fieldOffsets[3].z,
                            ((value237.y & 0x1ffc00u & 0x1fffffu) | (value237.x & 0xffe00000u))
                            + (value236.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value238 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value239 = (value238 ^ value238 >> (value238 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value239 ^ value239 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value240 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value240, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value240, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value241 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value243 = (value241 ^ value241 >> (value241 >> 28u) + 4u) * 0x108ef2d9u;
                uint value244 = ((value243 ^ value243 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value245 = (value244 ^ value244 >> (value244 >> 28u) + 4u) * 0x108ef2d9u;
                uint value246 = value245 ^ value245 >> 22u;
                bool condition6 = g_fieldOffsets[2].z != 0u;
                float value254;
                float3 value255;

                if (condition6)
                {
                    uint value247 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value248 = uint(float(uint(g_particleTime)) * 10024.0 + float(value246)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value249 = (value248 ^ value248 >> (value248 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value250 = value249 >> 22u;
                    uint value251 = uint(float(value247)
                        * (asfloat(((value249 ^ value250) >> 9u) + 0x3f800000u) - 1.0));
                    uint value252 = value246 * 0x2c9277b5u + 0xac564b05u;
                    uint value253 = (value252 ^ value252 >> (value252 >> 28u) + 4u) * 0x108ef2d9u;

                    value246 = value253 ^ value253 >> 22u;
                    value254 = g_meshSamplesStatic[value251].normal.w;
                    value255 = mul(float4(g_meshSamplesStatic[value251].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value254 = 0.0;
                    value255 = 0.0;
                }

                float3 sum142 = g_epicenterOffsetModifier + g_hemisphereParams0.xyz;
                float3 value256 = max(g_emitterSizeModifier * g_hemisphereParams1.xyz, 0.0);
                uint value257 = value246 * 0x2c9277b5u + 0xac564b05u;
                uint value258 = (value257 ^ value257 >> (value257 >> 28u) + 4u) * 0x108ef2d9u;
                uint value259 = value258 ^ value258 >> 22u;
                float sum143 = asfloat((value259 >> 9u) + 0x3f800000u) - 1.0;
                uint value261 = value259 * 0x2c9277b5u + 0xac564b05u;
                uint value262 = (value261 ^ value261 >> (value261 >> 28u) + 4u) * 0x108ef2d9u;
                uint value263 = value262 ^ value262 >> 22u;
                float product94 = (asfloat((value263 >> 9u) + 0x3f800000u) - 1.0)
                    * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
                float value264 = sin(product94);
                float value265 = cos(product94);
                uint value378 = groupID.x << 5u;
                uint value379 = value378 + 32u;
                float sum151, sum152, sum153;
                uint value275;
                uint3 value242;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value242 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value266 = value242.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value267 = value266.y * value266.z + value266.x;
                    uint value268 = value266.z * value267 + value266.y;
                    uint value269 = value267 * value268 + value266.z;
                    uint value270 = value268 >> 16u ^ value268;
                    uint value271 = value269 >> 16u ^ value269;
                    uint value272 = value270 * value271 + (value267 >> 16u ^ value267);
                    uint value273 = value271 * value272 + value270;
                    float sum145 = asfloat((value272 >> 9u) + 0x3f800000u) - 1.0;
                    float sum146 = asfloat((value273 >> 9u) + 0x3f800000u) - 1.0;
                    float sum147 = asfloat((value272 * value273 + value271 >> 9u) + 0x3f800000u) - 1.0;
                    uint value274 = (value266.w ^ value266.w >> (value266.w >> 28u) + 4u) * 0x108ef2d9u;

                    value275 = value274 ^ value274 >> 22u;

                    uint2 value276 = (value275 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value277 = value276.x * value276.y + (value275 * 0x19660du + 0x3c6ef35fu);
                    uint value278 = value276.y * value277 + value276.x;
                    uint value279 = value277 * value278 + value276.y;
                    uint value280 = value278 >> 16u ^ value278;
                    uint value281 = value279 >> 16u ^ value279;
                    uint value282 = value280 * value281 + (value277 >> 16u ^ value277);
                    uint value283 = value281 * value282 + value280;
                    float sum148 = asfloat((value282 >> 9u) + 0x3f800000u) - 1.5;
                    float sum149 = asfloat((value283 >> 9u) + 0x3f800000u) - 1.5;
                    float sum150 = asfloat((value282 * value283 + value281 >> 9u) + 0x3f800000u) - 1.5;

                    sum151 = sum145 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum148 ? 1 : 0) + (sum148 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum152 = sum146 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum149 ? 1 : 0) + (sum149 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum153 = sum147 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum150 ? 1 : 0) + (sum150 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float value260, product97, product98;
                uint value294;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6 || PositioningModes == 1)
                {
                    uint value285 = value263 * 0x2c9277b5u + 0xac564b05u;
                    uint value293 = (value285 ^ value285 >> (value285 >> 28u) + 4u) * 0x108ef2d9u;

                    value294 = value293 ^ value293 >> 22u;

                    if (PositioningModes == 1)
                    {
                        value260 = sqrt(sum143);
                        product97 = (asfloat((value294 >> 9u) + 0x3f800000u) - 1.0) * 3.1415927;
                        product98 = value260 * sin(product97);
                    }
                }

                float value295;

                if (PositioningModes == 0)
                {
                    value295 = value265;
                }
                else
                {
                    value295 = value260 * cos(product97);
                }

                float sum156 = sum142.z + value256.z * value295;
                float product93, value296;
                float2 product95;
                uint value291, value292, value290;

                if (PositioningModes == 0)
                {
                    product93 = sum143 * 6.2831855;
                    product95 = value256.xy * value264;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        uint2 value284 = (value263 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value286 = value284.x * value284.y + (value263 * 0x19660du + 0x3c6ef35fu);
                        uint value287 = value284.y * value286 + value284.x;
                        uint value288 = value286 * value287 + value284.y;
                        uint value289 = value287 >> 16u ^ value287;

                        value290 = value288 >> 16u ^ value288;
                        value291 = value289 * value290 + (value286 >> 16u ^ value286);
                        value292 = value290 * value291 + value289;
                    }

                    value296 = cos(product93) * product95.x;
                }
                else
                {
                    value296 = value256.x * (value265 * product98);
                }

                float sum154 = sum142.x + value296;
                float value297;

                if (PositioningModes == 0)
                {
                    value297 = abs(sin(product93) * product95.y);
                }
                else
                {
                    value297 = value256.y * abs(value264 * product98);
                }

                float sum155 = sum142.y + value297;
                float sum157, value312, sum165, sum164, sum159, sum158, value313, value314, sum166, sum168, sum167,
                    sum169;
                float3 value302;
                uint value318, value324, value325, value323;

                if (DirectionModes >= 11)
                {
                    float3 product96 = value256 * value256;

                    sum157 = product96.x * sum154 - sum142.x;
                    sum158 = product96.y * sum155 - sum142.y;
                    sum159 = product96.z * sum156 - sum142.z;

                    if (DirectionModes == 12)
                    {
                        float sum144 = 0.0 - 1.0;
                        float3 value298 = dot(float3(sum157, sum159, sum158), float3(sum157, sum159, sum158)) < 1e-07
                            ? 0.0 : normalize(float3(sum157, sum159, sum158));
                        float sum160 = value298.x - value298.z * 0.0;
                        float sum161 = value298.z * 0.0 - value298.y;
                        float2 value299 = dot(float2(sum160, sum161), float2(sum160, sum161)) < 1e-07 ? 0.0
                            : normalize(float2(sum160, sum161));
                        bool condition7 = value298.z >= 0.1;
                        float dotProduct8 = dot(value298.xzy, float3(sum154, sum155, sum156));
                        float2 product99 = value298.yz * value299.y;
                        float sum162 = value299.x * value298.x - product99.x;
                        float value300 = sum162 < 0.0001 ? 0.0 : rcp(sum162);
                        float product100 = value300
                            * (value299.y * -dotProduct8 - value298.x * -dot(value299.yx, float2(sum154, sum156)));
                        float product101 = value300 * product99.y;
                        float value301 = value298.x < 0.0001 ? 0.0 : rcp(value298.x);
                        float sum163 = value298.y * product100 - dotProduct8;

                        value302 = condition7 ? normalize(float3(-(value301 * -(value298.y * product101 + value298.z))
                            - value301 * sum163, sum144, product100 - product101)) : 0.0;
                    }
                }
                else
                {
                    if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                    {
                        uint2 value304 = (value294 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value303 = value294 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value305 = value304.x * value304.y + value303.x;
                        uint value306 = value304.y * value305 + value304.x;
                        uint value307 = value305 * value306 + value304.y;
                        uint value308 = value306 >> 16u ^ value306;
                        uint value309 = value307 >> 16u ^ value307;
                        uint value310 = value308 * value309 + (value305 >> 16u ^ value305);
                        uint value311 = value309 * value310 + value308;

                        sum164 = asfloat((value310 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum166 = asfloat((value311 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                        sum168 = asfloat((value310 * value311 + value309 >> 9u) + 0x3f800000u)
                            + (PositioningModes == 0 ? -1.5 : -1.0);

                        uint value315 = (value303.y ^ value303.y >> (value303.y >> 28u) + 4u) * 0x108ef2d9u;

                        value263 = value315 ^ value315 >> 22u;

                        if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                            && PositioningModes == 1)
                        {
                            uint2 value317 = (value263 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value316 = value263 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);

                            value318 = (value316.y ^ value316.y >> (value316.y >> 28u) + 4u) * 0x108ef2d9u;

                            uint value319 = value317.x * value317.y + value316.x;
                            uint value320 = value317.y * value319 + value317.x;
                            uint value321 = value319 * value320 + value317.y;
                            uint value322 = value320 >> 16u ^ value320;

                            value323 = value321 >> 16u ^ value321;
                            value324 = value322 * value323 + (value319 >> 16u ^ value319);
                            value325 = value323 * value324 + value322;
                        }
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value312 = asfloat((value291 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value312 = sum164;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value313 = asfloat((value292 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value313 = sum166;
                    }

                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6) && PositioningModes == 0)
                    {
                        value314 = asfloat((value291 * value292 + value290 >> 9u) + 0x3f800000u) - 1.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                        || DirectionModes == 6)
                    {
                        value314 = sum168;
                    }

                    if (DirectionModes == 3)
                    {
                        sum165 = value312 * 2.0 - 1.0;
                        sum167 = value313 * 2.0 - 1.0;
                        sum169 = value314 * 2.0 - 1.0;
                    }
                }

                float sum170, sum173, value326, sum175, sum174, sum171, sum172;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    value263 = value294;
                }
                else
                {
                    if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        && PositioningModes == 1)
                    {
                        value263 = value318 ^ value318 >> 22u;
                        sum164 = asfloat((value324 >> 9u) + 0x3f800000u) - 1.5;
                        sum166 = asfloat((value325 >> 9u) + 0x3f800000u) - 1.5;
                        sum168 = asfloat((value324 * value325 + value323 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        sum170 = value312 * abs(g_randomizeEpicenterDir.x)
                            * float((0.0 < sum164 ? 1 : 0) + (sum164 < 0.0 ? -1 : 0)) + sum151;
                        sum171 = value313 * abs(g_randomizeEpicenterDir.y)
                            * float((0.0 < sum166 ? 1 : 0) + (sum166 < 0.0 ? -1 : 0)) + sum152;
                        sum172 = value314 * abs(g_randomizeEpicenterDir.z)
                            * float((0.0 < sum168 ? 1 : 0) + (sum168 < 0.0 ? -1 : 0)) + sum153;

                        if (DirectionModes == 1)
                        {
                            sum173 = sum154 - sum170;
                            sum174 = sum155 - sum171;
                            sum175 = sum156 - sum172;
                            value326 = dot(float3(sum173, sum174, sum175), float3(sum173, sum174, sum175));
                        }
                    }
                }

                float3 value327;

                if (DirectionModes == 3)
                {
                    value326 = dot(float3(sum165, sum167, sum169), float3(sum165, sum167, sum169));
                }
                else if (DirectionModes == 11)
                {
                    value326 = dot(float3(sum157, sum158, sum159), float3(sum157, sum158, sum159));
                }
                else if (DirectionModes == 1)
                {
                    value327 = normalize(float3(sum173, sum174, sum175));
                }

                if (DirectionModes == 3)
                {
                    value327 = normalize(float3(sum165, sum167, sum169));
                }
                else if (DirectionModes == 11)
                {
                    value327 = normalize(float3(sum157, sum158, sum159));
                }

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
                {
                    value302 = value326 < 1e-07 ? 0.0 : value327;
                }

                float product172, value377, product173, product174;

                if (g_asymmetryEnabled)
                {
                    float value374, value375, value376;
                    uint value351, value333, value350, value335, value334;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value328 = value242 * 0x19660du + 0x3c6ef35fu;
                        uint value329 = value328.y * value328.z + value328.x;
                        uint value330 = value328.z * value329 + value328.y;
                        uint value331 = value329 * value330 + value328.z;
                        uint value332 = value330 >> 16u ^ value330;

                        value333 = value331 >> 16u ^ value331;
                        value334 = value332 * value333 + (value329 >> 16u ^ value329);
                        value335 = value333 * value334 + value332;
                    }
                    else
                    {
                        uint value344;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value336 = value275 * 0x2c9277b5u + 0xac564b05u;
                            uint value337 = (value336 ^ value336 >> (value336 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value338 = value337 ^ value337 >> 22u;
                            uint2 value339 = (value338 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value340 = value339.x * value339.y + (value338 * 0x19660du + 0x3c6ef35fu);
                            uint value341 = value339.y * value340 + value339.x;
                            uint value342 = value340 * value341 + value339.y;
                            uint value343 = value341 >> 16u ^ value341;

                            value344 = value342 >> 16u ^ value342;
                            value334 = value343 * value344 + (value340 >> 16u ^ value340);
                            value335 = value344 * value334 + value343;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value374 = value302.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value374 = -sum170;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value375 = value302.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value375 = -sum171;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value376 = value302.z;
                        }
                        else if (DirectionModes == 5)
                        {
                            value376 = -sum172;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value345 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value346 = value345.y * value345.z + value345.x;
                            uint value347 = value345.z * value346 + value345.y;
                            uint value348 = value346 * value347 + value345.z;
                            uint value349 = value347 >> 16u ^ value347;

                            value350 = value348 >> 16u ^ value348;
                            value351 = value349 * value350 + (value346 >> 16u ^ value346);
                            value335 = value350 * value351 + value349;
                        }
                        else
                        {
                            value351 = value334 * value335 + value344;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value351 = value334 * value335 + value333;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value334 = value351 * value335 + value350;
                    }

                    float product102 = g_noiseParameters1.x * (asfloat((value351 >> 9u) + 0x3f800000u) - 1.0);
                    float sum176 = g_noiseParameters1.x * (asfloat((value335 >> 9u) + 0x3f800000u) - 1.0) + sum155;
                    float product103 = g_noiseParameters1.x * (asfloat((value334 >> 9u) + 0x3f800000u) - 1.0);
                    float value352;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value352 = product102;
                    }
                    else
                    {
                        value352 = product103;
                        product103 = product102;
                    }

                    float sum177 = value352 + sum154;
                    float sum178 = product103 + sum156;
                    float value353 = 1.0;
                    float value354 = 0.0;
                    float value355 = 0.0;
                    float value358 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value356 = 0.0;
                    float value357 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product104 = sum177 * value358;
                        float product105 = sum176 * value358;
                        float product106 = sum178 * value358;
                        float product107 = sum177 * value358;
                        float product108 = sum176 * value358;
                        float product109 = sum178 * value358;
                        float sum180, sum184, product118, product119, sum189, sum212, sum214, sum221, product140,
                            sum261, product166, product169, sum264, product171, sum216, sum217, sum248, sum250, sum252,
                            sum218, sum220, sum255, sum258, sum222, sum263, product138, product165, sum225, product139,
                            sum223, product168, sum266, product136, product167, product137, sum209, product170, sum265;
                        float3 sum224, sum267;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            float value359 = floor(product104);
                            float value360 = floor(product105);
                            float value361 = floor(product106);
                            float sum179 = product107 - value359;

                            sum180 = product108 - value360;
                            sum225 = product109 - value361;

                            float sum226 = sum225 - 1.0;
                            float sum227 = value359 - floor(value359 * 0.014492754) * 69.0;
                            float sum228 = value360 - floor(value360 * 0.014492754) * 69.0;
                            float sum229 = value361 - floor(value361 * 0.014492754) * 69.0;
                            float sum230 = sum227 + 50.0;
                            float sum231 = sum228 + 161.0;
                            float sum232 = (67.5 >= sum227 ? 1.0 : 0.0) * (sum227 + 1.0) + 50.0;
                            float sum233 = (67.5 >= sum228 ? 1.0 : 0.0) * (sum228 + 1.0) + 161.0;
                            float product141 = sum230 * sum230;
                            float product142 = sum231 * sum231;
                            float product143 = sum232 * sum232;
                            float product144 = sum233 * sum233;
                            float product145 = product142 * product141;
                            float product146 = product142 * product143;
                            float product147 = product144 * product141;
                            float product148 = product144 * product143;
                            float3 ratio9 = rcp(sum229 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum229 ? 1.0 : 0.0) * (sum229 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum234 = frac(ratio9 * product145) - 0.49999;
                            float3 sum235 = frac(ratio9 * product146) - 0.49999;
                            float3 sum236 = frac(ratio9 * product147) - 0.49999;
                            float3 sum237 = frac(ratio9 * product148) - 0.49999;
                            float3 sum238 = frac(ratio10 * product145) - 0.49999;
                            float3 sum239 = frac(ratio10 * product146) - 0.49999;
                            float3 sum240 = frac(ratio10 * product147) - 0.49999;
                            float3 sum241 = frac(ratio10 * product148) - 0.49999;
                            float2 product149 = sum234.xz * sum234.xz;
                            float2 product150 = sum235.xz * sum235.xz;
                            float2 product151 = sum236.xz * sum236.xz;
                            float2 product152 = sum237.xz * sum237.xz;
                            float2 product153 = sum238.xz * sum238.xz;
                            float2 product154 = sum239.xz * sum239.xz;
                            float2 product155 = sum240.xz * sum240.xz;
                            float2 product156 = sum241.xz * sum241.xz;
                            float3 product157 = sum234 * rsqrt(product149.y + (product149.x + sum234.y * sum234.y));
                            float3 product158 = sum235 * rsqrt(product150.y + (product150.x + sum235.y * sum235.y));
                            float3 product160 = sum237 * rsqrt(product152.y + (product152.x + sum237.y * sum237.y));
                            float3 product159 = sum236 * rsqrt(product151.y + (product151.x + sum236.y * sum236.y));
                            float3 product161 = sum238 * rsqrt(product153.y + (product153.x + sum238.y * sum238.y));
                            float3 product162 = sum239 * rsqrt(product154.y + (product154.x + sum239.y * sum239.y));
                            float3 product164 = sum241 * rsqrt(product156.y + (product156.x + sum241.y * sum241.y));
                            float3 product163 = sum240 * rsqrt(product155.y + (product155.x + sum240.y * sum240.y));
                            float sum242 = sum179 - 1.0;
                            float2 sum243 = sum180 + float2(0.0, -1.0);
                            float sum244 = sum225 * product157.z + (sum179 * product157.x + product157.y * sum243.x);
                            float sum245 = sum225 * product159.z + (sum179 * product159.x + product159.y * sum243.y);
                            float sum246 = sum226 * product161.z + (sum179 * product161.x + product161.y * sum243.x);
                            float sum247 = sum226 * product163.z + (sum179 * product163.x + product163.y * sum243.y);

                            sum248 = sum225 * product158.z + (sum242 * product158.x + product158.y * sum243.x) - sum244;

                            float3 sum249 = product158 - product157;

                            sum250 = sum245 - sum244;

                            float3 sum251 = product159 - product157;

                            sum252 = sum246 - sum244;

                            float3 sum253 = product161 - product157;
                            float3 sum254 = product160 - product159;

                            sum255 = sum225 * product160.z + (sum242 * product160.x + product160.y * sum243.y) - sum245
                                - sum248;

                            float3 sum256 = product162 - product161;
                            float sum257 = sum226 * product162.z + (sum242 * product162.x + product162.y * sum243.x)
                                - sum246;

                            sum258 = sum257 - sum248;

                            float3 sum259 = sum256 - sum249;
                            float3 sum260 = product163 - product161;

                            sum261 = sum247 - sum246 - sum250;

                            float3 sum262 = product164 - product163 - sum256 - (sum254 - sum249);

                            sum263 = sum226 * product164.z + (sum242 * product164.x + product164.y * sum243.y) - sum247
                                - sum257 - sum255;
                            product165 = sum179 * sum179;
                            product166 = sum180 * sum180;
                            product167 = sum225 * sum225;
                            product168 = sum179 * product165 * (sum179 * (sum179 * 6.0 - 15.0) + 10.0);
                            product169 = sum180 * product166 * (sum180 * (sum180 * 6.0 - 15.0) + 10.0);
                            product170 = sum225 * product167 * (sum225 * (sum225 * 6.0 - 15.0) + 10.0);
                            sum264 = sum180 * 30.0 - 60.0;
                            sum265 = sum225 * 30.0 - 60.0;
                            sum266 = sum179 * (sum179 * 30.0 - 60.0) + 30.0;
                            sum267 = product170 * (product168 * (product169 * sum262 + sum259) + sum253)
                                + (product169 * lerp(sum251, sum260, product170)
                                + (product168 * lerp(sum249, sum254, product169) + product157));
                            product171 = sum263 * product168;
                        }
                        else
                        {
                            float value362 = floor(product107);
                            float sum181 = value362 - floor(value362 * 0.014492754) * 69.0;
                            float sum182 = sum181 + 50.0;
                            float sum183 = (67.5 >= sum181 ? 1.0 : 0.0) * (sum181 + 1.0) + 50.0;
                            float product110 = sum182 * sum182;
                            float product111 = sum183 * sum183;
                            float value363 = floor(product108);

                            sum184 = product105 - value363;

                            float sum185 = value363 - floor(value363 * 0.014492754) * 69.0;
                            float sum186 = sum185 + 161.0;
                            float sum187 = (67.5 >= sum185 ? 1.0 : 0.0) * (sum185 + 1.0) + 161.0;
                            float product112 = sum186 * sum186;
                            float product113 = sum187 * sum187;
                            float product114 = product112 * product110;
                            float product115 = product112 * product111;
                            float product116 = product113 * product110;
                            float product117 = product113 * product111;
                            float2 sum188 = sum184 + float2(0.0, -1.0);

                            product118 = sum184 * sum184;
                            product119 = sum184 * product118 * (sum184 * (sum184 * 6.0 - 15.0) + 10.0);
                            sum189 = sum184 * 30.0 - 60.0;

                            float value364 = floor(product109);
                            float sum190 = product106 - value364;
                            float sum191 = sum190 - 1.0;
                            float sum192 = value364 - floor(value364 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum192 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum192 ? 1.0 : 0.0) * (sum192 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum193 = frac(ratio7 * product114) - 0.49999;
                            float3 sum194 = frac(ratio7 * product115) - 0.49999;
                            float3 sum195 = frac(ratio7 * product116) - 0.49999;
                            float3 sum196 = frac(ratio7 * product117) - 0.49999;
                            float3 sum197 = frac(ratio8 * product114) - 0.49999;
                            float3 sum198 = frac(ratio8 * product115) - 0.49999;
                            float3 sum199 = frac(ratio8 * product116) - 0.49999;
                            float3 sum200 = frac(ratio8 * product117) - 0.49999;
                            float2 product120 = sum193.xz * sum193.xz;
                            float2 product121 = sum194.xz * sum194.xz;
                            float2 product122 = sum195.xz * sum195.xz;
                            float2 product123 = sum196.xz * sum196.xz;
                            float2 product124 = sum197.xz * sum197.xz;
                            float2 product125 = sum198.xz * sum198.xz;
                            float2 product126 = sum199.xz * sum199.xz;
                            float2 product127 = sum200.xz * sum200.xz;
                            float3 product128 = sum193 * rsqrt(product120.y + (product120.x + sum193.y * sum193.y));
                            float3 product129 = sum194 * rsqrt(product121.y + (product121.x + sum194.y * sum194.y));
                            float3 product131 = sum196 * rsqrt(product123.y + (product123.x + sum196.y * sum196.y));
                            float3 product130 = sum195 * rsqrt(product122.y + (product122.x + sum195.y * sum195.y));
                            float3 product132 = sum197 * rsqrt(product124.y + (product124.x + sum197.y * sum197.y));
                            float3 product133 = sum198 * rsqrt(product125.y + (product125.x + sum198.y * sum198.y));
                            float3 product135 = sum200 * rsqrt(product127.y + (product127.x + sum200.y * sum200.y));
                            float3 product134 = sum199 * rsqrt(product126.y + (product126.x + sum199.y * sum199.y));
                            float3 sum201 = product129 - product128;
                            float3 sum202 = product130 - product128;
                            float3 sum203 = product132 - product128;
                            float3 sum204 = product131 - product130;
                            float3 sum205 = product133 - product132;
                            float3 sum206 = sum205 - sum201;
                            float3 sum207 = product134 - product132;
                            float3 sum208 = product135 - product134 - sum205 - (sum204 - sum201);

                            product136 = sum190 * sum190;
                            product137 = sum190 * product136 * (sum190 * (sum190 * 6.0 - 15.0) + 10.0);
                            sum209 = sum190 * (sum190 * 30.0 - 60.0) + 30.0;

                            float sum210 = product104 - value362;
                            float sum211 = sum210 - 1.0;

                            sum212 = sum190 * product128.z + (sum210 * product128.x + product128.y * sum188.x);

                            float sum213 = sum190 * product130.z + (sum210 * product130.x + product130.y * sum188.y);

                            sum214 = sum191 * product132.z + (sum210 * product132.x + product132.y * sum188.x);

                            float sum215 = sum191 * product134.z + (sum210 * product134.x + product134.y * sum188.y);

                            sum216 = sum190 * product129.z + (sum211 * product129.x + product129.y * sum188.x) - sum212;
                            sum217 = sum213 - sum212;
                            sum218 = sum190 * product131.z + (sum211 * product131.x + product131.y * sum188.y) - sum213
                                - sum216;

                            float sum219 = sum191 * product133.z + (sum211 * product133.x + product133.y * sum188.x)
                                - sum214;

                            sum220 = sum219 - sum216;
                            sum221 = sum215 - sum214 - sum217;
                            sum222 = sum191 * product135.z + (sum211 * product135.x + product135.y * sum188.y) - sum215
                                - sum219 - sum218;
                            product138 = sum210 * sum210;
                            product139 = sum210 * product138 * (sum210 * (sum210 * 6.0 - 15.0) + 10.0);
                            sum223 = sum210 * (sum210 * 30.0 - 60.0) + 30.0;
                            sum224 = product137 * (product139 * (product119 * sum208 + sum206) + sum203)
                                + (product119 * lerp(sum202, sum207, product137)
                                + (product139 * lerp(sum201, sum204, product119) + product128));
                            product140 = sum222 * product139;
                        }

                        float value365;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value365 = dot(float4(sum248, sum255 * product169, product170 * sum258, product170
                                * (sum263 * product169)), (product165 * sum266).xxxx) + sum267.x;
                        }
                        else
                        {
                            value365 = sum224.x + dot(float4(sum216, sum218 * product119, product137 * sum220,
                                product137 * (sum222 * product119)), (sum223 * product138).xxxx);
                        }

                        float value366;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value366 = dot(float4(sum250, product168 * sum255, product170 * sum261, product170
                                * product171), (product166 * (sum180 * sum264 + 30.0)).xxxx) + sum267.y;
                        }
                        else
                        {
                            value366 = dot(float4(sum217, sum218 * product139, product137 * sum221, product137
                                * product140), ((sum184 * sum189 + 30.0) * product118).xxxx) + sum224.y;
                        }

                        float value367;

                        if (PositioningModes == 0 && (DirectionModes == 0 || DirectionModes == 5 && StickToTerrain)
                            || PositioningModes == 1 && DirectionModes != 0 && (DirectionModes != 5 || !StickToTerrain))
                        {
                            value367 = dot(float4(sum252, product168 * sum258, product169 * sum261, product169
                                * product171), (product167 * (sum225 * sum265 + 30.0)).xxxx) + sum267.z;
                        }
                        else
                        {
                            value367 = dot(float4(sum214 - sum212, product139 * sum220, product119 * sum221, product119
                                * product140), (sum209 * product136).xxxx) + sum224.z;
                        }

                        value354 += value353;
                        value355 += value353 * value365 * 1.1547005;
                        value358 *= g_noiseParameters0.w;
                        index5 += 1;
                        value356 += value353 * value366 * 1.1547005;
                        value357 += value353 * value367 * 1.1547005;
                        value353 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value355 / value354;
                    float value368;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value368 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value368 = ratio11;
                    }

                    float value369;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value369 = ratio11;
                    }
                    else
                    {
                        value369 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value356 / value354;
                    float value370;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value370 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value370 = ratio12;
                    }

                    float value371;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value371 = ratio12;
                    }
                    else
                    {
                        value371 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value357 / value354;
                    float value372;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value372 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value372 = ratio13;
                    }

                    float value373;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value373 = ratio13;
                    }
                    else
                    {
                        value373 = g_asymmetryInfluence.y;
                    }

                    product172 = ratio11 * value368;
                    product173 = ratio12 * value370;
                    product174 = ratio13 * value372;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product172 += value374;
                        product173 += value375;
                        product174 += value376;
                    }

                    value377 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    sum154 += value369 * product172 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                    sum156 += value373 * product174 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                    sum155 += value371 * product173 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
                }
                else
                {
                    value377 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product172 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product172 = -sum170;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product172 = value302.x;
                    }

                    if (DirectionModes == 0)
                    {
                        product173 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product173 = -sum171;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product173 = value302.y;
                    }

                    if (DirectionModes == 0)
                    {
                        product174 = 0.0;
                    }
                    else if (DirectionModes == 5)
                    {
                        product174 = -sum172;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product174 = value302.z;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value379);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value379);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value379 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value380 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction4 = normalize(float3(f16tof32(value380 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value381 = abs(direction4.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum268 = value381 * direction4.yzx - direction4 * value381.yzx;
                float3 direction5;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction5 = normalize(sum268.xzy);
                }

                float2 sum277;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum277 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value382;
                float2 product176;
                float3 direction6;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction6 = normalize(sum268.zxy);
                    product176 = direction4.xz * direction6.xz;
                    value382 = direction6.y;
                }
                else
                {
                    value382 = direction5.x;
                    direction6 = direction5.yyz;
                }

                float3 product175 = direction4 * direction6.yzx;
                float sum269 = direction4.y * value382 - product175.z;
                float value383;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value383 = product176.x;
                }
                else
                {
                    value383 = product175.x;
                }

                float sum271 = value383 - product175.y;
                float dotProduct9 = dot(float4(sum154, sum155, sum156, 1.0),
                    float4(direction6.z, sum269, direction4.x, asfloat(sensorDataStaticX1)));
                float dotProduct11 = dot(float4(sum154, sum155, sum156, 1.0),
                    float4(value382, sum271, direction4.z, asfloat(sensorDataStaticXy1.x)));
                float dotProduct12, dotProduct13, dotProduct14, dotProduct10;
                float3 value384;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum270 = product176.y - product175.x;
                    float sum272, sum274;

                    if (DirectionModes == 2)
                    {
                        sum272 = dotProduct9 - sum170;
                        sum274 = dotProduct11 - sum172;
                    }

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct10 = dot(float4(sum154, sum155, sum156, 1.0),
                            float4(direction6.x, sum270, direction4.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum273 = dotProduct10 - sum171;

                            value384 = dot(float3(sum272, sum273, sum274), float3(sum272, sum273, sum274)) < 1e-07
                                ? 0.0 : normalize(float3(sum272, sum273, sum274));
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        dotProduct12 = dot(float3(product172, product173, product174),
                            float3(direction6.z, sum269, direction4.x));
                        dotProduct13 = dot(float3(product172, product173, product174),
                            float3(direction6.x, sum270, direction4.y));
                        dotProduct14 = dot(float3(product172, product173, product174),
                            float3(direction6.y, sum271, direction4.z));
                    }
                }

                float3 direction7;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum275 = min(max(dotProduct9, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum276 = min(max(dotProduct11, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value385 = min(sum277.x, max(floor(sum275 * g_atlasDescHM.grid.x), 0.0));
                    float value386 = min(sum277.y, max(floor(sum276 * g_atlasDescHM.grid.y), 0.0));
                    float sum278 = sum275 * g_atlasDescHM.grid.x - value385;
                    float sum279 = sum276 * g_atlasDescHM.grid.y - value386;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value385 + 0.5) * g_atlasDescHM.grid.z, (value386 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value387 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value388 = floor(atlasIndirectHMSample1.x - value387 / g_atlasDescHM.grid.z);
                    float blended9 = lerp((value388 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value388 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum278);
                    float blended10 = lerp((value387 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value387 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum279);
                    float product177, atlasTilesHMX1;
                    float2 sum280, blended11;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended9, blended10));

                        sum280 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product177 = sum280.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended11 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended9 / g_atlasDescHM.tex.x + 0.5));
                            direction7 = normalize(float3(product177, 1.0, sum280.y));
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
                        float value389 = rsqrt(dot(float3(-sum280.x, 1.0, sum280.y),
                            float3(product177, 1.0, sum280.y)));

                        dotProduct12 = value389 * product177;
                        dotProduct13 = value389 * 1.0;
                        dotProduct14 = value389 * sum280.y;
                    }
                }

                float value405, value390, value404, value406, value407;
                uint value399;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value378 + 48u);

                    value390 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value391 = value263 * 0x2c9277b5u + 0xac564b05u;
                    uint value392 = (value391 ^ value391 >> (value391 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value393 = value392 ^ value392 >> 22u;
                    float particleCurvesX5 = asfloat((value393 >> 9u) + 0x3f800000u) - 1.0;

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
                            float3(value390 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product178 = value377 * blended12;
                    uint value394 = (g_syncVelocityAndInertia ? value263 : value393) * 0x2c9277b5u + 0xac564b05u;
                    uint value395 = (value394 ^ value394 >> (value394 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value396 = value395 >> 22u;
                    uint value397 = value393 * 0x2c9277b5u + 0xac564b05u;
                    uint value398 = (value397 ^ value397 >> (value397 >> 28u) + 4u) * 0x108ef2d9u;

                    value399 = value398 ^ value398 >> 22u;

                    float3 product179 = direction4
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value395 ^ value396) >> 9u) + 0x3f800000u) - 1.0));

                    if (DirectionModes == 2)
                    {
                        dotProduct12 = value384.x;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct12 = direction7.x;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct12 = -sum170;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct13 = value384.y;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct13 = direction7.y;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct13 = -sum171;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct14 = value384.z;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct14 = direction7.z;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct14 = -sum172;
                    }

                    if (g_continuousPosition)
                    {
                        uint value400 = value399 * 0x2c9277b5u + 0xac564b05u;
                        uint value401 = (value400 ^ value400 >> (value400 >> 28u) + 4u) * 0x108ef2d9u;

                        value399 = value401 ^ value401 >> 22u;

                        float sum281 = asfloat((value399 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product180 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum281;

                        dotProduct9 += product180.x;
                        dotProduct11 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum281;
                        dotProduct10 += product180.y;
                    }

                    value404 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    value405 = dotProduct12 * product178 + product179.x;
                    value406 = dotProduct13 * product178 + product179.y;
                    value407 = dotProduct14 * product178 + product179.z;
                }
                else
                {
                    uint value402 = value263 * 0x2c9277b5u + 0xac564b05u;
                    uint value403 = (value402 ^ value402 >> (value402 >> 28u) + 4u) * 0x108ef2d9u;

                    value399 = value403 ^ value403 >> 22u;

                    float particleCurvesX6 = asfloat((value399 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product181 = value377 * blended13;

                    if (DirectionModes == 2)
                    {
                        dotProduct12 = value384.x;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct12 = direction7.x;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct12 = -sum170;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct13 = value384.y;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct13 = direction7.y;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct13 = -sum171;
                    }

                    if (DirectionModes == 2)
                    {
                        dotProduct14 = value384.z;
                    }
                    else if (DirectionModes == 4 && StickToTerrain)
                    {
                        dotProduct14 = direction7.z;
                    }
                    else if (DirectionModes == 6)
                    {
                        dotProduct14 = -sum172;
                    }

                    value404 = 1.0;
                    value405 = product181 * dotProduct12;
                    value390 = g_normalizedEmitterAge;
                    value406 = product181 * dotProduct13;
                    value407 = product181 * dotProduct14;
                }

                uint value408 = value399 * 0x2c9277b5u + 0xac564b05u;
                uint value409 = (value408 ^ value408 >> (value408 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value409 ^ value409 >> 22u;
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
                        float3(value390 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct15 = dot(float3(value405, value406, value407), float3(value405, value406, value407));

                if (0.5 < g_survivability.z)
                {
                    uint value410 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value411 = (value410 ^ value410 >> (value410 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value411 ^ value411 >> 22u;
                    float blended15 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct15 < blended15 * blended15)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value240, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value412 = uint(min(blended14, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value413 = deadListValue1 * g_particleStride;
                        uint3 value414 = value413 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value414.x,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        g_particles.Store3(value414.z, uint3(asuint(value405), asuint(value406), asuint(value407)));
                        g_particles.Store(value414.y, (value412 << 20)
                            | (uint(min(float(value412) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value404 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value390 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition8 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value415 = g_syncVelocityAndSize ? value263 : value399;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value416 = uint(g_behaviourFields[index8].w);
                            bool condition9 = value416 == g_fieldOffsets[1].z;
                            uint value417 = (condition8 && condition9 ? value415 : index7) * 0x2c9277b5u + 0xac564b05u;
                            uint value418 = (value417 ^ value417 >> (value417 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value418 ^ value418 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value413 + value416,
                                asuint((condition9 ? value404 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value419 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value420 = (value419 ^ value419 >> (value419 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value420 ^ value420 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value422 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value421 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value423 = value422.x * value422.y + value421.x;
                            uint value424 = value422.y * value423 + value422.x;
                            uint value425 = value423 * value424 + value422.y;
                            uint value426 = value424 >> 16u ^ value424;
                            uint value427 = value425 >> 16u ^ value425;
                            uint value428 = value426 * value427 + (value423 >> 16u ^ value423);
                            uint value429 = value427 * value428 + value426;
                            uint value430 = value428 >> 9u;
                            uint value431 = value429 >> 9u;
                            uint value432 = value428 * value429 + value427 >> 9u;
                            float3 value433 = g_randomAxis
                                ? float3(asfloat(value430 + 0x3f800000u) - 1.0, asfloat(value431 + 0x3f800000u) - 1.0,
                                asfloat(value432 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value434 = (value421.y ^ value421.y >> (value421.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value435 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value436 = (value434 ^ value434 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value437 = (value436 ^ value436 >> (value436 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum282 = asfloat(((value437 ^ value437 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended16 = lerp(g_fromAngleModifier, g_toAngleModifier, sum282);
                            uint3 value438 = f32tof16(dot(value433, value433) < 1e-07 ? 0.5 : normalize(value433) * 0.5
                                + 0.5);
                            uint2 value439 = value438.xy << uint2(17u, 6u);

                            g_particles.Store2(value413 + g_fieldOffsets[0].w,
                                uint2(((value439.y & 0x1ffc00u & 0x1fffffu) | (value439.x & 0xffe00000u))
                                + (value438.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended16 : lerp(value435.x, value435.y, sum282))));
                        }

                        float4 value440;

                        if (condition6)
                        {
                            g_particles.Store3(value413 + g_fieldOffsets[2].z, asuint(value255));

                            float product182 = float(asuint(value254) >> 24u) * g_colorModifier.x;
                            float2 product183 = float2(asuint(value254) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value440 = g_injectAlbedoColor
                                ? float4(product182 * 0.003921569, product183 * 0.003921569,
                                float(asuint(value254) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value440 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value413 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value440 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value390, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value441 = uint4(value440 * 255.0);

                            g_particles.Store(value413 + g_fieldOffsets[2].w, (value441.w & 255u)
                                | (((value441.x << 24) | ((((value441.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value441.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value442 = f32tof16(normalize(float3(value405, value406, value407)) * 0.5 + 0.5);
                            uint2 value443 = value442.xy << uint2(17u, 6u);

                            g_particles.Store(value413 + g_fieldOffsets[3].z,
                                ((value443.y & 0x1ffc00u & 0x1fffffu) | (value443.x & 0xffe00000u))
                                + (value442.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value444 = uint(min(blended14, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value445 = deadListValue1 * g_particleStride;
                    uint3 value446 = value445 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value446.x,
                        uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    g_particles.Store3(value446.z, uint3(asuint(value405), asuint(value406), asuint(value407)));
                    g_particles.Store(value446.y, (value444 << 20)
                        | (uint(min(float(value444) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value404 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value390 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition10 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value447 = g_syncVelocityAndSize ? value263 : value399;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value448 = uint(g_behaviourFields[index9].w);
                        bool condition11 = value448 == g_fieldOffsets[1].z;
                        uint value449 = (condition10 && condition11 ? value447 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value450 = (value449 ^ value449 >> (value449 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value450 ^ value450 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value445 + value448,
                            asuint((condition11 ? value404 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value451 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value452 = (value451 ^ value451 >> (value451 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value452 ^ value452 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value454 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value453 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value455 = value454.x * value454.y + value453.x;
                        uint value456 = value454.y * value455 + value454.x;
                        uint value457 = value455 * value456 + value454.y;
                        uint value458 = value456 >> 16u ^ value456;
                        uint value459 = value457 >> 16u ^ value457;
                        uint value460 = value458 * value459 + (value455 >> 16u ^ value455);
                        uint value461 = value459 * value460 + value458;
                        uint value462 = value460 >> 9u;
                        uint value463 = value461 >> 9u;
                        uint value464 = value460 * value461 + value459 >> 9u;
                        float3 value465 = g_randomAxis
                            ? float3(asfloat(value462 + 0x3f800000u) - 1.0, asfloat(value463 + 0x3f800000u) - 1.0,
                            asfloat(value464 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value466 = (value453.y ^ value453.y >> (value453.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value467 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value468 = (value466 ^ value466 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value469 = (value468 ^ value468 >> (value468 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum283 = asfloat(((value469 ^ value469 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum283);
                        uint3 value470 = f32tof16(dot(value465, value465) < 1e-07 ? 0.5 : normalize(value465) * 0.5
                            + 0.5);
                        uint2 value471 = value470.xy << uint2(17u, 6u);

                        g_particles.Store2(value445 + g_fieldOffsets[0].w,
                            uint2(((value471.y & 0x1ffc00u & 0x1fffffu) | (value471.x & 0xffe00000u))
                            + (value470.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended17 : lerp(value467.x, value467.y, sum283))));
                    }

                    float4 value472;

                    if (condition6)
                    {
                        g_particles.Store3(value445 + g_fieldOffsets[2].z, asuint(value255));

                        float product184 = float(asuint(value254) >> 24u) * g_colorModifier.x;
                        float2 product185 = float2(asuint(value254) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value472 = g_injectAlbedoColor
                            ? float4(product184 * 0.003921569, product185 * 0.003921569, float(asuint(value254) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value472 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value445 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value472 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value390, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value473 = uint4(value472 * 255.0);

                        g_particles.Store(value445 + g_fieldOffsets[2].w, (value473.w & 255u)
                            | (((value473.x << 24) | ((((value473.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value473.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value474 = f32tof16(normalize(float3(value405, value406, value407)) * 0.5 + 0.5);
                        uint2 value475 = value474.xy << uint2(17u, 6u);

                        g_particles.Store(value445 + g_fieldOffsets[3].z,
                            ((value475.y & 0x1ffc00u & 0x1fffffu) | (value475.x & 0xffe00000u))
                            + (value474.z >> 5u & 1023u));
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

            float3 sum = g_epicenterOffsetModifier + g_hemisphereParams0.xyz;
            float3 value16 = max(g_emitterSizeModifier * g_hemisphereParams1.xyz, 0.0);
            uint value17 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value18 = (value17 ^ value17 >> (value17 >> 28u) + 4u) * 0x108ef2d9u;
            uint value19 = value18 ^ value18 >> 22u;
            float sum1 = asfloat((value19 >> 9u) + 0x3f800000u) - 1.0;
            uint value21 = value19 * 0x2c9277b5u + 0xac564b05u;
            uint value22 = (value21 ^ value21 >> (value21 >> 28u) + 4u) * 0x108ef2d9u;
            uint value23 = value22 ^ value22 >> 22u;
            float product1 = (asfloat((value23 >> 9u) + 0x3f800000u) - 1.0)
                * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
            float value24 = sin(product1);
            float value25 = cos(product1);
            uint value45 = value23 * 0x2c9277b5u + 0xac564b05u;
            uint value53 = (value45 ^ value45 >> (value45 >> 28u) + 4u) * 0x108ef2d9u;
            uint value54 = value53 ^ value53 >> 22u;
            uint value64 = value54 * 0x2c9277b5u + 0xac564b05u;
            uint value72 = (value64 ^ value64 >> (value64 >> 28u) + 4u) * 0x108ef2d9u;
            uint value73 = value72 ^ value72 >> 22u;
            uint value75 = value73 * 0x2c9277b5u + 0xac564b05u;
            uint value146 = (value75 ^ value75 >> (value75 >> 28u) + 4u) * 0x108ef2d9u;
            uint value147 = value146 ^ value146 >> 22u;
            uint value148 = value147 * 0x2c9277b5u + 0xac564b05u;
            uint value149 = (value148 ^ value148 >> (value148 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value149 ^ value149 >> 22u;
            uint value150;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value150 = value147;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value150 = value73;
            }
            else
            {
                value150 = index1;
            }

            float particleCurvesX = asfloat((value150 >> 9u) + 0x3f800000u) - 1.0;
            uint value151;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value151 = g_syncVelocityAndInertia ? value23 : value54;
            }
            else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
            {
                value151 = g_syncVelocityAndInertia ? value73 : value147;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value151 = g_syncVelocityAndInertia ? value54 : value73;
            }
            else
            {
                value151 = g_syncVelocityAndInertia ? value147 : index1;
            }

            uint value152 = value151 * 0x2c9277b5u + 0xac564b05u;
            uint value153 = (value152 ^ value152 >> (value152 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product84 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value153 ^ value153 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum9, sum10, sum11;
            uint value35, value81, value82, value80;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value26 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value27 = value26.y * value26.z + value26.x;
                uint value28 = value26.z * value27 + value26.y;
                uint value29 = value27 * value28 + value26.z;
                uint value30 = value28 >> 16u ^ value28;
                uint value31 = value29 >> 16u ^ value29;
                uint value32 = value30 * value31 + (value27 >> 16u ^ value27);
                uint value33 = value31 * value32 + value30;
                float sum3 = asfloat((value32 >> 9u) + 0x3f800000u) - 1.0;
                float sum4 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.0;
                float sum5 = asfloat((value32 * value33 + value31 >> 9u) + 0x3f800000u) - 1.0;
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
                float sum6 = asfloat((value42 >> 9u) + 0x3f800000u) - 1.5;
                float sum7 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.5;
                float sum8 = asfloat((value42 * value43 + value41 >> 9u) + 0x3f800000u) - 1.5;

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
            float3 product3;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                || PositioningModes == 1)
            {
                sum12 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes >= 11)
                {
                    product3 = value16 * value16;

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

            float product;
            float2 product2;
            uint value51, value52, value50;

            if (PositioningModes == 0)
            {
                product = sum1 * 6.2831855;
                product2 = value16.xy * value24;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value44 = (value23 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value46 = value44.x * value44.y + (value23 * 0x19660du + 0x3c6ef35fu);
                    uint value47 = value44.y * value46 + value44.x;
                    uint value48 = value46 * value47 + value44.y;
                    uint value49 = value47 >> 16u ^ value47;

                    value50 = value48 >> 16u ^ value48;
                    value51 = value49 * value50 + (value46 >> 16u ^ value46);
                    value52 = value50 * value51 + value49;
                }
            }

            float product4, product5;
            uint value156;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                uint value154 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value155 = (value154 ^ value154 >> (value154 >> 28u) + 4u) * 0x108ef2d9u;

                value156 = value155 ^ value155 >> 22u;

                if (PositioningModes == 1)
                {
                    product4 = sum12 * 3.1415927;
                    product5 = value20 * sin(product4);
                }
            }

            float value55;

            if (PositioningModes == 0)
            {
                value55 = value25;
            }
            else
            {
                value55 = value20 * cos(product4);
            }

            float value56;

            if (PositioningModes == 0)
            {
                value56 = cos(product) * product2.x;
            }
            else
            {
                value56 = value16.x * (value25 * product5);
            }

            float sum13 = sum.x + value56;
            float value57;

            if (PositioningModes == 0)
            {
                value57 = abs(sin(product) * product2.y);
            }
            else
            {
                value57 = value16.y * abs(value24 * product5);
            }

            float sum14 = sum.y + value57;
            float sum15 = sum.z + value16.z * value55;
            float sum16, sum23, sum24, value84, sum18, sum17, sum25, sum27, value85, value83, sum26, sum28;
            float3 value62;
            uint value162;

            if (DirectionModes >= 11)
            {
                sum16 = product3.x * sum13 - sum.x;
                sum17 = product3.y * sum14 - sum.y;
                sum18 = product3.z * sum15 - sum.z;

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
                    float2 product6 = value58.yz * value59.y;
                    float sum21 = value59.x * value58.x - product6.x;
                    float value60 = sum21 < 0.0001 ? 0.0 : rcp(sum21);
                    float product7 = value60
                        * (value59.y * -dotProduct - value58.x * -dot(value59.yx, float2(sum13, sum15)));
                    float product8 = value60 * product6.y;
                    float value61 = value58.x < 0.0001 ? 0.0 : rcp(value58.x);
                    float sum22 = value58.y * product7 - dotProduct;

                    value62 = condition1 ? normalize(float3(-(value61 * -(value58.y * product8 + value58.z)) - value61
                        * sum22, sum2, product7 - product8)) : 0.0;
                }
            }
            else
            {
                if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                {
                    uint2 value63 = (value54 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value65 = value63.x * value63.y + (value54 * 0x19660du + 0x3c6ef35fu);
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

                    uint value157 = value156 * 0x2c9277b5u + 0xac564b05u;
                    uint value158 = (value157 ^ value157 >> (value157 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value158 ^ value158 >> 22u;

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

                        uint value160 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value161 = (value160 ^ value160 >> (value160 >> 28u) + 4u) * 0x108ef2d9u;

                        value162 = value161 ^ value161 >> 22u;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    sum23 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.0;
                    sum25 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.0;
                    sum27 = asfloat((value51 * value52 + value50 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum24 = sum23 * 2.0 - 1.0;
                    sum26 = sum25 * 2.0 - 1.0;
                    sum28 = sum27 * 2.0 - 1.0;
                }
            }

            float sum29, sum30, value86, sum34, sum32, sum31, sum33;
            uint value159;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value159 = value147;
            }
            else
            {
                if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value159 = value156;
                }
                else
                {
                    value159 = index1;
                }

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

            float product81, value137, product79, product80;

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
                        uint value96 = value35 * 0x2c9277b5u + 0xac564b05u;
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

                float product9 = g_noiseParameters1.x * (asfloat((value111 >> 9u) + 0x3f800000u) - 1.0);
                float sum35 = g_noiseParameters1.x * (asfloat((value95 >> 9u) + 0x3f800000u) - 1.0) + sum14;
                float product10 = g_noiseParameters1.x * (asfloat((value94 >> 9u) + 0x3f800000u) - 1.0);
                float value112;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value112 = product9;
                }
                else
                {
                    value112 = product10;
                    product10 = product9;
                }

                float sum36 = value112 + sum13;
                float sum37 = product10 + sum15;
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
                    float product11 = value115 * sum36;
                    float product12 = value115 * sum35;
                    float product13 = value115 * sum37;
                    float product14 = sum36 * value115;
                    float product15 = sum35 * value115;
                    float product16 = sum37 * value115;
                    float sum39, sum43, product43, product26, sum48, sum80, product47, sum120, product74, product76,
                        sum123, product78, sum75, sum76, sum107, sum109, sum111, sum77, sum79, sum114, sum117, sum84,
                        sum81, sum122, product25, product73, product45, product46, sum82, product72, product75, sum125,
                        product44, sum68, product77, sum124, sum71, sum73;
                    float3 sum83, sum126;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value119 = floor(product11);
                        float value120 = floor(product12);
                        float value121 = floor(product13);
                        float sum38 = product14 - value119;

                        sum39 = product15 - value120;
                        sum84 = product16 - value121;

                        float sum85 = sum84 - 1.0;
                        float sum86 = value119 - floor(value119 * 0.014492754) * 69.0;
                        float sum87 = value120 - floor(value120 * 0.014492754) * 69.0;
                        float sum88 = value121 - floor(value121 * 0.014492754) * 69.0;
                        float sum89 = sum86 + 50.0;
                        float sum90 = sum87 + 161.0;
                        float sum91 = (67.5 >= sum86 ? 1.0 : 0.0) * (sum86 + 1.0) + 50.0;
                        float sum92 = (67.5 >= sum87 ? 1.0 : 0.0) * (sum87 + 1.0) + 161.0;
                        float product48 = sum89 * sum89;
                        float product49 = sum90 * sum90;
                        float product50 = sum91 * sum91;
                        float product51 = sum92 * sum92;
                        float product52 = product49 * product48;
                        float product53 = product49 * product50;
                        float product54 = product51 * product48;
                        float product55 = product51 * product50;
                        float3 ratio2 = rcp(sum88 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio3 = rcp((67.5 >= sum88 ? 1.0 : 0.0) * (sum88 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum93 = frac(ratio2 * product52) - 0.49999;
                        float3 sum94 = frac(ratio2 * product53) - 0.49999;
                        float3 sum95 = frac(ratio2 * product54) - 0.49999;
                        float3 sum96 = frac(ratio2 * product55) - 0.49999;
                        float3 sum97 = frac(ratio3 * product52) - 0.49999;
                        float3 sum98 = frac(ratio3 * product53) - 0.49999;
                        float3 sum99 = frac(ratio3 * product54) - 0.49999;
                        float3 sum100 = frac(ratio3 * product55) - 0.49999;
                        float2 product56 = sum93.xz * sum93.xz;
                        float2 product57 = sum94.xz * sum94.xz;
                        float2 product58 = sum95.xz * sum95.xz;
                        float2 product59 = sum96.xz * sum96.xz;
                        float2 product60 = sum97.xz * sum97.xz;
                        float2 product61 = sum98.xz * sum98.xz;
                        float2 product62 = sum99.xz * sum99.xz;
                        float2 product63 = sum100.xz * sum100.xz;
                        float3 product64 = sum93 * rsqrt(product56.y + (product56.x + sum93.y * sum93.y));
                        float3 product65 = sum94 * rsqrt(product57.y + (product57.x + sum94.y * sum94.y));
                        float3 product67 = sum96 * rsqrt(product59.y + (product59.x + sum96.y * sum96.y));
                        float3 product66 = sum95 * rsqrt(product58.y + (product58.x + sum95.y * sum95.y));
                        float3 product68 = sum97 * rsqrt(product60.y + (product60.x + sum97.y * sum97.y));
                        float3 product69 = sum98 * rsqrt(product61.y + (product61.x + sum98.y * sum98.y));
                        float3 product71 = sum100 * rsqrt(product63.y + (product63.x + sum100.y * sum100.y));
                        float3 product70 = sum99 * rsqrt(product62.y + (product62.x + sum99.y * sum99.y));
                        float sum101 = sum38 - 1.0;
                        float2 sum102 = sum39 + float2(0.0, -1.0);
                        float sum103 = sum84 * product64.z + (sum38 * product64.x + product64.y * sum102.x);
                        float sum104 = sum84 * product66.z + (sum38 * product66.x + product66.y * sum102.y);
                        float sum105 = sum85 * product68.z + (sum38 * product68.x + product68.y * sum102.x);
                        float sum106 = sum85 * product70.z + (sum38 * product70.x + product70.y * sum102.y);

                        sum107 = sum84 * product65.z + (sum101 * product65.x + product65.y * sum102.x) - sum103;

                        float3 sum108 = product65 - product64;

                        sum109 = sum104 - sum103;

                        float3 sum110 = product66 - product64;

                        sum111 = sum105 - sum103;

                        float3 sum112 = product68 - product64;
                        float3 sum113 = product67 - product66;

                        sum114 = sum84 * product67.z + (sum101 * product67.x + product67.y * sum102.y) - sum104
                            - sum107;

                        float3 sum115 = product69 - product68;
                        float sum116 = sum85 * product69.z + (sum101 * product69.x + product69.y * sum102.x) - sum105;

                        sum117 = sum116 - sum107;

                        float3 sum118 = sum115 - sum108;
                        float3 sum119 = product70 - product68;

                        sum120 = sum106 - sum105 - sum109;

                        float3 sum121 = product71 - product70 - sum115 - (sum113 - sum108);

                        sum122 = sum85 * product71.z + (sum101 * product71.x + product71.y * sum102.y) - sum106
                            - sum116 - sum114;
                        product72 = sum38 * sum38;
                        product73 = sum39 * sum39;
                        product74 = sum84 * sum84;
                        product75 = sum38 * product72 * (sum38 * (sum38 * 6.0 - 15.0) + 10.0);
                        product76 = sum39 * product73 * (sum39 * (sum39 * 6.0 - 15.0) + 10.0);
                        product77 = sum84 * product74 * (sum84 * (sum84 * 6.0 - 15.0) + 10.0);
                        sum123 = sum39 * 30.0 - 60.0;
                        sum124 = sum84 * 30.0 - 60.0;
                        sum125 = sum38 * (sum38 * 30.0 - 60.0) + 30.0;
                        sum126 = product77 * (product75 * (product76 * sum121 + sum118) + sum112)
                            + (product76 * lerp(sum110, sum119, product77)
                            + (product75 * lerp(sum108, sum113, product76) + product64));
                        product78 = sum122 * product75;
                    }
                    else
                    {
                        float value122 = floor(product14);
                        float sum40 = value122 - floor(value122 * 0.014492754) * 69.0;
                        float sum41 = sum40 + 50.0;
                        float sum42 = (67.5 >= sum40 ? 1.0 : 0.0) * (sum40 + 1.0) + 50.0;
                        float product17 = sum41 * sum41;
                        float product18 = sum42 * sum42;
                        float value123 = floor(product15);

                        sum43 = product12 - value123;

                        float sum44 = value123 - floor(value123 * 0.014492754) * 69.0;
                        float sum45 = sum44 + 161.0;
                        float sum46 = (67.5 >= sum44 ? 1.0 : 0.0) * (sum44 + 1.0) + 161.0;
                        float product19 = sum45 * sum45;
                        float product20 = sum46 * sum46;
                        float product21 = product19 * product17;
                        float product22 = product19 * product18;
                        float product23 = product20 * product17;
                        float product24 = product20 * product18;
                        float2 sum47 = sum43 + float2(0.0, -1.0);

                        product25 = sum43 * sum43;
                        product26 = sum43 * product25 * (sum43 * (sum43 * 6.0 - 15.0) + 10.0);
                        sum48 = sum43 * 30.0 - 60.0;

                        float value124 = floor(product16);
                        float sum49 = product13 - value124;
                        float sum50 = sum49 - 1.0;
                        float sum51 = value124 - floor(value124 * 0.014492754) * 69.0;
                        float3 ratio = rcp(sum51 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio1 = rcp((67.5 >= sum51 ? 1.0 : 0.0) * (sum51 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum52 = frac(ratio * product21) - 0.49999;
                        float3 sum53 = frac(ratio * product22) - 0.49999;
                        float3 sum54 = frac(ratio * product23) - 0.49999;
                        float3 sum55 = frac(ratio * product24) - 0.49999;
                        float3 sum56 = frac(ratio1 * product21) - 0.49999;
                        float3 sum57 = frac(ratio1 * product22) - 0.49999;
                        float3 sum58 = frac(ratio1 * product23) - 0.49999;
                        float3 sum59 = frac(ratio1 * product24) - 0.49999;
                        float2 product27 = sum52.xz * sum52.xz;
                        float2 product28 = sum53.xz * sum53.xz;
                        float2 product29 = sum54.xz * sum54.xz;
                        float2 product30 = sum55.xz * sum55.xz;
                        float2 product31 = sum56.xz * sum56.xz;
                        float2 product32 = sum57.xz * sum57.xz;
                        float2 product33 = sum58.xz * sum58.xz;
                        float2 product34 = sum59.xz * sum59.xz;
                        float3 product35 = sum52 * rsqrt(product27.y + (product27.x + sum52.y * sum52.y));
                        float3 product36 = sum53 * rsqrt(product28.y + (product28.x + sum53.y * sum53.y));
                        float3 product38 = sum55 * rsqrt(product30.y + (product30.x + sum55.y * sum55.y));
                        float3 product37 = sum54 * rsqrt(product29.y + (product29.x + sum54.y * sum54.y));
                        float3 product39 = sum56 * rsqrt(product31.y + (product31.x + sum56.y * sum56.y));
                        float3 product40 = sum57 * rsqrt(product32.y + (product32.x + sum57.y * sum57.y));
                        float3 product42 = sum59 * rsqrt(product34.y + (product34.x + sum59.y * sum59.y));
                        float3 product41 = sum58 * rsqrt(product33.y + (product33.x + sum58.y * sum58.y));
                        float3 sum60 = product36 - product35;
                        float3 sum61 = product37 - product35;
                        float3 sum62 = product39 - product35;
                        float3 sum63 = product38 - product37;
                        float3 sum64 = product40 - product39;
                        float3 sum65 = sum64 - sum60;
                        float3 sum66 = product41 - product39;
                        float3 sum67 = product42 - product41 - sum64 - (sum63 - sum60);

                        product43 = sum49 * sum49;
                        product44 = sum49 * product43 * (sum49 * (sum49 * 6.0 - 15.0) + 10.0);
                        sum68 = sum49 * (sum49 * 30.0 - 60.0) + 30.0;

                        float sum69 = product11 - value122;
                        float sum70 = sum69 - 1.0;

                        sum71 = sum49 * product35.z + (sum69 * product35.x + product35.y * sum47.x);

                        float sum72 = sum49 * product37.z + (sum69 * product37.x + product37.y * sum47.y);

                        sum73 = sum50 * product39.z + (sum69 * product39.x + product39.y * sum47.x);

                        float sum74 = sum50 * product41.z + (sum69 * product41.x + product41.y * sum47.y);

                        sum75 = sum49 * product36.z + (sum70 * product36.x + product36.y * sum47.x) - sum71;
                        sum76 = sum72 - sum71;
                        sum77 = sum49 * product38.z + (sum70 * product38.x + product38.y * sum47.y) - sum72 - sum75;

                        float sum78 = sum50 * product40.z + (sum70 * product40.x + product40.y * sum47.x) - sum73;

                        sum79 = sum78 - sum75;
                        sum80 = sum74 - sum73 - sum76;
                        sum81 = sum50 * product42.z + (sum70 * product42.x + product42.y * sum47.y) - sum74 - sum78
                            - sum77;
                        product45 = sum69 * sum69;
                        product46 = sum69 * product45 * (sum69 * (sum69 * 6.0 - 15.0) + 10.0);
                        sum82 = sum69 * (sum69 * 30.0 - 60.0) + 30.0;
                        sum83 = product44 * (product46 * (product26 * sum67 + sum65) + sum62)
                            + (product26 * lerp(sum61, sum66, product44)
                            + (product46 * lerp(sum60, sum63, product26) + product35));
                        product47 = sum81 * product46;
                    }

                    float value125;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value125 = sum126.x + dot(float4(sum107, sum114 * product76, product77 * sum117, product77
                            * (sum122 * product76)), (sum125 * product72).xxxx);
                    }
                    else
                    {
                        value125 = dot(float4(sum75, sum77 * product26, product44 * sum79, product44
                            * (sum81 * product26)), (sum82 * product45).xxxx) + sum83.x;
                    }

                    float value126;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value126 = dot(float4(sum109, sum114 * product75, product77 * sum120, product77 * product78),
                            ((sum39 * sum123 + 30.0) * product73).xxxx) + sum126.y;
                    }
                    else
                    {
                        value126 = dot(float4(sum76, sum77 * product46, product44 * sum80, product44 * product47),
                            ((sum43 * sum48 + 30.0) * product25).xxxx) + sum83.y;
                    }

                    float value127;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value127 = dot(float4(sum111, product75 * sum117, product76 * sum120, product76 * product78),
                            ((sum84 * sum124 + 30.0) * product74).xxxx) + sum126.z;
                    }
                    else
                    {
                        value127 = dot(float4(sum73 - sum71, sum79 * product46, product26 * sum80, product26
                            * product47), (sum68 * product43).xxxx) + sum83.z;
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

                product79 = ratio4 * value128;
                product80 = ratio5 * value130;
                product81 = ratio6 * value132;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product79 += value134;
                    product80 += value135;
                    product81 += value136;
                }

                value137 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum13 += value129 * product79 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                sum15 += value133 * product81 * g_asymmetryInfluence.x + ratio6 * g_noiseParameters1.z;
                sum14 += value131 * product80 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
            }
            else
            {
                value137 = 1.0;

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
                    product79 = value62.x;
                }

                if (DirectionModes == 0)
                {
                    product80 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product80 = -sum31;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product80 = value62.y;
                }

                if (DirectionModes == 0)
                {
                    product81 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product81 = -sum33;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product81 = value62.z;
                }
            }

            float product83 = value137 * blended2;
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

            uint value163;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value162 = index1;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value162 = value156;
            }
            else if (PositioningModes == 0)
            {
                value163 = index1;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                value163 = value162;
                particleCurvesX = asfloat((value162 >> 9u) + 0x3f800000u) - 1.0;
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

            float blended1, product82, value141, value143, blended;
            float2 sum131;
            float3 transformed2;
            float4 atlasTilesHMSample;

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
                product82 = sum131.x * -1.0;
                value141 = rsqrt(dot(float3(-sum131.x, 1.0, sum131.y), float3(product82, 1.0, sum131.y)));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed2 = mul(float3(product79, product80, product81), (float3x3)g_emitterModel);
                value143 = transformed2.x;
            }
            else if (DirectionModes == 2)
            {
                value143 = value142.x;
            }

            float value144;

            if (DirectionModes == 4)
            {
                value143 = value141 * product82;
            }
            else if (DirectionModes == 6)
            {
                value143 = -sum29;
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value144 = transformed2.y;
            }
            else
            {
                value144 = value142.y;
            }

            float value145;

            if (DirectionModes == 4)
            {
                value144 = value141 * 1.0;
            }
            else if (DirectionModes == 6)
            {
                value144 = -sum31;
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value145 = transformed2.z;
            }
            else
            {
                value145 = value142.z;
            }

            if (DirectionModes == 4)
            {
                value145 = value141 * sum131.y;
            }
            else if (DirectionModes == 6)
            {
                value145 = -sum33;
            }

            float sum133 = value143 * product83 + product84.x;
            float sum134 = value144 * product83 + product84.y;
            float sum135 = value145 * product83 + product84.z;
            float dotProduct1 = dot(float3(sum133, sum134, sum135), float3(sum133, sum134, sum135));

            if (0.5 < g_survivability.z)
            {
                uint value164 = value163 * 0x2c9277b5u + 0xac564b05u;
                uint value165 = (value164 ^ value164 >> (value164 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value165 ^ value165 >> 22u;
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

                    float3 value169 = g_continuousPosition ? (asfloat((value159 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum140 = transformed + value169.xz;
                    uint value170 = uint(min(blended3, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value171 = deadListValue * g_particleStride;
                    uint3 value172 = value171 + g_fieldOffsets[0].xyz;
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
                    uint value173;

                    if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value173 = g_syncVelocityAndSize ? value23 : value147;
                    }
                    else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0)
                    {
                        value173 = g_syncVelocityAndSize ? value73 : value156;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value173 = g_syncVelocityAndSize ? value54 : index1;
                    }
                    else
                    {
                        value173 = g_syncVelocityAndSize ? value147 : index1;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum136 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value166 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum136 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum137 = sum136 * g_atlasDescHM.grid.xy - value166;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value166 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value167 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value168 = floor(atlasIndirectHMSample1.x - value167 / g_atlasDescHM.grid.z);
                            float sum138 = value167 + 1.0;
                            float product85 = (value168 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product86 = (value167 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum139 = (value168 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product85, (sum139 - 0.5) * g_atlasDescHM.tex.x, sum137.x),
                                lerp(product86, (sum138 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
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

                    float sum141 = transformed1 + value169.y;

                    g_particles.Store3(value172.x, uint3(asuint(sum140.x), asuint(sum141), asuint(sum140.y)));
                    g_particles.Store3(value172.z, uint3(asuint(sum133), asuint(sum134), asuint(sum135)));
                    g_particles.Store(value172.y, (value170 << 20)
                        | (uint(min(float(value170) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value174 = uint(g_behaviourFields[index3].w);
                        bool condition3 = value174 == g_fieldOffsets[1].z;
                        uint value175 = (condition2 && condition3 ? value173 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value176 = (value175 ^ value175 >> (value175 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value176 ^ value176 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value171 + value174,
                            asuint((condition3 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value177 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value178 = (value177 ^ value177 >> (value177 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value178 ^ value178 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value171 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value180 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value179 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value181 = value180.x * value180.y + value179.x;
                        uint value182 = value180.y * value181 + value180.x;
                        uint value183 = value181 * value182 + value180.y;
                        uint value184 = value182 >> 16u ^ value182;
                        uint value185 = value183 >> 16u ^ value183;
                        uint value186 = value184 * value185 + (value181 >> 16u ^ value181);
                        uint value187 = value185 * value186 + value184;
                        uint value188 = value186 >> 9u;
                        uint value189 = value187 >> 9u;
                        uint value190 = value186 * value187 + value185 >> 9u;
                        float3 value191 = g_randomAxis
                            ? float3(asfloat(value188 + 0x3f800000u) - 1.0, asfloat(value189 + 0x3f800000u) - 1.0,
                            asfloat(value190 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value192 = (value179.y ^ value179.y >> (value179.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value193 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value194 = (value192 ^ value192 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value195 = (value194 ^ value194 >> (value194 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum142 = asfloat(((value195 ^ value195 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum142);
                        uint3 value196 = f32tof16(dot(value191, value191) < 1e-07 ? 0.5 : normalize(value191) * 0.5
                            + 0.5);
                        uint2 value197 = value196.xy << uint2(17u, 6u);

                        g_particles.Store2(value171 + g_fieldOffsets[0].w,
                            uint2(((value197.y & 0x1ffc00u & 0x1fffffu) | (value197.x & 0xffe00000u))
                            + (value196.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value193.x, value193.y, sum142))));
                    }

                    float4 value198;

                    if (condition)
                    {
                        g_particles.Store3(value171 + g_fieldOffsets[2].z, asuint(value15));

                        float product87 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product88 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value198 = g_injectAlbedoColor
                            ? float4(product87 * 0.003921569, product88 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value198 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value171 + g_fieldOffsets[3].y,
                            uint3(asuint(sum140.x), asuint(sum141), asuint(sum140.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value198 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value199 = uint4(value198 * 255.0);

                        g_particles.Store(value171 + g_fieldOffsets[2].w, (value199.w & 255u)
                            | (((value199.x << 24) | ((((value199.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value199.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value200 = f32tof16(normalize(float3(sum133, sum134, sum135)) * 0.5 + 0.5);
                        uint2 value201 = value200.xy << uint2(17u, 6u);

                        g_particles.Store(value171 + g_fieldOffsets[3].z,
                            ((value201.y & 0x1ffc00u & 0x1fffffu) | (value201.x & 0xffe00000u))
                            + (value200.z >> 5u & 1023u));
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

                float3 value205 = g_continuousPosition ? (asfloat((value159 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum147 = transformed + value205.xz;
                uint value206 = uint(min(blended3, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value207 = deadListValue * g_particleStride;
                uint3 value208 = value207 + g_fieldOffsets[0].xyz;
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
                uint value209;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 0)
                {
                    value209 = g_syncVelocityAndSize ? value23 : value147;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value209 = g_syncVelocityAndSize ? value73 : value156;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value209 = g_syncVelocityAndSize ? value54 : index1;
                }
                else
                {
                    value209 = g_syncVelocityAndSize ? value147 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum143 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value202 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum143 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum144 = sum143 * g_atlasDescHM.grid.xy - value202;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value202 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value203 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value204 = floor(atlasIndirectHMSample2.x - value203 / g_atlasDescHM.grid.z);
                        float sum145 = value203 + 1.0;
                        float product89 = (value204 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product90 = (value203 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum146 = (value204 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product89, (sum146 - 0.5) * g_atlasDescHM.tex.x, sum144.x),
                            lerp(product90, (sum145 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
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

                float sum148 = transformed1 + value205.y;

                g_particles.Store3(value208.x, uint3(asuint(sum147.x), asuint(sum148), asuint(sum147.y)));
                g_particles.Store3(value208.z, uint3(asuint(sum133), asuint(sum134), asuint(sum135)));
                g_particles.Store(value208.y, (value206 << 20)
                    | (uint(min(float(value206) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index1 = value156;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index1 = value162;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value210 = uint(g_behaviourFields[index4].w);
                    bool condition5 = value210 == g_fieldOffsets[1].z;
                    uint value211 = (condition4 && condition5 ? value209 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value212 = (value211 ^ value211 >> (value211 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value212 ^ value212 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value207 + value210,
                        asuint((condition5 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value213 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value214 = (value213 ^ value213 >> (value213 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value214 ^ value214 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value207 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value216 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value215 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value217 = value216.x * value216.y + value215.x;
                    uint value218 = value216.y * value217 + value216.x;
                    uint value219 = value217 * value218 + value216.y;
                    uint value220 = value218 >> 16u ^ value218;
                    uint value221 = value219 >> 16u ^ value219;
                    uint value222 = value220 * value221 + (value217 >> 16u ^ value217);
                    uint value223 = value221 * value222 + value220;
                    uint value224 = value222 >> 9u;
                    uint value225 = value223 >> 9u;
                    uint value226 = value222 * value223 + value221 >> 9u;
                    float3 value227 = g_randomAxis
                        ? float3(asfloat(value224 + 0x3f800000u) - 1.0, asfloat(value225 + 0x3f800000u) - 1.0,
                        asfloat(value226 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value228 = (value215.y ^ value215.y >> (value215.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value229 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value230 = (value228 ^ value228 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value231 = (value230 ^ value230 >> (value230 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum149 = asfloat(((value231 ^ value231 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended8 = lerp(g_fromAngleModifier, g_toAngleModifier, sum149);
                    uint3 value232 = f32tof16(dot(value227, value227) < 1e-07 ? 0.5 : normalize(value227) * 0.5 + 0.5);
                    uint2 value233 = value232.xy << uint2(17u, 6u);

                    g_particles.Store2(value207 + g_fieldOffsets[0].w,
                        uint2(((value233.y & 0x1ffc00u & 0x1fffffu) | (value233.x & 0xffe00000u))
                        + (value232.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended8 : lerp(value229.x, value229.y, sum149))));
                }

                float4 value234;

                if (condition)
                {
                    g_particles.Store3(value207 + g_fieldOffsets[2].z, asuint(value15));

                    float product91 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product92 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value234 = g_injectAlbedoColor
                        ? float4(product91 * 0.003921569, product92 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value234 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value207 + g_fieldOffsets[3].y,
                        uint3(asuint(sum147.x), asuint(sum148), asuint(sum147.y)));
                }

                if (g_useEmitterGradient)
                {
                    value234 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value235 = uint4(value234 * 255.0);

                    g_particles.Store(value207 + g_fieldOffsets[2].w, (value235.w & 255u)
                        | (((value235.x << 24) | ((((value235.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value235.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value236 = f32tof16(normalize(float3(sum133, sum134, sum135)) * 0.5 + 0.5);
                    uint2 value237 = value236.xy << uint2(17u, 6u);

                    g_particles.Store(value207 + g_fieldOffsets[3].z,
                        ((value237.y & 0x1ffc00u & 0x1fffffu) | (value237.x & 0xffe00000u))
                        + (value236.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value238 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value238, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value238, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value239 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value241 = (value239 ^ value239 >> (value239 >> 28u) + 4u) * 0x108ef2d9u;
            uint value242 = ((value241 ^ value241 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value243 = (value242 ^ value242 >> (value242 >> 28u) + 4u) * 0x108ef2d9u;
            uint value244 = value243 ^ value243 >> 22u;
            bool condition6 = g_fieldOffsets[2].z != 0u;
            float value252;
            float3 value253;

            if (condition6)
            {
                uint value245 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value246 = uint(float(uint(g_particleTime)) * 10024.0 + float(value244)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value247 = (value246 ^ value246 >> (value246 >> 28u) + 4u) * 0x108ef2d9u;
                uint value248 = value247 >> 22u;
                uint value249 = uint(float(value245) * (asfloat(((value247 ^ value248) >> 9u) + 0x3f800000u) - 1.0));
                uint value250 = value244 * 0x2c9277b5u + 0xac564b05u;
                uint value251 = (value250 ^ value250 >> (value250 >> 28u) + 4u) * 0x108ef2d9u;

                value244 = value251 ^ value251 >> 22u;
                value252 = g_meshSamplesStatic[value249].normal.w;
                value253 = mul(float4(g_meshSamplesStatic[value249].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value252 = 0.0;
                value253 = 0.0;
            }

            float3 sum150 = g_epicenterOffsetModifier + g_hemisphereParams0.xyz;
            float3 value254 = max(g_emitterSizeModifier * g_hemisphereParams1.xyz, 0.0);
            uint value255 = value244 * 0x2c9277b5u + 0xac564b05u;
            uint value256 = (value255 ^ value255 >> (value255 >> 28u) + 4u) * 0x108ef2d9u;
            uint value257 = value256 ^ value256 >> 22u;
            float sum151 = asfloat((value257 >> 9u) + 0x3f800000u) - 1.0;
            uint value259 = value257 * 0x2c9277b5u + 0xac564b05u;
            uint value260 = (value259 ^ value259 >> (value259 >> 28u) + 4u) * 0x108ef2d9u;
            uint value261 = value260 ^ value260 >> 22u;
            float product94 = (asfloat((value261 >> 9u) + 0x3f800000u) - 1.0)
                * (PositioningModes == 0 ? 3.1415927 : 6.2831855);
            float value262 = sin(product94);
            float value263 = cos(product94);
            uint value283 = value261 * 0x2c9277b5u + 0xac564b05u;
            uint value291 = (value283 ^ value283 >> (value283 >> 28u) + 4u) * 0x108ef2d9u;
            uint value292 = value291 ^ value291 >> 22u;
            uint value302 = value292 * 0x2c9277b5u + 0xac564b05u;
            uint value310 = (value302 ^ value302 >> (value302 >> 28u) + 4u) * 0x108ef2d9u;
            uint value311 = value310 ^ value310 >> 22u;
            uint value313 = value311 * 0x2c9277b5u + 0xac564b05u;
            uint value384 = (value313 ^ value313 >> (value313 >> 28u) + 4u) * 0x108ef2d9u;
            uint value385 = value384 ^ value384 >> 22u;
            uint value386 = value385 * 0x2c9277b5u + 0xac564b05u;
            uint value387 = (value386 ^ value386 >> (value386 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value387 ^ value387 >> 22u;
            uint value388;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value388 = value385;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value388 = value311;
            }
            else
            {
                value388 = index6;
            }

            float particleCurvesX6 = asfloat((value388 >> 9u) + 0x3f800000u) - 1.0;
            uint value389;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value389 = g_syncVelocityAndInertia ? value261 : value292;
            }
            else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
            {
                value389 = g_syncVelocityAndInertia ? value311 : value385;
            }
            else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                || DirectionModes == 12)
            {
                value389 = g_syncVelocityAndInertia ? value292 : value311;
            }
            else
            {
                value389 = g_syncVelocityAndInertia ? value385 : index6;
            }

            uint value390 = value389 * 0x2c9277b5u + 0xac564b05u;
            uint value391 = (value390 ^ value390 >> (value390 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product177 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value391 ^ value391 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            float sum159, sum160, sum161;
            uint value273, value319, value320, value318;
            uint3 value240;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value240 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value264 = value240.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value265 = value264.y * value264.z + value264.x;
                uint value266 = value264.z * value265 + value264.y;
                uint value267 = value265 * value266 + value264.z;
                uint value268 = value266 >> 16u ^ value266;
                uint value269 = value267 >> 16u ^ value267;
                uint value270 = value268 * value269 + (value265 >> 16u ^ value265);
                uint value271 = value269 * value270 + value268;
                float sum153 = asfloat((value270 >> 9u) + 0x3f800000u) - 1.0;
                float sum154 = asfloat((value271 >> 9u) + 0x3f800000u) - 1.0;
                float sum155 = asfloat((value270 * value271 + value269 >> 9u) + 0x3f800000u) - 1.0;
                uint value272 = (value264.w ^ value264.w >> (value264.w >> 28u) + 4u) * 0x108ef2d9u;

                value273 = value272 ^ value272 >> 22u;

                uint2 value274 = (value273 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value275 = value274.x * value274.y + (value273 * 0x19660du + 0x3c6ef35fu);
                uint value276 = value274.y * value275 + value274.x;
                uint value277 = value275 * value276 + value274.y;
                uint value278 = value276 >> 16u ^ value276;
                uint value279 = value277 >> 16u ^ value277;
                uint value280 = value278 * value279 + (value275 >> 16u ^ value275);
                uint value281 = value279 * value280 + value278;
                float sum156 = asfloat((value280 >> 9u) + 0x3f800000u) - 1.5;
                float sum157 = asfloat((value281 >> 9u) + 0x3f800000u) - 1.5;
                float sum158 = asfloat((value280 * value281 + value279 >> 9u) + 0x3f800000u) - 1.5;

                sum159 = sum153 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum156 ? 1 : 0) + (sum156 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum160 = sum154 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum157 ? 1 : 0) + (sum157 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum161 = sum155 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum158 ? 1 : 0) + (sum158 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                if (PositioningModes == 1)
                {
                    uint2 value312 = (value311 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value314 = value312.x * value312.y + (value311 * 0x19660du + 0x3c6ef35fu);
                    uint value315 = value312.y * value314 + value312.x;
                    uint value316 = value314 * value315 + value312.y;
                    uint value317 = value315 >> 16u ^ value315;

                    value318 = value316 >> 16u ^ value316;
                    value319 = value317 * value318 + (value314 >> 16u ^ value314);
                    value320 = value318 * value319 + value317;
                }
            }

            float value258;

            if (PositioningModes == 1)
            {
                value258 = sqrt(sum151);
            }

            float sum152, sum162;
            float3 product96;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12
                || PositioningModes == 1)
            {
                sum162 = asfloat((value292 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes >= 11)
                {
                    product96 = value254 * value254;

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

            float product93;
            float2 product95;
            uint value289, value290, value288;

            if (PositioningModes == 0)
            {
                product93 = sum151 * 6.2831855;
                product95 = value254.xy * value262;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value282 = (value261 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value284 = value282.x * value282.y + (value261 * 0x19660du + 0x3c6ef35fu);
                    uint value285 = value282.y * value284 + value282.x;
                    uint value286 = value284 * value285 + value282.y;
                    uint value287 = value285 >> 16u ^ value285;

                    value288 = value286 >> 16u ^ value286;
                    value289 = value287 * value288 + (value284 >> 16u ^ value284);
                    value290 = value288 * value289 + value287;
                }
            }

            float product97, product98;
            uint value394;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                uint value392 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value393 = (value392 ^ value392 >> (value392 >> 28u) + 4u) * 0x108ef2d9u;

                value394 = value393 ^ value393 >> 22u;

                if (PositioningModes == 1)
                {
                    product97 = sum162 * 3.1415927;
                    product98 = value258 * sin(product97);
                }
            }

            float value293;

            if (PositioningModes == 0)
            {
                value293 = value263;
            }
            else
            {
                value293 = value258 * cos(product97);
            }

            float value294;

            if (PositioningModes == 0)
            {
                value294 = cos(product93) * product95.x;
            }
            else
            {
                value294 = value254.x * (value263 * product98);
            }

            float sum163 = sum150.x + value294;
            float value295;

            if (PositioningModes == 0)
            {
                value295 = abs(sin(product93) * product95.y);
            }
            else
            {
                value295 = value254.y * abs(value262 * product98);
            }

            float sum164 = sum150.y + value295;
            float sum165 = sum150.z + value254.z * value293;
            float sum166, sum173, sum174, value321, sum168, sum167, sum175, sum177, value322, value323, sum176, sum178;
            float3 value300;
            uint value400;

            if (DirectionModes >= 11)
            {
                sum166 = product96.x * sum163 - sum150.x;
                sum167 = product96.y * sum164 - sum150.y;
                sum168 = product96.z * sum165 - sum150.z;

                if (DirectionModes == 12)
                {
                    float3 value296 = dot(float3(sum166, sum168, sum167), float3(sum166, sum168, sum167)) < 1e-07 ? 0.0
                        : normalize(float3(sum166, sum168, sum167));
                    float sum169 = value296.x - value296.z * 0.0;
                    float sum170 = value296.z * 0.0 - value296.y;
                    float2 value297 = dot(float2(sum169, sum170), float2(sum169, sum170)) < 1e-07 ? 0.0
                        : normalize(float2(sum169, sum170));
                    bool condition7 = value296.z >= 0.1;
                    float dotProduct2 = dot(value296.xzy, float3(sum163, sum164, sum165));
                    float2 product99 = value296.yz * value297.y;
                    float sum171 = value297.x * value296.x - product99.x;
                    float value298 = sum171 < 0.0001 ? 0.0 : rcp(sum171);
                    float product100 = value298
                        * (value297.y * -dotProduct2 - value296.x * -dot(value297.yx, float2(sum163, sum165)));
                    float product101 = value298 * product99.y;
                    float value299 = value296.x < 0.0001 ? 0.0 : rcp(value296.x);
                    float sum172 = value296.y * product100 - dotProduct2;

                    value300 = condition7 ? normalize(float3(-(value299 * -(value296.y * product101 + value296.z))
                        - value299 * sum172, sum152, product100 - product101)) : 0.0;
                }
            }
            else
            {
                if (DirectionModes != 0 && DirectionModes != 4 && (DirectionModes != 3 || PositioningModes == 1))
                {
                    uint2 value301 = (value292 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value303 = value301.x * value301.y + (value292 * 0x19660du + 0x3c6ef35fu);
                    uint value304 = value301.y * value303 + value301.x;
                    uint value305 = value303 * value304 + value301.y;
                    uint value306 = value304 >> 16u ^ value304;
                    uint value307 = value305 >> 16u ^ value305;
                    uint value308 = value306 * value307 + (value303 >> 16u ^ value303);
                    uint value309 = value307 * value308 + value306;

                    sum173 = asfloat((value308 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum175 = asfloat((value309 >> 9u) + 0x3f800000u) + (PositioningModes == 0 ? -1.5 : -1.0);
                    sum177 = asfloat((value308 * value309 + value307 >> 9u) + 0x3f800000u)
                        + (PositioningModes == 0 ? -1.5 : -1.0);

                    uint value395 = value394 * 0x2c9277b5u + 0xac564b05u;
                    uint value396 = (value395 ^ value395 >> (value395 >> 28u) + 4u) * 0x108ef2d9u;

                    index6 = value396 ^ value396 >> 22u;

                    if (PositioningModes == 0)
                    {
                        value321 = sum173;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value321 = asfloat((value319 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value322 = sum175;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value322 = asfloat((value320 >> 9u) + 0x3f800000u) - 1.5;
                    }

                    if (PositioningModes == 0)
                    {
                        value323 = sum177;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value323 = asfloat((value319 * value320 + value318 >> 9u) + 0x3f800000u) - 1.5;

                        uint value398 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value399 = (value398 ^ value398 >> (value398 >> 28u) + 4u) * 0x108ef2d9u;

                        value400 = value399 ^ value399 >> 22u;
                    }
                }

                if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6) && PositioningModes == 0)
                {
                    sum173 = asfloat((value289 >> 9u) + 0x3f800000u) - 1.0;
                    sum175 = asfloat((value290 >> 9u) + 0x3f800000u) - 1.0;
                    sum177 = asfloat((value289 * value290 + value288 >> 9u) + 0x3f800000u) - 1.0;
                }

                if (DirectionModes == 3)
                {
                    sum174 = sum173 * 2.0 - 1.0;
                    sum176 = sum175 * 2.0 - 1.0;
                    sum178 = sum177 * 2.0 - 1.0;
                }
            }

            float sum179, sum180, value324, sum184, sum182, sum181, sum183;
            uint value397;

            if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 0)
            {
                value397 = value385;
            }
            else
            {
                if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value397 = value394;
                }
                else
                {
                    value397 = index6;
                }

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum179 = sum173 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < value321 ? 1 : 0) + (value321 < 0.0 ? -1 : 0)) + sum159;
                    sum181 = sum175 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < value322 ? 1 : 0) + (value322 < 0.0 ? -1 : 0)) + sum160;
                    sum183 = sum177 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < value323 ? 1 : 0) + (value323 < 0.0 ? -1 : 0)) + sum161;

                    if (DirectionModes == 1)
                    {
                        sum180 = sum163 - sum179;
                        sum182 = sum164 - sum181;
                        sum184 = sum165 - sum183;
                        value324 = dot(float3(sum180, sum182, sum184), float3(sum180, sum182, sum184));
                    }
                }
                else if (DirectionModes == 3)
                {
                    value324 = dot(float3(sum174, sum176, sum178), float3(sum174, sum176, sum178));
                }
            }

            float3 value325;

            if (DirectionModes == 11)
            {
                value324 = dot(float3(sum166, sum167, sum168), float3(sum166, sum167, sum168));
            }
            else if (DirectionModes == 1)
            {
                value325 = normalize(float3(sum180, sum182, sum184));
            }
            else if (DirectionModes == 3)
            {
                value325 = normalize(float3(sum174, sum176, sum178));
            }

            if (DirectionModes == 11)
            {
                value325 = normalize(float3(sum166, sum167, sum168));
            }

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11)
            {
                value300 = value324 < 1e-07 ? 0.0 : value325;
            }

            float product172, value375, product173, product174;

            if (g_asymmetryEnabled)
            {
                float value372, value373, value374;
                uint value349, value331, value348, value333, value332;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value326 = value240 * 0x19660du + 0x3c6ef35fu;
                    uint value327 = value326.y * value326.z + value326.x;
                    uint value328 = value326.z * value327 + value326.y;
                    uint value329 = value327 * value328 + value326.z;
                    uint value330 = value328 >> 16u ^ value328;

                    value331 = value329 >> 16u ^ value329;
                    value332 = value330 * value331 + (value327 >> 16u ^ value327);
                    value333 = value331 * value332 + value330;
                }
                else
                {
                    uint value342;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value334 = value273 * 0x2c9277b5u + 0xac564b05u;
                        uint value335 = (value334 ^ value334 >> (value334 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value336 = value335 ^ value335 >> 22u;
                        uint2 value337 = (value336 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value338 = value337.x * value337.y + (value336 * 0x19660du + 0x3c6ef35fu);
                        uint value339 = value337.y * value338 + value337.x;
                        uint value340 = value338 * value339 + value337.y;
                        uint value341 = value339 >> 16u ^ value339;

                        value342 = value340 >> 16u ^ value340;
                        value332 = value341 * value342 + (value338 >> 16u ^ value338);
                        value333 = value342 * value332 + value341;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value372 = value300.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value372 = -sum179;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value373 = value300.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value373 = -sum181;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value374 = value300.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        value374 = -sum183;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value343 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value344 = value343.y * value343.z + value343.x;
                        uint value345 = value343.z * value344 + value343.y;
                        uint value346 = value344 * value345 + value343.z;
                        uint value347 = value345 >> 16u ^ value345;

                        value348 = value346 >> 16u ^ value346;
                        value349 = value347 * value348 + (value344 >> 16u ^ value344);
                        value333 = value348 * value349 + value347;
                    }
                    else
                    {
                        value349 = value332 * value333 + value342;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value349 = value332 * value333 + value331;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value332 = value349 * value333 + value348;
                }

                float product102 = g_noiseParameters1.x * (asfloat((value349 >> 9u) + 0x3f800000u) - 1.0);
                float sum185 = g_noiseParameters1.x * (asfloat((value333 >> 9u) + 0x3f800000u) - 1.0) + sum164;
                float product103 = g_noiseParameters1.x * (asfloat((value332 >> 9u) + 0x3f800000u) - 1.0);
                float value350;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value350 = product102;
                }
                else
                {
                    value350 = product103;
                    product103 = product102;
                }

                float sum186 = value350 + sum163;
                float sum187 = product103 + sum165;
                float value351 = 1.0;
                float value352 = 0.0;
                float value353 = g_noiseParameters0.y;
                float value354 = 0.0;
                int index5 = 0;
                float value355 = 0.0;
                float value356 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product104 = value353 * sum186;
                    float product105 = value353 * sum185;
                    float product106 = value353 * sum187;
                    float product107 = sum186 * value353;
                    float product108 = sum185 * value353;
                    float product109 = sum187 * value353;
                    float sum189, sum193, product118, product119, sum198, sum221, sum223, sum230, product140, sum270,
                        product166, product169, sum273, product171, sum225, sum226, sum257, sum259, sum261, sum227,
                        sum229, sum264, sum267, sum231, sum272, product138, product165, sum234, product139, sum232,
                        product168, sum275, product136, product167, product137, sum218, product170, sum274;
                    float3 sum233, sum276;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        float value357 = floor(product104);
                        float value358 = floor(product105);
                        float value359 = floor(product106);
                        float sum188 = product107 - value357;

                        sum189 = product108 - value358;
                        sum234 = product109 - value359;

                        float sum235 = sum234 - 1.0;
                        float sum236 = value357 - floor(value357 * 0.014492754) * 69.0;
                        float sum237 = value358 - floor(value358 * 0.014492754) * 69.0;
                        float sum238 = value359 - floor(value359 * 0.014492754) * 69.0;
                        float sum239 = sum236 + 50.0;
                        float sum240 = sum237 + 161.0;
                        float sum241 = (67.5 >= sum236 ? 1.0 : 0.0) * (sum236 + 1.0) + 50.0;
                        float sum242 = (67.5 >= sum237 ? 1.0 : 0.0) * (sum237 + 1.0) + 161.0;
                        float product141 = sum239 * sum239;
                        float product142 = sum240 * sum240;
                        float product143 = sum241 * sum241;
                        float product144 = sum242 * sum242;
                        float product145 = product142 * product141;
                        float product146 = product142 * product143;
                        float product147 = product144 * product141;
                        float product148 = product144 * product143;
                        float3 ratio9 = rcp(sum238 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum238 ? 1.0 : 0.0) * (sum238 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum243 = frac(ratio9 * product145) - 0.49999;
                        float3 sum244 = frac(ratio9 * product146) - 0.49999;
                        float3 sum245 = frac(ratio9 * product147) - 0.49999;
                        float3 sum246 = frac(ratio9 * product148) - 0.49999;
                        float3 sum247 = frac(ratio10 * product145) - 0.49999;
                        float3 sum248 = frac(ratio10 * product146) - 0.49999;
                        float3 sum249 = frac(ratio10 * product147) - 0.49999;
                        float3 sum250 = frac(ratio10 * product148) - 0.49999;
                        float2 product149 = sum243.xz * sum243.xz;
                        float2 product150 = sum244.xz * sum244.xz;
                        float2 product151 = sum245.xz * sum245.xz;
                        float2 product152 = sum246.xz * sum246.xz;
                        float2 product153 = sum247.xz * sum247.xz;
                        float2 product154 = sum248.xz * sum248.xz;
                        float2 product155 = sum249.xz * sum249.xz;
                        float2 product156 = sum250.xz * sum250.xz;
                        float3 product157 = sum243 * rsqrt(product149.y + (product149.x + sum243.y * sum243.y));
                        float3 product158 = sum244 * rsqrt(product150.y + (product150.x + sum244.y * sum244.y));
                        float3 product160 = sum246 * rsqrt(product152.y + (product152.x + sum246.y * sum246.y));
                        float3 product159 = sum245 * rsqrt(product151.y + (product151.x + sum245.y * sum245.y));
                        float3 product161 = sum247 * rsqrt(product153.y + (product153.x + sum247.y * sum247.y));
                        float3 product162 = sum248 * rsqrt(product154.y + (product154.x + sum248.y * sum248.y));
                        float3 product164 = sum250 * rsqrt(product156.y + (product156.x + sum250.y * sum250.y));
                        float3 product163 = sum249 * rsqrt(product155.y + (product155.x + sum249.y * sum249.y));
                        float sum251 = sum188 - 1.0;
                        float2 sum252 = sum189 + float2(0.0, -1.0);
                        float sum253 = sum234 * product157.z + (sum188 * product157.x + product157.y * sum252.x);
                        float sum254 = sum234 * product159.z + (sum188 * product159.x + product159.y * sum252.y);
                        float sum255 = sum235 * product161.z + (sum188 * product161.x + product161.y * sum252.x);
                        float sum256 = sum235 * product163.z + (sum188 * product163.x + product163.y * sum252.y);

                        sum257 = sum234 * product158.z + (sum251 * product158.x + product158.y * sum252.x) - sum253;

                        float3 sum258 = product158 - product157;

                        sum259 = sum254 - sum253;

                        float3 sum260 = product159 - product157;

                        sum261 = sum255 - sum253;

                        float3 sum262 = product161 - product157;
                        float3 sum263 = product160 - product159;

                        sum264 = sum234 * product160.z + (sum251 * product160.x + product160.y * sum252.y) - sum254
                            - sum257;

                        float3 sum265 = product162 - product161;
                        float sum266 = sum235 * product162.z + (sum251 * product162.x + product162.y * sum252.x)
                            - sum255;

                        sum267 = sum266 - sum257;

                        float3 sum268 = sum265 - sum258;
                        float3 sum269 = product163 - product161;

                        sum270 = sum256 - sum255 - sum259;

                        float3 sum271 = product164 - product163 - sum265 - (sum263 - sum258);

                        sum272 = sum235 * product164.z + (sum251 * product164.x + product164.y * sum252.y) - sum256
                            - sum266 - sum264;
                        product165 = sum188 * sum188;
                        product166 = sum189 * sum189;
                        product167 = sum234 * sum234;
                        product168 = sum188 * product165 * (sum188 * (sum188 * 6.0 - 15.0) + 10.0);
                        product169 = sum189 * product166 * (sum189 * (sum189 * 6.0 - 15.0) + 10.0);
                        product170 = sum234 * product167 * (sum234 * (sum234 * 6.0 - 15.0) + 10.0);
                        sum273 = sum189 * 30.0 - 60.0;
                        sum274 = sum234 * 30.0 - 60.0;
                        sum275 = sum188 * (sum188 * 30.0 - 60.0) + 30.0;
                        sum276 = product170 * (product168 * (product169 * sum271 + sum268) + sum262)
                            + (product169 * lerp(sum260, sum269, product170)
                            + (product168 * lerp(sum258, sum263, product169) + product157));
                        product171 = sum272 * product168;
                    }
                    else
                    {
                        float value360 = floor(product107);
                        float sum190 = value360 - floor(value360 * 0.014492754) * 69.0;
                        float sum191 = sum190 + 50.0;
                        float sum192 = (67.5 >= sum190 ? 1.0 : 0.0) * (sum190 + 1.0) + 50.0;
                        float product110 = sum191 * sum191;
                        float product111 = sum192 * sum192;
                        float value361 = floor(product108);

                        sum193 = product105 - value361;

                        float sum194 = value361 - floor(value361 * 0.014492754) * 69.0;
                        float sum195 = sum194 + 161.0;
                        float sum196 = (67.5 >= sum194 ? 1.0 : 0.0) * (sum194 + 1.0) + 161.0;
                        float product112 = sum195 * sum195;
                        float product113 = sum196 * sum196;
                        float product114 = product112 * product110;
                        float product115 = product112 * product111;
                        float product116 = product113 * product110;
                        float product117 = product113 * product111;
                        float2 sum197 = sum193 + float2(0.0, -1.0);

                        product118 = sum193 * sum193;
                        product119 = sum193 * product118 * (sum193 * (sum193 * 6.0 - 15.0) + 10.0);
                        sum198 = sum193 * 30.0 - 60.0;

                        float value362 = floor(product109);
                        float sum199 = product106 - value362;
                        float sum200 = sum199 - 1.0;
                        float sum201 = value362 - floor(value362 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum201 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum201 ? 1.0 : 0.0) * (sum201 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum202 = frac(ratio7 * product114) - 0.49999;
                        float3 sum203 = frac(ratio7 * product115) - 0.49999;
                        float3 sum204 = frac(ratio7 * product116) - 0.49999;
                        float3 sum205 = frac(ratio7 * product117) - 0.49999;
                        float3 sum206 = frac(ratio8 * product114) - 0.49999;
                        float3 sum207 = frac(ratio8 * product115) - 0.49999;
                        float3 sum208 = frac(ratio8 * product116) - 0.49999;
                        float3 sum209 = frac(ratio8 * product117) - 0.49999;
                        float2 product120 = sum202.xz * sum202.xz;
                        float2 product121 = sum203.xz * sum203.xz;
                        float2 product122 = sum204.xz * sum204.xz;
                        float2 product123 = sum205.xz * sum205.xz;
                        float2 product124 = sum206.xz * sum206.xz;
                        float2 product125 = sum207.xz * sum207.xz;
                        float2 product126 = sum208.xz * sum208.xz;
                        float2 product127 = sum209.xz * sum209.xz;
                        float3 product128 = sum202 * rsqrt(product120.y + (product120.x + sum202.y * sum202.y));
                        float3 product129 = sum203 * rsqrt(product121.y + (product121.x + sum203.y * sum203.y));
                        float3 product131 = sum205 * rsqrt(product123.y + (product123.x + sum205.y * sum205.y));
                        float3 product130 = sum204 * rsqrt(product122.y + (product122.x + sum204.y * sum204.y));
                        float3 product132 = sum206 * rsqrt(product124.y + (product124.x + sum206.y * sum206.y));
                        float3 product133 = sum207 * rsqrt(product125.y + (product125.x + sum207.y * sum207.y));
                        float3 product135 = sum209 * rsqrt(product127.y + (product127.x + sum209.y * sum209.y));
                        float3 product134 = sum208 * rsqrt(product126.y + (product126.x + sum208.y * sum208.y));
                        float3 sum210 = product129 - product128;
                        float3 sum211 = product130 - product128;
                        float3 sum212 = product132 - product128;
                        float3 sum213 = product131 - product130;
                        float3 sum214 = product133 - product132;
                        float3 sum215 = sum214 - sum210;
                        float3 sum216 = product134 - product132;
                        float3 sum217 = product135 - product134 - sum214 - (sum213 - sum210);

                        product136 = sum199 * sum199;
                        product137 = sum199 * product136 * (sum199 * (sum199 * 6.0 - 15.0) + 10.0);
                        sum218 = sum199 * (sum199 * 30.0 - 60.0) + 30.0;

                        float sum219 = product104 - value360;
                        float sum220 = sum219 - 1.0;

                        sum221 = sum199 * product128.z + (sum219 * product128.x + product128.y * sum197.x);

                        float sum222 = sum199 * product130.z + (sum219 * product130.x + product130.y * sum197.y);

                        sum223 = sum200 * product132.z + (sum219 * product132.x + product132.y * sum197.x);

                        float sum224 = sum200 * product134.z + (sum219 * product134.x + product134.y * sum197.y);

                        sum225 = sum199 * product129.z + (sum220 * product129.x + product129.y * sum197.x) - sum221;
                        sum226 = sum222 - sum221;
                        sum227 = sum199 * product131.z + (sum220 * product131.x + product131.y * sum197.y) - sum222
                            - sum225;

                        float sum228 = sum200 * product133.z + (sum220 * product133.x + product133.y * sum197.x)
                            - sum223;

                        sum229 = sum228 - sum225;
                        sum230 = sum224 - sum223 - sum226;
                        sum231 = sum200 * product135.z + (sum220 * product135.x + product135.y * sum197.y) - sum224
                            - sum228 - sum227;
                        product138 = sum219 * sum219;
                        product139 = sum219 * product138 * (sum219 * (sum219 * 6.0 - 15.0) + 10.0);
                        sum232 = sum219 * (sum219 * 30.0 - 60.0) + 30.0;
                        sum233 = product137 * (product139 * (product119 * sum217 + sum215) + sum212)
                            + (product119 * lerp(sum211, sum216, product137)
                            + (product139 * lerp(sum210, sum213, product119) + product128));
                        product140 = sum231 * product139;
                    }

                    float value363;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value363 = sum276.x + dot(float4(sum257, sum264 * product169, product170 * sum267, product170
                            * (sum272 * product169)), (sum275 * product165).xxxx);
                    }
                    else
                    {
                        value363 = dot(float4(sum225, sum227 * product119, product137 * sum229, product137
                            * (sum231 * product119)), (sum232 * product138).xxxx) + sum233.x;
                    }

                    float value364;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value364 = dot(float4(sum259, sum264 * product168, product170 * sum270, product170
                            * product171), ((sum189 * sum273 + 30.0) * product166).xxxx) + sum276.y;
                    }
                    else
                    {
                        value364 = dot(float4(sum226, sum227 * product139, product137 * sum230, product137
                            * product140), ((sum193 * sum198 + 30.0) * product118).xxxx) + sum233.y;
                    }

                    float value365;

                    if (DirectionModes == 0 && PositioningModes == 0 || DirectionModes != 0 && PositioningModes == 1)
                    {
                        value365 = dot(float4(sum261, product168 * sum267, product169 * sum270, product169
                            * product171), ((sum234 * sum274 + 30.0) * product167).xxxx) + sum276.z;
                    }
                    else
                    {
                        value365 = dot(float4(sum223 - sum221, sum229 * product139, product119 * sum230, product119
                            * product140), (sum218 * product136).xxxx) + sum233.z;
                    }

                    value352 += value351;
                    value353 *= g_noiseParameters0.w;
                    value354 += value351 * value363 * 1.1547005;
                    index5 += 1;
                    value355 += value351 * value364 * 1.1547005;
                    value356 += value351 * value365 * 1.1547005;
                    value351 *= g_noiseParameters0.z;
                }

                float ratio11 = value354 / value352;
                float value366;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value366 = g_asymmetryInfluence.y;
                }
                else
                {
                    value366 = ratio11;
                }

                float value367;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value367 = ratio11;
                }
                else
                {
                    value367 = g_asymmetryInfluence.y;
                }

                float ratio12 = value355 / value352;
                float value368;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value368 = g_asymmetryInfluence.y;
                }
                else
                {
                    value368 = ratio12;
                }

                float value369;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value369 = ratio12;
                }
                else
                {
                    value369 = g_asymmetryInfluence.y;
                }

                float ratio13 = value356 / value352;
                float value370;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value370 = g_asymmetryInfluence.y;
                }
                else
                {
                    value370 = ratio13;
                }

                float value371;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value371 = ratio13;
                }
                else
                {
                    value371 = g_asymmetryInfluence.y;
                }

                product172 = ratio11 * value366;
                product173 = ratio12 * value368;
                product174 = ratio13 * value370;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product172 += value372;
                    product173 += value373;
                    product174 += value374;
                }

                value375 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                sum163 += value367 * product172 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                sum165 += value371 * product174 * g_asymmetryInfluence.x + ratio13 * g_noiseParameters1.z;
                sum164 += value369 * product173 * g_asymmetryInfluence.x + ratio12 * g_noiseParameters1.z;
            }
            else
            {
                value375 = 1.0;

                if (DirectionModes == 0)
                {
                    product172 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product172 = -sum179;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product172 = value300.x;
                }

                if (DirectionModes == 0)
                {
                    product173 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product173 = -sum181;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product173 = value300.y;
                }

                if (DirectionModes == 0)
                {
                    product174 = 0.0;
                }
                else if (DirectionModes == 5)
                {
                    product174 = -sum183;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product174 = value300.z;
                }
            }

            float product176 = value375 * blended11;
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
            float3 value380;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(float3(sum163, sum164, sum165), 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum277 = transformed3.x - sum179;
                    float sum282 = transformed3.y - sum183;

                    value380 = dot(float3(sum277, sum278, sum282), float3(sum277, sum278, sum282)) < 1e-07 ? 0.0
                        : normalize(float3(sum277, sum278, sum282));
                }
            }

            uint value401;

            if (DirectionModes == 3 && PositioningModes == 1
                || (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                && PositioningModes == 0)
            {
                value400 = index6;
            }
            else if (DirectionModes == 3
                || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                && PositioningModes == 1)
            {
                value400 = value394;
            }
            else if (PositioningModes == 0)
            {
                value401 = index6;
            }

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6 || PositioningModes == 1)
            {
                value401 = value400;
                particleCurvesX6 = asfloat((value400 >> 9u) + 0x3f800000u) - 1.0;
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

            float blended10, product175, value379, value381, blended9;
            float2 sum281;
            float3 transformed5;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 4)
            {
                float2 sum279 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value376 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum279 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum280 = sum279 * g_atlasDescHM.grid.xy - value376;
                float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                    float4((value376 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value377 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                float value378 = floor(atlasIndirectHMSample3.x - value377 / g_atlasDescHM.grid.z);

                blended9 = lerp((value378 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                    ((value378 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                    sum280.x);
                blended10 = lerp((value377 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                    ((value377 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                    sum280.y);
                atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                    float2(blended9, blended10));
                sum281 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                product175 = sum281.x * -1.0;
                value379 = rsqrt(dot(float3(-sum281.x, 1.0, sum281.y), float3(product175, 1.0, sum281.y)));
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                transformed5 = mul(float3(product172, product173, product174), (float3x3)g_emitterModel);
                value381 = transformed5.x;
            }
            else if (DirectionModes == 2)
            {
                value381 = value380.x;
            }

            float value382;

            if (DirectionModes == 4)
            {
                value381 = value379 * product175;
            }
            else if (DirectionModes == 6)
            {
                value381 = -sum179;
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value382 = transformed5.y;
            }
            else
            {
                value382 = value380.y;
            }

            float value383;

            if (DirectionModes == 4)
            {
                value382 = value379 * 1.0;
            }
            else if (DirectionModes == 6)
            {
                value382 = -sum181;
            }
            else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value383 = transformed5.z;
            }
            else
            {
                value383 = value380.z;
            }

            if (DirectionModes == 4)
            {
                value383 = value379 * sum281.y;
            }
            else if (DirectionModes == 6)
            {
                value383 = -sum183;
            }

            float sum283 = value381 * product176 + product177.x;
            float sum284 = value382 * product176 + product177.y;
            float sum285 = value383 * product176 + product177.z;
            float dotProduct3 = dot(float3(sum283, sum284, sum285), float3(sum283, sum284, sum285));

            if (0.5 < g_survivability.z)
            {
                uint value402 = value401 * 0x2c9277b5u + 0xac564b05u;
                uint value403 = (value402 ^ value402 >> (value402 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value403 ^ value403 >> 22u;
                float blended13 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct3 < blended13 * blended13)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value238, 1u, previous7);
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

                    float3 value407 = g_continuousPosition ? (asfloat((value397 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum290 = transformed3 + value407.xz;
                    uint value408 = uint(min(blended12, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value409 = deadListValue1 * g_particleStride;
                    uint3 value410 = value409 + g_fieldOffsets[0].xyz;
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
                    uint value411;

                    if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                        && PositioningModes == 0)
                    {
                        value411 = g_syncVelocityAndSize ? value261 : value385;
                    }
                    else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3
                        && PositioningModes == 0)
                    {
                        value411 = g_syncVelocityAndSize ? value311 : value394;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value411 = g_syncVelocityAndSize ? value292 : index6;
                    }
                    else
                    {
                        value411 = g_syncVelocityAndSize ? value385 : index6;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum286 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value404 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum286 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum287 = sum286 * g_atlasDescHM.grid.xy - value404;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value404 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value405 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value406 = floor(atlasIndirectHMSample4.x - value405 / g_atlasDescHM.grid.z);
                            float sum288 = value405 + 1.0;
                            float product178 = (value406 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product179 = (value405 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum289 = (value406 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product178, (sum289 - 0.5) * g_atlasDescHM.tex.x, sum287.x),
                                lerp(product179, (sum288 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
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

                    float sum291 = transformed4 + value407.y;

                    g_particles.Store3(value410.x, uint3(asuint(sum290.x), asuint(sum291), asuint(sum290.y)));
                    g_particles.Store3(value410.z, uint3(asuint(sum283), asuint(sum284), asuint(sum285)));
                    g_particles.Store(value410.y, (value408 << 20)
                        | (uint(min(float(value408) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value412 = uint(g_behaviourFields[index8].w);
                        bool condition9 = value412 == g_fieldOffsets[1].z;
                        uint value413 = (condition8 && condition9 ? value411 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value414 = (value413 ^ value413 >> (value413 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value414 ^ value414 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value409 + value412,
                            asuint((condition9 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value415 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value416 = (value415 ^ value415 >> (value415 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value416 ^ value416 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value409 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value418 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value417 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value419 = value418.x * value418.y + value417.x;
                        uint value420 = value418.y * value419 + value418.x;
                        uint value421 = value419 * value420 + value418.y;
                        uint value422 = value420 >> 16u ^ value420;
                        uint value423 = value421 >> 16u ^ value421;
                        uint value424 = value422 * value423 + (value419 >> 16u ^ value419);
                        uint value425 = value423 * value424 + value422;
                        uint value426 = value424 >> 9u;
                        uint value427 = value425 >> 9u;
                        uint value428 = value424 * value425 + value423 >> 9u;
                        float3 value429 = g_randomAxis
                            ? float3(asfloat(value426 + 0x3f800000u) - 1.0, asfloat(value427 + 0x3f800000u) - 1.0,
                            asfloat(value428 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value430 = (value417.y ^ value417.y >> (value417.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value431 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value432 = (value430 ^ value430 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value433 = (value432 ^ value432 >> (value432 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum292 = asfloat(((value433 ^ value433 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended15 = lerp(g_fromAngleModifier, g_toAngleModifier, sum292);
                        uint3 value434 = f32tof16(dot(value429, value429) < 1e-07 ? 0.5 : normalize(value429) * 0.5
                            + 0.5);
                        uint2 value435 = value434.xy << uint2(17u, 6u);

                        g_particles.Store2(value409 + g_fieldOffsets[0].w,
                            uint2(((value435.y & 0x1ffc00u & 0x1fffffu) | (value435.x & 0xffe00000u))
                            + (value434.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended15 : lerp(value431.x, value431.y, sum292))));
                    }

                    float4 value436;

                    if (condition6)
                    {
                        g_particles.Store3(value409 + g_fieldOffsets[2].z, asuint(value253));

                        float product180 = float(asuint(value252) >> 24u) * g_colorModifier.x;
                        float2 product181 = float2(asuint(value252) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value436 = g_injectAlbedoColor
                            ? float4(product180 * 0.003921569, product181 * 0.003921569, float(asuint(value252) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value436 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value409 + g_fieldOffsets[3].y,
                            uint3(asuint(sum290.x), asuint(sum291), asuint(sum290.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value436 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value437 = uint4(value436 * 255.0);

                        g_particles.Store(value409 + g_fieldOffsets[2].w, (value437.w & 255u)
                            | (((value437.x << 24) | ((((value437.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value437.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value438 = f32tof16(normalize(float3(sum283, sum284, sum285)) * 0.5 + 0.5);
                        uint2 value439 = value438.xy << uint2(17u, 6u);

                        g_particles.Store(value409 + g_fieldOffsets[3].z,
                            ((value439.y & 0x1ffc00u & 0x1fffffu) | (value439.x & 0xffe00000u))
                            + (value438.z >> 5u & 1023u));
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

                float3 value443 = g_continuousPosition ? (asfloat((value397 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum297 = transformed3 + value443.xz;
                uint value444 = uint(min(blended12, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value445 = deadListValue1 * g_particleStride;
                uint3 value446 = value445 + g_fieldOffsets[0].xyz;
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
                uint value447;

                if ((DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 0)
                {
                    value447 = g_syncVelocityAndSize ? value261 : value385;
                }
                else if (DirectionModes == 3 && PositioningModes == 1 || DirectionModes != 3 && PositioningModes == 0)
                {
                    value447 = g_syncVelocityAndSize ? value311 : value394;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value447 = g_syncVelocityAndSize ? value292 : index6;
                }
                else
                {
                    value447 = g_syncVelocityAndSize ? value385 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum293 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value440 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum293 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum294 = sum293 * g_atlasDescHM.grid.xy - value440;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value440 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value441 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value442 = floor(atlasIndirectHMSample5.x - value441 / g_atlasDescHM.grid.z);
                        float sum295 = value441 + 1.0;
                        float product182 = (value442 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product183 = (value441 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum296 = (value442 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product182, (sum296 - 0.5) * g_atlasDescHM.tex.x, sum294.x),
                            lerp(product183, (sum295 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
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

                float sum298 = transformed4 + value443.y;

                g_particles.Store3(value446.x, uint3(asuint(sum297.x), asuint(sum298), asuint(sum297.y)));
                g_particles.Store3(value446.z, uint3(asuint(sum283), asuint(sum284), asuint(sum285)));
                g_particles.Store(value446.y, (value444 << 20)
                    | (uint(min(float(value444) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3 && PositioningModes == 0
                    || (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
                    && PositioningModes == 1)
                {
                    index6 = value394;
                }
                else if ((DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                    && PositioningModes == 1)
                {
                    index6 = value400;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value448 = uint(g_behaviourFields[index9].w);
                    bool condition11 = value448 == g_fieldOffsets[1].z;
                    uint value449 = (condition10 && condition11 ? value447 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value450 = (value449 ^ value449 >> (value449 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value450 ^ value450 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value445 + value448,
                        asuint((condition11 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value451 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value452 = (value451 ^ value451 >> (value451 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value452 ^ value452 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value445 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value454 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value453 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value455 = value454.x * value454.y + value453.x;
                    uint value456 = value454.y * value455 + value454.x;
                    uint value457 = value455 * value456 + value454.y;
                    uint value458 = value456 >> 16u ^ value456;
                    uint value459 = value457 >> 16u ^ value457;
                    uint value460 = value458 * value459 + (value455 >> 16u ^ value455);
                    uint value461 = value459 * value460 + value458;
                    uint value462 = value460 >> 9u;
                    uint value463 = value461 >> 9u;
                    uint value464 = value460 * value461 + value459 >> 9u;
                    float3 value465 = g_randomAxis
                        ? float3(asfloat(value462 + 0x3f800000u) - 1.0, asfloat(value463 + 0x3f800000u) - 1.0,
                        asfloat(value464 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value466 = (value453.y ^ value453.y >> (value453.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value467 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value468 = (value466 ^ value466 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value469 = (value468 ^ value468 >> (value468 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum299 = asfloat(((value469 ^ value469 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended17 = lerp(g_fromAngleModifier, g_toAngleModifier, sum299);
                    uint3 value470 = f32tof16(dot(value465, value465) < 1e-07 ? 0.5 : normalize(value465) * 0.5 + 0.5);
                    uint2 value471 = value470.xy << uint2(17u, 6u);

                    g_particles.Store2(value445 + g_fieldOffsets[0].w,
                        uint2(((value471.y & 0x1ffc00u & 0x1fffffu) | (value471.x & 0xffe00000u))
                        + (value470.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended17 : lerp(value467.x, value467.y, sum299))));
                }

                float4 value472;

                if (condition6)
                {
                    g_particles.Store3(value445 + g_fieldOffsets[2].z, asuint(value253));

                    float product184 = float(asuint(value252) >> 24u) * g_colorModifier.x;
                    float2 product185 = float2(asuint(value252) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value472 = g_injectAlbedoColor
                        ? float4(product184 * 0.003921569, product185 * 0.003921569, float(asuint(value252) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value472 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value445 + g_fieldOffsets[3].y,
                        uint3(asuint(sum297.x), asuint(sum298), asuint(sum297.y)));
                }

                if (g_useEmitterGradient)
                {
                    value472 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value473 = uint4(value472 * 255.0);

                    g_particles.Store(value445 + g_fieldOffsets[2].w, (value473.w & 255u)
                        | (((value473.x << 24) | ((((value473.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value473.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value474 = f32tof16(normalize(float3(sum283, sum284, sum285)) * 0.5 + 0.5);
                    uint2 value475 = value474.xy << uint2(17u, 6u);

                    g_particles.Store(value445 + g_fieldOffsets[3].z,
                        ((value475.y & 0x1ffc00u & 0x1fffffu) | (value475.x & 0xffe00000u))
                        + (value474.z >> 5u & 1023u));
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

