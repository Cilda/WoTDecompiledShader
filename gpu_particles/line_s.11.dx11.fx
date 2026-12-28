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
float4 g_segmentParams0 < bool exposed = true; string groupName = "Segment parameters"; string xyzName = "Segment origin"; >;
float4 g_segmentParams1 < bool exposed = true; string groupName = "Segment parameters"; string xyzName = "Segment end"; > = float4(1.0, 0.0, 0.0, 0.0);
float g_initialDirectionCurve < string groupName = "Initial direction mode"; string name = "Initial direction trajectory"; bool curveSlice = true; string curveSwitch = "g_useInitialDirectionCurve"; >;
bool g_useInitialDirectionCurve < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use initial direction curve"; string control = "CheckBox"; > = true;
float4 g_directionParams2 < bool exposed = true; string groupName = "Initial direction mode"; string xyName = "Lengths along ellipse axes"; string zName = "Scattering angle (in degrees)"; string zDesc = "Max value = 90"; > = float4(1.0, 1.0, 15.0, 0.0);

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
('Move along ellipse', 11);
('Move along curve', 12);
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
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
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

                float3 sum = g_epicenterOffsetModifier + g_segmentParams0.xyz;
                float3 sum1 = g_epicenterOffsetModifier + g_segmentParams1.xyz;
                uint value19 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value20 = (value19 ^ value19 >> (value19 >> 28u) + 4u) * 0x108ef2d9u;
                uint value21 = value20 ^ value20 >> 22u;
                float sum2 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
                float3 blended = lerp(sum, sum1, sum2);
                uint value119 = groupID.x << 5u;
                uint value120 = value119 + 32u;
                float sum17, sum18, sum19;
                uint value36;
                uint3 value4;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value4 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value27 = value4.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value28 = value27.y * value27.z + value27.x;
                    uint value29 = value27.z * value28 + value27.y;
                    uint value30 = value28 * value29 + value27.z;
                    uint value31 = value29 >> 16u ^ value29;
                    uint value32 = value30 >> 16u ^ value30;
                    uint value33 = value31 * value32 + (value28 >> 16u ^ value28);
                    uint value34 = value32 * value33 + value31;
                    float sum11 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.0;
                    float sum12 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.0;
                    float sum13 = asfloat((value33 * value34 + value32 >> 9u) + 0x3f800000u) - 1.0;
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
                    float sum14 = asfloat((value43 >> 9u) + 0x3f800000u) - 1.5;
                    float sum15 = asfloat((value44 >> 9u) + 0x3f800000u) - 1.5;
                    float sum16 = asfloat((value43 * value44 + value42 >> 9u) + 0x3f800000u) - 1.5;

                    sum17 = sum11 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum14 ? 1 : 0) + (sum14 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum18 = sum12 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum15 ? 1 : 0) + (sum15 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum19 = sum13 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum20, sum23, sum21, sum22, sum24, sum25;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value45 = (value21 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value47 = value45.x * value45.y + (value21 * 0x19660du + 0x3c6ef35fu);
                    uint value48 = value45.y * value47 + value45.x;
                    uint value49 = value47 * value48 + value45.y;
                    uint value50 = value48 >> 16u ^ value48;
                    uint value51 = value49 >> 16u ^ value49;
                    uint value52 = value50 * value51 + (value47 >> 16u ^ value47);
                    uint value53 = value51 * value52 + value50;

                    sum20 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.0;
                    sum21 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.0;
                    sum22 = asfloat((value52 * value53 + value51 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum23 = sum20 * 2.0 - 1.0;
                        sum24 = sum21 * 2.0 - 1.0;
                        sum25 = sum22 * 2.0 - 1.0;
                    }
                }

                float sum31, sum32, sum33;
                float3 value68;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value46 = value21 * 0x2c9277b5u + 0xac564b05u;
                    uint value54 = (value46 ^ value46 >> (value46 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value55 = value54 ^ value54 >> 22u;
                    float2 value18, product1;

                    if (DirectionModes == 11)
                    {
                        value18 = max(g_directionParams2.xy, 0.0);
                        product1 = value18 * value18;
                    }

                    float product7, value25;
                    float2 value24;
                    float3 value26, product8;

                    if (DirectionModes >= 11)
                    {
                        float3 sum3 = sum1 - sum;
                        float3 product = sum2 * sum3;
                        float product2 = g_directionParams2.z * 0.017453292;
                        float3 value23 = dot(product, product) < 1e-07 ? 0.0 : normalize(product);
                        float3 sum4 = value23 + (0.999 < value23.y ? 0.001 : 0.0);
                        float2 product3 = sum4.yz * 0.0;
                        float sum5 = sum4.z - product3.x;
                        float2 product4 = sum4.xy * 0.0;
                        float sum6 = product4.y - sum4.x;
                        float dotProduct = dot(float2(sum5, sum6), float2(sum5, sum6));
                        bool condition2 = dotProduct < 1e-07;

                        value25 = condition2 ? 0.0 : rsqrt(dotProduct) * (product4.x - product3.y);
                        value24 = condition2 ? 0.0 : normalize(float2(sum5, sum6));

                        float2 product5 = sum4.xy * value24.yx;
                        float2 product6 = sum4.yz * value24.yx;
                        float sum7 = product6.x - sum4.z * value25;
                        float sum8 = product6.y - product5.x;
                        float sum9 = sum4.x * value25 - product5.y;
                        float sum26 = asfloat((value55 >> 9u) + 0x3f800000u) - 1.5;

                        product7 = float((0.0 < sum26 ? 1 : 0) + (sum26 < 0.0 ? -1 : 0)) * sin(product2);
                        product8 = sum4 * cos(product2);

                        float particleCurvesX;

                        if (DirectionModes == 11)
                        {
                            float value22 = dot(sum3, sum3) < 1e-07 ? 0.0 : sum2 * length(sum3);
                            bool condition1 = value18.x >= value22;

                            particleCurvesX = condition1 ? value18.y
                                - sqrt((1.0 - value22 * value22 / product1.x) * product1.y) : 0.0;
                        }
                        else
                        {
                            particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(sum2 * 0.984375 + 0.0078125, 0.5, g_initialDirectionCurve), 0.0).x;
                        }

                        float3 sum10 = (dot(float3(sum7, sum8, sum9), float3(sum7, sum8, sum9)) < 1e-07 ? 0.0
                            : normalize(float3(sum7, sum8, sum9))) * particleCurvesX + sum4;

                        value26 = dot(sum10, sum10) < 1e-07 ? 0.0 : normalize(sum10);
                    }

                    float sum34, sum35, sum36;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint value57 = value55 * 0x2c9277b5u + 0xac564b05u;
                        uint value65 = (value57 ^ value57 >> (value57 >> 28u) + 4u) * 0x108ef2d9u;

                        value21 = value65 ^ value65 >> 22u;

                        if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        {
                            uint2 value56 = (value55 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value58 = value56.x * value56.y + (value55 * 0x19660du + 0x3c6ef35fu);
                            uint value59 = value56.y * value58 + value56.x;
                            uint value60 = value58 * value59 + value56.y;
                            uint value61 = value59 >> 16u ^ value59;
                            uint value62 = value60 >> 16u ^ value60;
                            uint value63 = value61 * value62 + (value58 >> 16u ^ value58);
                            uint value64 = value62 * value63 + value61;
                            float sum27 = asfloat((value63 >> 9u) + 0x3f800000u) - 1.5;
                            float sum28 = asfloat((value64 >> 9u) + 0x3f800000u) - 1.5;
                            float sum29 = asfloat((value63 * value64 + value62 >> 9u) + 0x3f800000u) - 1.5;

                            sum31 = sum20 * abs(g_randomizeEpicenterDir.x)
                                * float((0.0 < sum27 ? 1 : 0) + (sum27 < 0.0 ? -1 : 0)) + sum17;
                            sum32 = sum21 * abs(g_randomizeEpicenterDir.y)
                                * float((0.0 < sum28 ? 1 : 0) + (sum28 < 0.0 ? -1 : 0)) + sum18;
                            sum33 = sum22 * abs(g_randomizeEpicenterDir.z)
                                * float((0.0 < sum29 ? 1 : 0) + (sum29 < 0.0 ? -1 : 0)) + sum19;

                            if (DirectionModes == 1)
                            {
                                sum34 = blended.x - sum31;
                                sum35 = blended.y - sum32;
                                sum36 = blended.z - sum33;
                            }
                        }
                    }
                    else
                    {
                        value21 = value55;
                    }

                    float value66, blended2;
                    float2 blended1;

                    if (DirectionModes >= 11)
                    {
                        float sum30 = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;

                        blended2 = lerp(value26.y, value25 * product7 + product8.y, sum30);
                        blended1 = lerp(value26.xz, value24 * product7 + product8.xz, sum30);
                    }
                    else if (DirectionModes == 1)
                    {
                        value66 = dot(float3(sum34, sum35, sum36), float3(sum34, sum35, sum36));
                    }
                    else if (DirectionModes == 3)
                    {
                        value66 = dot(float3(sum23, sum24, sum25), float3(sum23, sum24, sum25));
                    }

                    float3 value67;

                    if (DirectionModes >= 11)
                    {
                        value66 = dot(float3(blended1.x, blended2, blended1.y),
                            float3(blended1.x, blended2, blended1.y));
                    }
                    else if (DirectionModes == 1)
                    {
                        value67 = normalize(float3(sum34, sum35, sum36));
                    }
                    else if (DirectionModes == 3)
                    {
                        value67 = normalize(float3(sum23, sum24, sum25));
                    }

                    if (DirectionModes >= 11)
                    {
                        value67 = normalize(float3(blended1.x, blended2, blended1.y));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value68 = value66 < 1e-07 ? 0.0 : value67;
                    }
                }

                float product81, value118, product79, product80;

                if (g_asymmetryEnabled)
                {
                    float value115, value116, value117;
                    uint value92, value74, value91, value76, value75;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value69 = value4 * 0x19660du + 0x3c6ef35fu;
                        uint value70 = value69.y * value69.z + value69.x;
                        uint value71 = value69.z * value70 + value69.y;
                        uint value72 = value70 * value71 + value69.z;
                        uint value73 = value71 >> 16u ^ value71;

                        value74 = value72 >> 16u ^ value72;
                        value75 = value73 * value74 + (value70 >> 16u ^ value70);
                        value76 = value74 * value75 + value73;
                    }
                    else
                    {
                        uint value85;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value77 = value36 * 0x2c9277b5u + 0xac564b05u;
                            uint value78 = (value77 ^ value77 >> (value77 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value79 = value78 ^ value78 >> 22u;
                            uint2 value80 = (value79 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value81 = value80.x * value80.y + (value79 * 0x19660du + 0x3c6ef35fu);
                            uint value82 = value80.y * value81 + value80.x;
                            uint value83 = value81 * value82 + value80.y;
                            uint value84 = value82 >> 16u ^ value82;

                            value85 = value83 >> 16u ^ value83;
                            value75 = value84 * value85 + (value81 >> 16u ^ value81);
                            value76 = value85 * value75 + value84;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value115 = value68.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value115 = -sum31;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value116 = value68.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value116 = -sum32;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value117 = value68.z;
                        }
                        else if (DirectionModes == 5)
                        {
                            value117 = -sum33;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value86 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value87 = value86.y * value86.z + value86.x;
                            uint value88 = value86.z * value87 + value86.y;
                            uint value89 = value87 * value88 + value86.z;
                            uint value90 = value88 >> 16u ^ value88;

                            value91 = value89 >> 16u ^ value89;
                            value92 = value90 * value91 + (value87 >> 16u ^ value87);
                            value76 = value91 * value92 + value90;
                        }
                        else
                        {
                            value92 = value75 * value76 + value85;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value92 = value75 * value76 + value74;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value75 = value92 * value76 + value91;
                    }

                    float product9 = g_noiseParameters1.x * (asfloat((value92 >> 9u) + 0x3f800000u) - 1.0);
                    float sum37 = g_noiseParameters1.x * (asfloat((value76 >> 9u) + 0x3f800000u) - 1.0) + blended.y;
                    float product10 = g_noiseParameters1.x * (asfloat((value75 >> 9u) + 0x3f800000u) - 1.0);
                    float value93;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value93 = product9;
                    }
                    else
                    {
                        value93 = product10;
                        product10 = product9;
                    }

                    float sum38 = value93 + blended.x;
                    float sum39 = product10 + blended.z;
                    float value94 = 1.0;
                    float value95 = 0.0;
                    float value97 = 0.0;
                    float value99 = g_noiseParameters0.y;
                    int index = 0;
                    float value98 = 0.0;
                    float value96 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float product11 = sum38 * value99;
                        float product12 = sum37 * value99;
                        float product13 = sum39 * value99;
                        float product14 = sum38 * value99;
                        float product15 = sum37 * value99;
                        float product16 = sum39 * value99;
                        float sum41, sum45, product43, product26, sum50, sum82, product47, sum122, product74,
                            product76, sum125, product78, sum77, sum78, sum109, sum111, sum113, sum79, sum81, sum116,
                            sum119, sum86, sum83, sum124, product25, product73, product46, sum84, product75, sum127,
                            sum73, sum75, product45, product72, product44, sum70, product77, sum126;
                        float3 sum85, sum128;

                        if (DirectionModes == 0)
                        {
                            float value100 = floor(product11);
                            float value101 = floor(product12);
                            float value102 = floor(product13);
                            float sum40 = product14 - value100;

                            sum41 = product15 - value101;
                            sum86 = product16 - value102;

                            float sum87 = sum86 - 1.0;
                            float sum88 = value100 - floor(value100 * 0.014492754) * 69.0;
                            float sum89 = value101 - floor(value101 * 0.014492754) * 69.0;
                            float sum90 = value102 - floor(value102 * 0.014492754) * 69.0;
                            float sum91 = sum88 + 50.0;
                            float sum92 = sum89 + 161.0;
                            float sum93 = (67.5 >= sum88 ? 1.0 : 0.0) * (sum88 + 1.0) + 50.0;
                            float sum94 = (67.5 >= sum89 ? 1.0 : 0.0) * (sum89 + 1.0) + 161.0;
                            float product48 = sum91 * sum91;
                            float product49 = sum92 * sum92;
                            float product50 = sum93 * sum93;
                            float product51 = sum94 * sum94;
                            float product52 = product49 * product48;
                            float product53 = product49 * product50;
                            float product54 = product51 * product48;
                            float product55 = product51 * product50;
                            float3 ratio2 = rcp(sum90 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio3 = rcp((67.5 >= sum90 ? 1.0 : 0.0) * (sum90 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum95 = frac(ratio2 * product52) - 0.49999;
                            float3 sum96 = frac(ratio2 * product53) - 0.49999;
                            float3 sum97 = frac(ratio2 * product54) - 0.49999;
                            float3 sum98 = frac(ratio2 * product55) - 0.49999;
                            float3 sum99 = frac(ratio3 * product52) - 0.49999;
                            float3 sum100 = frac(ratio3 * product53) - 0.49999;
                            float3 sum101 = frac(ratio3 * product54) - 0.49999;
                            float3 sum102 = frac(ratio3 * product55) - 0.49999;
                            float2 product56 = sum95.xz * sum95.xz;
                            float2 product57 = sum96.xz * sum96.xz;
                            float2 product58 = sum97.xz * sum97.xz;
                            float2 product59 = sum98.xz * sum98.xz;
                            float2 product60 = sum99.xz * sum99.xz;
                            float2 product61 = sum100.xz * sum100.xz;
                            float2 product62 = sum101.xz * sum101.xz;
                            float2 product63 = sum102.xz * sum102.xz;
                            float3 product64 = sum95 * rsqrt(product56.y + (product56.x + sum95.y * sum95.y));
                            float3 product65 = sum96 * rsqrt(product57.y + (product57.x + sum96.y * sum96.y));
                            float3 product67 = sum98 * rsqrt(product59.y + (product59.x + sum98.y * sum98.y));
                            float3 product66 = sum97 * rsqrt(product58.y + (product58.x + sum97.y * sum97.y));
                            float3 product68 = sum99 * rsqrt(product60.y + (product60.x + sum99.y * sum99.y));
                            float3 product69 = sum100 * rsqrt(product61.y + (product61.x + sum100.y * sum100.y));
                            float3 product71 = sum102 * rsqrt(product63.y + (product63.x + sum102.y * sum102.y));
                            float3 product70 = sum101 * rsqrt(product62.y + (product62.x + sum101.y * sum101.y));
                            float sum103 = sum40 - 1.0;
                            float2 sum104 = sum41 + float2(0.0, -1.0);
                            float sum105 = sum86 * product64.z + (sum40 * product64.x + product64.y * sum104.x);
                            float sum106 = sum86 * product66.z + (sum40 * product66.x + product66.y * sum104.y);
                            float sum107 = sum87 * product68.z + (sum40 * product68.x + product68.y * sum104.x);
                            float sum108 = sum87 * product70.z + (sum40 * product70.x + product70.y * sum104.y);

                            sum109 = sum86 * product65.z + (sum103 * product65.x + product65.y * sum104.x) - sum105;

                            float3 sum110 = product65 - product64;

                            sum111 = sum106 - sum105;

                            float3 sum112 = product66 - product64;

                            sum113 = sum107 - sum105;

                            float3 sum114 = product68 - product64;
                            float3 sum115 = product67 - product66;

                            sum116 = sum86 * product67.z + (sum103 * product67.x + product67.y * sum104.y) - sum106
                                - sum109;

                            float3 sum117 = product69 - product68;
                            float sum118 = sum87 * product69.z + (sum103 * product69.x + product69.y * sum104.x)
                                - sum107;

                            sum119 = sum118 - sum109;

                            float3 sum120 = sum117 - sum110;
                            float3 sum121 = product70 - product68;

                            sum122 = sum108 - sum107 - sum111;

                            float3 sum123 = product71 - product70 - sum117 - (sum115 - sum110);

                            sum124 = sum87 * product71.z + (sum103 * product71.x + product71.y * sum104.y) - sum108
                                - sum118 - sum116;
                            product72 = sum40 * sum40;
                            product73 = sum41 * sum41;
                            product74 = sum86 * sum86;
                            product75 = sum40 * product72 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                            product76 = sum41 * product73 * (sum41 * (sum41 * 6.0 - 15.0) + 10.0);
                            product77 = sum86 * product74 * (sum86 * (sum86 * 6.0 - 15.0) + 10.0);
                            sum125 = sum41 * 30.0 - 60.0;
                            sum126 = sum86 * 30.0 - 60.0;
                            sum127 = sum40 * (sum40 * 30.0 - 60.0) + 30.0;
                            sum128 = product77 * (product75 * (product76 * sum123 + sum120) + sum114)
                                + (product76 * lerp(sum112, sum121, product77)
                                + (product75 * lerp(sum110, sum115, product76) + product64));
                            product78 = sum124 * product75;
                        }
                        else
                        {
                            float value103 = floor(product14);
                            float sum42 = value103 - floor(value103 * 0.014492754) * 69.0;
                            float sum43 = sum42 + 50.0;
                            float sum44 = (67.5 >= sum42 ? 1.0 : 0.0) * (sum42 + 1.0) + 50.0;
                            float product17 = sum43 * sum43;
                            float product18 = sum44 * sum44;
                            float value104 = floor(product15);

                            sum45 = product12 - value104;

                            float sum46 = value104 - floor(value104 * 0.014492754) * 69.0;
                            float sum47 = sum46 + 161.0;
                            float sum48 = (67.5 >= sum46 ? 1.0 : 0.0) * (sum46 + 1.0) + 161.0;
                            float product19 = sum47 * sum47;
                            float product20 = sum48 * sum48;
                            float product21 = product19 * product17;
                            float product22 = product19 * product18;
                            float product23 = product20 * product17;
                            float product24 = product20 * product18;
                            float2 sum49 = sum45 + float2(0.0, -1.0);

                            product25 = sum45 * sum45;
                            product26 = sum45 * product25 * (sum45 * (sum45 * 6.0 - 15.0) + 10.0);
                            sum50 = sum45 * 30.0 - 60.0;

                            float value105 = floor(product16);
                            float sum51 = product13 - value105;
                            float sum52 = sum51 - 1.0;
                            float sum53 = value105 - floor(value105 * 0.014492754) * 69.0;
                            float3 ratio = rcp(sum53 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio1 = rcp((67.5 >= sum53 ? 1.0 : 0.0) * (sum53 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum54 = frac(ratio * product21) - 0.49999;
                            float3 sum55 = frac(ratio * product22) - 0.49999;
                            float3 sum56 = frac(ratio * product23) - 0.49999;
                            float3 sum57 = frac(ratio * product24) - 0.49999;
                            float3 sum58 = frac(ratio1 * product21) - 0.49999;
                            float3 sum59 = frac(ratio1 * product22) - 0.49999;
                            float3 sum60 = frac(ratio1 * product23) - 0.49999;
                            float3 sum61 = frac(ratio1 * product24) - 0.49999;
                            float2 product27 = sum54.xz * sum54.xz;
                            float2 product28 = sum55.xz * sum55.xz;
                            float2 product29 = sum56.xz * sum56.xz;
                            float2 product30 = sum57.xz * sum57.xz;
                            float2 product31 = sum58.xz * sum58.xz;
                            float2 product32 = sum59.xz * sum59.xz;
                            float2 product33 = sum60.xz * sum60.xz;
                            float2 product34 = sum61.xz * sum61.xz;
                            float3 product35 = sum54 * rsqrt(product27.y + (product27.x + sum54.y * sum54.y));
                            float3 product36 = sum55 * rsqrt(product28.y + (product28.x + sum55.y * sum55.y));
                            float3 product38 = sum57 * rsqrt(product30.y + (product30.x + sum57.y * sum57.y));
                            float3 product37 = sum56 * rsqrt(product29.y + (product29.x + sum56.y * sum56.y));
                            float3 product39 = sum58 * rsqrt(product31.y + (product31.x + sum58.y * sum58.y));
                            float3 product40 = sum59 * rsqrt(product32.y + (product32.x + sum59.y * sum59.y));
                            float3 product42 = sum61 * rsqrt(product34.y + (product34.x + sum61.y * sum61.y));
                            float3 product41 = sum60 * rsqrt(product33.y + (product33.x + sum60.y * sum60.y));
                            float3 sum62 = product36 - product35;
                            float3 sum63 = product37 - product35;
                            float3 sum64 = product39 - product35;
                            float3 sum65 = product38 - product37;
                            float3 sum66 = product40 - product39;
                            float3 sum67 = sum66 - sum62;
                            float3 sum68 = product41 - product39;
                            float3 sum69 = product42 - product41 - sum66 - (sum65 - sum62);

                            product43 = sum51 * sum51;
                            product44 = sum51 * product43 * (sum51 * (sum51 * 6.0 - 15.0) + 10.0);
                            sum70 = sum51 * (sum51 * 30.0 - 60.0) + 30.0;

                            float sum71 = product11 - value103;
                            float sum72 = sum71 - 1.0;

                            sum73 = sum51 * product35.z + (sum71 * product35.x + product35.y * sum49.x);

                            float sum74 = sum51 * product37.z + (sum71 * product37.x + product37.y * sum49.y);

                            sum75 = sum52 * product39.z + (sum71 * product39.x + product39.y * sum49.x);

                            float sum76 = sum52 * product41.z + (sum71 * product41.x + product41.y * sum49.y);

                            sum77 = sum51 * product36.z + (sum72 * product36.x + product36.y * sum49.x) - sum73;
                            sum78 = sum74 - sum73;
                            sum79 = sum51 * product38.z + (sum72 * product38.x + product38.y * sum49.y) - sum74 - sum77;

                            float sum80 = sum52 * product40.z + (sum72 * product40.x + product40.y * sum49.x) - sum75;

                            sum81 = sum80 - sum77;
                            sum82 = sum76 - sum75 - sum78;
                            sum83 = sum52 * product42.z + (sum72 * product42.x + product42.y * sum49.y) - sum76 - sum80
                                - sum79;
                            product45 = sum71 * sum71;
                            product46 = sum71 * product45 * (sum71 * (sum71 * 6.0 - 15.0) + 10.0);
                            sum84 = sum71 * (sum71 * 30.0 - 60.0) + 30.0;
                            sum85 = product44 * (product46 * (product26 * sum69 + sum67) + sum64)
                                + (product26 * lerp(sum63, sum68, product44)
                                + (product46 * lerp(sum62, sum65, product26) + product35));
                            product47 = sum83 * product46;
                        }

                        float value106;

                        if (DirectionModes == 0)
                        {
                            value106 = dot(float4(sum109, sum116 * product76, product77 * sum119, product77
                                * (sum124 * product76)), (product72 * sum127).xxxx) + sum128.x;
                        }
                        else
                        {
                            value106 = sum85.x + dot(float4(sum77, sum79 * product26, product44 * sum81, product44
                                * (sum83 * product26)), (sum84 * product45).xxxx);
                        }

                        float value107;

                        if (DirectionModes == 0)
                        {
                            value107 = dot(float4(sum111, product75 * sum116, product77 * sum122, product77
                                * product78), (product73 * (sum41 * sum125 + 30.0)).xxxx) + sum128.y;
                        }
                        else
                        {
                            value107 = dot(float4(sum78, sum79 * product46, product44 * sum82, product44 * product47),
                                ((sum45 * sum50 + 30.0) * product25).xxxx) + sum85.y;
                        }

                        float value108;

                        if (DirectionModes == 0)
                        {
                            value108 = dot(float4(sum113, product75 * sum119, product76 * sum122, product76
                                * product78), (product74 * (sum86 * sum126 + 30.0)).xxxx) + sum128.z;
                        }
                        else
                        {
                            value108 = dot(float4(sum75 - sum73, product46 * sum81, product26 * sum82, product26
                                * product47), (sum70 * product43).xxxx) + sum85.z;
                        }

                        value95 += value94;
                        value97 += value94 * value107 * 1.1547005;
                        value99 *= g_noiseParameters0.w;
                        index += 1;
                        value98 += value94 * value108 * 1.1547005;
                        value96 += value94 * value106 * 1.1547005;
                        value94 *= g_noiseParameters0.z;
                    }

                    float ratio4 = value96 / value95;
                    float value109;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value109 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value109 = ratio4;
                    }

                    float value110;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value110 = ratio4;
                    }
                    else
                    {
                        value110 = g_asymmetryInfluence.y;
                    }

                    float ratio5 = value97 / value95;
                    float value111;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value111 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value111 = ratio5;
                    }

                    float value112;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value112 = ratio5;
                    }
                    else
                    {
                        value112 = g_asymmetryInfluence.y;
                    }

                    float ratio6 = value98 / value95;
                    float value113;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value113 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value113 = ratio6;
                    }

                    float value114;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value114 = ratio6;
                    }
                    else
                    {
                        value114 = g_asymmetryInfluence.y;
                    }

                    product79 = ratio4 * value109;
                    product80 = ratio5 * value111;
                    product81 = ratio6 * value113;

                    float product84 = ratio4 * g_noiseParameters1.z;
                    float product85 = ratio5 * g_noiseParameters1.z;
                    float product86 = ratio6 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product79 += value115;
                        product80 += value116;
                        product81 += value117;
                    }

                    float product82 = value110 * product79;
                    float product83 = value112 * product80;

                    value118 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    blended = float3(blended.x + (product82 * g_asymmetryInfluence.x + product84), blended.y
                        + (product83 * g_asymmetryInfluence.x + product85), blended.z
                        + (value114 * product81 * g_asymmetryInfluence.x + product86));
                }
                else
                {
                    value118 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product79 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product79 = value68.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        product79 = -sum31;
                    }

                    if (DirectionModes == 0)
                    {
                        product80 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product80 = value68.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        product80 = -sum32;
                    }

                    if (DirectionModes == 0)
                    {
                        product81 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product81 = value68.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        product81 = -sum33;
                    }
                }

                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value120);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value120);
                }

                uint2 sensorDataStaticXy;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value120 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value121 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction = normalize(float3(f16tof32(value121 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value122 = abs(direction.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum129 = value122 * direction.yzx - direction * value122.yzx;
                float3 direction1;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction1 = normalize(sum129.xzy);
                }

                float2 sum138;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum138 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value123;
                float2 product88;
                float3 direction2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction2 = normalize(sum129.zxy);
                    product88 = direction.xz * direction2.xz;
                    value123 = direction2.y;
                }
                else
                {
                    value123 = direction1.x;
                    direction2 = direction1.yyz;
                }

                float3 product87 = direction * direction2.yzx;
                float sum130 = direction.y * value123 - product87.z;
                float value124;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value124 = product88.x;
                }
                else
                {
                    value124 = product87.x;
                }

                float sum132 = value124 - product87.y;
                float dotProduct1 = dot(float4(blended, 1.0),
                    float4(direction2.z, sum130, direction.x, asfloat(sensorDataStaticX)));
                float dotProduct3 = dot(float4(blended, 1.0),
                    float4(value123, sum132, direction.z, asfloat(sensorDataStaticXy.x)));
                float value131, dotProduct2;
                float3 direction5, direction6;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum131 = product88.y - product87.x;
                    float sum133, sum135;

                    if (DirectionModes == 2)
                    {
                        sum133 = dotProduct1 - sum31;
                        sum135 = dotProduct3 - sum33;
                    }

                    float3 value125;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct2 = dot(float4(blended, 1.0),
                            float4(direction2.x, sum131, direction.y, asfloat(sensorDataStaticSample.y)));

                        if (DirectionModes == 2)
                        {
                            float sum134 = dotProduct2 - sum32;

                            value125 = dot(float3(sum133, sum134, sum135), float3(sum133, sum134, sum135)) < 1e-07
                                ? 0.0 : normalize(float3(sum133, sum134, sum135));
                            direction5 = normalize(value125);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct4 = dot(float3(product79, product80, product81),
                            float3(direction2.z, sum130, direction.x));
                        float dotProduct5 = dot(float3(product79, product80, product81),
                            float3(direction2.x, sum131, direction.y));
                        float dotProduct6 = dot(float3(product79, product80, product81),
                            float3(direction2.y, sum132, direction.z));

                        direction6 = normalize(float3(dotProduct4, dotProduct5, dotProduct6));
                        value131 = dot(float3(dotProduct4, dotProduct5, dotProduct6),
                            float3(dotProduct4, dotProduct5, dotProduct6));
                    }
                    else if (DirectionModes == 2)
                    {
                        value131 = dot(value125, value125);
                    }
                }

                if (DirectionModes == 6)
                {
                    value131 = dot(float3(-sum31, -sum32, -sum33), float3(-sum31, -sum32, -sum33));
                }

                bool condition3;
                float value133;
                float2 value134;

                if (DirectionModes != 4)
                {
                    condition3 = value131 < 1e-07;

                    float2 value132;
                    float3 direction4;

                    if (DirectionModes == 6)
                    {
                        direction4 = normalize(float3(-sum31, -sum32, -sum33));
                        value132 = direction4.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value132 = direction6.xy;
                        }
                        else
                        {
                            value132 = direction5.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value133 = direction6.z;
                        }
                        else
                        {
                            value133 = direction5.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value133 = direction4.x;
                    }

                    value134 = condition3 ? 0.0 : value132;
                }

                float product89, value130;
                float2 sum141;
                float3 direction3;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum136 = min(max(dotProduct1, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum137 = min(max(dotProduct3, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value126 = min(sum138.x, max(floor(sum136 * g_atlasDescHM.grid.x), 0.0));
                    float value127 = min(sum138.y, max(floor(sum137 * g_atlasDescHM.grid.y), 0.0));
                    float sum139 = sum136 * g_atlasDescHM.grid.x - value126;
                    float sum140 = sum137 * g_atlasDescHM.grid.y - value127;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value126 + 0.5) * g_atlasDescHM.grid.z, (value127 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value128 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value129 = floor(atlasIndirectHMSample.x - value128 / g_atlasDescHM.grid.z);
                    float blended3 = lerp((value129 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value129 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum139);
                    float blended4 = lerp((value128 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value128 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum140);
                    float atlasTilesHMX;
                    float2 blended5;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended3, blended4));

                        sum141 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                        product89 = sum141.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended5 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                                frac(blended3 / g_atlasDescHM.tex.x + 0.5));
                            direction3 = normalize(float3(product89, 1.0, sum141.y));
                        }
                    }
                    else
                    {
                        atlasTilesHMX = tex2Dlod(atlasTilesHMSampler, float4(float2(blended3, blended4), 0.0, 0.0)).x;
                    }

                    if (StickToTerrain)
                    {
                        if (DirectionModes == 4)
                        {
                            atlasTilesHMX = lerp(blended5.y, blended5.x, frac(blended4 / g_atlasDescHM.tex.y + 0.5));
                        }

                        dotProduct2 = atlasTilesHMX + g_terrainOffset;
                    }
                    else
                    {
                        value130 = rsqrt(dot(float3(-sum141.x, 1.0, sum141.y), float3(product89, 1.0, sum141.y)));
                    }
                }

                float value135;

                if (DirectionModes != 4)
                {
                    value135 = value134.y;
                }
                else if (StickToTerrain)
                {
                    value135 = direction3.z;
                }
                else
                {
                    value135 = value130 * 1.0;
                }

                float value136;

                if (DirectionModes != 4)
                {
                    value136 = value134.x;
                }
                else if (StickToTerrain)
                {
                    value136 = direction3.y;
                }
                else
                {
                    value136 = value130 * sum141.y;
                }

                float value137;

                if (DirectionModes != 4)
                {
                    value137 = condition3 ? 0.0 : value133;
                }
                else if (StickToTerrain)
                {
                    value137 = direction3.x;
                }
                else
                {
                    value137 = value130 * product89;
                }

                float product98, value138, value154, product99, product97;
                uint value147;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value119 + 48u);

                    value138 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value139 = value21 * 0x2c9277b5u + 0xac564b05u;
                    uint value140 = (value139 ^ value139 >> (value139 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value141 = value140 ^ value140 >> 22u;
                    float particleCurvesX1 = asfloat((value141 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended6 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX1);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended6 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value138 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product90 = value118 * blended6;
                    uint value142 = (g_syncVelocityAndInertia ? value21 : value141) * 0x2c9277b5u + 0xac564b05u;
                    uint value143 = (value142 ^ value142 >> (value142 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value144 = value143 >> 22u;
                    uint value145 = value141 * 0x2c9277b5u + 0xac564b05u;
                    uint value146 = (value145 ^ value145 >> (value145 >> 28u) + 4u) * 0x108ef2d9u;

                    value147 = value146 ^ value146 >> 22u;

                    float3 product91 = direction
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value143 ^ value144) >> 9u) + 0x3f800000u) - 1.0));
                    float product92 = value135 * product90;
                    float product93 = value136 * product90;
                    float value148;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value148 = product93;
                    }
                    else
                    {
                        value148 = product92;
                    }

                    float product94 = value137 * product90;
                    float value149;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value149 = product93;
                    }
                    else
                    {
                        value149 = product94;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product94 = product92;
                        }
                        else
                        {
                            product94 = product93;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value150 = value147 * 0x2c9277b5u + 0xac564b05u;
                        uint value151 = (value150 ^ value150 >> (value150 >> 28u) + 4u) * 0x108ef2d9u;

                        value147 = value151 ^ value151 >> 22u;

                        float sum142 = asfloat((value147 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product95 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum142;

                        dotProduct1 += product95.x;
                        dotProduct3 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum142;
                        dotProduct2 += product95.y;
                    }

                    value154 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    product98 = value149 + product91.x;
                    product99 = product94 + product91.z;
                    product97 = value148 + product91.y;
                }
                else
                {
                    uint value152 = value21 * 0x2c9277b5u + 0xac564b05u;
                    uint value153 = (value152 ^ value152 >> (value152 >> 28u) + 4u) * 0x108ef2d9u;

                    value147 = value153 ^ value153 >> 22u;

                    float particleCurvesX2 = asfloat((value147 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX2 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX2 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended7 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX2);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended7 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product96 = value118 * blended7;

                    product97 = product96 * value135;
                    product98 = product96 * value136;
                    product99 = product96 * value137;
                    value154 = 1.0;
                    value138 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next = product99;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product99 = product97;
                        }
                        else
                        {
                            product99 = product98;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product97 = product98;
                        }

                        product98 = next;
                    }
                }

                uint value155 = value147 * 0x2c9277b5u + 0xac564b05u;
                uint value156 = (value155 ^ value155 >> (value155 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value156 ^ value156 >> 22u;
                float particleCurvesX3 = asfloat((index1 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended8 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX3);

                if (g_useEmitterLifetimeCurve)
                {
                    blended8 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value138 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct7 = dot(float3(product98, product97, product99),
                    float3(product98, product97, product99));

                if (0.5 < g_survivability.z)
                {
                    uint value157 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value158 = (value157 ^ value157 >> (value157 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value158 ^ value158 >> 22u;
                    float blended9 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct7 < blended9 * blended9)
                    {
                        uint previous2;

                        g_counters.InterlockedAdd(value2, 1u, previous2);
                        g_deadList[previous2] = deadListValue;
                    }
                    else
                    {
                        uint value159 = uint(min(blended8, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value160 = deadListValue * g_particleStride;
                        uint3 value161 = value160 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value161.x,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        g_particles.Store3(value161.z, uint3(asuint(product98), asuint(product97), asuint(product99)));
                        g_particles.Store(value161.y, (value159 << 20)
                            | (uint(min(float(value159) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value154 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value138 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value162 = g_syncVelocityAndSize ? value21 : value147;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value163 = uint(g_behaviourFields[index3].w);
                            bool condition5 = value163 == g_fieldOffsets[1].z;
                            uint value164 = (condition4 && condition5 ? value162 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value165 = (value164 ^ value164 >> (value164 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX4 = asfloat(((value165 ^ value165 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value160 + value163,
                                asuint((condition5 ? value154 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX4)));

                            uint value166 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value167 = (value166 ^ value166 >> (value166 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value167 ^ value167 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value169 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value168 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value170 = value169.x * value169.y + value168.x;
                            uint value171 = value169.y * value170 + value169.x;
                            uint value172 = value170 * value171 + value169.y;
                            uint value173 = value171 >> 16u ^ value171;
                            uint value174 = value172 >> 16u ^ value172;
                            uint value175 = value173 * value174 + (value170 >> 16u ^ value170);
                            uint value176 = value174 * value175 + value173;
                            uint value177 = value175 >> 9u;
                            uint value178 = value176 >> 9u;
                            uint value179 = value175 * value176 + value174 >> 9u;
                            float3 value180 = g_randomAxis
                                ? float3(asfloat(value177 + 0x3f800000u) - 1.0, asfloat(value178 + 0x3f800000u) - 1.0,
                                asfloat(value179 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value181 = (value168.y ^ value168.y >> (value168.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value182 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value183 = (value181 ^ value181 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value184 = (value183 ^ value183 >> (value183 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum143 = asfloat(((value184 ^ value184 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended10 = lerp(g_fromAngleModifier, g_toAngleModifier, sum143);
                            uint3 value185 = f32tof16(dot(value180, value180) < 1e-07 ? 0.5 : normalize(value180) * 0.5
                                + 0.5);
                            uint2 value186 = value185.xy << uint2(17u, 6u);

                            g_particles.Store2(value160 + g_fieldOffsets[0].w,
                                uint2(((value186.y & 0x1ffc00u & 0x1fffffu) | (value186.x & 0xffe00000u))
                                + (value185.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended10 : lerp(value182.x, value182.y, sum143))));
                        }

                        float4 value187;

                        if (condition)
                        {
                            g_particles.Store3(value160 + g_fieldOffsets[2].z, asuint(value17));

                            float product100 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                            float2 product101 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value187 = g_injectAlbedoColor
                                ? float4(product100 * 0.003921569, product101 * 0.003921569,
                                float(asuint(value16) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value187 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value160 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value187 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value138, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value188 = uint4(value187 * 255.0);

                            g_particles.Store(value160 + g_fieldOffsets[2].w, (value188.w & 255u)
                                | (((value188.x << 24) | ((((value188.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value188.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value189 = f32tof16(normalize(float3(product98, product97, product99)) * 0.5 + 0.5);
                            uint2 value190 = value189.xy << uint2(17u, 6u);

                            g_particles.Store(value160 + g_fieldOffsets[3].z,
                                ((value190.y & 0x1ffc00u & 0x1fffffu) | (value190.x & 0xffe00000u))
                                + (value189.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value191 = uint(min(blended8, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value192 = deadListValue * g_particleStride;
                    uint3 value193 = value192 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value193.x,
                        uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    g_particles.Store3(value193.z, uint3(asuint(product98), asuint(product97), asuint(product99)));
                    g_particles.Store(value193.y, (value191 << 20)
                        | (uint(min(float(value191) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value154 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value138 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition6 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value194 = g_syncVelocityAndSize ? value21 : value147;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value195 = uint(g_behaviourFields[index4].w);
                        bool condition7 = value195 == g_fieldOffsets[1].z;
                        uint value196 = (condition6 && condition7 ? value194 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value197 = (value196 ^ value196 >> (value196 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX5 = asfloat(((value197 ^ value197 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value192 + value195,
                            asuint((condition7 ? value154 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                        uint value198 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value199 = (value198 ^ value198 >> (value198 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value199 ^ value199 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value201 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value200 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value202 = value201.x * value201.y + value200.x;
                        uint value203 = value201.y * value202 + value201.x;
                        uint value204 = value202 * value203 + value201.y;
                        uint value205 = value203 >> 16u ^ value203;
                        uint value206 = value204 >> 16u ^ value204;
                        uint value207 = value205 * value206 + (value202 >> 16u ^ value202);
                        uint value208 = value206 * value207 + value205;
                        uint value209 = value207 >> 9u;
                        uint value210 = value208 >> 9u;
                        uint value211 = value207 * value208 + value206 >> 9u;
                        float3 value212 = g_randomAxis
                            ? float3(asfloat(value209 + 0x3f800000u) - 1.0, asfloat(value210 + 0x3f800000u) - 1.0,
                            asfloat(value211 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value213 = (value200.y ^ value200.y >> (value200.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value214 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value215 = (value213 ^ value213 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value216 = (value215 ^ value215 >> (value215 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum144 = asfloat(((value216 ^ value216 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended11 = lerp(g_fromAngleModifier, g_toAngleModifier, sum144);
                        uint3 value217 = f32tof16(dot(value212, value212) < 1e-07 ? 0.5 : normalize(value212) * 0.5
                            + 0.5);
                        uint2 value218 = value217.xy << uint2(17u, 6u);

                        g_particles.Store2(value192 + g_fieldOffsets[0].w,
                            uint2(((value218.y & 0x1ffc00u & 0x1fffffu) | (value218.x & 0xffe00000u))
                            + (value217.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended11 : lerp(value214.x, value214.y, sum144))));
                    }

                    float4 value219;

                    if (condition)
                    {
                        g_particles.Store3(value192 + g_fieldOffsets[2].z, asuint(value17));

                        float product102 = float(asuint(value16) >> 24u) * g_colorModifier.x;
                        float2 product103 = float2(asuint(value16) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value219 = g_injectAlbedoColor
                            ? float4(product102 * 0.003921569, product103 * 0.003921569, float(asuint(value16) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value219 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value192 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct1), asuint(dotProduct2), asuint(dotProduct3)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value219 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value138, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value220 = uint4(value219 * 255.0);

                        g_particles.Store(value192 + g_fieldOffsets[2].w, (value220.w & 255u)
                            | (((value220.x << 24) | ((((value220.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value220.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value221 = f32tof16(normalize(float3(product98, product97, product99)) * 0.5 + 0.5);
                        uint2 value222 = value221.xy << uint2(17u, 6u);

                        g_particles.Store(value192 + g_fieldOffsets[3].z,
                            ((value222.y & 0x1ffc00u & 0x1fffffu) | (value222.x & 0xffe00000u))
                            + (value221.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value223 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value224 = (value223 ^ value223 >> (value223 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value224 ^ value224 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value225 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value225, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value225, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint value226 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
                uint value228 = (value226 ^ value226 >> (value226 >> 28u) + 4u) * 0x108ef2d9u;
                uint value229 = ((value228 ^ value228 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value230 = (value229 ^ value229 >> (value229 >> 28u) + 4u) * 0x108ef2d9u;
                uint value231 = value230 ^ value230 >> 22u;
                bool condition8 = g_fieldOffsets[2].z != 0u;
                float value239;
                float3 value240;

                if (condition8)
                {
                    uint value232 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value233 = uint(float(uint(g_particleTime)) * 10024.0 + float(value231)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value234 = (value233 ^ value233 >> (value233 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value235 = value234 >> 22u;
                    uint value236 = uint(float(value232)
                        * (asfloat(((value234 ^ value235) >> 9u) + 0x3f800000u) - 1.0));
                    uint value237 = value231 * 0x2c9277b5u + 0xac564b05u;
                    uint value238 = (value237 ^ value237 >> (value237 >> 28u) + 4u) * 0x108ef2d9u;

                    value231 = value238 ^ value238 >> 22u;
                    value239 = g_meshSamplesStatic[value236].normal.w;
                    value240 = mul(float4(g_meshSamplesStatic[value236].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value239 = 0.0;
                    value240 = 0.0;
                }

                float3 sum145 = g_epicenterOffsetModifier + g_segmentParams0.xyz;
                float3 sum146 = g_epicenterOffsetModifier + g_segmentParams1.xyz;
                uint value242 = value231 * 0x2c9277b5u + 0xac564b05u;
                uint value243 = (value242 ^ value242 >> (value242 >> 28u) + 4u) * 0x108ef2d9u;
                uint value244 = value243 ^ value243 >> 22u;
                float sum147 = asfloat((value244 >> 9u) + 0x3f800000u) - 1.0;
                float3 blended12 = lerp(sum145, sum146, sum147);
                uint value342 = groupID.x << 5u;
                uint value343 = value342 + 32u;
                float sum162, sum163, sum164;
                uint value259;
                uint3 value227;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    value227 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                    uint4 value250 = value227.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                        + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                    uint value251 = value250.y * value250.z + value250.x;
                    uint value252 = value250.z * value251 + value250.y;
                    uint value253 = value251 * value252 + value250.z;
                    uint value254 = value252 >> 16u ^ value252;
                    uint value255 = value253 >> 16u ^ value253;
                    uint value256 = value254 * value255 + (value251 >> 16u ^ value251);
                    uint value257 = value255 * value256 + value254;
                    float sum156 = asfloat((value256 >> 9u) + 0x3f800000u) - 1.0;
                    float sum157 = asfloat((value257 >> 9u) + 0x3f800000u) - 1.0;
                    float sum158 = asfloat((value256 * value257 + value255 >> 9u) + 0x3f800000u) - 1.0;
                    uint value258 = (value250.w ^ value250.w >> (value250.w >> 28u) + 4u) * 0x108ef2d9u;

                    value259 = value258 ^ value258 >> 22u;

                    uint2 value260 = (value259 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value261 = value260.x * value260.y + (value259 * 0x19660du + 0x3c6ef35fu);
                    uint value262 = value260.y * value261 + value260.x;
                    uint value263 = value261 * value262 + value260.y;
                    uint value264 = value262 >> 16u ^ value262;
                    uint value265 = value263 >> 16u ^ value263;
                    uint value266 = value264 * value265 + (value261 >> 16u ^ value261);
                    uint value267 = value265 * value266 + value264;
                    float sum159 = asfloat((value266 >> 9u) + 0x3f800000u) - 1.5;
                    float sum160 = asfloat((value267 >> 9u) + 0x3f800000u) - 1.5;
                    float sum161 = asfloat((value266 * value267 + value265 >> 9u) + 0x3f800000u) - 1.5;

                    sum162 = sum156 * abs(g_randomizeEpicenterPos.x)
                        * float((0.0 < sum159 ? 1 : 0) + (sum159 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                    sum163 = sum157 * abs(g_randomizeEpicenterPos.y)
                        * float((0.0 < sum160 ? 1 : 0) + (sum160 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                    sum164 = sum158 * abs(g_randomizeEpicenterPos.z)
                        * float((0.0 < sum161 ? 1 : 0) + (sum161 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                }

                float sum165, sum168, sum166, sum167, sum169, sum170;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                    || DirectionModes == 6)
                {
                    uint2 value268 = (value244 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value270 = value268.x * value268.y + (value244 * 0x19660du + 0x3c6ef35fu);
                    uint value271 = value268.y * value270 + value268.x;
                    uint value272 = value270 * value271 + value268.y;
                    uint value273 = value271 >> 16u ^ value271;
                    uint value274 = value272 >> 16u ^ value272;
                    uint value275 = value273 * value274 + (value270 >> 16u ^ value270);
                    uint value276 = value274 * value275 + value273;

                    sum165 = asfloat((value275 >> 9u) + 0x3f800000u) - 1.0;
                    sum166 = asfloat((value276 >> 9u) + 0x3f800000u) - 1.0;
                    sum167 = asfloat((value275 * value276 + value274 >> 9u) + 0x3f800000u) - 1.0;

                    if (DirectionModes == 3)
                    {
                        sum168 = sum165 * 2.0 - 1.0;
                        sum169 = sum166 * 2.0 - 1.0;
                        sum170 = sum167 * 2.0 - 1.0;
                    }
                }

                float sum176, sum177, sum178;
                float3 value291;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value269 = value244 * 0x2c9277b5u + 0xac564b05u;
                    uint value277 = (value269 ^ value269 >> (value269 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value278 = value277 ^ value277 >> 22u;
                    float2 value241, product105;

                    if (DirectionModes == 11)
                    {
                        value241 = max(g_directionParams2.xy, 0.0);
                        product105 = value241 * value241;
                    }

                    float product111, value248;
                    float2 value247;
                    float3 value249, product112;

                    if (DirectionModes >= 11)
                    {
                        float3 sum148 = sum146 - sum145;
                        float3 product104 = sum147 * sum148;
                        float product106 = g_directionParams2.z * 0.017453292;
                        float3 value246 = dot(product104, product104) < 1e-07 ? 0.0 : normalize(product104);
                        float3 sum149 = value246 + (0.999 < value246.y ? 0.001 : 0.0);
                        float2 product107 = sum149.yz * 0.0;
                        float sum150 = sum149.z - product107.x;
                        float2 product108 = sum149.xy * 0.0;
                        float sum151 = product108.y - sum149.x;
                        float dotProduct8 = dot(float2(sum150, sum151), float2(sum150, sum151));
                        bool condition10 = dotProduct8 < 1e-07;

                        value248 = condition10 ? 0.0 : rsqrt(dotProduct8) * (product108.x - product107.y);
                        value247 = condition10 ? 0.0 : normalize(float2(sum150, sum151));

                        float2 product109 = sum149.xy * value247.yx;
                        float2 product110 = sum149.yz * value247.yx;
                        float sum152 = product110.x - sum149.z * value248;
                        float sum153 = product110.y - product109.x;
                        float sum154 = sum149.x * value248 - product109.y;
                        float sum171 = asfloat((value278 >> 9u) + 0x3f800000u) - 1.5;

                        product111 = float((0.0 < sum171 ? 1 : 0) + (sum171 < 0.0 ? -1 : 0)) * sin(product106);
                        product112 = sum149 * cos(product106);

                        float particleCurvesX6;

                        if (DirectionModes == 11)
                        {
                            float value245 = dot(sum148, sum148) < 1e-07 ? 0.0 : sum147 * length(sum148);
                            bool condition9 = value241.x >= value245;

                            particleCurvesX6 = condition9 ? value241.y
                                - sqrt((1.0 - value245 * value245 / product105.x) * product105.y) : 0.0;
                        }
                        else
                        {
                            particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(sum147 * 0.984375 + 0.0078125, 0.5, g_initialDirectionCurve), 0.0).x;
                        }

                        float3 sum155 = (dot(float3(sum152, sum153, sum154), float3(sum152, sum153, sum154)) < 1e-07
                            ? 0.0 : normalize(float3(sum152, sum153, sum154))) * particleCurvesX6 + sum149;

                        value249 = dot(sum155, sum155) < 1e-07 ? 0.0 : normalize(sum155);
                    }

                    float sum179, sum180, sum181;

                    if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        uint value280 = value278 * 0x2c9277b5u + 0xac564b05u;
                        uint value288 = (value280 ^ value280 >> (value280 >> 28u) + 4u) * 0x108ef2d9u;

                        value244 = value288 ^ value288 >> 22u;

                        if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                        {
                            uint2 value279 = (value278 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value281 = value279.x * value279.y + (value278 * 0x19660du + 0x3c6ef35fu);
                            uint value282 = value279.y * value281 + value279.x;
                            uint value283 = value281 * value282 + value279.y;
                            uint value284 = value282 >> 16u ^ value282;
                            uint value285 = value283 >> 16u ^ value283;
                            uint value286 = value284 * value285 + (value281 >> 16u ^ value281);
                            uint value287 = value285 * value286 + value284;
                            float sum172 = asfloat((value286 >> 9u) + 0x3f800000u) - 1.5;
                            float sum173 = asfloat((value287 >> 9u) + 0x3f800000u) - 1.5;
                            float sum174 = asfloat((value286 * value287 + value285 >> 9u) + 0x3f800000u) - 1.5;

                            sum176 = sum165 * abs(g_randomizeEpicenterDir.x)
                                * float((0.0 < sum172 ? 1 : 0) + (sum172 < 0.0 ? -1 : 0)) + sum162;
                            sum177 = sum166 * abs(g_randomizeEpicenterDir.y)
                                * float((0.0 < sum173 ? 1 : 0) + (sum173 < 0.0 ? -1 : 0)) + sum163;
                            sum178 = sum167 * abs(g_randomizeEpicenterDir.z)
                                * float((0.0 < sum174 ? 1 : 0) + (sum174 < 0.0 ? -1 : 0)) + sum164;

                            if (DirectionModes == 1)
                            {
                                sum179 = blended12.x - sum176;
                                sum180 = blended12.y - sum177;
                                sum181 = blended12.z - sum178;
                            }
                        }
                    }
                    else
                    {
                        value244 = value278;
                    }

                    float value289, blended14;
                    float2 blended13;

                    if (DirectionModes >= 11)
                    {
                        float sum175 = asfloat((value244 >> 9u) + 0x3f800000u) - 1.0;

                        blended14 = lerp(value249.y, value248 * product111 + product112.y, sum175);
                        blended13 = lerp(value249.xz, value247 * product111 + product112.xz, sum175);
                    }
                    else if (DirectionModes == 1)
                    {
                        value289 = dot(float3(sum179, sum180, sum181), float3(sum179, sum180, sum181));
                    }
                    else if (DirectionModes == 3)
                    {
                        value289 = dot(float3(sum168, sum169, sum170), float3(sum168, sum169, sum170));
                    }

                    float3 value290;

                    if (DirectionModes >= 11)
                    {
                        value289 = dot(float3(blended13.x, blended14, blended13.y),
                            float3(blended13.x, blended14, blended13.y));
                    }
                    else if (DirectionModes == 1)
                    {
                        value290 = normalize(float3(sum179, sum180, sum181));
                    }
                    else if (DirectionModes == 3)
                    {
                        value290 = normalize(float3(sum168, sum169, sum170));
                    }

                    if (DirectionModes >= 11)
                    {
                        value290 = normalize(float3(blended13.x, blended14, blended13.y));
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value291 = value289 < 1e-07 ? 0.0 : value290;
                    }
                }

                float product183, value341, product184, product185;

                if (g_asymmetryEnabled)
                {
                    float value338, value339, value340;
                    uint value315, value297, value314, value299, value298;

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        uint3 value292 = value227 * 0x19660du + 0x3c6ef35fu;
                        uint value293 = value292.y * value292.z + value292.x;
                        uint value294 = value292.z * value293 + value292.y;
                        uint value295 = value293 * value294 + value292.z;
                        uint value296 = value294 >> 16u ^ value294;

                        value297 = value295 >> 16u ^ value295;
                        value298 = value296 * value297 + (value293 >> 16u ^ value293);
                        value299 = value297 * value298 + value296;
                    }
                    else
                    {
                        uint value308;

                        if (DirectionModes == 1 || DirectionModes == 5)
                        {
                            uint value300 = value259 * 0x2c9277b5u + 0xac564b05u;
                            uint value301 = (value300 ^ value300 >> (value300 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value302 = value301 ^ value301 >> 22u;
                            uint2 value303 = (value302 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint value304 = value303.x * value303.y + (value302 * 0x19660du + 0x3c6ef35fu);
                            uint value305 = value303.y * value304 + value303.x;
                            uint value306 = value304 * value305 + value303.y;
                            uint value307 = value305 >> 16u ^ value305;

                            value308 = value306 >> 16u ^ value306;
                            value298 = value307 * value308 + (value304 >> 16u ^ value304);
                            value299 = value308 * value298 + value307;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value338 = value291.x;
                        }
                        else if (DirectionModes == 5)
                        {
                            value338 = -sum176;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value339 = value291.y;
                        }
                        else if (DirectionModes == 5)
                        {
                            value339 = -sum177;
                        }

                        if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                        {
                            value340 = value291.z;
                        }
                        else if (DirectionModes == 5)
                        {
                            value340 = -sum178;
                        }

                        if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                            || DirectionModes == 12)
                        {
                            uint3 value309 = g_particleEmitterSeed * 7313u * 0x19660du
                                + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                            uint value310 = value309.y * value309.z + value309.x;
                            uint value311 = value309.z * value310 + value309.y;
                            uint value312 = value310 * value311 + value309.z;
                            uint value313 = value311 >> 16u ^ value311;

                            value314 = value312 >> 16u ^ value312;
                            value315 = value313 * value314 + (value310 >> 16u ^ value310);
                            value299 = value314 * value315 + value313;
                        }
                        else
                        {
                            value315 = value298 * value299 + value308;
                        }
                    }

                    if (DirectionModes == 2 || DirectionModes == 6)
                    {
                        value315 = value298 * value299 + value297;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value298 = value315 * value299 + value314;
                    }

                    float product113 = g_noiseParameters1.x * (asfloat((value315 >> 9u) + 0x3f800000u) - 1.0);
                    float sum182 = g_noiseParameters1.x * (asfloat((value299 >> 9u) + 0x3f800000u) - 1.0) + blended12.y;
                    float product114 = g_noiseParameters1.x * (asfloat((value298 >> 9u) + 0x3f800000u) - 1.0);
                    float value316;

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        value316 = product113;
                    }
                    else
                    {
                        value316 = product114;
                        product114 = product113;
                    }

                    float sum183 = value316 + blended12.x;
                    float sum184 = product114 + blended12.z;
                    float value317 = 1.0;
                    float value318 = 0.0;
                    float value319 = 0.0;
                    float value322 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value320 = 0.0;
                    float value321 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float product115 = sum183 * value322;
                        float product116 = sum182 * value322;
                        float product117 = sum184 * value322;
                        float product118 = sum183 * value322;
                        float product119 = sum182 * value322;
                        float product120 = sum184 * value322;
                        float sum186, sum190, product129, product130, sum195, sum218, sum220, sum227, product151,
                            sum267, product177, product180, sum270, product182, sum222, sum223, sum254, sum256, sum258,
                            sum224, sum226, sum261, sum264, sum228, sum269, product149, product176, product150, sum229,
                            product179, sum272, sum231, product147, product178, product148, sum215, product181, sum271;
                        float3 sum230, sum273;

                        if (DirectionModes == 0)
                        {
                            float value323 = floor(product115);
                            float value324 = floor(product116);
                            float value325 = floor(product117);
                            float sum185 = product118 - value323;

                            sum186 = product119 - value324;
                            sum231 = product120 - value325;

                            float sum232 = sum231 - 1.0;
                            float sum233 = value323 - floor(value323 * 0.014492754) * 69.0;
                            float sum234 = value324 - floor(value324 * 0.014492754) * 69.0;
                            float sum235 = value325 - floor(value325 * 0.014492754) * 69.0;
                            float sum236 = sum233 + 50.0;
                            float sum237 = sum234 + 161.0;
                            float sum238 = (67.5 >= sum233 ? 1.0 : 0.0) * (sum233 + 1.0) + 50.0;
                            float sum239 = (67.5 >= sum234 ? 1.0 : 0.0) * (sum234 + 1.0) + 161.0;
                            float product152 = sum236 * sum236;
                            float product153 = sum237 * sum237;
                            float product154 = sum238 * sum238;
                            float product155 = sum239 * sum239;
                            float product156 = product153 * product152;
                            float product157 = product153 * product154;
                            float product158 = product155 * product152;
                            float product159 = product155 * product154;
                            float3 ratio9 = rcp(sum235 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio10 = rcp((67.5 >= sum235 ? 1.0 : 0.0) * (sum235 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum240 = frac(ratio9 * product156) - 0.49999;
                            float3 sum241 = frac(ratio9 * product157) - 0.49999;
                            float3 sum242 = frac(ratio9 * product158) - 0.49999;
                            float3 sum243 = frac(ratio9 * product159) - 0.49999;
                            float3 sum244 = frac(ratio10 * product156) - 0.49999;
                            float3 sum245 = frac(ratio10 * product157) - 0.49999;
                            float3 sum246 = frac(ratio10 * product158) - 0.49999;
                            float3 sum247 = frac(ratio10 * product159) - 0.49999;
                            float2 product160 = sum240.xz * sum240.xz;
                            float2 product161 = sum241.xz * sum241.xz;
                            float2 product162 = sum242.xz * sum242.xz;
                            float2 product163 = sum243.xz * sum243.xz;
                            float2 product164 = sum244.xz * sum244.xz;
                            float2 product165 = sum245.xz * sum245.xz;
                            float2 product166 = sum246.xz * sum246.xz;
                            float2 product167 = sum247.xz * sum247.xz;
                            float3 product168 = sum240 * rsqrt(product160.y + (product160.x + sum240.y * sum240.y));
                            float3 product169 = sum241 * rsqrt(product161.y + (product161.x + sum241.y * sum241.y));
                            float3 product171 = sum243 * rsqrt(product163.y + (product163.x + sum243.y * sum243.y));
                            float3 product170 = sum242 * rsqrt(product162.y + (product162.x + sum242.y * sum242.y));
                            float3 product172 = sum244 * rsqrt(product164.y + (product164.x + sum244.y * sum244.y));
                            float3 product173 = sum245 * rsqrt(product165.y + (product165.x + sum245.y * sum245.y));
                            float3 product175 = sum247 * rsqrt(product167.y + (product167.x + sum247.y * sum247.y));
                            float3 product174 = sum246 * rsqrt(product166.y + (product166.x + sum246.y * sum246.y));
                            float sum248 = sum185 - 1.0;
                            float2 sum249 = sum186 + float2(0.0, -1.0);
                            float sum250 = sum231 * product168.z + (sum185 * product168.x + product168.y * sum249.x);
                            float sum251 = sum231 * product170.z + (sum185 * product170.x + product170.y * sum249.y);
                            float sum252 = sum232 * product172.z + (sum185 * product172.x + product172.y * sum249.x);
                            float sum253 = sum232 * product174.z + (sum185 * product174.x + product174.y * sum249.y);

                            sum254 = sum231 * product169.z + (sum248 * product169.x + product169.y * sum249.x) - sum250;

                            float3 sum255 = product169 - product168;

                            sum256 = sum251 - sum250;

                            float3 sum257 = product170 - product168;

                            sum258 = sum252 - sum250;

                            float3 sum259 = product172 - product168;
                            float3 sum260 = product171 - product170;

                            sum261 = sum231 * product171.z + (sum248 * product171.x + product171.y * sum249.y) - sum251
                                - sum254;

                            float3 sum262 = product173 - product172;
                            float sum263 = sum232 * product173.z + (sum248 * product173.x + product173.y * sum249.x)
                                - sum252;

                            sum264 = sum263 - sum254;

                            float3 sum265 = sum262 - sum255;
                            float3 sum266 = product174 - product172;

                            sum267 = sum253 - sum252 - sum256;

                            float3 sum268 = product175 - product174 - sum262 - (sum260 - sum255);

                            sum269 = sum232 * product175.z + (sum248 * product175.x + product175.y * sum249.y) - sum253
                                - sum263 - sum261;
                            product176 = sum185 * sum185;
                            product177 = sum186 * sum186;
                            product178 = sum231 * sum231;
                            product179 = sum185 * product176 * (sum185 * (sum185 * 6.0 - 15.0) + 10.0);
                            product180 = sum186 * product177 * (sum186 * (sum186 * 6.0 - 15.0) + 10.0);
                            product181 = sum231 * product178 * (sum231 * (sum231 * 6.0 - 15.0) + 10.0);
                            sum270 = sum186 * 30.0 - 60.0;
                            sum271 = sum231 * 30.0 - 60.0;
                            sum272 = sum185 * (sum185 * 30.0 - 60.0) + 30.0;
                            sum273 = product181 * (product179 * (product180 * sum268 + sum265) + sum259)
                                + (product180 * lerp(sum257, sum266, product181)
                                + (product179 * lerp(sum255, sum260, product180) + product168));
                            product182 = sum269 * product179;
                        }
                        else
                        {
                            float value326 = floor(product118);
                            float sum187 = value326 - floor(value326 * 0.014492754) * 69.0;
                            float sum188 = sum187 + 50.0;
                            float sum189 = (67.5 >= sum187 ? 1.0 : 0.0) * (sum187 + 1.0) + 50.0;
                            float product121 = sum188 * sum188;
                            float product122 = sum189 * sum189;
                            float value327 = floor(product119);

                            sum190 = product116 - value327;

                            float sum191 = value327 - floor(value327 * 0.014492754) * 69.0;
                            float sum192 = sum191 + 161.0;
                            float sum193 = (67.5 >= sum191 ? 1.0 : 0.0) * (sum191 + 1.0) + 161.0;
                            float product123 = sum192 * sum192;
                            float product124 = sum193 * sum193;
                            float product125 = product123 * product121;
                            float product126 = product123 * product122;
                            float product127 = product124 * product121;
                            float product128 = product124 * product122;
                            float2 sum194 = sum190 + float2(0.0, -1.0);

                            product129 = sum190 * sum190;
                            product130 = sum190 * product129 * (sum190 * (sum190 * 6.0 - 15.0) + 10.0);
                            sum195 = sum190 * 30.0 - 60.0;

                            float value328 = floor(product120);
                            float sum196 = product117 - value328;
                            float sum197 = sum196 - 1.0;
                            float sum198 = value328 - floor(value328 * 0.014492754) * 69.0;
                            float3 ratio7 = rcp(sum198 * float3(48.50039, 65.29412, 63.9346)
                                + float3(635.2987, 682.3575, 668.9265));
                            float3 ratio8 = rcp((67.5 >= sum198 ? 1.0 : 0.0) * (sum198 + 1.0)
                                * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                            float3 sum199 = frac(ratio7 * product125) - 0.49999;
                            float3 sum200 = frac(ratio7 * product126) - 0.49999;
                            float3 sum201 = frac(ratio7 * product127) - 0.49999;
                            float3 sum202 = frac(ratio7 * product128) - 0.49999;
                            float3 sum203 = frac(ratio8 * product125) - 0.49999;
                            float3 sum204 = frac(ratio8 * product126) - 0.49999;
                            float3 sum205 = frac(ratio8 * product127) - 0.49999;
                            float3 sum206 = frac(ratio8 * product128) - 0.49999;
                            float2 product131 = sum199.xz * sum199.xz;
                            float2 product132 = sum200.xz * sum200.xz;
                            float2 product133 = sum201.xz * sum201.xz;
                            float2 product134 = sum202.xz * sum202.xz;
                            float2 product135 = sum203.xz * sum203.xz;
                            float2 product136 = sum204.xz * sum204.xz;
                            float2 product137 = sum205.xz * sum205.xz;
                            float2 product138 = sum206.xz * sum206.xz;
                            float3 product139 = sum199 * rsqrt(product131.y + (product131.x + sum199.y * sum199.y));
                            float3 product140 = sum200 * rsqrt(product132.y + (product132.x + sum200.y * sum200.y));
                            float3 product142 = sum202 * rsqrt(product134.y + (product134.x + sum202.y * sum202.y));
                            float3 product141 = sum201 * rsqrt(product133.y + (product133.x + sum201.y * sum201.y));
                            float3 product143 = sum203 * rsqrt(product135.y + (product135.x + sum203.y * sum203.y));
                            float3 product144 = sum204 * rsqrt(product136.y + (product136.x + sum204.y * sum204.y));
                            float3 product146 = sum206 * rsqrt(product138.y + (product138.x + sum206.y * sum206.y));
                            float3 product145 = sum205 * rsqrt(product137.y + (product137.x + sum205.y * sum205.y));
                            float3 sum207 = product140 - product139;
                            float3 sum208 = product141 - product139;
                            float3 sum209 = product143 - product139;
                            float3 sum210 = product142 - product141;
                            float3 sum211 = product144 - product143;
                            float3 sum212 = sum211 - sum207;
                            float3 sum213 = product145 - product143;
                            float3 sum214 = product146 - product145 - sum211 - (sum210 - sum207);

                            product147 = sum196 * sum196;
                            product148 = sum196 * product147 * (sum196 * (sum196 * 6.0 - 15.0) + 10.0);
                            sum215 = sum196 * (sum196 * 30.0 - 60.0) + 30.0;

                            float sum216 = product115 - value326;
                            float sum217 = sum216 - 1.0;

                            sum218 = sum196 * product139.z + (sum216 * product139.x + product139.y * sum194.x);

                            float sum219 = sum196 * product141.z + (sum216 * product141.x + product141.y * sum194.y);

                            sum220 = sum197 * product143.z + (sum216 * product143.x + product143.y * sum194.x);

                            float sum221 = sum197 * product145.z + (sum216 * product145.x + product145.y * sum194.y);

                            sum222 = sum196 * product140.z + (sum217 * product140.x + product140.y * sum194.x) - sum218;
                            sum223 = sum219 - sum218;
                            sum224 = sum196 * product142.z + (sum217 * product142.x + product142.y * sum194.y) - sum219
                                - sum222;

                            float sum225 = sum197 * product144.z + (sum217 * product144.x + product144.y * sum194.x)
                                - sum220;

                            sum226 = sum225 - sum222;
                            sum227 = sum221 - sum220 - sum223;
                            sum228 = sum197 * product146.z + (sum217 * product146.x + product146.y * sum194.y) - sum221
                                - sum225 - sum224;
                            product149 = sum216 * sum216;
                            product150 = sum216 * product149 * (sum216 * (sum216 * 6.0 - 15.0) + 10.0);
                            sum229 = sum216 * (sum216 * 30.0 - 60.0) + 30.0;
                            sum230 = product148 * (product150 * (product130 * sum214 + sum212) + sum209)
                                + (product130 * lerp(sum208, sum213, product148)
                                + (product150 * lerp(sum207, sum210, product130) + product139));
                            product151 = sum228 * product150;
                        }

                        float value329;

                        if (DirectionModes == 0)
                        {
                            value329 = dot(float4(sum254, sum261 * product180, product181 * sum264, product181
                                * (sum269 * product180)), (product176 * sum272).xxxx) + sum273.x;
                        }
                        else
                        {
                            value329 = sum230.x + dot(float4(sum222, sum224 * product130, product148 * sum226,
                                product148 * (sum228 * product130)), (sum229 * product149).xxxx);
                        }

                        float value330;

                        if (DirectionModes == 0)
                        {
                            value330 = dot(float4(sum256, product179 * sum261, product181 * sum267, product181
                                * product182), (product177 * (sum186 * sum270 + 30.0)).xxxx) + sum273.y;
                        }
                        else
                        {
                            value330 = dot(float4(sum223, sum224 * product150, product148 * sum227, product148
                                * product151), ((sum190 * sum195 + 30.0) * product129).xxxx) + sum230.y;
                        }

                        float value331;

                        if (DirectionModes == 0)
                        {
                            value331 = dot(float4(sum258, product179 * sum264, product180 * sum267, product180
                                * product182), (product178 * (sum231 * sum271 + 30.0)).xxxx) + sum273.z;
                        }
                        else
                        {
                            value331 = dot(float4(sum220 - sum218, product150 * sum226, product130 * sum227, product130
                                * product151), (sum215 * product147).xxxx) + sum230.z;
                        }

                        value318 += value317;
                        value319 += value317 * value329 * 1.1547005;
                        value322 *= g_noiseParameters0.w;
                        index5 += 1;
                        value320 += value317 * value330 * 1.1547005;
                        value321 += value317 * value331 * 1.1547005;
                        value317 *= g_noiseParameters0.z;
                    }

                    float ratio11 = value319 / value318;
                    float value332;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value332 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value332 = ratio11;
                    }

                    float value333;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value333 = ratio11;
                    }
                    else
                    {
                        value333 = g_asymmetryInfluence.y;
                    }

                    float ratio12 = value320 / value318;
                    float value334;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value334 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value334 = ratio12;
                    }

                    float value335;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value335 = ratio12;
                    }
                    else
                    {
                        value335 = g_asymmetryInfluence.y;
                    }

                    float ratio13 = value321 / value318;
                    float value336;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value336 = g_asymmetryInfluence.y;
                    }
                    else
                    {
                        value336 = ratio13;
                    }

                    float value337;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value337 = ratio13;
                    }
                    else
                    {
                        value337 = g_asymmetryInfluence.y;
                    }

                    product183 = ratio11 * value332;
                    product184 = ratio12 * value334;
                    product185 = ratio13 * value336;

                    float product188 = ratio11 * g_noiseParameters1.z;
                    float product189 = ratio12 * g_noiseParameters1.z;
                    float product190 = ratio13 * g_noiseParameters1.z;

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5)
                    {
                        product183 += value338;
                        product184 += value339;
                        product185 += value340;
                    }

                    float product186 = value333 * product183;
                    float product187 = value335 * product184;

                    value341 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    blended12 = float3(blended12.x + (product186 * g_asymmetryInfluence.x + product188), blended12.y
                        + (product187 * g_asymmetryInfluence.x + product189), blended12.z
                        + (value337 * product185 * g_asymmetryInfluence.x + product190));
                }
                else
                {
                    value341 = 1.0;

                    if (DirectionModes == 0)
                    {
                        product183 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product183 = value291.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        product183 = -sum176;
                    }

                    if (DirectionModes == 0)
                    {
                        product184 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product184 = value291.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        product184 = -sum177;
                    }

                    if (DirectionModes == 0)
                    {
                        product185 = 0.0;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        product185 = value291.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        product185 = -sum178;
                    }
                }

                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value343);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value343);
                }

                uint2 sensorDataStaticXy1;

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value343 + 8u);
                }

                if (DirectionModes == 2 || !StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value344 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction7 = normalize(float3(f16tof32(value344 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value345 = abs(direction7.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 sum274 = value345 * direction7.yzx - direction7 * value345.yzx;
                float3 direction8;

                if ((DirectionModes == 4 || DirectionModes == 6) && StickToTerrain)
                {
                    direction8 = normalize(sum274.xzy);
                }

                float2 sum283;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    sum283 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                }

                float value346;
                float2 product192;
                float3 direction9;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    direction9 = normalize(sum274.zxy);
                    product192 = direction7.xz * direction9.xz;
                    value346 = direction9.y;
                }
                else
                {
                    value346 = direction8.x;
                    direction9 = direction8.yyz;
                }

                float3 product191 = direction7 * direction9.yzx;
                float sum275 = direction7.y * value346 - product191.z;
                float value347;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    value347 = product192.x;
                }
                else
                {
                    value347 = product191.x;
                }

                float sum277 = value347 - product191.y;
                float dotProduct9 = dot(float4(blended12, 1.0),
                    float4(direction9.z, sum275, direction7.x, asfloat(sensorDataStaticX1)));
                float dotProduct11 = dot(float4(blended12, 1.0),
                    float4(value346, sum277, direction7.z, asfloat(sensorDataStaticXy1.x)));
                float value354, dotProduct10;
                float3 direction12, direction13;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3
                    || DirectionModes == 11 || DirectionModes == 12 || DirectionModes == 5 || !StickToTerrain)
                {
                    float sum276 = product192.y - product191.x;
                    float sum278, sum280;

                    if (DirectionModes == 2)
                    {
                        sum278 = dotProduct9 - sum176;
                        sum280 = dotProduct11 - sum178;
                    }

                    float3 value348;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6 || !StickToTerrain)
                    {
                        dotProduct10 = dot(float4(blended12, 1.0),
                            float4(direction9.x, sum276, direction7.y, asfloat(sensorDataStaticSample2.y)));

                        if (DirectionModes == 2)
                        {
                            float sum279 = dotProduct10 - sum177;

                            value348 = dot(float3(sum278, sum279, sum280), float3(sum278, sum279, sum280)) < 1e-07
                                ? 0.0 : normalize(float3(sum278, sum279, sum280));
                            direction12 = normalize(value348);
                        }
                    }

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        float dotProduct12 = dot(float3(product183, product184, product185),
                            float3(direction9.z, sum275, direction7.x));
                        float dotProduct13 = dot(float3(product183, product184, product185),
                            float3(direction9.x, sum276, direction7.y));
                        float dotProduct14 = dot(float3(product183, product184, product185),
                            float3(direction9.y, sum277, direction7.z));

                        direction13 = normalize(float3(dotProduct12, dotProduct13, dotProduct14));
                        value354 = dot(float3(dotProduct12, dotProduct13, dotProduct14),
                            float3(dotProduct12, dotProduct13, dotProduct14));
                    }
                    else if (DirectionModes == 2)
                    {
                        value354 = dot(value348, value348);
                    }
                }

                if (DirectionModes == 6)
                {
                    value354 = dot(float3(-sum176, -sum177, -sum178), float3(-sum176, -sum177, -sum178));
                }

                bool condition11;
                float value356;
                float2 value357;

                if (DirectionModes != 4)
                {
                    condition11 = value354 < 1e-07;

                    float2 value355;
                    float3 direction11;

                    if (DirectionModes == 6)
                    {
                        direction11 = normalize(float3(-sum176, -sum177, -sum178));
                        value355 = direction11.yz;
                    }
                    else
                    {
                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value355 = direction13.xy;
                        }
                        else
                        {
                            value355 = direction12.zy;
                        }

                        if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                            || DirectionModes == 12 || DirectionModes == 5)
                        {
                            value356 = direction13.z;
                        }
                        else
                        {
                            value356 = direction12.x;
                        }
                    }

                    if (DirectionModes == 6)
                    {
                        value356 = direction11.x;
                    }

                    value357 = condition11 ? 0.0 : value355;
                }

                float product193, value353;
                float2 sum286;
                float3 direction10;

                if (DirectionModes == 4 || StickToTerrain)
                {
                    float sum281 = min(max(dotProduct9, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum282 = min(max(dotProduct11, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float value349 = min(sum283.x, max(floor(sum281 * g_atlasDescHM.grid.x), 0.0));
                    float value350 = min(sum283.y, max(floor(sum282 * g_atlasDescHM.grid.y), 0.0));
                    float sum284 = sum281 * g_atlasDescHM.grid.x - value349;
                    float sum285 = sum282 * g_atlasDescHM.grid.y - value350;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value349 + 0.5) * g_atlasDescHM.grid.z, (value350 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value351 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value352 = floor(atlasIndirectHMSample1.x - value351 / g_atlasDescHM.grid.z);
                    float blended15 = lerp((value352 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x, ((value352 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.x, sum284);
                    float blended16 = lerp((value351 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y, ((value351 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                        * g_atlasDescHM.tex.y, sum285);
                    float atlasTilesHMX1;
                    float2 blended17;

                    if (DirectionModes == 4)
                    {
                        float4 atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                            float2(blended15, blended16));

                        sum286 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                        product193 = sum286.x * -1.0;

                        if (StickToTerrain)
                        {
                            blended17 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                                frac(blended15 / g_atlasDescHM.tex.x + 0.5));
                            direction10 = normalize(float3(product193, 1.0, sum286.y));
                        }
                    }
                    else
                    {
                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(blended15, blended16), 0.0, 0.0)).x;
                    }

                    if (StickToTerrain)
                    {
                        if (DirectionModes == 4)
                        {
                            atlasTilesHMX1 = lerp(blended17.y, blended17.x,
                                frac(blended16 / g_atlasDescHM.tex.y + 0.5));
                        }

                        dotProduct10 = atlasTilesHMX1 + g_terrainOffset;
                    }
                    else
                    {
                        value353 = rsqrt(dot(float3(-sum286.x, 1.0, sum286.y), float3(product193, 1.0, sum286.y)));
                    }
                }

                float value358;

                if (DirectionModes != 4)
                {
                    value358 = value357.y;
                }
                else if (StickToTerrain)
                {
                    value358 = direction10.z;
                }
                else
                {
                    value358 = value353 * 1.0;
                }

                float value359;

                if (DirectionModes != 4)
                {
                    value359 = value357.x;
                }
                else if (StickToTerrain)
                {
                    value359 = direction10.y;
                }
                else
                {
                    value359 = value353 * sum286.y;
                }

                float value360;

                if (DirectionModes != 4)
                {
                    value360 = condition11 ? 0.0 : value356;
                }
                else if (StickToTerrain)
                {
                    value360 = direction10.x;
                }
                else
                {
                    value360 = value353 * product193;
                }

                float product202, value361, value377, product203, product201;
                uint value370;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value342 + 48u);

                    value361 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value362 = value244 * 0x2c9277b5u + 0xac564b05u;
                    uint value363 = (value362 ^ value362 >> (value362 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value364 = value363 ^ value363 >> 22u;
                    float particleCurvesX7 = asfloat((value364 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended18 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX7);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended18 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value361 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product194 = value341 * blended18;
                    uint value365 = (g_syncVelocityAndInertia ? value244 : value364) * 0x2c9277b5u + 0xac564b05u;
                    uint value366 = (value365 ^ value365 >> (value365 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value367 = value366 >> 22u;
                    uint value368 = value364 * 0x2c9277b5u + 0xac564b05u;
                    uint value369 = (value368 ^ value368 >> (value368 >> 28u) + 4u) * 0x108ef2d9u;

                    value370 = value369 ^ value369 >> 22u;

                    float3 product195 = direction7
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value366 ^ value367) >> 9u) + 0x3f800000u) - 1.0));
                    float product196 = value358 * product194;
                    float product197 = value359 * product194;
                    float value371;

                    if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                    {
                        value371 = product197;
                    }
                    else
                    {
                        value371 = product196;
                    }

                    float product198 = value360 * product194;
                    float value372;

                    if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5)
                    {
                        value372 = product197;
                    }
                    else
                    {
                        value372 = product198;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product198 = product196;
                        }
                        else
                        {
                            product198 = product197;
                        }
                    }

                    if (g_continuousPosition)
                    {
                        uint value373 = value370 * 0x2c9277b5u + 0xac564b05u;
                        uint value374 = (value373 ^ value373 >> (value373 >> 28u) + 4u) * 0x108ef2d9u;

                        value370 = value374 ^ value374 >> 22u;

                        float sum287 = asfloat((value370 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product199 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum287;

                        dotProduct9 += product199.x;
                        dotProduct11 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum287;
                        dotProduct10 += product199.y;
                    }

                    value377 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    product202 = value372 + product195.x;
                    product203 = product198 + product195.z;
                    product201 = value371 + product195.y;
                }
                else
                {
                    uint value375 = value244 * 0x2c9277b5u + 0xac564b05u;
                    uint value376 = (value375 ^ value375 >> (value375 >> 28u) + 4u) * 0x108ef2d9u;

                    value370 = value376 ^ value376 >> 22u;

                    float particleCurvesX8 = asfloat((value370 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended19 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX8);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended19 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product200 = value341 * blended19;

                    product201 = product200 * value358;
                    product202 = product200 * value359;
                    product203 = product200 * value360;
                    value377 = 1.0;
                    value361 = g_normalizedEmitterAge;

                    if (DirectionModes == 2 || DirectionModes == 4 || DirectionModes == 6)
                    {
                        float next1 = product203;

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product203 = product201;
                        }
                        else
                        {
                            product203 = product202;
                        }

                        if (DirectionModes == 4 && StickToTerrain || DirectionModes == 6)
                        {
                            product201 = product202;
                        }

                        product202 = next1;
                    }
                }

                uint value378 = value370 * 0x2c9277b5u + 0xac564b05u;
                uint value379 = (value378 ^ value378 >> (value378 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value379 ^ value379 >> 22u;
                float particleCurvesX9 = asfloat((index6 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended20 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX9);

                if (g_useEmitterLifetimeCurve)
                {
                    blended20 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value361 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct15 = dot(float3(product202, product201, product203),
                    float3(product202, product201, product203));

                if (0.5 < g_survivability.z)
                {
                    uint value380 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value381 = (value380 ^ value380 >> (value380 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value381 ^ value381 >> 22u;
                    float blended21 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct15 < blended21 * blended21)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value225, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value382 = uint(min(blended20, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value383 = deadListValue1 * g_particleStride;
                        uint3 value384 = value383 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value384.x,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        g_particles.Store3(value384.z,
                            uint3(asuint(product202), asuint(product201), asuint(product203)));
                        g_particles.Store(value384.y, (value382 << 20)
                            | (uint(min(float(value382) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value377 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value361 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition12 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value385 = g_syncVelocityAndSize ? value244 : value370;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value386 = uint(g_behaviourFields[index8].w);
                            bool condition13 = value386 == g_fieldOffsets[1].z;
                            uint value387 = (condition12 && condition13 ? value385 : index7) * 0x2c9277b5u
                                + 0xac564b05u;
                            uint value388 = (value387 ^ value387 >> (value387 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX10 = asfloat(((value388 ^ value388 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX10 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX10 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value383 + value386,
                                asuint((condition13 ? value377 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX10)));

                            uint value389 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value390 = (value389 ^ value389 >> (value389 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value390 ^ value390 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value392 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value391 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value393 = value392.x * value392.y + value391.x;
                            uint value394 = value392.y * value393 + value392.x;
                            uint value395 = value393 * value394 + value392.y;
                            uint value396 = value394 >> 16u ^ value394;
                            uint value397 = value395 >> 16u ^ value395;
                            uint value398 = value396 * value397 + (value393 >> 16u ^ value393);
                            uint value399 = value397 * value398 + value396;
                            uint value400 = value398 >> 9u;
                            uint value401 = value399 >> 9u;
                            uint value402 = value398 * value399 + value397 >> 9u;
                            float3 value403 = g_randomAxis
                                ? float3(asfloat(value400 + 0x3f800000u) - 1.0, asfloat(value401 + 0x3f800000u) - 1.0,
                                asfloat(value402 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value404 = (value391.y ^ value391.y >> (value391.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value405 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value406 = (value404 ^ value404 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value407 = (value406 ^ value406 >> (value406 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum288 = asfloat(((value407 ^ value407 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended22 = lerp(g_fromAngleModifier, g_toAngleModifier, sum288);
                            uint3 value408 = f32tof16(dot(value403, value403) < 1e-07 ? 0.5 : normalize(value403) * 0.5
                                + 0.5);
                            uint2 value409 = value408.xy << uint2(17u, 6u);

                            g_particles.Store2(value383 + g_fieldOffsets[0].w,
                                uint2(((value409.y & 0x1ffc00u & 0x1fffffu) | (value409.x & 0xffe00000u))
                                + (value408.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended22 : lerp(value405.x, value405.y, sum288))));
                        }

                        float4 value410;

                        if (condition8)
                        {
                            g_particles.Store3(value383 + g_fieldOffsets[2].z, asuint(value240));

                            float product204 = float(asuint(value239) >> 24u) * g_colorModifier.x;
                            float2 product205 = float2(asuint(value239) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value410 = g_injectAlbedoColor
                                ? float4(product204 * 0.003921569, product205 * 0.003921569,
                                float(asuint(value239) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value410 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value383 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value410 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value361, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value411 = uint4(value410 * 255.0);

                            g_particles.Store(value383 + g_fieldOffsets[2].w, (value411.w & 255u)
                                | (((value411.x << 24) | ((((value411.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value411.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value412 = f32tof16(normalize(float3(product202, product201, product203)) * 0.5
                                + 0.5);
                            uint2 value413 = value412.xy << uint2(17u, 6u);

                            g_particles.Store(value383 + g_fieldOffsets[3].z,
                                ((value413.y & 0x1ffc00u & 0x1fffffu) | (value413.x & 0xffe00000u))
                                + (value412.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value414 = uint(min(blended20, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value415 = deadListValue1 * g_particleStride;
                    uint3 value416 = value415 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value416.x,
                        uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    g_particles.Store3(value416.z, uint3(asuint(product202), asuint(product201), asuint(product203)));
                    g_particles.Store(value416.y, (value414 << 20)
                        | (uint(min(float(value414) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value377 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value361 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition14 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value417 = g_syncVelocityAndSize ? value244 : value370;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value418 = uint(g_behaviourFields[index9].w);
                        bool condition15 = value418 == g_fieldOffsets[1].z;
                        uint value419 = (condition14 && condition15 ? value417 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value420 = (value419 ^ value419 >> (value419 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX11 = asfloat(((value420 ^ value420 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value415 + value418,
                            asuint((condition15 ? value377 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                        uint value421 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value422 = (value421 ^ value421 >> (value421 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value422 ^ value422 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value424 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value423 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value425 = value424.x * value424.y + value423.x;
                        uint value426 = value424.y * value425 + value424.x;
                        uint value427 = value425 * value426 + value424.y;
                        uint value428 = value426 >> 16u ^ value426;
                        uint value429 = value427 >> 16u ^ value427;
                        uint value430 = value428 * value429 + (value425 >> 16u ^ value425);
                        uint value431 = value429 * value430 + value428;
                        uint value432 = value430 >> 9u;
                        uint value433 = value431 >> 9u;
                        uint value434 = value430 * value431 + value429 >> 9u;
                        float3 value435 = g_randomAxis
                            ? float3(asfloat(value432 + 0x3f800000u) - 1.0, asfloat(value433 + 0x3f800000u) - 1.0,
                            asfloat(value434 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value436 = (value423.y ^ value423.y >> (value423.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value437 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value438 = (value436 ^ value436 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value439 = (value438 ^ value438 >> (value438 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum289 = asfloat(((value439 ^ value439 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended23 = lerp(g_fromAngleModifier, g_toAngleModifier, sum289);
                        uint3 value440 = f32tof16(dot(value435, value435) < 1e-07 ? 0.5 : normalize(value435) * 0.5
                            + 0.5);
                        uint2 value441 = value440.xy << uint2(17u, 6u);

                        g_particles.Store2(value415 + g_fieldOffsets[0].w,
                            uint2(((value441.y & 0x1ffc00u & 0x1fffffu) | (value441.x & 0xffe00000u))
                            + (value440.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended23 : lerp(value437.x, value437.y, sum289))));
                    }

                    float4 value442;

                    if (condition8)
                    {
                        g_particles.Store3(value415 + g_fieldOffsets[2].z, asuint(value240));

                        float product206 = float(asuint(value239) >> 24u) * g_colorModifier.x;
                        float2 product207 = float2(asuint(value239) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value442 = g_injectAlbedoColor
                            ? float4(product206 * 0.003921569, product207 * 0.003921569, float(asuint(value239) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value442 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value415 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct9), asuint(dotProduct10), asuint(dotProduct11)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value442 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value361, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value443 = uint4(value442 * 255.0);

                        g_particles.Store(value415 + g_fieldOffsets[2].w, (value443.w & 255u)
                            | (((value443.x << 24) | ((((value443.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value443.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value444 = f32tof16(normalize(float3(product202, product201, product203)) * 0.5 + 0.5);
                        uint2 value445 = value444.xy << uint2(17u, 6u);

                        g_particles.Store(value415 + g_fieldOffsets[3].z,
                            ((value445.y & 0x1ffc00u & 0x1fffffu) | (value445.x & 0xffe00000u))
                            + (value444.z >> 5u & 1023u));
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

            float3 sum = g_epicenterOffsetModifier + g_segmentParams0.xyz;
            float3 sum1 = g_epicenterOffsetModifier + g_segmentParams1.xyz;
            uint value17 = value6 * 0x2c9277b5u + 0xac564b05u;
            uint value18 = (value17 ^ value17 >> (value17 >> 28u) + 4u) * 0x108ef2d9u;
            uint value19 = value18 ^ value18 >> 22u;
            float sum2 = asfloat((value19 >> 9u) + 0x3f800000u) - 1.0;
            float3 blended = lerp(sum, sum1, sum2);
            uint value44 = value19 * 0x2c9277b5u + 0xac564b05u;
            uint value52 = (value44 ^ value44 >> (value44 >> 28u) + 4u) * 0x108ef2d9u;
            uint value53 = value52 ^ value52 >> 22u;
            uint value56 = value53 * 0x2c9277b5u + 0xac564b05u;
            uint value64 = (value56 ^ value56 >> (value56 >> 28u) + 4u) * 0x108ef2d9u;
            uint value65 = value64 ^ value64 >> 22u;
            uint value130 = value65 * 0x2c9277b5u + 0xac564b05u;
            uint value131 = (value130 ^ value130 >> (value130 >> 28u) + 4u) * 0x108ef2d9u;
            uint value132 = value131 ^ value131 >> 22u;
            uint value133;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value133 = g_syncVelocityAndInertia ? value19 : value53;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value133 = g_syncVelocityAndInertia ? value65 : value132;
            }
            else
            {
                value133 = g_syncVelocityAndInertia ? value53 : value65;
            }

            uint value134 = value133 * 0x2c9277b5u + 0xac564b05u;
            uint value135 = (value134 ^ value134 >> (value134 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product89 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value135 ^ value135 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value138 = value132 * 0x2c9277b5u + 0xac564b05u;
            uint value139 = (value138 ^ value138 >> (value138 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value139 ^ value139 >> 22u;
            float sum17, sum28, sum29, sum27, sum18, sum19;
            uint value34;
            uint3 value2;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value2 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value25 = value2.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value26 = value25.y * value25.z + value25.x;
                uint value27 = value25.z * value26 + value25.y;
                uint value28 = value26 * value27 + value25.z;
                uint value29 = value27 >> 16u ^ value27;
                uint value30 = value28 >> 16u ^ value28;
                uint value31 = value29 * value30 + (value26 >> 16u ^ value26);
                uint value32 = value30 * value31 + value29;
                float sum11 = asfloat((value31 >> 9u) + 0x3f800000u) - 1.0;
                float sum12 = asfloat((value32 >> 9u) + 0x3f800000u) - 1.0;
                float sum13 = asfloat((value31 * value32 + value30 >> 9u) + 0x3f800000u) - 1.0;
                uint value33 = (value25.w ^ value25.w >> (value25.w >> 28u) + 4u) * 0x108ef2d9u;

                value34 = value33 ^ value33 >> 22u;

                uint2 value35 = (value34 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value36 = value35.x * value35.y + (value34 * 0x19660du + 0x3c6ef35fu);
                uint value37 = value35.y * value36 + value35.x;
                uint value38 = value36 * value37 + value35.y;
                uint value39 = value37 >> 16u ^ value37;
                uint value40 = value38 >> 16u ^ value38;
                uint value41 = value39 * value40 + (value36 >> 16u ^ value36);
                uint value42 = value40 * value41 + value39;
                float sum14 = asfloat((value41 >> 9u) + 0x3f800000u) - 1.5;
                float sum15 = asfloat((value42 >> 9u) + 0x3f800000u) - 1.5;
                float sum16 = asfloat((value41 * value42 + value40 >> 9u) + 0x3f800000u) - 1.5;

                sum17 = sum11 * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum14 ? 1 : 0) + (sum14 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                sum18 = sum12 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum15 ? 1 : 0) + (sum15 < 0.0 ? -1 : 0))
                    + g_directionParams0.y;
                sum19 = sum13 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum16 ? 1 : 0) + (sum16 < 0.0 ? -1 : 0))
                    + g_directionParams0.z;

                uint2 value55 = (value53 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value57 = value55.x * value55.y + (value53 * 0x19660du + 0x3c6ef35fu);
                uint value58 = value55.y * value57 + value55.x;
                uint value59 = value57 * value58 + value55.y;
                uint value60 = value58 >> 16u ^ value58;
                uint value61 = value59 >> 16u ^ value59;
                uint value62 = value60 * value61 + (value57 >> 16u ^ value57);
                uint value63 = value61 * value62 + value60;

                sum27 = asfloat((value62 >> 9u) + 0x3f800000u) - 1.5;
                sum28 = asfloat((value63 >> 9u) + 0x3f800000u) - 1.5;
                sum29 = asfloat((value62 * value63 + value61 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum20, sum23, sum21, sum22, sum24, sum25;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value43 = (value19 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value45 = value43.x * value43.y + (value19 * 0x19660du + 0x3c6ef35fu);
                uint value46 = value43.y * value45 + value43.x;
                uint value47 = value45 * value46 + value43.y;
                uint value48 = value46 >> 16u ^ value46;
                uint value49 = value47 >> 16u ^ value47;
                uint value50 = value48 * value49 + (value45 >> 16u ^ value45);
                uint value51 = value49 * value50 + value48;

                sum20 = asfloat((value50 >> 9u) + 0x3f800000u) - 1.0;
                sum21 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.0;
                sum22 = asfloat((value50 * value51 + value49 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum23 = sum20 * 2.0 - 1.0;
                    sum24 = sum21 * 2.0 - 1.0;
                    sum25 = sum22 * 2.0 - 1.0;
                }
            }

            float product2, particleCurvesX1, value23;
            float2 value22;
            float3 value24, product8;

            if (DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                particleCurvesX1 = asfloat((value65 >> 9u) + 0x3f800000u) - 1.0;

                float2 value16, product1;

                if (DirectionModes == 11)
                {
                    value16 = max(g_directionParams2.xy, 0.0);
                    product1 = value16 * value16;
                }

                if (DirectionModes >= 11)
                {
                    float3 sum3 = sum1 - sum;
                    float3 product = sum2 * sum3;

                    product2 = g_directionParams2.z * 0.017453292;

                    float3 value21 = dot(product, product) < 1e-07 ? 0.0 : normalize(product);
                    float3 sum4 = (0.999 < value21.y ? 0.001 : 0.0) + value21;
                    float2 product3 = sum4.yz * 0.0;
                    float sum5 = sum4.z - product3.x;
                    float2 product4 = sum4.xy * 0.0;
                    float sum6 = product4.y - sum4.x;
                    float dotProduct = dot(float2(sum5, sum6), float2(sum5, sum6));
                    bool condition2 = dotProduct < 1e-07;

                    value23 = condition2 ? 0.0 : rsqrt(dotProduct) * (product4.x - product3.y);
                    value22 = condition2 ? 0.0 : normalize(float2(sum5, sum6));

                    float2 product5 = sum4.xy * value22.yx;
                    float2 product6 = sum4.yz * value22.yx;
                    float sum7 = product6.x - sum4.z * value23;
                    float sum8 = product6.y - product5.x;
                    float sum9 = sum4.x * value23 - product5.y;

                    product8 = sum4 * cos(product2);

                    float particleCurvesX;

                    if (DirectionModes == 11)
                    {
                        float value20 = dot(sum3, sum3) < 1e-07 ? 0.0 : sum2 * length(sum3);
                        bool condition1 = value16.x >= value20;

                        particleCurvesX = condition1 ? value16.y
                            - sqrt((1.0 - value20 * value20 / product1.x) * product1.y) : 0.0;
                    }
                    else
                    {
                        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(sum2 * 0.984375 + 0.0078125, 0.5, g_initialDirectionCurve), 0.0).x;
                    }

                    float3 sum10 = (dot(float3(sum7, sum8, sum9), float3(sum7, sum8, sum9)) < 1e-07 ? 0.0
                        : normalize(float3(sum7, sum8, sum9))) * particleCurvesX + sum4;

                    value24 = dot(sum10, sum10) < 1e-07 ? 0.0 : normalize(sum10);
                }
            }

            float blended2;
            float2 blended1;
            uint value54;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
            {
                value54 = (value53 >> 9u) + 0x3f800000u;

                if (DirectionModes >= 11)
                {
                    float sum26 = asfloat(value54) - 1.5;
                    float product7 = float((0.0 < sum26 ? 1 : 0) + (sum26 < 0.0 ? -1 : 0)) * sin(product2);

                    blended2 = lerp(value24.y, value23 * product7 + product8.y, particleCurvesX1);
                    blended1 = lerp(value24.xz, value22 * product7 + product8.xz, particleCurvesX1);
                }
            }

            float sum30, sum33, value66, sum31, sum32, sum34, sum35;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value54 = (value132 >> 9u) + 0x3f800000u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum30 = sum20 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum27 ? 1 : 0) + (sum27 < 0.0 ? -1 : 0)) + sum17;
                    sum31 = sum21 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum28 ? 1 : 0) + (sum28 < 0.0 ? -1 : 0)) + sum18;
                    sum32 = sum22 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum29 ? 1 : 0) + (sum29 < 0.0 ? -1 : 0)) + sum19;

                    if (DirectionModes == 1)
                    {
                        sum33 = blended.x - sum30;
                        sum34 = blended.y - sum31;
                        sum35 = blended.z - sum32;
                        value66 = dot(float3(sum33, sum34, sum35), float3(sum33, sum34, sum35));
                    }
                }
            }
            else if (DirectionModes == 3)
            {
                value66 = dot(float3(sum23, sum24, sum25), float3(sum23, sum24, sum25));
            }

            float3 value67;

            if (DirectionModes >= 11)
            {
                value66 = dot(float3(blended1.x, blended2, blended1.y), float3(blended1.x, blended2, blended1.y));
            }
            else if (DirectionModes == 1)
            {
                value67 = normalize(float3(sum33, sum34, sum35));
            }
            else if (DirectionModes == 3)
            {
                value67 = normalize(float3(sum23, sum24, sum25));
            }

            if (DirectionModes >= 11)
            {
                value67 = normalize(float3(blended1.x, blended2, blended1.y));
            }

            float3 value68;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                value68 = value66 < 1e-07 ? 0.0 : value67;
            }

            float product81, value118, product79, product80;

            if (g_asymmetryEnabled)
            {
                float value115, value116, value117;
                uint value92, value74, value91, value76, value75;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value69 = value2 * 0x19660du + 0x3c6ef35fu;
                    uint value70 = value69.y * value69.z + value69.x;
                    uint value71 = value69.z * value70 + value69.y;
                    uint value72 = value70 * value71 + value69.z;
                    uint value73 = value71 >> 16u ^ value71;

                    value74 = value72 >> 16u ^ value72;
                    value75 = value73 * value74 + (value70 >> 16u ^ value70);
                    value76 = value74 * value75 + value73;
                }
                else
                {
                    uint value85;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value77 = value34 * 0x2c9277b5u + 0xac564b05u;
                        uint value78 = (value77 ^ value77 >> (value77 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value79 = value78 ^ value78 >> 22u;
                        uint2 value80 = (value79 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value81 = value80.x * value80.y + (value79 * 0x19660du + 0x3c6ef35fu);
                        uint value82 = value80.y * value81 + value80.x;
                        uint value83 = value81 * value82 + value80.y;
                        uint value84 = value82 >> 16u ^ value82;

                        value85 = value83 >> 16u ^ value83;
                        value75 = value84 * value85 + (value81 >> 16u ^ value81);
                        value76 = value85 * value75 + value84;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value115 = value68.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value115 = -sum30;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value116 = value68.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value116 = -sum31;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value117 = value68.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        value117 = -sum32;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value86 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value87 = value86.y * value86.z + value86.x;
                        uint value88 = value86.z * value87 + value86.y;
                        uint value89 = value87 * value88 + value86.z;
                        uint value90 = value88 >> 16u ^ value88;

                        value91 = value89 >> 16u ^ value89;
                        value92 = value90 * value91 + (value87 >> 16u ^ value87);
                        value76 = value91 * value92 + value90;
                    }
                    else
                    {
                        value92 = value75 * value76 + value85;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value92 = value75 * value76 + value74;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value75 = value92 * value76 + value91;
                }

                float product9 = g_noiseParameters1.x * (asfloat((value92 >> 9u) + 0x3f800000u) - 1.0);
                float sum36 = g_noiseParameters1.x * (asfloat((value76 >> 9u) + 0x3f800000u) - 1.0) + blended.y;
                float product10 = g_noiseParameters1.x * (asfloat((value75 >> 9u) + 0x3f800000u) - 1.0);
                float value93;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value93 = product9;
                }
                else
                {
                    value93 = product10;
                    product10 = product9;
                }

                float sum37 = value93 + blended.x;
                float sum38 = product10 + blended.z;
                float value94 = 1.0;
                float value95 = 0.0;
                float value96 = g_noiseParameters0.y;
                float value98 = 0.0;
                int index = 0;
                float value99 = 0.0;
                float value97 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float product11 = value96 * sum37;
                    float product12 = value96 * sum36;
                    float product13 = value96 * sum38;
                    float product14 = sum37 * value96;
                    float product15 = sum36 * value96;
                    float product16 = sum38 * value96;
                    float sum40, sum44, product45, product26, sum49, sum81, product47, sum121, product72, product76,
                        sum124, product78, sum76, sum77, sum108, sum110, sum112, sum78, sum80, sum115, sum118, sum82,
                        sum123, product25, product73, product46, sum69, product77, sum125, sum72, sum74, sum85,
                        product43, product74, product44, sum83, product75, sum126;
                    float3 sum84, sum127;

                    if (DirectionModes == 0)
                    {
                        float value100 = floor(product11);
                        float value101 = floor(product12);
                        float value102 = floor(product13);
                        float sum39 = product14 - value100;

                        sum40 = product15 - value101;
                        sum85 = product16 - value102;

                        float sum86 = sum85 - 1.0;
                        float sum87 = value100 - floor(value100 * 0.014492754) * 69.0;
                        float sum88 = value101 - floor(value101 * 0.014492754) * 69.0;
                        float sum89 = value102 - floor(value102 * 0.014492754) * 69.0;
                        float sum90 = sum87 + 50.0;
                        float sum91 = sum88 + 161.0;
                        float sum92 = (67.5 >= sum87 ? 1.0 : 0.0) * (sum87 + 1.0) + 50.0;
                        float sum93 = (67.5 >= sum88 ? 1.0 : 0.0) * (sum88 + 1.0) + 161.0;
                        float product48 = sum90 * sum90;
                        float product49 = sum91 * sum91;
                        float product50 = sum92 * sum92;
                        float product51 = sum93 * sum93;
                        float product52 = product49 * product48;
                        float product53 = product49 * product50;
                        float product54 = product51 * product48;
                        float product55 = product51 * product50;
                        float3 ratio2 = rcp(sum89 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio3 = rcp((67.5 >= sum89 ? 1.0 : 0.0) * (sum89 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum94 = frac(ratio2 * product52) - 0.49999;
                        float3 sum95 = frac(ratio2 * product53) - 0.49999;
                        float3 sum96 = frac(ratio2 * product54) - 0.49999;
                        float3 sum97 = frac(ratio2 * product55) - 0.49999;
                        float3 sum98 = frac(ratio3 * product52) - 0.49999;
                        float3 sum99 = frac(ratio3 * product53) - 0.49999;
                        float3 sum100 = frac(ratio3 * product54) - 0.49999;
                        float3 sum101 = frac(ratio3 * product55) - 0.49999;
                        float2 product56 = sum94.xz * sum94.xz;
                        float2 product57 = sum95.xz * sum95.xz;
                        float2 product58 = sum96.xz * sum96.xz;
                        float2 product59 = sum97.xz * sum97.xz;
                        float2 product60 = sum98.xz * sum98.xz;
                        float2 product61 = sum99.xz * sum99.xz;
                        float2 product62 = sum100.xz * sum100.xz;
                        float2 product63 = sum101.xz * sum101.xz;
                        float3 product64 = sum94 * rsqrt(product56.y + (product56.x + sum94.y * sum94.y));
                        float3 product65 = sum95 * rsqrt(product57.y + (product57.x + sum95.y * sum95.y));
                        float3 product67 = sum97 * rsqrt(product59.y + (product59.x + sum97.y * sum97.y));
                        float3 product66 = sum96 * rsqrt(product58.y + (product58.x + sum96.y * sum96.y));
                        float3 product68 = sum98 * rsqrt(product60.y + (product60.x + sum98.y * sum98.y));
                        float3 product69 = sum99 * rsqrt(product61.y + (product61.x + sum99.y * sum99.y));
                        float3 product71 = sum101 * rsqrt(product63.y + (product63.x + sum101.y * sum101.y));
                        float3 product70 = sum100 * rsqrt(product62.y + (product62.x + sum100.y * sum100.y));
                        float sum102 = sum39 - 1.0;
                        float2 sum103 = sum40 + float2(0.0, -1.0);
                        float sum104 = sum85 * product64.z + (sum39 * product64.x + product64.y * sum103.x);
                        float sum105 = sum85 * product66.z + (sum39 * product66.x + product66.y * sum103.y);
                        float sum106 = sum86 * product68.z + (sum39 * product68.x + product68.y * sum103.x);
                        float sum107 = sum86 * product70.z + (sum39 * product70.x + product70.y * sum103.y);

                        sum108 = sum85 * product65.z + (sum102 * product65.x + product65.y * sum103.x) - sum104;

                        float3 sum109 = product65 - product64;

                        sum110 = sum105 - sum104;

                        float3 sum111 = product66 - product64;

                        sum112 = sum106 - sum104;

                        float3 sum113 = product68 - product64;
                        float3 sum114 = product67 - product66;

                        sum115 = sum85 * product67.z + (sum102 * product67.x + product67.y * sum103.y) - sum105
                            - sum108;

                        float3 sum116 = product69 - product68;
                        float sum117 = sum86 * product69.z + (sum102 * product69.x + product69.y * sum103.x) - sum106;

                        sum118 = sum117 - sum108;

                        float3 sum119 = sum116 - sum109;
                        float3 sum120 = product70 - product68;

                        sum121 = sum107 - sum106 - sum110;

                        float3 sum122 = product71 - product70 - sum116 - (sum114 - sum109);

                        sum123 = sum86 * product71.z + (sum102 * product71.x + product71.y * sum103.y) - sum107
                            - sum117 - sum115;
                        product72 = sum39 * sum39;
                        product73 = sum40 * sum40;
                        product74 = sum85 * sum85;
                        product75 = sum39 * product72 * (sum39 * (sum39 * 6.0 - 15.0) + 10.0);
                        product76 = sum40 * product73 * (sum40 * (sum40 * 6.0 - 15.0) + 10.0);
                        product77 = sum85 * product74 * (sum85 * (sum85 * 6.0 - 15.0) + 10.0);
                        sum124 = sum40 * 30.0 - 60.0;
                        sum125 = sum85 * 30.0 - 60.0;
                        sum126 = sum39 * (sum39 * 30.0 - 60.0) + 30.0;
                        sum127 = product77 * (product75 * (product76 * sum122 + sum119) + sum113)
                            + (product76 * lerp(sum111, sum120, product77)
                            + (product75 * lerp(sum109, sum114, product76) + product64));
                        product78 = sum123 * product75;
                    }
                    else
                    {
                        float value103 = floor(product14);
                        float sum41 = value103 - floor(value103 * 0.014492754) * 69.0;
                        float sum42 = sum41 + 50.0;
                        float sum43 = (67.5 >= sum41 ? 1.0 : 0.0) * (sum41 + 1.0) + 50.0;
                        float product17 = sum42 * sum42;
                        float product18 = sum43 * sum43;
                        float value104 = floor(product15);

                        sum44 = product12 - value104;

                        float sum45 = value104 - floor(value104 * 0.014492754) * 69.0;
                        float sum46 = sum45 + 161.0;
                        float sum47 = (67.5 >= sum45 ? 1.0 : 0.0) * (sum45 + 1.0) + 161.0;
                        float product19 = sum46 * sum46;
                        float product20 = sum47 * sum47;
                        float product21 = product19 * product17;
                        float product22 = product19 * product18;
                        float product23 = product20 * product17;
                        float product24 = product20 * product18;
                        float2 sum48 = sum44 + float2(0.0, -1.0);

                        product25 = sum44 * sum44;
                        product26 = sum44 * product25 * (sum44 * (sum44 * 6.0 - 15.0) + 10.0);
                        sum49 = sum44 * 30.0 - 60.0;

                        float value105 = floor(product16);
                        float sum50 = product13 - value105;
                        float sum51 = sum50 - 1.0;
                        float sum52 = value105 - floor(value105 * 0.014492754) * 69.0;
                        float3 ratio = rcp(sum52 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio1 = rcp((67.5 >= sum52 ? 1.0 : 0.0) * (sum52 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum53 = frac(ratio * product21) - 0.49999;
                        float3 sum54 = frac(ratio * product22) - 0.49999;
                        float3 sum55 = frac(ratio * product23) - 0.49999;
                        float3 sum56 = frac(ratio * product24) - 0.49999;
                        float3 sum57 = frac(ratio1 * product21) - 0.49999;
                        float3 sum58 = frac(ratio1 * product22) - 0.49999;
                        float3 sum59 = frac(ratio1 * product23) - 0.49999;
                        float3 sum60 = frac(ratio1 * product24) - 0.49999;
                        float2 product27 = sum53.xz * sum53.xz;
                        float2 product28 = sum54.xz * sum54.xz;
                        float2 product29 = sum55.xz * sum55.xz;
                        float2 product30 = sum56.xz * sum56.xz;
                        float2 product31 = sum57.xz * sum57.xz;
                        float2 product32 = sum58.xz * sum58.xz;
                        float2 product33 = sum59.xz * sum59.xz;
                        float2 product34 = sum60.xz * sum60.xz;
                        float3 product35 = sum53 * rsqrt(product27.y + (product27.x + sum53.y * sum53.y));
                        float3 product36 = sum54 * rsqrt(product28.y + (product28.x + sum54.y * sum54.y));
                        float3 product38 = sum56 * rsqrt(product30.y + (product30.x + sum56.y * sum56.y));
                        float3 product37 = sum55 * rsqrt(product29.y + (product29.x + sum55.y * sum55.y));
                        float3 product39 = sum57 * rsqrt(product31.y + (product31.x + sum57.y * sum57.y));
                        float3 product40 = sum58 * rsqrt(product32.y + (product32.x + sum58.y * sum58.y));
                        float3 product42 = sum60 * rsqrt(product34.y + (product34.x + sum60.y * sum60.y));
                        float3 product41 = sum59 * rsqrt(product33.y + (product33.x + sum59.y * sum59.y));
                        float3 sum61 = product36 - product35;
                        float3 sum62 = product37 - product35;
                        float3 sum63 = product39 - product35;
                        float3 sum64 = product38 - product37;
                        float3 sum65 = product40 - product39;
                        float3 sum66 = sum65 - sum61;
                        float3 sum67 = product41 - product39;
                        float3 sum68 = product42 - product41 - sum65 - (sum64 - sum61);

                        product43 = sum50 * sum50;
                        product44 = sum50 * product43 * (sum50 * (sum50 * 6.0 - 15.0) + 10.0);
                        sum69 = sum50 * (sum50 * 30.0 - 60.0) + 30.0;

                        float sum70 = product11 - value103;
                        float sum71 = sum70 - 1.0;

                        sum72 = sum50 * product35.z + (sum70 * product35.x + product35.y * sum48.x);

                        float sum73 = sum50 * product37.z + (sum70 * product37.x + product37.y * sum48.y);

                        sum74 = sum51 * product39.z + (sum70 * product39.x + product39.y * sum48.x);

                        float sum75 = sum51 * product41.z + (sum70 * product41.x + product41.y * sum48.y);

                        sum76 = sum50 * product36.z + (sum71 * product36.x + product36.y * sum48.x) - sum72;
                        sum77 = sum73 - sum72;
                        sum78 = sum50 * product38.z + (sum71 * product38.x + product38.y * sum48.y) - sum73 - sum76;

                        float sum79 = sum51 * product40.z + (sum71 * product40.x + product40.y * sum48.x) - sum74;

                        sum80 = sum79 - sum76;
                        sum81 = sum75 - sum74 - sum77;
                        sum82 = sum51 * product42.z + (sum71 * product42.x + product42.y * sum48.y) - sum75 - sum79
                            - sum78;
                        product45 = sum70 * sum70;
                        product46 = sum70 * product45 * (sum70 * (sum70 * 6.0 - 15.0) + 10.0);
                        sum83 = sum70 * (sum70 * 30.0 - 60.0) + 30.0;
                        sum84 = product44 * (product46 * (product26 * sum68 + sum66) + sum63)
                            + (product26 * lerp(sum62, sum67, product44)
                            + (product46 * lerp(sum61, sum64, product26) + product35));
                        product47 = sum82 * product46;
                    }

                    float value106;

                    if (DirectionModes == 0)
                    {
                        value106 = sum127.x + dot(float4(sum108, sum115 * product76, product77 * sum118, product77
                            * (sum123 * product76)), (sum126 * product72).xxxx);
                    }
                    else
                    {
                        value106 = dot(float4(sum76, sum78 * product26, product44 * sum80, product44
                            * (sum82 * product26)), (sum83 * product45).xxxx) + sum84.x;
                    }

                    float value107;

                    if (DirectionModes == 0)
                    {
                        value107 = dot(float4(sum110, sum115 * product75, product77 * sum121, product77 * product78),
                            ((sum40 * sum124 + 30.0) * product73).xxxx) + sum127.y;
                    }
                    else
                    {
                        value107 = dot(float4(sum77, sum78 * product46, product44 * sum81, product44 * product47),
                            ((sum44 * sum49 + 30.0) * product25).xxxx) + sum84.y;
                    }

                    float value108;

                    if (DirectionModes == 0)
                    {
                        value108 = dot(float4(sum112, product75 * sum118, product76 * sum121, product76 * product78),
                            ((sum85 * sum125 + 30.0) * product74).xxxx) + sum127.z;
                    }
                    else
                    {
                        value108 = dot(float4(sum74 - sum72, sum80 * product46, product26 * sum81, product26
                            * product47), (sum69 * product43).xxxx) + sum84.z;
                    }

                    value95 += value94;
                    value96 *= g_noiseParameters0.w;
                    value98 += value94 * value107 * 1.1547005;
                    index += 1;
                    value99 += value94 * value108 * 1.1547005;
                    value97 += value94 * value106 * 1.1547005;
                    value94 *= g_noiseParameters0.z;
                }

                float ratio4 = value97 / value95;
                float value109;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value109 = g_asymmetryInfluence.y;
                }
                else
                {
                    value109 = ratio4;
                }

                float value110;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value110 = ratio4;
                }
                else
                {
                    value110 = g_asymmetryInfluence.y;
                }

                float ratio5 = value98 / value95;
                float value111;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value111 = g_asymmetryInfluence.y;
                }
                else
                {
                    value111 = ratio5;
                }

                float value112;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value112 = ratio5;
                }
                else
                {
                    value112 = g_asymmetryInfluence.y;
                }

                float ratio6 = value99 / value95;
                float value113;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value113 = g_asymmetryInfluence.y;
                }
                else
                {
                    value113 = ratio6;
                }

                float value114;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value114 = ratio6;
                }
                else
                {
                    value114 = g_asymmetryInfluence.y;
                }

                product79 = ratio4 * value109;
                product80 = ratio5 * value111;
                product81 = ratio6 * value113;

                float product84 = ratio4 * g_noiseParameters1.z;
                float product85 = ratio5 * g_noiseParameters1.z;
                float product86 = ratio6 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product79 += value115;
                    product80 += value116;
                    product81 += value117;
                }

                float product82 = value110 * product79;
                float product83 = value112 * product80;

                value118 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio4, ratio5, ratio6)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                blended = float3(blended.x + (product82 * g_asymmetryInfluence.x + product84), blended.y
                    + (product83 * g_asymmetryInfluence.x + product85), blended.z
                    + (value114 * product81 * g_asymmetryInfluence.x + product86));
            }
            else
            {
                value118 = 1.0;

                if (DirectionModes == 0)
                {
                    product79 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product79 = value68.x;
                }
                else if (DirectionModes == 5)
                {
                    product79 = -sum30;
                }

                if (DirectionModes == 0)
                {
                    product80 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product80 = value68.y;
                }
                else if (DirectionModes == 5)
                {
                    product80 = -sum31;
                }

                if (DirectionModes == 0)
                {
                    product81 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product81 = value68.z;
                }
                else if (DirectionModes == 5)
                {
                    product81 = -sum32;
                }
            }

            if (DirectionModes != 3)
            {
                particleCurvesX1 = asfloat(value54) - 1.0;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended5 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX1);

            if (g_useEmitterSpeedCurve)
            {
                blended5 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product88 = value118 * blended5;
            float transformed1, sum129;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed1 = mul(float4(blended, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum129 = transformed1 - sum31;
                }
            }

            float2 transformed;
            float3 value123;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed = mul(float4(blended, 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum128 = transformed.x - sum30;
                    float sum133 = transformed.y - sum32;

                    value123 = dot(float3(sum128, sum129, sum133), float3(sum128, sum129, sum133)) < 1e-07 ? 0.0
                        : normalize(float3(sum128, sum129, sum133));
                }
            }

            uint value142;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value140 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value141 = (value140 ^ value140 >> (value140 >> 28u) + 4u) * 0x108ef2d9u;

                value142 = value141 ^ value141 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value143 = value142 * 0x2c9277b5u + 0xac564b05u;
                    uint value144 = (value143 ^ value143 >> (value143 >> 28u) + 4u) * 0x108ef2d9u;

                    index1 = value144 ^ value144 >> 22u;
                    value132 = value142;
                }
                else
                {
                    value132 = index1;
                }
            }

            uint value145;

            if (DirectionModes != 3)
            {
                value145 = index1;
            }
            else
            {
                value145 = value142;
            }

            float particleCurvesX2 = asfloat((value145 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX2 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX2 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended6 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX2);

            if (g_useEmitterLifetimeCurve)
            {
                blended6 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float blended4, product87, value122, value127, blended3;
            float2 sum132;
            float3 value126;
            float4 atlasTilesHMSample;

            if (DirectionModes == 4)
            {
                float2 sum130 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value119 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum130 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum131 = sum130 * g_atlasDescHM.grid.xy - value119;
                float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                    float4((value119 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value120 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                float value121 = floor(atlasIndirectHMSample.x - value120 / g_atlasDescHM.grid.z);

                blended3 = lerp((value121 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                    ((value121 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                    sum131.x);
                blended4 = lerp((value120 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                    ((value120 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                    sum131.y);
                atlasTilesHMSample = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                    float2(blended3, blended4));
                sum132 = atlasTilesHMSample.yw - atlasTilesHMSample.x;
                product87 = sum132.x * -1.0;
                value122 = rsqrt(dot(float3(-sum132.x, 1.0, sum132.y), float3(product87, 1.0, sum132.y)));
            }
            else
            {
                float value124;
                float3 transformed2;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    transformed2 = mul(float3(product79, product80, product81), (float3x3)g_emitterModel);
                    value124 = dot(transformed2, transformed2);
                }
                else if (DirectionModes == 2)
                {
                    value124 = dot(value123, value123);
                }
                else
                {
                    value124 = dot(float3(-sum30, -sum31, -sum32), float3(-sum30, -sum31, -sum32));
                }

                float3 value125;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value125 = normalize(transformed2);
                }
                else if (DirectionModes == 2)
                {
                    value125 = normalize(value123).zyx;
                }
                else
                {
                    value125 = normalize(float3(-sum30, -sum31, -sum32)).yzx;
                }

                value126 = value124 < 1e-07 ? 0.0 : value125;
                value127 = value126.x;
            }

            float value128;

            if (DirectionModes == 4)
            {
                value127 = value122 * sum132.y;
            }
            else
            {
                value128 = value126.y;
            }

            float value129;

            if (DirectionModes == 4)
            {
                value128 = value122 * 1.0;
            }
            else
            {
                value129 = value126.z;
            }

            if (DirectionModes == 4)
            {
                value129 = value122 * product87;
            }

            float product90 = value127 * product88;
            float product91 = value128 * product88;
            float value136;

            if (DirectionModes != 6)
            {
                value136 = product91;
            }
            else
            {
                value136 = product90;
            }

            float sum134 = value136 + product89.y;
            float product92 = value129 * product88;
            float value137;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value137 = product90;
            }
            else
            {
                value137 = product92;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product92 = product90;
                }
                else
                {
                    product92 = product91;
                }
            }

            float sum135 = value137 + product89.x;
            float sum136 = product92 + product89.z;
            float dotProduct1 = dot(float3(sum135, sum134, sum136), float3(sum135, sum134, sum136));

            if (0.5 < g_survivability.z)
            {
                uint value146 = value145 * 0x2c9277b5u + 0xac564b05u;
                uint value147 = (value146 ^ value146 >> (value146 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value147 ^ value147 >> 22u;
                float blended7 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended7 * blended7)
                {
                    uint previous2;

                    g_counters.InterlockedAdd(value, 1u, previous2);
                    g_deadList[previous2] = deadListValue;
                }
                else
                {
                    float2 blended8;

                    if (DirectionModes == 4 && StickToTerrain)
                    {
                        blended8 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                            frac(blended3 / g_atlasDescHM.tex.x + 0.5));
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed = mul(float4(blended, 1.0), g_emitterModel).xz;
                    }

                    float3 value151 = g_continuousPosition ? (asfloat((value132 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum141 = transformed + value151.xz;
                    uint value152 = uint(min(blended6, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value153 = deadListValue * g_particleStride;
                    uint3 value154 = value153 + g_fieldOffsets[0].xyz;
                    float particleCurvesX3;

                    if (g_useEmitterSizeCurve)
                    {
                        particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }
                    else
                    {
                        particleCurvesX3 = 1.0;
                    }

                    bool condition3 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value155;

                    if (DirectionModes == 0 || DirectionModes == 4)
                    {
                        value155 = g_syncVelocityAndSize ? value19 : value132;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value155 = g_syncVelocityAndSize ? value65 : value142;
                    }
                    else
                    {
                        value155 = g_syncVelocityAndSize ? value53 : index1;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX;

                        if (DirectionModes != 4)
                        {
                            float2 sum137 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value148 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum137 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum138 = sum137 * g_atlasDescHM.grid.xy - value148;
                            float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value148 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value149 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                            float value150 = floor(atlasIndirectHMSample1.x - value149 / g_atlasDescHM.grid.z);
                            float sum139 = value149 + 1.0;
                            float product93 = (value150 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product94 = (value149 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum140 = (value150 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product93, (sum140 - 0.5) * g_atlasDescHM.tex.x, sum138.x),
                                lerp(product94, (sum139 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum138.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX = lerp(blended8.y, blended8.x, frac(blended4 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed1 = atlasTilesHMX + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed1 = mul(float4(blended, 1.0), g_emitterModel).y;
                    }

                    float sum142 = transformed1 + value151.y;

                    g_particles.Store3(value154.x, uint3(asuint(sum141.x), asuint(sum142), asuint(sum141.y)));
                    g_particles.Store3(value154.z, uint3(asuint(sum135), asuint(sum134), asuint(sum136)));
                    g_particles.Store(value154.y, (value152 << 20)
                        | (uint(min(float(value152) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value156 = uint(g_behaviourFields[index3].w);
                        bool condition4 = value156 == g_fieldOffsets[1].z;
                        uint value157 = (condition3 && condition4 ? value155 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value158 = (value157 ^ value157 >> (value157 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value158 ^ value158 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value153 + value156,
                            asuint((condition4 ? particleCurvesX3 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX4)));

                        uint value159 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value160 = (value159 ^ value159 >> (value159 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value160 ^ value160 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value153 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value162 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value161 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value163 = value162.x * value162.y + value161.x;
                        uint value164 = value162.y * value163 + value162.x;
                        uint value165 = value163 * value164 + value162.y;
                        uint value166 = value164 >> 16u ^ value164;
                        uint value167 = value165 >> 16u ^ value165;
                        uint value168 = value166 * value167 + (value163 >> 16u ^ value163);
                        uint value169 = value167 * value168 + value166;
                        uint value170 = value168 >> 9u;
                        uint value171 = value169 >> 9u;
                        uint value172 = value168 * value169 + value167 >> 9u;
                        float3 value173 = g_randomAxis
                            ? float3(asfloat(value170 + 0x3f800000u) - 1.0, asfloat(value171 + 0x3f800000u) - 1.0,
                            asfloat(value172 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value174 = (value161.y ^ value161.y >> (value161.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value175 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value176 = (value174 ^ value174 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value177 = (value176 ^ value176 >> (value176 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum143 = asfloat(((value177 ^ value177 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended9 = lerp(g_fromAngleModifier, g_toAngleModifier, sum143);
                        uint3 value178 = f32tof16(dot(value173, value173) < 1e-07 ? 0.5 : normalize(value173) * 0.5
                            + 0.5);
                        uint2 value179 = value178.xy << uint2(17u, 6u);

                        g_particles.Store2(value153 + g_fieldOffsets[0].w,
                            uint2(((value179.y & 0x1ffc00u & 0x1fffffu) | (value179.x & 0xffe00000u))
                            + (value178.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended9 : lerp(value175.x, value175.y, sum143))));
                    }

                    float4 value180;

                    if (condition)
                    {
                        g_particles.Store3(value153 + g_fieldOffsets[2].z, asuint(value15));

                        float product95 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                        float2 product96 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value180 = g_injectAlbedoColor
                            ? float4(product95 * 0.003921569, product96 * 0.003921569, float(asuint(value14) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value180 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value153 + g_fieldOffsets[3].y,
                            uint3(asuint(sum141.x), asuint(sum142), asuint(sum141.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value180 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value181 = uint4(value180 * 255.0);

                        g_particles.Store(value153 + g_fieldOffsets[2].w, (value181.w & 255u)
                            | (((value181.x << 24) | ((((value181.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value181.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value182 = f32tof16(normalize(float3(sum135, sum134, sum136)) * 0.5 + 0.5);
                        uint2 value183 = value182.xy << uint2(17u, 6u);

                        g_particles.Store(value153 + g_fieldOffsets[3].z,
                            ((value183.y & 0x1ffc00u & 0x1fffffu) | (value183.x & 0xffe00000u))
                            + (value182.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 blended10;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    blended10 = lerp(atlasTilesHMSample.xw, atlasTilesHMSample.yz,
                        frac(blended3 / g_atlasDescHM.tex.x + 0.5));
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed = mul(float4(blended, 1.0), g_emitterModel).xz;
                }

                float3 value187 = g_continuousPosition ? (asfloat((value132 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum148 = transformed + value187.xz;
                uint value188 = uint(min(blended6, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value189 = deadListValue * g_particleStride;
                uint3 value190 = value189 + g_fieldOffsets[0].xyz;
                float particleCurvesX5;

                if (g_useEmitterSizeCurve)
                {
                    particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }
                else
                {
                    particleCurvesX5 = 1.0;
                }

                bool condition5 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value191;

                if (DirectionModes == 0 || DirectionModes == 4)
                {
                    value191 = g_syncVelocityAndSize ? value19 : value132;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    value191 = g_syncVelocityAndSize ? value65 : value142;
                }
                else
                {
                    value191 = g_syncVelocityAndSize ? value53 : index1;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX1;

                    if (DirectionModes != 4)
                    {
                        float2 sum144 = min(max(transformed, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value184 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum144 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum145 = sum144 * g_atlasDescHM.grid.xy - value184;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value184 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value185 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value186 = floor(atlasIndirectHMSample2.x - value185 / g_atlasDescHM.grid.z);
                        float sum146 = value185 + 1.0;
                        float product97 = (value186 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product98 = (value185 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum147 = (value186 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX1 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product97, (sum147 - 0.5) * g_atlasDescHM.tex.x, sum145.x),
                            lerp(product98, (sum146 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum145.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX1 = lerp(blended10.y, blended10.x, frac(blended4 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed1 = atlasTilesHMX1 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed1 = mul(float4(blended, 1.0), g_emitterModel).y;
                }

                float sum149 = transformed1 + value187.y;

                g_particles.Store3(value190.x, uint3(asuint(sum148.x), asuint(sum149), asuint(sum148.y)));
                g_particles.Store3(value190.z, uint3(asuint(sum135), asuint(sum134), asuint(sum136)));
                g_particles.Store(value190.y, (value188 << 20)
                    | (uint(min(float(value188) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                if (DirectionModes == 3)
                {
                    index1 = value142;
                }

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value192 = uint(g_behaviourFields[index4].w);
                    bool condition6 = value192 == g_fieldOffsets[1].z;
                    uint value193 = (condition5 && condition6 ? value191 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value194 = (value193 ^ value193 >> (value193 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX6 = asfloat(((value194 ^ value194 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value189 + value192,
                        asuint((condition6 ? particleCurvesX5 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX6)));

                    uint value195 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value196 = (value195 ^ value195 >> (value195 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value196 ^ value196 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value189 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value198 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value197 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value199 = value198.x * value198.y + value197.x;
                    uint value200 = value198.y * value199 + value198.x;
                    uint value201 = value199 * value200 + value198.y;
                    uint value202 = value200 >> 16u ^ value200;
                    uint value203 = value201 >> 16u ^ value201;
                    uint value204 = value202 * value203 + (value199 >> 16u ^ value199);
                    uint value205 = value203 * value204 + value202;
                    uint value206 = value204 >> 9u;
                    uint value207 = value205 >> 9u;
                    uint value208 = value204 * value205 + value203 >> 9u;
                    float3 value209 = g_randomAxis
                        ? float3(asfloat(value206 + 0x3f800000u) - 1.0, asfloat(value207 + 0x3f800000u) - 1.0,
                        asfloat(value208 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value210 = (value197.y ^ value197.y >> (value197.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value211 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value212 = (value210 ^ value210 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value213 = (value212 ^ value212 >> (value212 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum150 = asfloat(((value213 ^ value213 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended11 = lerp(g_fromAngleModifier, g_toAngleModifier, sum150);
                    uint3 value214 = f32tof16(dot(value209, value209) < 1e-07 ? 0.5 : normalize(value209) * 0.5 + 0.5);
                    uint2 value215 = value214.xy << uint2(17u, 6u);

                    g_particles.Store2(value189 + g_fieldOffsets[0].w,
                        uint2(((value215.y & 0x1ffc00u & 0x1fffffu) | (value215.x & 0xffe00000u))
                        + (value214.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended11 : lerp(value211.x, value211.y, sum150))));
                }

                float4 value216;

                if (condition)
                {
                    g_particles.Store3(value189 + g_fieldOffsets[2].z, asuint(value15));

                    float product99 = float(asuint(value14) >> 24u) * g_colorModifier.x;
                    float2 product100 = float2(asuint(value14) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value216 = g_injectAlbedoColor
                        ? float4(product99 * 0.003921569, product100 * 0.003921569, float(asuint(value14) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value216 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value189 + g_fieldOffsets[3].y,
                        uint3(asuint(sum148.x), asuint(sum149), asuint(sum148.y)));
                }

                if (g_useEmitterGradient)
                {
                    value216 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value217 = uint4(value216 * 255.0);

                    g_particles.Store(value189 + g_fieldOffsets[2].w, (value217.w & 255u)
                        | (((value217.x << 24) | ((((value217.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value217.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value218 = f32tof16(normalize(float3(sum135, sum134, sum136)) * 0.5 + 0.5);
                    uint2 value219 = value218.xy << uint2(17u, 6u);

                    g_particles.Store(value189 + g_fieldOffsets[3].z,
                        ((value219.y & 0x1ffc00u & 0x1fffffu) | (value219.x & 0xffe00000u))
                        + (value218.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value220 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value220, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value220, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint value221 = g_particleEmitterSeed * 0x2c9277b5u + 0xac564b05u;
            uint value223 = (value221 ^ value221 >> (value221 >> 28u) + 4u) * 0x108ef2d9u;
            uint value224 = ((value223 ^ value223 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value225 = (value224 ^ value224 >> (value224 >> 28u) + 4u) * 0x108ef2d9u;
            uint value226 = value225 ^ value225 >> 22u;
            bool condition7 = g_fieldOffsets[2].z != 0u;
            float value234;
            float3 value235;

            if (condition7)
            {
                uint value227 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value228 = uint(float(uint(g_particleTime)) * 10024.0 + float(value226)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value229 = (value228 ^ value228 >> (value228 >> 28u) + 4u) * 0x108ef2d9u;
                uint value230 = value229 >> 22u;
                uint value231 = uint(float(value227) * (asfloat(((value229 ^ value230) >> 9u) + 0x3f800000u) - 1.0));
                uint value232 = value226 * 0x2c9277b5u + 0xac564b05u;
                uint value233 = (value232 ^ value232 >> (value232 >> 28u) + 4u) * 0x108ef2d9u;

                value226 = value233 ^ value233 >> 22u;
                value234 = g_meshSamplesStatic[value231].normal.w;
                value235 = mul(float4(g_meshSamplesStatic[value231].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value234 = 0.0;
                value235 = 0.0;
            }

            float3 sum151 = g_epicenterOffsetModifier + g_segmentParams0.xyz;
            float3 sum152 = g_epicenterOffsetModifier + g_segmentParams1.xyz;
            uint value237 = value226 * 0x2c9277b5u + 0xac564b05u;
            uint value238 = (value237 ^ value237 >> (value237 >> 28u) + 4u) * 0x108ef2d9u;
            uint value239 = value238 ^ value238 >> 22u;
            float sum153 = asfloat((value239 >> 9u) + 0x3f800000u) - 1.0;
            float3 blended12 = lerp(sum151, sum152, sum153);
            uint value264 = value239 * 0x2c9277b5u + 0xac564b05u;
            uint value272 = (value264 ^ value264 >> (value264 >> 28u) + 4u) * 0x108ef2d9u;
            uint value273 = value272 ^ value272 >> 22u;
            uint value276 = value273 * 0x2c9277b5u + 0xac564b05u;
            uint value284 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;
            uint value285 = value284 ^ value284 >> 22u;
            uint value350 = value285 * 0x2c9277b5u + 0xac564b05u;
            uint value351 = (value350 ^ value350 >> (value350 >> 28u) + 4u) * 0x108ef2d9u;
            uint value352 = value351 ^ value351 >> 22u;
            uint value353;

            if (DirectionModes == 0 || DirectionModes == 4)
            {
                value353 = g_syncVelocityAndInertia ? value239 : value273;
            }
            else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value353 = g_syncVelocityAndInertia ? value285 : value352;
            }
            else
            {
                value353 = g_syncVelocityAndInertia ? value273 : value285;
            }

            uint value354 = value353 * 0x2c9277b5u + 0xac564b05u;
            uint value355 = (value354 ^ value354 >> (value354 >> 28u) + 4u) * 0x108ef2d9u;
            float3 product190 = lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value355 ^ value355 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value358 = value352 * 0x2c9277b5u + 0xac564b05u;
            uint value359 = (value358 ^ value358 >> (value358 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value359 ^ value359 >> 22u;
            float sum168, sum178, sum179, sum180, sum169, sum170;
            uint value254;
            uint3 value222;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
            {
                value222 = g_particleEmitterSeed * 7313u + uint3(2048u, 2049u, 2050u);

                uint4 value245 = value222.xyzx * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value246 = value245.y * value245.z + value245.x;
                uint value247 = value245.z * value246 + value245.y;
                uint value248 = value246 * value247 + value245.z;
                uint value249 = value247 >> 16u ^ value247;
                uint value250 = value248 >> 16u ^ value248;
                uint value251 = value249 * value250 + (value246 >> 16u ^ value246);
                uint value252 = value250 * value251 + value249;
                float sum162 = asfloat((value251 >> 9u) + 0x3f800000u) - 1.0;
                float sum163 = asfloat((value252 >> 9u) + 0x3f800000u) - 1.0;
                float sum164 = asfloat((value251 * value252 + value250 >> 9u) + 0x3f800000u) - 1.0;
                uint value253 = (value245.w ^ value245.w >> (value245.w >> 28u) + 4u) * 0x108ef2d9u;

                value254 = value253 ^ value253 >> 22u;

                uint2 value255 = (value254 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value256 = value255.x * value255.y + (value254 * 0x19660du + 0x3c6ef35fu);
                uint value257 = value255.y * value256 + value255.x;
                uint value258 = value256 * value257 + value255.y;
                uint value259 = value257 >> 16u ^ value257;
                uint value260 = value258 >> 16u ^ value258;
                uint value261 = value259 * value260 + (value256 >> 16u ^ value256);
                uint value262 = value260 * value261 + value259;
                float sum165 = asfloat((value261 >> 9u) + 0x3f800000u) - 1.5;
                float sum166 = asfloat((value262 >> 9u) + 0x3f800000u) - 1.5;
                float sum167 = asfloat((value261 * value262 + value260 >> 9u) + 0x3f800000u) - 1.5;

                sum168 = sum162 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum165 ? 1 : 0) + (sum165 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                sum169 = sum163 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum166 ? 1 : 0) + (sum166 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                sum170 = sum164 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum167 ? 1 : 0) + (sum167 < 0.0 ? -1 : 0)) + g_directionParams0.z;

                uint2 value275 = (value273 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value277 = value275.x * value275.y + (value273 * 0x19660du + 0x3c6ef35fu);
                uint value278 = value275.y * value277 + value275.x;
                uint value279 = value277 * value278 + value275.y;
                uint value280 = value278 >> 16u ^ value278;
                uint value281 = value279 >> 16u ^ value279;
                uint value282 = value280 * value281 + (value277 >> 16u ^ value277);
                uint value283 = value281 * value282 + value280;

                sum178 = asfloat((value282 >> 9u) + 0x3f800000u) - 1.5;
                sum179 = asfloat((value283 >> 9u) + 0x3f800000u) - 1.5;
                sum180 = asfloat((value282 * value283 + value281 >> 9u) + 0x3f800000u) - 1.5;
            }

            float sum171, sum174, sum172, sum173, sum175, sum176;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 5
                || DirectionModes == 6)
            {
                uint2 value263 = (value239 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value265 = value263.x * value263.y + (value239 * 0x19660du + 0x3c6ef35fu);
                uint value266 = value263.y * value265 + value263.x;
                uint value267 = value265 * value266 + value263.y;
                uint value268 = value266 >> 16u ^ value266;
                uint value269 = value267 >> 16u ^ value267;
                uint value270 = value268 * value269 + (value265 >> 16u ^ value265);
                uint value271 = value269 * value270 + value268;

                sum171 = asfloat((value270 >> 9u) + 0x3f800000u) - 1.0;
                sum172 = asfloat((value271 >> 9u) + 0x3f800000u) - 1.0;
                sum173 = asfloat((value270 * value271 + value269 >> 9u) + 0x3f800000u) - 1.0;

                if (DirectionModes == 3)
                {
                    sum174 = sum171 * 2.0 - 1.0;
                    sum175 = sum172 * 2.0 - 1.0;
                    sum176 = sum173 * 2.0 - 1.0;
                }
            }

            float product103, particleCurvesX8, value243;
            float2 value242;
            float3 value244, product109;

            if (DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                particleCurvesX8 = asfloat((value285 >> 9u) + 0x3f800000u) - 1.0;

                float2 value236, product102;

                if (DirectionModes == 11)
                {
                    value236 = max(g_directionParams2.xy, 0.0);
                    product102 = value236 * value236;
                }

                if (DirectionModes >= 11)
                {
                    float3 sum154 = sum152 - sum151;
                    float3 product101 = sum153 * sum154;

                    product103 = g_directionParams2.z * 0.017453292;

                    float3 value241 = dot(product101, product101) < 1e-07 ? 0.0 : normalize(product101);
                    float3 sum155 = (0.999 < value241.y ? 0.001 : 0.0) + value241;
                    float2 product104 = sum155.yz * 0.0;
                    float sum156 = sum155.z - product104.x;
                    float2 product105 = sum155.xy * 0.0;
                    float sum157 = product105.y - sum155.x;
                    float dotProduct2 = dot(float2(sum156, sum157), float2(sum156, sum157));
                    bool condition9 = dotProduct2 < 1e-07;

                    value243 = condition9 ? 0.0 : rsqrt(dotProduct2) * (product105.x - product104.y);
                    value242 = condition9 ? 0.0 : normalize(float2(sum156, sum157));

                    float2 product106 = sum155.xy * value242.yx;
                    float2 product107 = sum155.yz * value242.yx;
                    float sum158 = product107.x - sum155.z * value243;
                    float sum159 = product107.y - product106.x;
                    float sum160 = sum155.x * value243 - product106.y;

                    product109 = sum155 * cos(product103);

                    float particleCurvesX7;

                    if (DirectionModes == 11)
                    {
                        float value240 = dot(sum154, sum154) < 1e-07 ? 0.0 : sum153 * length(sum154);
                        bool condition8 = value236.x >= value240;

                        particleCurvesX7 = condition8 ? value236.y
                            - sqrt((1.0 - value240 * value240 / product102.x) * product102.y) : 0.0;
                    }
                    else
                    {
                        particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(sum153 * 0.984375 + 0.0078125, 0.5, g_initialDirectionCurve), 0.0).x;
                    }

                    float3 sum161 = (dot(float3(sum158, sum159, sum160), float3(sum158, sum159, sum160)) < 1e-07 ? 0.0
                        : normalize(float3(sum158, sum159, sum160))) * particleCurvesX7 + sum155;

                    value244 = dot(sum161, sum161) < 1e-07 ? 0.0 : normalize(sum161);
                }
            }

            float blended14;
            float2 blended13;
            uint value274;

            if (DirectionModes == 0 || DirectionModes == 4 || DirectionModes == 11 || DirectionModes == 12)
            {
                value274 = (value273 >> 9u) + 0x3f800000u;

                if (DirectionModes >= 11)
                {
                    float sum177 = asfloat(value274) - 1.5;
                    float product108 = float((0.0 < sum177 ? 1 : 0) + (sum177 < 0.0 ? -1 : 0)) * sin(product103);

                    blended14 = lerp(value244.y, value243 * product108 + product109.y, particleCurvesX8);
                    blended13 = lerp(value244.xz, value242 * product108 + product109.xz, particleCurvesX8);
                }
            }

            float sum181, sum184, value286, sum182, sum183, sum185, sum186;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                || DirectionModes == 5 || DirectionModes == 6)
            {
                value274 = (value352 >> 9u) + 0x3f800000u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 5 || DirectionModes == 6)
                {
                    sum181 = sum171 * abs(g_randomizeEpicenterDir.x)
                        * float((0.0 < sum178 ? 1 : 0) + (sum178 < 0.0 ? -1 : 0)) + sum168;
                    sum182 = sum172 * abs(g_randomizeEpicenterDir.y)
                        * float((0.0 < sum179 ? 1 : 0) + (sum179 < 0.0 ? -1 : 0)) + sum169;
                    sum183 = sum173 * abs(g_randomizeEpicenterDir.z)
                        * float((0.0 < sum180 ? 1 : 0) + (sum180 < 0.0 ? -1 : 0)) + sum170;

                    if (DirectionModes == 1)
                    {
                        sum184 = blended12.x - sum181;
                        sum185 = blended12.y - sum182;
                        sum186 = blended12.z - sum183;
                        value286 = dot(float3(sum184, sum185, sum186), float3(sum184, sum185, sum186));
                    }
                }
            }
            else if (DirectionModes == 3)
            {
                value286 = dot(float3(sum174, sum175, sum176), float3(sum174, sum175, sum176));
            }

            float3 value287;

            if (DirectionModes >= 11)
            {
                value286 = dot(float3(blended13.x, blended14, blended13.y),
                    float3(blended13.x, blended14, blended13.y));
            }
            else if (DirectionModes == 1)
            {
                value287 = normalize(float3(sum184, sum185, sum186));
            }
            else if (DirectionModes == 3)
            {
                value287 = normalize(float3(sum174, sum175, sum176));
            }

            if (DirectionModes >= 11)
            {
                value287 = normalize(float3(blended13.x, blended14, blended13.y));
            }

            float3 value288;

            if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
            {
                value288 = value286 < 1e-07 ? 0.0 : value287;
            }

            float product180, value338, product181, product182;

            if (g_asymmetryEnabled)
            {
                float value335, value336, value337;
                uint value312, value294, value311, value296, value295;

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    uint3 value289 = value222 * 0x19660du + 0x3c6ef35fu;
                    uint value290 = value289.y * value289.z + value289.x;
                    uint value291 = value289.z * value290 + value289.y;
                    uint value292 = value290 * value291 + value289.z;
                    uint value293 = value291 >> 16u ^ value291;

                    value294 = value292 >> 16u ^ value292;
                    value295 = value293 * value294 + (value290 >> 16u ^ value290);
                    value296 = value294 * value295 + value293;
                }
                else
                {
                    uint value305;

                    if (DirectionModes == 1 || DirectionModes == 5)
                    {
                        uint value297 = value254 * 0x2c9277b5u + 0xac564b05u;
                        uint value298 = (value297 ^ value297 >> (value297 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value299 = value298 ^ value298 >> 22u;
                        uint2 value300 = (value299 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint value301 = value300.x * value300.y + (value299 * 0x19660du + 0x3c6ef35fu);
                        uint value302 = value300.y * value301 + value300.x;
                        uint value303 = value301 * value302 + value300.y;
                        uint value304 = value302 >> 16u ^ value302;

                        value305 = value303 >> 16u ^ value303;
                        value295 = value304 * value305 + (value301 >> 16u ^ value301);
                        value296 = value305 * value295 + value304;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value335 = value288.x;
                    }
                    else if (DirectionModes == 5)
                    {
                        value335 = -sum181;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value336 = value288.y;
                    }
                    else if (DirectionModes == 5)
                    {
                        value336 = -sum182;
                    }

                    if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                    {
                        value337 = value288.z;
                    }
                    else if (DirectionModes == 5)
                    {
                        value337 = -sum183;
                    }

                    if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                        || DirectionModes == 12)
                    {
                        uint3 value306 = g_particleEmitterSeed * 7313u * 0x19660du
                            + uint3(0xcb306800u, 0xcb49ce0du, 0xcb63341au) + 0x3c6ef35fu;
                        uint value307 = value306.y * value306.z + value306.x;
                        uint value308 = value306.z * value307 + value306.y;
                        uint value309 = value307 * value308 + value306.z;
                        uint value310 = value308 >> 16u ^ value308;

                        value311 = value309 >> 16u ^ value309;
                        value312 = value310 * value311 + (value307 >> 16u ^ value307);
                        value296 = value311 * value312 + value310;
                    }
                    else
                    {
                        value312 = value295 * value296 + value305;
                    }
                }

                if (DirectionModes == 2 || DirectionModes == 6)
                {
                    value312 = value295 * value296 + value294;
                }
                else if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value295 = value312 * value296 + value311;
                }

                float product110 = g_noiseParameters1.x * (asfloat((value312 >> 9u) + 0x3f800000u) - 1.0);
                float sum187 = g_noiseParameters1.x * (asfloat((value296 >> 9u) + 0x3f800000u) - 1.0) + blended12.y;
                float product111 = g_noiseParameters1.x * (asfloat((value295 >> 9u) + 0x3f800000u) - 1.0);
                float value313;

                if (DirectionModes == 0 || DirectionModes == 3 || DirectionModes == 4 || DirectionModes == 11
                    || DirectionModes == 12)
                {
                    value313 = product110;
                }
                else
                {
                    value313 = product111;
                    product111 = product110;
                }

                float sum188 = value313 + blended12.x;
                float sum189 = product111 + blended12.z;
                float value314 = 1.0;
                float value315 = 0.0;
                float value316 = g_noiseParameters0.y;
                float value317 = 0.0;
                int index5 = 0;
                float value318 = 0.0;
                float value319 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float product112 = value316 * sum188;
                    float product113 = value316 * sum187;
                    float product114 = value316 * sum189;
                    float product115 = sum188 * value316;
                    float product116 = sum187 * value316;
                    float product117 = sum189 * value316;
                    float sum191, sum195, product126, product127, sum200, sum223, sum225, sum232, product148, sum272,
                        product174, product177, sum275, product179, sum227, sum228, sum259, sum261, sum263, sum229,
                        sum231, sum266, sum269, sum233, sum274, product146, product173, product147, sum234, product176,
                        sum277, sum236, product144, product175, product145, sum220, product178, sum276;
                    float3 sum235, sum278;

                    if (DirectionModes == 0)
                    {
                        float value320 = floor(product112);
                        float value321 = floor(product113);
                        float value322 = floor(product114);
                        float sum190 = product115 - value320;

                        sum191 = product116 - value321;
                        sum236 = product117 - value322;

                        float sum237 = sum236 - 1.0;
                        float sum238 = value320 - floor(value320 * 0.014492754) * 69.0;
                        float sum239 = value321 - floor(value321 * 0.014492754) * 69.0;
                        float sum240 = value322 - floor(value322 * 0.014492754) * 69.0;
                        float sum241 = sum238 + 50.0;
                        float sum242 = sum239 + 161.0;
                        float sum243 = (67.5 >= sum238 ? 1.0 : 0.0) * (sum238 + 1.0) + 50.0;
                        float sum244 = (67.5 >= sum239 ? 1.0 : 0.0) * (sum239 + 1.0) + 161.0;
                        float product149 = sum241 * sum241;
                        float product150 = sum242 * sum242;
                        float product151 = sum243 * sum243;
                        float product152 = sum244 * sum244;
                        float product153 = product150 * product149;
                        float product154 = product150 * product151;
                        float product155 = product152 * product149;
                        float product156 = product152 * product151;
                        float3 ratio9 = rcp(sum240 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio10 = rcp((67.5 >= sum240 ? 1.0 : 0.0) * (sum240 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum245 = frac(ratio9 * product153) - 0.49999;
                        float3 sum246 = frac(ratio9 * product154) - 0.49999;
                        float3 sum247 = frac(ratio9 * product155) - 0.49999;
                        float3 sum248 = frac(ratio9 * product156) - 0.49999;
                        float3 sum249 = frac(ratio10 * product153) - 0.49999;
                        float3 sum250 = frac(ratio10 * product154) - 0.49999;
                        float3 sum251 = frac(ratio10 * product155) - 0.49999;
                        float3 sum252 = frac(ratio10 * product156) - 0.49999;
                        float2 product157 = sum245.xz * sum245.xz;
                        float2 product158 = sum246.xz * sum246.xz;
                        float2 product159 = sum247.xz * sum247.xz;
                        float2 product160 = sum248.xz * sum248.xz;
                        float2 product161 = sum249.xz * sum249.xz;
                        float2 product162 = sum250.xz * sum250.xz;
                        float2 product163 = sum251.xz * sum251.xz;
                        float2 product164 = sum252.xz * sum252.xz;
                        float3 product165 = sum245 * rsqrt(product157.y + (product157.x + sum245.y * sum245.y));
                        float3 product166 = sum246 * rsqrt(product158.y + (product158.x + sum246.y * sum246.y));
                        float3 product168 = sum248 * rsqrt(product160.y + (product160.x + sum248.y * sum248.y));
                        float3 product167 = sum247 * rsqrt(product159.y + (product159.x + sum247.y * sum247.y));
                        float3 product169 = sum249 * rsqrt(product161.y + (product161.x + sum249.y * sum249.y));
                        float3 product170 = sum250 * rsqrt(product162.y + (product162.x + sum250.y * sum250.y));
                        float3 product172 = sum252 * rsqrt(product164.y + (product164.x + sum252.y * sum252.y));
                        float3 product171 = sum251 * rsqrt(product163.y + (product163.x + sum251.y * sum251.y));
                        float sum253 = sum190 - 1.0;
                        float2 sum254 = sum191 + float2(0.0, -1.0);
                        float sum255 = sum236 * product165.z + (sum190 * product165.x + product165.y * sum254.x);
                        float sum256 = sum236 * product167.z + (sum190 * product167.x + product167.y * sum254.y);
                        float sum257 = sum237 * product169.z + (sum190 * product169.x + product169.y * sum254.x);
                        float sum258 = sum237 * product171.z + (sum190 * product171.x + product171.y * sum254.y);

                        sum259 = sum236 * product166.z + (sum253 * product166.x + product166.y * sum254.x) - sum255;

                        float3 sum260 = product166 - product165;

                        sum261 = sum256 - sum255;

                        float3 sum262 = product167 - product165;

                        sum263 = sum257 - sum255;

                        float3 sum264 = product169 - product165;
                        float3 sum265 = product168 - product167;

                        sum266 = sum236 * product168.z + (sum253 * product168.x + product168.y * sum254.y) - sum256
                            - sum259;

                        float3 sum267 = product170 - product169;
                        float sum268 = sum237 * product170.z + (sum253 * product170.x + product170.y * sum254.x)
                            - sum257;

                        sum269 = sum268 - sum259;

                        float3 sum270 = sum267 - sum260;
                        float3 sum271 = product171 - product169;

                        sum272 = sum258 - sum257 - sum261;

                        float3 sum273 = product172 - product171 - sum267 - (sum265 - sum260);

                        sum274 = sum237 * product172.z + (sum253 * product172.x + product172.y * sum254.y) - sum258
                            - sum268 - sum266;
                        product173 = sum190 * sum190;
                        product174 = sum191 * sum191;
                        product175 = sum236 * sum236;
                        product176 = sum190 * product173 * (sum190 * (sum190 * 6.0 - 15.0) + 10.0);
                        product177 = sum191 * product174 * (sum191 * (sum191 * 6.0 - 15.0) + 10.0);
                        product178 = sum236 * product175 * (sum236 * (sum236 * 6.0 - 15.0) + 10.0);
                        sum275 = sum191 * 30.0 - 60.0;
                        sum276 = sum236 * 30.0 - 60.0;
                        sum277 = sum190 * (sum190 * 30.0 - 60.0) + 30.0;
                        sum278 = product178 * (product176 * (product177 * sum273 + sum270) + sum264)
                            + (product177 * lerp(sum262, sum271, product178)
                            + (product176 * lerp(sum260, sum265, product177) + product165));
                        product179 = sum274 * product176;
                    }
                    else
                    {
                        float value323 = floor(product115);
                        float sum192 = value323 - floor(value323 * 0.014492754) * 69.0;
                        float sum193 = sum192 + 50.0;
                        float sum194 = (67.5 >= sum192 ? 1.0 : 0.0) * (sum192 + 1.0) + 50.0;
                        float product118 = sum193 * sum193;
                        float product119 = sum194 * sum194;
                        float value324 = floor(product116);

                        sum195 = product113 - value324;

                        float sum196 = value324 - floor(value324 * 0.014492754) * 69.0;
                        float sum197 = sum196 + 161.0;
                        float sum198 = (67.5 >= sum196 ? 1.0 : 0.0) * (sum196 + 1.0) + 161.0;
                        float product120 = sum197 * sum197;
                        float product121 = sum198 * sum198;
                        float product122 = product120 * product118;
                        float product123 = product120 * product119;
                        float product124 = product121 * product118;
                        float product125 = product121 * product119;
                        float2 sum199 = sum195 + float2(0.0, -1.0);

                        product126 = sum195 * sum195;
                        product127 = sum195 * product126 * (sum195 * (sum195 * 6.0 - 15.0) + 10.0);
                        sum200 = sum195 * 30.0 - 60.0;

                        float value325 = floor(product117);
                        float sum201 = product114 - value325;
                        float sum202 = sum201 - 1.0;
                        float sum203 = value325 - floor(value325 * 0.014492754) * 69.0;
                        float3 ratio7 = rcp(sum203 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum203 ? 1.0 : 0.0) * (sum203 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum204 = frac(ratio7 * product122) - 0.49999;
                        float3 sum205 = frac(ratio7 * product123) - 0.49999;
                        float3 sum206 = frac(ratio7 * product124) - 0.49999;
                        float3 sum207 = frac(ratio7 * product125) - 0.49999;
                        float3 sum208 = frac(ratio8 * product122) - 0.49999;
                        float3 sum209 = frac(ratio8 * product123) - 0.49999;
                        float3 sum210 = frac(ratio8 * product124) - 0.49999;
                        float3 sum211 = frac(ratio8 * product125) - 0.49999;
                        float2 product128 = sum204.xz * sum204.xz;
                        float2 product129 = sum205.xz * sum205.xz;
                        float2 product130 = sum206.xz * sum206.xz;
                        float2 product131 = sum207.xz * sum207.xz;
                        float2 product132 = sum208.xz * sum208.xz;
                        float2 product133 = sum209.xz * sum209.xz;
                        float2 product134 = sum210.xz * sum210.xz;
                        float2 product135 = sum211.xz * sum211.xz;
                        float3 product136 = sum204 * rsqrt(product128.y + (product128.x + sum204.y * sum204.y));
                        float3 product137 = sum205 * rsqrt(product129.y + (product129.x + sum205.y * sum205.y));
                        float3 product139 = sum207 * rsqrt(product131.y + (product131.x + sum207.y * sum207.y));
                        float3 product138 = sum206 * rsqrt(product130.y + (product130.x + sum206.y * sum206.y));
                        float3 product140 = sum208 * rsqrt(product132.y + (product132.x + sum208.y * sum208.y));
                        float3 product141 = sum209 * rsqrt(product133.y + (product133.x + sum209.y * sum209.y));
                        float3 product143 = sum211 * rsqrt(product135.y + (product135.x + sum211.y * sum211.y));
                        float3 product142 = sum210 * rsqrt(product134.y + (product134.x + sum210.y * sum210.y));
                        float3 sum212 = product137 - product136;
                        float3 sum213 = product138 - product136;
                        float3 sum214 = product140 - product136;
                        float3 sum215 = product139 - product138;
                        float3 sum216 = product141 - product140;
                        float3 sum217 = sum216 - sum212;
                        float3 sum218 = product142 - product140;
                        float3 sum219 = product143 - product142 - sum216 - (sum215 - sum212);

                        product144 = sum201 * sum201;
                        product145 = sum201 * product144 * (sum201 * (sum201 * 6.0 - 15.0) + 10.0);
                        sum220 = sum201 * (sum201 * 30.0 - 60.0) + 30.0;

                        float sum221 = product112 - value323;
                        float sum222 = sum221 - 1.0;

                        sum223 = sum201 * product136.z + (sum221 * product136.x + product136.y * sum199.x);

                        float sum224 = sum201 * product138.z + (sum221 * product138.x + product138.y * sum199.y);

                        sum225 = sum202 * product140.z + (sum221 * product140.x + product140.y * sum199.x);

                        float sum226 = sum202 * product142.z + (sum221 * product142.x + product142.y * sum199.y);

                        sum227 = sum201 * product137.z + (sum222 * product137.x + product137.y * sum199.x) - sum223;
                        sum228 = sum224 - sum223;
                        sum229 = sum201 * product139.z + (sum222 * product139.x + product139.y * sum199.y) - sum224
                            - sum227;

                        float sum230 = sum202 * product141.z + (sum222 * product141.x + product141.y * sum199.x)
                            - sum225;

                        sum231 = sum230 - sum227;
                        sum232 = sum226 - sum225 - sum228;
                        sum233 = sum202 * product143.z + (sum222 * product143.x + product143.y * sum199.y) - sum226
                            - sum230 - sum229;
                        product146 = sum221 * sum221;
                        product147 = sum221 * product146 * (sum221 * (sum221 * 6.0 - 15.0) + 10.0);
                        sum234 = sum221 * (sum221 * 30.0 - 60.0) + 30.0;
                        sum235 = product145 * (product147 * (product127 * sum219 + sum217) + sum214)
                            + (product127 * lerp(sum213, sum218, product145)
                            + (product147 * lerp(sum212, sum215, product127) + product136));
                        product148 = sum233 * product147;
                    }

                    float value326;

                    if (DirectionModes == 0)
                    {
                        value326 = sum278.x + dot(float4(sum259, sum266 * product177, product178 * sum269, product178
                            * (sum274 * product177)), (sum277 * product173).xxxx);
                    }
                    else
                    {
                        value326 = dot(float4(sum227, sum229 * product127, product145 * sum231, product145
                            * (sum233 * product127)), (sum234 * product146).xxxx) + sum235.x;
                    }

                    float value327;

                    if (DirectionModes == 0)
                    {
                        value327 = dot(float4(sum261, sum266 * product176, product178 * sum272, product178
                            * product179), ((sum191 * sum275 + 30.0) * product174).xxxx) + sum278.y;
                    }
                    else
                    {
                        value327 = dot(float4(sum228, sum229 * product147, product145 * sum232, product145
                            * product148), ((sum195 * sum200 + 30.0) * product126).xxxx) + sum235.y;
                    }

                    float value328;

                    if (DirectionModes == 0)
                    {
                        value328 = dot(float4(sum263, product176 * sum269, product177 * sum272, product177
                            * product179), ((sum236 * sum276 + 30.0) * product175).xxxx) + sum278.z;
                    }
                    else
                    {
                        value328 = dot(float4(sum225 - sum223, sum231 * product147, product127 * sum232, product127
                            * product148), (sum220 * product144).xxxx) + sum235.z;
                    }

                    value315 += value314;
                    value316 *= g_noiseParameters0.w;
                    value317 += value314 * value326 * 1.1547005;
                    index5 += 1;
                    value318 += value314 * value327 * 1.1547005;
                    value319 += value314 * value328 * 1.1547005;
                    value314 *= g_noiseParameters0.z;
                }

                float ratio11 = value317 / value315;
                float value329;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value329 = g_asymmetryInfluence.y;
                }
                else
                {
                    value329 = ratio11;
                }

                float value330;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value330 = ratio11;
                }
                else
                {
                    value330 = g_asymmetryInfluence.y;
                }

                float ratio12 = value318 / value315;
                float value331;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value331 = g_asymmetryInfluence.y;
                }
                else
                {
                    value331 = ratio12;
                }

                float value332;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value332 = ratio12;
                }
                else
                {
                    value332 = g_asymmetryInfluence.y;
                }

                float ratio13 = value319 / value315;
                float value333;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value333 = g_asymmetryInfluence.y;
                }
                else
                {
                    value333 = ratio13;
                }

                float value334;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value334 = ratio13;
                }
                else
                {
                    value334 = g_asymmetryInfluence.y;
                }

                product180 = ratio11 * value329;
                product181 = ratio12 * value331;
                product182 = ratio13 * value333;

                float product185 = ratio11 * g_noiseParameters1.z;
                float product186 = ratio12 * g_noiseParameters1.z;
                float product187 = ratio13 * g_noiseParameters1.z;

                if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5)
                {
                    product180 += value335;
                    product181 += value336;
                    product182 += value337;
                }

                float product183 = value330 * product180;
                float product184 = value332 * product181;

                value338 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio11, ratio12, ratio13)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                blended12 = float3(blended12.x + (product183 * g_asymmetryInfluence.x + product185), blended12.y
                    + (product184 * g_asymmetryInfluence.x + product186), blended12.z
                    + (value334 * product182 * g_asymmetryInfluence.x + product187));
            }
            else
            {
                value338 = 1.0;

                if (DirectionModes == 0)
                {
                    product180 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product180 = value288.x;
                }
                else if (DirectionModes == 5)
                {
                    product180 = -sum181;
                }

                if (DirectionModes == 0)
                {
                    product181 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product181 = value288.y;
                }
                else if (DirectionModes == 5)
                {
                    product181 = -sum182;
                }

                if (DirectionModes == 0)
                {
                    product182 = 0.0;
                }
                else if (DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11 || DirectionModes == 12)
                {
                    product182 = value288.z;
                }
                else if (DirectionModes == 5)
                {
                    product182 = -sum183;
                }
            }

            if (DirectionModes != 3)
            {
                particleCurvesX8 = asfloat(value274) - 1.0;
            }

            if (g_useVelocityCurve)
            {
                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended17 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX8);

            if (g_useEmitterSpeedCurve)
            {
                blended17 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product189 = value338 * blended17;
            float transformed4, sum280;

            if (DirectionModes == 2 || DirectionModes == 4 && !StickToTerrain)
            {
                transformed4 = mul(float4(blended12, 1.0), g_emitterModel).y;

                if (DirectionModes == 2)
                {
                    sum280 = transformed4 - sum182;
                }
            }

            float2 transformed3;
            float3 value343;

            if (DirectionModes == 2 || DirectionModes == 4)
            {
                transformed3 = mul(float4(blended12, 1.0), g_emitterModel).xz;

                if (DirectionModes == 2)
                {
                    float sum279 = transformed3.x - sum181;
                    float sum284 = transformed3.y - sum183;

                    value343 = dot(float3(sum279, sum280, sum284), float3(sum279, sum280, sum284)) < 1e-07 ? 0.0
                        : normalize(float3(sum279, sum280, sum284));
                }
            }

            uint value362;

            if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
            {
                uint value360 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value361 = (value360 ^ value360 >> (value360 >> 28u) + 4u) * 0x108ef2d9u;

                value362 = value361 ^ value361 >> 22u;

                if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    uint value363 = value362 * 0x2c9277b5u + 0xac564b05u;
                    uint value364 = (value363 ^ value363 >> (value363 >> 28u) + 4u) * 0x108ef2d9u;

                    index6 = value364 ^ value364 >> 22u;
                    value352 = value362;
                }
                else
                {
                    value352 = index6;
                }
            }

            uint value365;

            if (DirectionModes != 3)
            {
                value365 = index6;
            }
            else
            {
                value365 = value362;
            }

            float particleCurvesX9 = asfloat((value365 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended18 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX9);

            if (g_useEmitterLifetimeCurve)
            {
                blended18 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float blended16, product188, value342, value347, blended15;
            float2 sum283;
            float3 value346;
            float4 atlasTilesHMSample1;

            if (DirectionModes == 4)
            {
                float2 sum281 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                    - g_atlasDescHM.bound.xy;
                float2 value339 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                    max(floor(sum281 * g_atlasDescHM.grid.xy), 0.0));
                float2 sum282 = sum281 * g_atlasDescHM.grid.xy - value339;
                float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                    float4((value339 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                float value340 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                float value341 = floor(atlasIndirectHMSample3.x - value340 / g_atlasDescHM.grid.z);

                blended15 = lerp((value341 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x,
                    ((value341 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.x,
                    sum282.x);
                blended16 = lerp((value340 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y,
                    ((value340 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5) * g_atlasDescHM.tex.y,
                    sum282.y);
                atlasTilesHMSample1 = g_atlasTilesHM.GatherRed(atlasTilesHMSamplerPoint_shared,
                    float2(blended15, blended16));
                sum283 = atlasTilesHMSample1.yw - atlasTilesHMSample1.x;
                product188 = sum283.x * -1.0;
                value342 = rsqrt(dot(float3(-sum283.x, 1.0, sum283.y), float3(product188, 1.0, sum283.y)));
            }
            else
            {
                float value344;
                float3 transformed5;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    transformed5 = mul(float3(product180, product181, product182), (float3x3)g_emitterModel);
                    value344 = dot(transformed5, transformed5);
                }
                else if (DirectionModes == 2)
                {
                    value344 = dot(value343, value343);
                }
                else
                {
                    value344 = dot(float3(-sum181, -sum182, -sum183), float3(-sum181, -sum182, -sum183));
                }

                float3 value345;

                if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5)
                {
                    value345 = normalize(transformed5);
                }
                else if (DirectionModes == 2)
                {
                    value345 = normalize(value343).zyx;
                }
                else
                {
                    value345 = normalize(float3(-sum181, -sum182, -sum183)).yzx;
                }

                value346 = value344 < 1e-07 ? 0.0 : value345;
                value347 = value346.x;
            }

            float value348;

            if (DirectionModes == 4)
            {
                value347 = value342 * sum283.y;
            }
            else
            {
                value348 = value346.y;
            }

            float value349;

            if (DirectionModes == 4)
            {
                value348 = value342 * 1.0;
            }
            else
            {
                value349 = value346.z;
            }

            if (DirectionModes == 4)
            {
                value349 = value342 * product188;
            }

            float product191 = value347 * product189;
            float product192 = value348 * product189;
            float value356;

            if (DirectionModes != 6)
            {
                value356 = product192;
            }
            else
            {
                value356 = product191;
            }

            float sum285 = value356 + product190.y;
            float product193 = value349 * product189;
            float value357;

            if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                || DirectionModes == 12 || DirectionModes == 5)
            {
                value357 = product191;
            }
            else
            {
                value357 = product193;

                if (DirectionModes == 2 || DirectionModes == 4)
                {
                    product193 = product191;
                }
                else
                {
                    product193 = product192;
                }
            }

            float sum286 = value357 + product190.x;
            float sum287 = product193 + product190.z;
            float dotProduct3 = dot(float3(sum286, sum285, sum287), float3(sum286, sum285, sum287));

            if (0.5 < g_survivability.z)
            {
                uint value366 = value365 * 0x2c9277b5u + 0xac564b05u;
                uint value367 = (value366 ^ value366 >> (value366 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value367 ^ value367 >> 22u;
                float blended19 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct3 < blended19 * blended19)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value220, 1u, previous7);
                    g_deadList[previous7] = deadListValue1;
                }
                else
                {
                    float2 blended20;

                    if (DirectionModes == 4 && StickToTerrain)
                    {
                        blended20 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                            frac(blended15 / g_atlasDescHM.tex.x + 0.5));
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed3 = mul(float4(blended12, 1.0), g_emitterModel).xz;
                    }

                    float3 value371 = g_continuousPosition ? (asfloat((value352 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum292 = transformed3 + value371.xz;
                    uint value372 = uint(min(blended18, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value373 = deadListValue1 * g_particleStride;
                    uint3 value374 = value373 + g_fieldOffsets[0].xyz;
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
                    uint value375;

                    if (DirectionModes == 0 || DirectionModes == 4)
                    {
                        value375 = g_syncVelocityAndSize ? value239 : value352;
                    }
                    else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                        || DirectionModes == 5 || DirectionModes == 6)
                    {
                        value375 = g_syncVelocityAndSize ? value285 : value362;
                    }
                    else
                    {
                        value375 = g_syncVelocityAndSize ? value273 : index6;
                    }

                    if (StickToTerrain)
                    {
                        float atlasTilesHMX2;

                        if (DirectionModes != 4)
                        {
                            float2 sum288 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                                - g_atlasDescHM.bound.xy;
                            float2 value368 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                                max(floor(sum288 * g_atlasDescHM.grid.xy), 0.0));
                            float2 sum289 = sum288 * g_atlasDescHM.grid.xy - value368;
                            float4 atlasIndirectHMSample4 = tex2Dlod(atlasIndirectHMSampler,
                                float4((value368 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                            float value369 = floor(atlasIndirectHMSample4.x * g_atlasDescHM.grid.z);
                            float value370 = floor(atlasIndirectHMSample4.x - value369 / g_atlasDescHM.grid.z);
                            float sum290 = value369 + 1.0;
                            float product194 = (value370 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.x;
                            float product195 = (value369 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                                * g_atlasDescHM.tex.y;
                            float sum291 = (value370 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                            atlasTilesHMX2 = tex2Dlod(atlasTilesHMSampler,
                                float4(float2(lerp(product194, (sum291 - 0.5) * g_atlasDescHM.tex.x, sum289.x),
                                lerp(product195, (sum290 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                                * g_atlasDescHM.tex.y, sum289.y)), 0.0, 0.0)).x;
                        }
                        else
                        {
                            atlasTilesHMX2 = lerp(blended20.y, blended20.x,
                                frac(blended16 / g_atlasDescHM.tex.y + 0.5));
                        }

                        transformed4 = atlasTilesHMX2 + g_terrainOffset;
                    }
                    else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                        || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                    {
                        transformed4 = mul(float4(blended12, 1.0), g_emitterModel).y;
                    }

                    float sum293 = transformed4 + value371.y;

                    g_particles.Store3(value374.x, uint3(asuint(sum292.x), asuint(sum293), asuint(sum292.y)));
                    g_particles.Store3(value374.z, uint3(asuint(sum286), asuint(sum285), asuint(sum287)));
                    g_particles.Store(value374.y, (value372 << 20)
                        | (uint(min(float(value372) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value376 = uint(g_behaviourFields[index8].w);
                        bool condition11 = value376 == g_fieldOffsets[1].z;
                        uint value377 = (condition10 && condition11 ? value375 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value378 = (value377 ^ value377 >> (value377 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX11 = asfloat(((value378 ^ value378 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value373 + value376,
                            asuint((condition11 ? particleCurvesX10 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX11)));

                        uint value379 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value380 = (value379 ^ value379 >> (value379 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value380 ^ value380 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value373 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value382 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value381 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value383 = value382.x * value382.y + value381.x;
                        uint value384 = value382.y * value383 + value382.x;
                        uint value385 = value383 * value384 + value382.y;
                        uint value386 = value384 >> 16u ^ value384;
                        uint value387 = value385 >> 16u ^ value385;
                        uint value388 = value386 * value387 + (value383 >> 16u ^ value383);
                        uint value389 = value387 * value388 + value386;
                        uint value390 = value388 >> 9u;
                        uint value391 = value389 >> 9u;
                        uint value392 = value388 * value389 + value387 >> 9u;
                        float3 value393 = g_randomAxis
                            ? float3(asfloat(value390 + 0x3f800000u) - 1.0, asfloat(value391 + 0x3f800000u) - 1.0,
                            asfloat(value392 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value394 = (value381.y ^ value381.y >> (value381.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value395 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value396 = (value394 ^ value394 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value397 = (value396 ^ value396 >> (value396 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum294 = asfloat(((value397 ^ value397 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended21 = lerp(g_fromAngleModifier, g_toAngleModifier, sum294);
                        uint3 value398 = f32tof16(dot(value393, value393) < 1e-07 ? 0.5 : normalize(value393) * 0.5
                            + 0.5);
                        uint2 value399 = value398.xy << uint2(17u, 6u);

                        g_particles.Store2(value373 + g_fieldOffsets[0].w,
                            uint2(((value399.y & 0x1ffc00u & 0x1fffffu) | (value399.x & 0xffe00000u))
                            + (value398.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended21 : lerp(value395.x, value395.y, sum294))));
                    }

                    float4 value400;

                    if (condition7)
                    {
                        g_particles.Store3(value373 + g_fieldOffsets[2].z, asuint(value235));

                        float product196 = float(asuint(value234) >> 24u) * g_colorModifier.x;
                        float2 product197 = float2(asuint(value234) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value400 = g_injectAlbedoColor
                            ? float4(product196 * 0.003921569, product197 * 0.003921569, float(asuint(value234) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value400 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value373 + g_fieldOffsets[3].y,
                            uint3(asuint(sum292.x), asuint(sum293), asuint(sum292.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value400 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value401 = uint4(value400 * 255.0);

                        g_particles.Store(value373 + g_fieldOffsets[2].w, (value401.w & 255u)
                            | (((value401.x << 24) | ((((value401.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value401.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value402 = f32tof16(normalize(float3(sum286, sum285, sum287)) * 0.5 + 0.5);
                        uint2 value403 = value402.xy << uint2(17u, 6u);

                        g_particles.Store(value373 + g_fieldOffsets[3].z,
                            ((value403.y & 0x1ffc00u & 0x1fffffu) | (value403.x & 0xffe00000u))
                            + (value402.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 blended22;

                if (DirectionModes == 4 && StickToTerrain)
                {
                    blended22 = lerp(atlasTilesHMSample1.xw, atlasTilesHMSample1.yz,
                        frac(blended15 / g_atlasDescHM.tex.x + 0.5));
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed3 = mul(float4(blended12, 1.0), g_emitterModel).xz;
                }

                float3 value407 = g_continuousPosition ? (asfloat((value352 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum299 = transformed3 + value407.xz;
                uint value408 = uint(min(blended18, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value409 = deadListValue1 * g_particleStride;
                uint3 value410 = value409 + g_fieldOffsets[0].xyz;
                float particleCurvesX12;

                if (g_useEmitterSizeCurve)
                {
                    particleCurvesX12 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                }
                else
                {
                    particleCurvesX12 = 1.0;
                }

                bool condition12 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                uint value411;

                if (DirectionModes == 0 || DirectionModes == 4)
                {
                    value411 = g_syncVelocityAndSize ? value239 : value352;
                }
                else if (DirectionModes == 1 || DirectionModes == 2 || DirectionModes == 11 || DirectionModes == 12
                    || DirectionModes == 5 || DirectionModes == 6)
                {
                    value411 = g_syncVelocityAndSize ? value285 : value362;
                }
                else
                {
                    value411 = g_syncVelocityAndSize ? value273 : index6;
                }

                if (StickToTerrain)
                {
                    float atlasTilesHMX3;

                    if (DirectionModes != 4)
                    {
                        float2 sum295 = min(max(transformed3, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value404 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum295 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum296 = sum295 * g_atlasDescHM.grid.xy - value404;
                        float4 atlasIndirectHMSample5 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value404 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value405 = floor(atlasIndirectHMSample5.x * g_atlasDescHM.grid.z);
                        float value406 = floor(atlasIndirectHMSample5.x - value405 / g_atlasDescHM.grid.z);
                        float sum297 = value405 + 1.0;
                        float product198 = (value406 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product199 = (value405 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum298 = (value406 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        atlasTilesHMX3 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product198, (sum298 - 0.5) * g_atlasDescHM.tex.x, sum296.x),
                            lerp(product199, (sum297 * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5)
                            * g_atlasDescHM.tex.y, sum296.y)), 0.0, 0.0)).x;
                    }
                    else
                    {
                        atlasTilesHMX3 = lerp(blended22.y, blended22.x, frac(blended16 / g_atlasDescHM.tex.y + 0.5));
                    }

                    transformed4 = atlasTilesHMX3 + g_terrainOffset;
                }
                else if (DirectionModes == 0 || DirectionModes == 1 || DirectionModes == 3 || DirectionModes == 11
                    || DirectionModes == 12 || DirectionModes == 5 || DirectionModes == 6)
                {
                    transformed4 = mul(float4(blended12, 1.0), g_emitterModel).y;
                }

                float sum300 = transformed4 + value407.y;

                g_particles.Store3(value410.x, uint3(asuint(sum299.x), asuint(sum300), asuint(sum299.y)));
                g_particles.Store3(value410.z, uint3(asuint(sum286), asuint(sum285), asuint(sum287)));
                g_particles.Store(value410.y, (value408 << 20)
                    | (uint(min(float(value408) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                if (DirectionModes == 3)
                {
                    index6 = value362;
                }

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value412 = uint(g_behaviourFields[index9].w);
                    bool condition13 = value412 == g_fieldOffsets[1].z;
                    uint value413 = (condition12 && condition13 ? value411 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value414 = (value413 ^ value413 >> (value413 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX13 = asfloat(((value414 ^ value414 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX13 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX13 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value409 + value412,
                        asuint((condition13 ? particleCurvesX12 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX13)));

                    uint value415 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value416 = (value415 ^ value415 >> (value415 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value416 ^ value416 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value409 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value418 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value417 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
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
                    float sum301 = asfloat(((value433 ^ value433 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended23 = lerp(g_fromAngleModifier, g_toAngleModifier, sum301);
                    uint3 value434 = f32tof16(dot(value429, value429) < 1e-07 ? 0.5 : normalize(value429) * 0.5 + 0.5);
                    uint2 value435 = value434.xy << uint2(17u, 6u);

                    g_particles.Store2(value409 + g_fieldOffsets[0].w,
                        uint2(((value435.y & 0x1ffc00u & 0x1fffffu) | (value435.x & 0xffe00000u))
                        + (value434.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended23 : lerp(value431.x, value431.y, sum301))));
                }

                float4 value436;

                if (condition7)
                {
                    g_particles.Store3(value409 + g_fieldOffsets[2].z, asuint(value235));

                    float product200 = float(asuint(value234) >> 24u) * g_colorModifier.x;
                    float2 product201 = float2(asuint(value234) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value436 = g_injectAlbedoColor
                        ? float4(product200 * 0.003921569, product201 * 0.003921569, float(asuint(value234) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value436 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value409 + g_fieldOffsets[3].y,
                        uint3(asuint(sum299.x), asuint(sum300), asuint(sum299.y)));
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
                    uint3 value438 = f32tof16(normalize(float3(sum286, sum285, sum287)) * 0.5 + 0.5);
                    uint2 value439 = value438.xy << uint2(17u, 6u);

                    g_particles.Store(value409 + g_fieldOffsets[3].z,
                        ((value439.y & 0x1ffc00u & 0x1fffffu) | (value439.x & 0xffe00000u))
                        + (value438.z >> 5u & 1023u));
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

