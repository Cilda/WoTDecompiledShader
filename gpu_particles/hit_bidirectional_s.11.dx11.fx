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
float4 g_commonParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter"; string xName = "Reflection/Hit distribution"; > = float4(0.5, 0.0, 0.0, 1.0);
bool g_hitDirectionType < bool exposed = true; string groupName = "Initial direction mode.Epicenter"; string name = "Hit/normal direction"; >;
float4 g_hemisphereParams0 < bool exposed = true; string groupName = "Shape parameters"; string xyzName = "Center"; >;
float4 g_baseHitParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Hit"; string xName = "Speed distribution"; string yName = "Speed multiplier"; string zwName = "Center offset"; > = float4(0.5, 0.0, 0.0, 1.0);
float4 g_radiusHitParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Hit"; string xyName = "Inner cone radius"; string zwName = "Outer cone radius"; > = float4(0.0, 0.5, 0.0, 1.0);
float4 g_extraHitParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Hit"; string xName = "Inner/outer cone distribution"; > = float4(0.5, 0.0, 0.0, 1.0);
float4 g_baseReflectionParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Reflection"; string xName = "Speed distribution"; string yName = "Speed multiplier"; string zwName = "Center offset"; > = float4(0.5, 0.0, 0.0, 1.0);
float4 g_radiusReflectionParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Reflection"; string xyName = "Inner cone radius"; string zwName = "Outer cone radius"; > = float4(0.0, 0.5, 0.0, 1.0);
float4 g_extraReflectionParams < bool exposed = true; string groupName = "Initial direction mode.Epicenter.Reflection"; string xName = "Inner/outer cone distribution"; > = float4(0.5, 0.0, 0.0, 1.0);
bool g_positioningMode < bool exposed = true; string groupName = "Spawn positioning"; string name = "Positioning mode"; string desc = "Choose initial particles positions"; string control = "ComboBox"; string values = "
('Uniformly over cone', 0);
('Uniformly inside cone', 1);
"; > = true;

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
    : SV_GroupThreadID, uniform uint AllowTinySpawn, uniform bool StickToTerrain)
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
                uint4 value3 = g_particleEmitterSeed * uint4(0x2c9277b5u, 7313u, 7313u, 7313u)
                    + uint4(0xac564b05u, 2048u, 2049u, 2050u);
                uint value4 = (value3.x ^ value3.x >> (value3.x >> 28u) + 4u) * 0x108ef2d9u;
                uint value5 = ((value4 ^ value4 >> 22u) + deadListValue) * 0x2c9277b5u + 0xac564b05u;
                uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
                uint value7 = value6 ^ value6 >> 22u;
                bool condition = g_fieldOffsets[2].z != 0u;
                float value15;
                float3 value16;

                if (condition)
                {
                    uint value8 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value9 = uint(float(uint(g_particleTime)) * 10024.0 + float(value7)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value10 = (value9 ^ value9 >> (value9 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value11 = value10 >> 22u;
                    uint value12 = uint(float(value8) * (asfloat(((value10 ^ value11) >> 9u) + 0x3f800000u) - 1.0));
                    uint value13 = value7 * 0x2c9277b5u + 0xac564b05u;
                    uint value14 = (value13 ^ value13 >> (value13 >> 28u) + 4u) * 0x108ef2d9u;

                    value15 = g_meshSamplesStatic[value12].normal.w;
                    value7 = value14 ^ value14 >> 22u;
                    value16 = mul(float4(g_meshSamplesStatic[value12].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value15 = 0.0;
                    value16 = 0.0;
                }

                uint4 value17 = value3.yzwy * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value18 = value17.y * value17.z + value17.x;
                uint value19 = value17.z * value18 + value17.y;
                uint value20 = value18 * value19 + value17.z;
                uint value21 = value19 >> 16u ^ value19;
                uint value22 = value20 >> 16u ^ value20;
                uint value23 = value21 * value22 + (value18 >> 16u ^ value18);
                uint value24 = value22 * value23 + value21;
                float sum = asfloat((value23 >> 9u) + 0x3f800000u) - 1.0;
                float sum1 = asfloat((value24 >> 9u) + 0x3f800000u) - 1.0;
                float sum2 = asfloat((value23 * value24 + value22 >> 9u) + 0x3f800000u) - 1.0;
                uint value25 = (value17.w ^ value17.w >> (value17.w >> 28u) + 4u) * 0x108ef2d9u;
                uint value26 = value25 ^ value25 >> 22u;
                uint2 value27 = (value26 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value28 = value27.x * value27.y + (value26 * 0x19660du + 0x3c6ef35fu);
                uint value29 = value27.y * value28 + value27.x;
                uint value30 = value28 * value29 + value27.y;
                uint value31 = value29 >> 16u ^ value29;
                uint value32 = value30 >> 16u ^ value30;
                uint value33 = value31 * value32 + (value28 >> 16u ^ value28);
                uint value34 = value32 * value33 + value31;
                float sum3 = asfloat((value33 >> 9u) + 0x3f800000u) - 1.5;
                float sum4 = asfloat((value34 >> 9u) + 0x3f800000u) - 1.5;
                float sum5 = asfloat((value33 * value34 + value32 >> 9u) + 0x3f800000u) - 1.5;
                float sum6 = sum * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum3 ? 1 : 0) + (sum3 < 0.0 ? -1 : 0))
                    + g_directionParams0.x;
                float sum7 = sum1 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                float sum8 = sum2 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                uint2 value36 = (value7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value35 = value7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value37 = value36.x * value36.y + value35.x;
                uint value38 = value36.y * value37 + value36.x;
                uint value39 = value37 * value38 + value36.y;
                uint value40 = value38 >> 16u ^ value38;
                uint value41 = value39 >> 16u ^ value39;
                uint value42 = value40 * value41 + (value37 >> 16u ^ value37);
                uint value43 = value41 * value42 + value40;
                float product = (asfloat((value42 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.x);
                float product1 = (asfloat((value43 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.y);
                float product2 = (asfloat((value42 * value43 + value41 >> 9u) + 0x3f800000u) - 1.0)
                    * abs(g_randomizeEpicenterDir.z);
                uint value44 = (value35.y ^ value35.y >> (value35.y >> 28u) + 4u) * 0x108ef2d9u;
                uint value45 = value44 ^ value44 >> 22u;
                uint2 value47 = (value45 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value46 = value45 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value48 = value47.x * value47.y + value46.x;
                uint value49 = value47.y * value48 + value47.x;
                uint value50 = value48 * value49 + value47.y;
                uint value51 = value49 >> 16u ^ value49;
                uint value52 = value50 >> 16u ^ value50;
                uint value53 = value51 * value52 + (value48 >> 16u ^ value48);
                uint value54 = value52 * value53 + value51;
                float sum9 = asfloat((value53 >> 9u) + 0x3f800000u) - 1.5;
                float sum10 = asfloat((value54 >> 9u) + 0x3f800000u) - 1.5;
                float sum11 = asfloat((value53 * value54 + value52 >> 9u) + 0x3f800000u) - 1.5;
                float value55 = float((0.0 < sum9 ? 1 : 0) + (sum9 < 0.0 ? -1 : 0));
                float value56 = float((0.0 < sum10 ? 1 : 0) + (sum10 < 0.0 ? -1 : 0));
                float value57 = float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0));
                uint value58 = (value46.y ^ value46.y >> (value46.y >> 28u) + 4u) * 0x108ef2d9u;
                float3 direction = normalize(float3(product * value55 + sum6 + g_epicenterOffsetModifier.x, product1
                    * value56 + sum7 + g_epicenterOffsetModifier.y, product2 * value57 + sum8
                    + g_epicenterOffsetModifier.z));
                uint value60 = (value58 ^ value58 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value61 = (value60 ^ value60 >> (value60 >> 28u) + 4u) * 0x108ef2d9u;
                uint value62 = value61 ^ value61 >> 22u;
                uint value64 = value62 * 0x2c9277b5u + 0xac564b05u;
                uint value65 = (value64 ^ value64 >> (value64 >> 28u) + 4u) * 0x108ef2d9u;
                uint value66 = value65 ^ value65 >> 22u;
                uint value70 = value66 * 0x2c9277b5u + 0xac564b05u;
                uint value71 = (value70 ^ value70 >> (value70 >> 28u) + 4u) * 0x108ef2d9u;
                uint value72 = value71 ^ value71 >> 22u;
                float sum14 = asfloat((value72 >> 9u) + 0x3f800000u) - 1.0;
                float2 value59 = g_tangentModifier >= 0.0 ? g_tangentModifier : float2(g_commonParams.x, 1.0);
                bool condition1 = value59.x < asfloat((value62 >> 9u) + 0x3f800000u) - 1.0;
                float3 value63 = condition1 ? direction.y * float3(0.0, 2.0, 0.0) - direction : g_hitDirectionType
                    ? direction : float3(0.0, 1.0, 0.0);
                bool condition2 = (condition1 ? g_extraReflectionParams.x
                    : g_extraHitParams.x) < asfloat((value66 >> 9u) + 0x3f800000u) - 1.0;
                float2 value68 = condition1 ? (condition2 ? g_radiusReflectionParams.xy : g_radiusReflectionParams.zw)
                    : condition2 ? g_radiusHitParams.xy : g_radiusHitParams.zw;
                float4 value67 = condition1 ? g_baseReflectionParams : g_baseHitParams;
                float2 value69 = value63.z >= 0.0 ? float2(1.0, -1.0) : float2(-1.0, 1.0);
                float ratio = -1.0 / (value63.z + value69.x);
                float3 product3 = value63.yyx * value63.xyx;
                float product4 = ratio * product3.x;
                float sum12 = product3.y * ratio + value69.x;
                float sum13 = value69.x * product3.z * ratio + 1.0;
                float product5 = value69.x * product4;
                float product6 = value63.x * value69.y;
                float sum15 = value67.w - value67.z;
                float blended = lerp(value68.x, value68.y, sum14);
                uint value73 = value72 * 0x2c9277b5u + 0xac564b05u;
                uint value74 = (value73 ^ value73 >> (value73 >> 28u) + 4u) * 0x108ef2d9u;
                uint value75 = (value74 ^ value74 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value76 = (value75 ^ value75 >> (value75 >> 28u) + 4u) * 0x108ef2d9u;
                uint value77 = value76 ^ value76 >> 22u;
                float product7 = (asfloat((value77 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                uint value78 = value77 * 0x2c9277b5u + 0xac564b05u;
                uint value79 = (value78 ^ value78 >> (value78 >> 28u) + 4u) * 0x108ef2d9u;
                uint value80 = value79 ^ value79 >> 22u;
                float product8 = value59.y * blended * sqrt(max(asfloat((value80 >> 9u) + 0x3f800000u) - 1.0, 0.001));
                float product9 = product8 * cos(product7);
                float product10 = product8 * sin(product7);
                uint value81 = value80 * 0x2c9277b5u + 0xac564b05u;
                uint value82 = (value81 ^ value81 >> (value81 >> 28u) + 4u) * 0x108ef2d9u;
                float value83 = min(value67.w, value67.z);
                float sum16 = abs(sum15) * sum14 + value83;
                float product11 = value63.y * -1.0;
                uint value84 = (value82 ^ value82 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value85 = (value84 ^ value84 >> (value84 >> 28u) + 4u) * 0x108ef2d9u;
                uint value86 = value85 ^ value85 >> 22u;
                bool condition3 = 0.33 < asfloat((value86 >> 9u) + 0x3f800000u) - 1.0;
                uint value87 = value86 * 0x2c9277b5u + 0xac564b05u;
                uint value88 = (value87 ^ value87 >> (value87 >> 28u) + 4u) * 0x108ef2d9u;
                uint value89 = value88 ^ value88 >> 22u;
                float value90 = sqrt(max(asfloat((value89 >> 9u) + 0x3f800000u) - 1.0, 0.001));
                float product12 = abs(sum15) * (condition3 ? value90 : 0.0);
                float value91 = condition3 ? lerp(value68.x, value68.y, product12 / abs(sum15)) : value90 * value68.y;
                uint value92 = value89 * 0x2c9277b5u + 0xac564b05u;
                uint value93 = (value92 ^ value92 >> (value92 >> 28u) + 4u) * 0x108ef2d9u;
                uint value94 = value93 ^ value93 >> 22u;
                uint value95 = value89 * value94 * 0x2c9277b5u + 0xac564b05u;
                uint value96 = (value95 ^ value95 >> (value95 >> 28u) + 4u) * 0x108ef2d9u;
                float product13 = (asfloat(((value96 ^ value96 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                float sum17 = value91 * cos(product13) + g_hemisphereParams0.x;
                float sum18 = value91 * sin(product13) + g_hemisphereParams0.z;
                float sum19 = value83 + (product12 - abs(sum15) * (condition3 ? 0.0 : -1.0) + g_hemisphereParams0.y);
                float value97 = g_positioningMode
                    ? dot(float3(product9, product10, sum16), float3(product4, sum13, value63.x))
                    + g_hemisphereParams0.x : dot(float3(sum17, sum18, sum19), float3(product4, sum13, value63.x))
                    + g_hemisphereParams0.x;
                float value98 = g_positioningMode
                    ? dot(float3(product9, sum16, product10), float3(sum12, value63.y, product5))
                    + g_hemisphereParams0.y : dot(float3(sum17, sum19, sum18), float3(sum12, value63.y, product5))
                    + g_hemisphereParams0.y;
                float value99 = g_positioningMode
                    ? dot(float3(product9, sum16, product10), float3(product11, value63.z, product6))
                    + g_hemisphereParams0.z : dot(float3(sum17, sum19, sum18), float3(product11, value63.z, product6))
                    + g_hemisphereParams0.z;
                float3 direction1 = normalize(float3(value97, value98, value99));
                float value120;

                if (g_asymmetryEnabled)
                {
                    uint value100 = value26 * 0x2c9277b5u + 0xac564b05u;
                    uint value101 = (value100 ^ value100 >> (value100 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value102 = value101 ^ value101 >> 22u;
                    uint2 value103 = (value102 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value104 = value103.x * value103.y + (value102 * 0x19660du + 0x3c6ef35fu);
                    uint value105 = value103.y * value104 + value103.x;
                    uint value106 = value104 * value105 + value103.y;
                    uint value107 = value105 >> 16u ^ value105;
                    uint value108 = value106 >> 16u ^ value106;
                    uint value109 = value107 * value108 + (value104 >> 16u ^ value104);
                    uint value110 = value108 * value109 + value107;
                    float sum20 = g_noiseParameters1.x * (asfloat((value109 >> 9u) + 0x3f800000u) - 1.0) + value97;
                    float sum21 = g_noiseParameters1.x * (asfloat((value110 >> 9u) + 0x3f800000u) - 1.0) + value98;
                    float sum22 = g_noiseParameters1.x
                        * (asfloat((value109 * value110 + value108 >> 9u) + 0x3f800000u) - 1.0) + value99;
                    float value111 = 1.0;
                    float value112 = 0.0;
                    float value113 = g_noiseParameters0.y;
                    int index = 0;
                    float value114 = 0.0;
                    float value115 = 0.0;
                    float value116 = 0.0;

                    [loop]
                    while (index < int(g_octaves))
                    {
                        float value117 = floor(value113 * sum20);
                        float value118 = floor(value113 * sum21);
                        float value119 = floor(value113 * sum22);
                        float sum23 = sum20 * value113 - value117;
                        float sum24 = sum21 * value113 - value118;
                        float sum25 = sum22 * value113 - value119;
                        float sum26 = sum25 - 1.0;
                        float sum27 = value117 - floor(value117 * 0.014492754) * 69.0;
                        float sum28 = value118 - floor(value118 * 0.014492754) * 69.0;
                        float sum29 = value119 - floor(value119 * 0.014492754) * 69.0;
                        float sum30 = sum27 + 50.0;
                        float sum31 = sum28 + 161.0;
                        float sum32 = (67.5 >= sum27 ? 1.0 : 0.0) * (sum27 + 1.0) + 50.0;
                        float sum33 = (67.5 >= sum28 ? 1.0 : 0.0) * (sum28 + 1.0) + 161.0;
                        float product14 = sum30 * sum30;
                        float product15 = sum31 * sum31;
                        float product16 = sum32 * sum32;
                        float product17 = sum33 * sum33;
                        float product18 = product15 * product14;
                        float product19 = product15 * product16;
                        float product20 = product17 * product14;
                        float product21 = product17 * product16;
                        float3 ratio1 = rcp(sum29 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio2 = rcp((67.5 >= sum29 ? 1.0 : 0.0) * (sum29 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum34 = frac(ratio1 * product18) - 0.49999;
                        float3 sum35 = frac(ratio1 * product19) - 0.49999;
                        float3 sum36 = frac(ratio1 * product20) - 0.49999;
                        float3 sum37 = frac(ratio1 * product21) - 0.49999;
                        float3 sum38 = frac(ratio2 * product18) - 0.49999;
                        float3 sum39 = frac(ratio2 * product19) - 0.49999;
                        float3 sum40 = frac(ratio2 * product20) - 0.49999;
                        float3 sum41 = frac(ratio2 * product21) - 0.49999;
                        float2 product22 = sum34.xz * sum34.xz;
                        float2 product23 = sum35.xz * sum35.xz;
                        float2 product24 = sum36.xz * sum36.xz;
                        float2 product25 = sum37.xz * sum37.xz;
                        float2 product26 = sum38.xz * sum38.xz;
                        float2 product27 = sum39.xz * sum39.xz;
                        float2 product28 = sum40.xz * sum40.xz;
                        float2 product29 = sum41.xz * sum41.xz;
                        float3 product30 = sum34 * rsqrt(product22.y + (product22.x + sum34.y * sum34.y));
                        float3 product31 = sum35 * rsqrt(product23.y + (product23.x + sum35.y * sum35.y));
                        float3 product33 = sum37 * rsqrt(product25.y + (product25.x + sum37.y * sum37.y));
                        float3 product32 = sum36 * rsqrt(product24.y + (product24.x + sum36.y * sum36.y));
                        float3 product34 = sum38 * rsqrt(product26.y + (product26.x + sum38.y * sum38.y));
                        float3 product35 = sum39 * rsqrt(product27.y + (product27.x + sum39.y * sum39.y));
                        float3 product37 = sum41 * rsqrt(product29.y + (product29.x + sum41.y * sum41.y));
                        float3 product36 = sum40 * rsqrt(product28.y + (product28.x + sum40.y * sum40.y));
                        float sum42 = sum23 - 1.0;
                        float2 sum43 = sum24 + float2(0.0, -1.0);
                        float sum44 = sum25 * product30.z + (sum23 * product30.x + product30.y * sum43.x);
                        float sum45 = sum25 * product32.z + (sum23 * product32.x + product32.y * sum43.y);
                        float sum46 = sum26 * product34.z + (sum23 * product34.x + product34.y * sum43.x);
                        float sum47 = sum26 * product36.z + (sum23 * product36.x + product36.y * sum43.y);
                        float sum48 = sum25 * product31.z + (sum42 * product31.x + product31.y * sum43.x) - sum44;
                        float3 sum49 = product31 - product30;
                        float sum50 = sum45 - sum44;
                        float3 sum51 = product32 - product30;
                        float sum52 = sum46 - sum44;
                        float3 sum53 = product34 - product30;
                        float3 sum54 = product33 - product32;
                        float sum55 = sum25 * product33.z + (sum42 * product33.x + product33.y * sum43.y) - sum45
                            - sum48;
                        float3 sum56 = product35 - product34;
                        float sum57 = sum26 * product35.z + (sum42 * product35.x + product35.y * sum43.x) - sum46;
                        float sum58 = sum57 - sum48;
                        float3 sum59 = sum56 - sum49;
                        float3 sum60 = product36 - product34;
                        float sum61 = sum47 - sum46 - sum50;
                        float3 sum62 = product37 - product36 - sum56 - (sum54 - sum49);
                        float sum63 = sum26 * product37.z + (sum42 * product37.x + product37.y * sum43.y) - sum47
                            - sum57 - sum55;
                        float product38 = sum23 * sum23;
                        float product39 = sum24 * sum24;
                        float product40 = sum25 * sum25;
                        float product41 = sum23 * product38 * (sum23 * (sum23 * 6.0 - 15.0) + 10.0);
                        float product42 = sum24 * product39 * (sum24 * (sum24 * 6.0 - 15.0) + 10.0);
                        float product43 = sum25 * product40 * (sum25 * (sum25 * 6.0 - 15.0) + 10.0);
                        float product44 = (sum23 * (sum23 * 30.0 - 60.0) + 30.0) * product38;
                        float product45 = (sum24 * (sum24 * 30.0 - 60.0) + 30.0) * product39;
                        float product46 = (sum25 * (sum25 * 30.0 - 60.0) + 30.0) * product40;
                        float product47 = sum55 * product42;
                        float3 sum64 = product43 * (product41 * (product42 * sum62 + sum59) + sum53)
                            + (product42 * lerp(sum51, sum60, product43)
                            + (product41 * lerp(sum49, sum54, product42) + product30));
                        float product48 = sum63 * product41;

                        value112 += value111;
                        value113 *= g_noiseParameters0.w;
                        index += 1;
                        value114 += value111 * (dot(float4(sum48, product47, product43 * sum58, product43
                            * (sum63 * product42)), product44.xxxx) + sum64.x) * 1.1547005;
                        value115 += value111 * (dot(float4(sum50, sum55 * product41, product43 * sum61, product43
                            * product48), product45.xxxx) + sum64.y) * 1.1547005;
                        value116 += value111 * (dot(float4(sum52, sum58 * product41, product42 * sum61, product42
                            * product48), product46.xxxx) + sum64.z) * 1.1547005;
                        value111 *= g_noiseParameters0.z;
                    }

                    float ratio3 = value114 / value112;
                    float ratio4 = value115 / value112;
                    float ratio5 = value116 / value112;
                    float sum65 = ratio3 * g_asymmetryInfluence.y + direction1.x;
                    float sum66 = ratio4 * g_asymmetryInfluence.y + direction1.y;
                    float sum67 = ratio5 * g_asymmetryInfluence.y + direction1.z;

                    value120 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio3, ratio4, ratio5)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value99 += ratio5 * sum67 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                    value97 += ratio3 * sum65 * g_asymmetryInfluence.x + ratio3 * g_noiseParameters1.z;
                    value98 += ratio4 * sum66 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                    direction1 = float3(sum65, sum66, sum67);
                }
                else
                {
                    value120 = 1.0;
                }

                uint value121 = groupID.x << 5u;
                uint value122 = value121 + 32u;
                float product51 = value120 * ((value90 * (value67.x - 1.0) + 1.0) * value67.y);
                uint sensorDataStaticX;
                uint4 sensorDataStaticSample;

                if (!StickToTerrain)
                {
                    sensorDataStaticSample = g_sensorDataStatic.Load4(value122);
                }
                else
                {
                    sensorDataStaticX = g_sensorDataStatic.Load(value122);
                }

                uint2 sensorDataStaticXy;

                if (!StickToTerrain)
                {
                    sensorDataStaticX = sensorDataStaticSample.x;
                }
                else
                {
                    sensorDataStaticXy = g_sensorDataStatic.Load2(value122 + 8u);
                }

                if (!StickToTerrain)
                {
                    sensorDataStaticXy = sensorDataStaticSample.zw;
                }

                uint2 value123 = sensorDataStaticXy.y >> uint2(17u, 6u);
                float3 direction2 = normalize(float3(f16tof32(value123 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value124 = abs(direction2.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 direction3 = normalize(value124.zxy * direction2 - direction2.zxy * value124);
                float3 sum68 = direction2 * direction3 - direction2.yzx * direction3.zxy;
                float dotProduct = dot(float4(value97, value98, value99, 1.0),
                    float4(direction3.z, sum68.y, direction2.x, asfloat(sensorDataStaticX)));
                float dotProduct1 = dot(float4(value97, value98, value99, 1.0),
                    float4(direction3.y, sum68.x, direction2.z, asfloat(sensorDataStaticXy.x)));
                float dotProduct2 = dot(direction1, float3(direction3.z, sum68.y, direction2.x));
                float dotProduct3 = dot(direction1, float3(direction3.x, sum68.z, direction2.y));
                float dotProduct4 = dot(direction1, float3(direction3.y, sum68.x, direction2.z));
                float value129;

                if (StickToTerrain)
                {
                    float sum69 = min(max(dotProduct, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum70 = min(max(dotProduct1, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float2 sum71 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                    float value125 = min(sum71.x, max(floor(sum69 * g_atlasDescHM.grid.x), 0.0));
                    float value126 = min(sum71.y, max(floor(sum70 * g_atlasDescHM.grid.y), 0.0));
                    float sum72 = sum69 * g_atlasDescHM.grid.x - value125;
                    float sum73 = sum70 * g_atlasDescHM.grid.y - value126;
                    float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value125 + 0.5) * g_atlasDescHM.grid.z, (value126 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value127 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                    float value128 = floor(atlasIndirectHMSample.x - value127 / g_atlasDescHM.grid.z);
                    float product49 = (value128 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x;
                    float product50 = (value127 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y;
                    float sum74 = (value128 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                    float sum75 = (value127 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                    value129 = tex2Dlod(atlasTilesHMSampler,
                        float4(float2(lerp(product49, (sum74 - 0.5) * g_atlasDescHM.tex.x, sum72),
                        lerp(product50, (sum75 - 0.5) * g_atlasDescHM.tex.y, sum73)), 0.0, 0.0)).x + g_terrainOffset;
                }
                else
                {
                    value129 = dot(float4(value97, value98, value99, 1.0),
                        float4(direction3.x, sum68.z, direction2.y, asfloat(sensorDataStaticSample.y)));
                }

                float value130, value146, value144, value147, value145;
                uint value139;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample1 = g_sensorDataStatic.Load4(value121 + 48u);

                    value130 = f16tof32(sensorDataStaticSample1.w >> 16u);

                    uint value131 = value94 * 0x2c9277b5u + 0xac564b05u;
                    uint value132 = (value131 ^ value131 >> (value131 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value133 = value132 ^ value132 >> 22u;
                    float particleCurvesX = asfloat((value133 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended1 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended1 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value130 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product52 = product51 * blended1;
                    uint value134 = (g_syncVelocityAndInertia ? value94 : value133) * 0x2c9277b5u + 0xac564b05u;
                    uint value135 = (value134 ^ value134 >> (value134 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value136 = value135 >> 22u;
                    uint value137 = value133 * 0x2c9277b5u + 0xac564b05u;
                    uint value138 = (value137 ^ value137 >> (value137 >> 28u) + 4u) * 0x108ef2d9u;

                    value139 = value138 ^ value138 >> 22u;

                    float3 product53 = direction2
                        * (asfloat(sensorDataStaticSample1.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value135 ^ value136) >> 9u) + 0x3f800000u) - 1.0));

                    if (g_continuousPosition)
                    {
                        uint value140 = value139 * 0x2c9277b5u + 0xac564b05u;
                        uint value141 = (value140 ^ value140 >> (value140 >> 28u) + 4u) * 0x108ef2d9u;

                        value139 = value141 ^ value141 >> 22u;

                        float sum76 = asfloat((value139 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product54 = asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(sensorDataStaticSample1.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum76;

                        dotProduct += product54.x;
                        dotProduct1 += asfloat(sensorDataStaticSample1.z)
                            * (f16tof32(((sensorDataStaticSample1.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum76;
                        value129 += product54.y;
                    }

                    value144 = g_inheritSize ? f16tof32(sensorDataStaticSample1.w & 65535u) : 1.0;
                    value146 = dotProduct3 * product52 + product53.y;
                    value147 = dotProduct4 * product52 + product53.z;
                    value145 = dotProduct2 * product52 + product53.x;
                }
                else
                {
                    uint value142 = value94 * 0x2c9277b5u + 0xac564b05u;
                    uint value143 = (value142 ^ value142 >> (value142 >> 28u) + 4u) * 0x108ef2d9u;

                    value139 = value143 ^ value143 >> 22u;

                    float particleCurvesX1 = asfloat((value139 >> 9u) + 0x3f800000u) - 1.0;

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

                    float product55 = product51 * blended2;

                    value144 = 1.0;
                    value130 = g_normalizedEmitterAge;
                    value146 = product55 * dotProduct3;
                    value147 = product55 * dotProduct4;
                    value145 = product55 * dotProduct2;
                }

                uint value148 = value139 * 0x2c9277b5u + 0xac564b05u;
                uint value149 = (value148 ^ value148 >> (value148 >> 28u) + 4u) * 0x108ef2d9u;
                uint index1 = value149 ^ value149 >> 22u;
                float particleCurvesX2 = asfloat((index1 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX2 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX2 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended3 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX2);

                if (g_useEmitterLifetimeCurve)
                {
                    blended3 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value130 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct5 = dot(float3(value145, value146, value147), float3(value145, value146, value147));

                if (0.5 < g_survivability.z)
                {
                    uint value150 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value151 = (value150 ^ value150 >> (value150 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index2 = value151 ^ value151 >> 22u;
                    float blended4 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct5 < blended4 * blended4)
                    {
                        uint previous2;

                        g_counters.InterlockedAdd(value2, 1u, previous2);
                        g_deadList[previous2] = deadListValue;
                    }
                    else
                    {
                        uint value152 = uint(min(blended3, 100.0) * 40.95);
                        uint previous3;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                        g_aliveList[previous3] = deadListValue;

                        uint value153 = deadListValue * g_particleStride;
                        uint3 value154 = value153 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value154.x,
                            uint3(asuint(dotProduct), asuint(value129), asuint(dotProduct1)));
                        g_particles.Store3(value154.z, uint3(asuint(value145), asuint(value146), asuint(value147)));
                        g_particles.Store(value154.y, (value152 << 20)
                            | (uint(min(float(value152) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value144 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value130 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition4 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value155 = g_syncVelocityAndSize ? value94 : value139;
                        uint index3 = 0u;

                        [loop]
                        while (index3 < g_behaviourFieldsCount)
                        {
                            uint value156 = uint(g_behaviourFields[index3].w);
                            bool condition5 = value156 == g_fieldOffsets[1].z;
                            uint value157 = (condition4 && condition5 ? value155 : index2) * 0x2c9277b5u + 0xac564b05u;
                            uint value158 = (value157 ^ value157 >> (value157 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX3 = asfloat(((value158 ^ value158 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                    0.0).x;
                            }

                            g_particles.Store(value153 + value156,
                                asuint((condition5 ? value144 : 1.0)
                                * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                            uint value159 = index2 * 0x2c9277b5u + 0xac564b05u;
                            uint value160 = (value159 ^ value159 >> (value159 >> 28u) + 4u) * 0x108ef2d9u;

                            index3 += 1u;
                            index2 = value160 ^ value160 >> 22u;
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
                            float sum77 = asfloat(((value177 ^ value177 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended5 = lerp(g_fromAngleModifier, g_toAngleModifier, sum77);
                            uint3 value178 = f32tof16(dot(value173, value173) < 1e-07 ? 0.5 : normalize(value173) * 0.5
                                + 0.5);
                            uint2 value179 = value178.xy << uint2(17u, 6u);

                            g_particles.Store2(value153 + g_fieldOffsets[0].w,
                                uint2(((value179.y & 0x1ffc00u & 0x1fffffu) | (value179.x & 0xffe00000u))
                                + (value178.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended5 : lerp(value175.x, value175.y, sum77))));
                        }

                        float4 value180;

                        if (condition)
                        {
                            g_particles.Store3(value153 + g_fieldOffsets[2].z, asuint(value16));

                            float product56 = float(asuint(value15) >> 24u) * g_colorModifier.x;
                            float2 product57 = float2(asuint(value15) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value180 = g_injectAlbedoColor
                                ? float4(product56 * 0.003921569, product57 * 0.003921569,
                                float(asuint(value15) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value180 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value153 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct), asuint(value129), asuint(dotProduct1)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value180 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value130, 0.5, g_emitterGradient), 0.0);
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
                            uint3 value182 = f32tof16(normalize(float3(value145, value146, value147)) * 0.5 + 0.5);
                            uint2 value183 = value182.xy << uint2(17u, 6u);

                            g_particles.Store(value153 + g_fieldOffsets[3].z,
                                ((value183.y & 0x1ffc00u & 0x1fffffu) | (value183.x & 0xffe00000u))
                                + (value182.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value184 = uint(min(blended3, 100.0) * 40.95);
                    uint previous4;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                    g_aliveList[previous4] = deadListValue;

                    uint value185 = deadListValue * g_particleStride;
                    uint3 value186 = value185 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value186.x, uint3(asuint(dotProduct), asuint(value129), asuint(dotProduct1)));
                    g_particles.Store3(value186.z, uint3(asuint(value145), asuint(value146), asuint(value147)));
                    g_particles.Store(value186.y, (value184 << 20)
                        | (uint(min(float(value184) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value144 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value130 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition6 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value187 = g_syncVelocityAndSize ? value94 : value139;
                    uint index4 = 0u;

                    [loop]
                    while (index4 < g_behaviourFieldsCount)
                    {
                        uint value188 = uint(g_behaviourFields[index4].w);
                        bool condition7 = value188 == g_fieldOffsets[1].z;
                        uint value189 = (condition6 && condition7 ? value187 : index1) * 0x2c9277b5u + 0xac564b05u;
                        uint value190 = (value189 ^ value189 >> (value189 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX4 = asfloat(((value190 ^ value190 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX4 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z),
                                0.0).x;
                        }

                        g_particles.Store(value185 + value188,
                            asuint((condition7 ? value144 : 1.0)
                            * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX4)));

                        uint value191 = index1 * 0x2c9277b5u + 0xac564b05u;
                        uint value192 = (value191 ^ value191 >> (value191 >> 28u) + 4u) * 0x108ef2d9u;

                        index4 += 1u;
                        index1 = value192 ^ value192 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value194 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value193 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value195 = value194.x * value194.y + value193.x;
                        uint value196 = value194.y * value195 + value194.x;
                        uint value197 = value195 * value196 + value194.y;
                        uint value198 = value196 >> 16u ^ value196;
                        uint value199 = value197 >> 16u ^ value197;
                        uint value200 = value198 * value199 + (value195 >> 16u ^ value195);
                        uint value201 = value199 * value200 + value198;
                        uint value202 = value200 >> 9u;
                        uint value203 = value201 >> 9u;
                        uint value204 = value200 * value201 + value199 >> 9u;
                        float3 value205 = g_randomAxis
                            ? float3(asfloat(value202 + 0x3f800000u) - 1.0, asfloat(value203 + 0x3f800000u) - 1.0,
                            asfloat(value204 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value206 = (value193.y ^ value193.y >> (value193.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value207 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value208 = (value206 ^ value206 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value209 = (value208 ^ value208 >> (value208 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum78 = asfloat(((value209 ^ value209 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended6 = lerp(g_fromAngleModifier, g_toAngleModifier, sum78);
                        uint3 value210 = f32tof16(dot(value205, value205) < 1e-07 ? 0.5 : normalize(value205) * 0.5
                            + 0.5);
                        uint2 value211 = value210.xy << uint2(17u, 6u);

                        g_particles.Store2(value185 + g_fieldOffsets[0].w,
                            uint2(((value211.y & 0x1ffc00u & 0x1fffffu) | (value211.x & 0xffe00000u))
                            + (value210.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended6 : lerp(value207.x, value207.y, sum78))));
                    }

                    float4 value212;

                    if (condition)
                    {
                        g_particles.Store3(value185 + g_fieldOffsets[2].z, asuint(value16));

                        float product58 = float(asuint(value15) >> 24u) * g_colorModifier.x;
                        float2 product59 = float2(asuint(value15) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value212 = g_injectAlbedoColor
                            ? float4(product58 * 0.003921569, product59 * 0.003921569, float(asuint(value15) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value212 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value185 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct), asuint(value129), asuint(dotProduct1)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value212 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value130, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value213 = uint4(value212 * 255.0);

                        g_particles.Store(value185 + g_fieldOffsets[2].w, (value213.w & 255u)
                            | (((value213.x << 24) | ((((value213.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value213.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value214 = f32tof16(normalize(float3(value145, value146, value147)) * 0.5 + 0.5);
                        uint2 value215 = value214.xy << uint2(17u, 6u);

                        g_particles.Store(value185 + g_fieldOffsets[3].z,
                            ((value215.y & 0x1ffc00u & 0x1fffffu) | (value215.x & 0xffe00000u))
                            + (value214.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
    else if (groupThreadID.x < g_spawnLimit)
    {
        uint value216 = (dispatchThreadID.x * 63u + g_particleEmitterSeed) * 0x2c9277b5u + 0xac564b05u;
        uint value217 = (value216 ^ value216 >> (value216 >> 28u) + 4u) * 0x108ef2d9u;

        if (!(g_sensorSpawnChance < asfloat(((value217 ^ value217 >> 22u) >> 9u) + 0x3f800000u) - 1.0))
        {
            uint value218 = (g_systemGpuId << 5) | 8u;
            uint previous5;

            g_counters.InterlockedAdd(value218, 0xffffffffu, previous5);

            if (g_particleBufferCapacity < previous5 || previous5 == 0u)
            {
                g_counters.InterlockedAdd(value218, 1u);
            }
            else
            {
                uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
                uint4 value219 = g_particleEmitterSeed * uint4(0x2c9277b5u, 7313u, 7313u, 7313u)
                    + uint4(0xac564b05u, 2048u, 2049u, 2050u);
                uint value220 = (value219.x ^ value219.x >> (value219.x >> 28u) + 4u) * 0x108ef2d9u;
                uint value221 = ((value220 ^ value220 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
                uint value222 = (value221 ^ value221 >> (value221 >> 28u) + 4u) * 0x108ef2d9u;
                uint value223 = value222 ^ value222 >> 22u;
                bool condition8 = g_fieldOffsets[2].z != 0u;
                float value231;
                float3 value232;

                if (condition8)
                {
                    uint value224 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                    uint value225 = uint(float(uint(g_particleTime)) * 10024.0 + float(value223)) * 0x2c9277b5u
                        + 0xac564b05u;
                    uint value226 = (value225 ^ value225 >> (value225 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value227 = value226 >> 22u;
                    uint value228 = uint(float(value224)
                        * (asfloat(((value226 ^ value227) >> 9u) + 0x3f800000u) - 1.0));
                    uint value229 = value223 * 0x2c9277b5u + 0xac564b05u;
                    uint value230 = (value229 ^ value229 >> (value229 >> 28u) + 4u) * 0x108ef2d9u;

                    value231 = g_meshSamplesStatic[value228].normal.w;
                    value223 = value230 ^ value230 >> 22u;
                    value232 = mul(float4(g_meshSamplesStatic[value228].objPosition.xyz, 1.0), g_emitterModel).xyz;
                }
                else
                {
                    value231 = 0.0;
                    value232 = 0.0;
                }

                uint4 value233 = value219.yzwy * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                    + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
                uint value234 = value233.y * value233.z + value233.x;
                uint value235 = value233.z * value234 + value233.y;
                uint value236 = value234 * value235 + value233.z;
                uint value237 = value235 >> 16u ^ value235;
                uint value238 = value236 >> 16u ^ value236;
                uint value239 = value237 * value238 + (value234 >> 16u ^ value234);
                uint value240 = value238 * value239 + value237;
                float sum79 = asfloat((value239 >> 9u) + 0x3f800000u) - 1.0;
                float sum80 = asfloat((value240 >> 9u) + 0x3f800000u) - 1.0;
                float sum81 = asfloat((value239 * value240 + value238 >> 9u) + 0x3f800000u) - 1.0;
                uint value241 = (value233.w ^ value233.w >> (value233.w >> 28u) + 4u) * 0x108ef2d9u;
                uint value242 = value241 ^ value241 >> 22u;
                uint2 value243 = (value242 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value244 = value243.x * value243.y + (value242 * 0x19660du + 0x3c6ef35fu);
                uint value245 = value243.y * value244 + value243.x;
                uint value246 = value244 * value245 + value243.y;
                uint value247 = value245 >> 16u ^ value245;
                uint value248 = value246 >> 16u ^ value246;
                uint value249 = value247 * value248 + (value244 >> 16u ^ value244);
                uint value250 = value248 * value249 + value247;
                float sum82 = asfloat((value249 >> 9u) + 0x3f800000u) - 1.5;
                float sum83 = asfloat((value250 >> 9u) + 0x3f800000u) - 1.5;
                float sum84 = asfloat((value249 * value250 + value248 >> 9u) + 0x3f800000u) - 1.5;
                float sum85 = sum79 * abs(g_randomizeEpicenterPos.x)
                    * float((0.0 < sum82 ? 1 : 0) + (sum82 < 0.0 ? -1 : 0)) + g_directionParams0.x;
                float sum86 = sum80 * abs(g_randomizeEpicenterPos.y)
                    * float((0.0 < sum83 ? 1 : 0) + (sum83 < 0.0 ? -1 : 0)) + g_directionParams0.y;
                float sum87 = sum81 * abs(g_randomizeEpicenterPos.z)
                    * float((0.0 < sum84 ? 1 : 0) + (sum84 < 0.0 ? -1 : 0)) + g_directionParams0.z;
                uint2 value252 = (value223 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value251 = value223 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value253 = value252.x * value252.y + value251.x;
                uint value254 = value252.y * value253 + value252.x;
                uint value255 = value253 * value254 + value252.y;
                uint value256 = value254 >> 16u ^ value254;
                uint value257 = value255 >> 16u ^ value255;
                uint value258 = value256 * value257 + (value253 >> 16u ^ value253);
                uint value259 = value257 * value258 + value256;
                float product60 = (asfloat((value258 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.x);
                float product61 = (asfloat((value259 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.y);
                float product62 = (asfloat((value258 * value259 + value257 >> 9u) + 0x3f800000u) - 1.0)
                    * abs(g_randomizeEpicenterDir.z);
                uint value260 = (value251.y ^ value251.y >> (value251.y >> 28u) + 4u) * 0x108ef2d9u;
                uint value261 = value260 ^ value260 >> 22u;
                uint2 value263 = (value261 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value262 = value261 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value264 = value263.x * value263.y + value262.x;
                uint value265 = value263.y * value264 + value263.x;
                uint value266 = value264 * value265 + value263.y;
                uint value267 = value265 >> 16u ^ value265;
                uint value268 = value266 >> 16u ^ value266;
                uint value269 = value267 * value268 + (value264 >> 16u ^ value264);
                uint value270 = value268 * value269 + value267;
                float sum88 = asfloat((value269 >> 9u) + 0x3f800000u) - 1.5;
                float sum89 = asfloat((value270 >> 9u) + 0x3f800000u) - 1.5;
                float sum90 = asfloat((value269 * value270 + value268 >> 9u) + 0x3f800000u) - 1.5;
                float value271 = float((0.0 < sum88 ? 1 : 0) + (sum88 < 0.0 ? -1 : 0));
                float value272 = float((0.0 < sum89 ? 1 : 0) + (sum89 < 0.0 ? -1 : 0));
                float value273 = float((0.0 < sum90 ? 1 : 0) + (sum90 < 0.0 ? -1 : 0));
                uint value274 = (value262.y ^ value262.y >> (value262.y >> 28u) + 4u) * 0x108ef2d9u;
                float3 direction4 = normalize(float3(product60 * value271 + sum85 + g_epicenterOffsetModifier.x,
                    product61 * value272 + sum86 + g_epicenterOffsetModifier.y, product62 * value273 + sum87
                    + g_epicenterOffsetModifier.z));
                uint value276 = (value274 ^ value274 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value277 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;
                uint value278 = value277 ^ value277 >> 22u;
                uint value280 = value278 * 0x2c9277b5u + 0xac564b05u;
                uint value281 = (value280 ^ value280 >> (value280 >> 28u) + 4u) * 0x108ef2d9u;
                uint value282 = value281 ^ value281 >> 22u;
                uint value286 = value282 * 0x2c9277b5u + 0xac564b05u;
                uint value287 = (value286 ^ value286 >> (value286 >> 28u) + 4u) * 0x108ef2d9u;
                uint value288 = value287 ^ value287 >> 22u;
                float sum93 = asfloat((value288 >> 9u) + 0x3f800000u) - 1.0;
                float2 value275 = g_tangentModifier >= 0.0 ? g_tangentModifier : float2(g_commonParams.x, 1.0);
                bool condition9 = value275.x < asfloat((value278 >> 9u) + 0x3f800000u) - 1.0;
                float3 value279 = condition9 ? direction4.y * float3(0.0, 2.0, 0.0) - direction4 : g_hitDirectionType
                    ? direction4 : float3(0.0, 1.0, 0.0);
                bool condition10 = (condition9 ? g_extraReflectionParams.x
                    : g_extraHitParams.x) < asfloat((value282 >> 9u) + 0x3f800000u) - 1.0;
                float2 value284 = condition9
                    ? (condition10 ? g_radiusReflectionParams.xy : g_radiusReflectionParams.zw) : condition10
                    ? g_radiusHitParams.xy : g_radiusHitParams.zw;
                float4 value283 = condition9 ? g_baseReflectionParams : g_baseHitParams;
                float2 value285 = value279.z >= 0.0 ? float2(1.0, -1.0) : float2(-1.0, 1.0);
                float ratio6 = -1.0 / (value279.z + value285.x);
                float3 product63 = value279.yyx * value279.xyx;
                float product64 = ratio6 * product63.x;
                float sum91 = product63.y * ratio6 + value285.x;
                float sum92 = value285.x * product63.z * ratio6 + 1.0;
                float product65 = value285.x * product64;
                float product66 = value279.x * value285.y;
                float sum94 = value283.w - value283.z;
                float blended7 = lerp(value284.x, value284.y, sum93);
                uint value289 = value288 * 0x2c9277b5u + 0xac564b05u;
                uint value290 = (value289 ^ value289 >> (value289 >> 28u) + 4u) * 0x108ef2d9u;
                uint value291 = (value290 ^ value290 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value292 = (value291 ^ value291 >> (value291 >> 28u) + 4u) * 0x108ef2d9u;
                uint value293 = value292 ^ value292 >> 22u;
                float product67 = (asfloat((value293 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                uint value294 = value293 * 0x2c9277b5u + 0xac564b05u;
                uint value295 = (value294 ^ value294 >> (value294 >> 28u) + 4u) * 0x108ef2d9u;
                uint value296 = value295 ^ value295 >> 22u;
                float product68 = value275.y * blended7
                    * sqrt(max(asfloat((value296 >> 9u) + 0x3f800000u) - 1.0, 0.001));
                float product69 = product68 * cos(product67);
                float product70 = product68 * sin(product67);
                uint value297 = value296 * 0x2c9277b5u + 0xac564b05u;
                uint value298 = (value297 ^ value297 >> (value297 >> 28u) + 4u) * 0x108ef2d9u;
                float value299 = min(value283.w, value283.z);
                float sum95 = abs(sum94) * sum93 + value299;
                float product71 = value279.y * -1.0;
                uint value300 = (value298 ^ value298 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                uint value301 = (value300 ^ value300 >> (value300 >> 28u) + 4u) * 0x108ef2d9u;
                uint value302 = value301 ^ value301 >> 22u;
                bool condition11 = 0.33 < asfloat((value302 >> 9u) + 0x3f800000u) - 1.0;
                uint value303 = value302 * 0x2c9277b5u + 0xac564b05u;
                uint value304 = (value303 ^ value303 >> (value303 >> 28u) + 4u) * 0x108ef2d9u;
                uint value305 = value304 ^ value304 >> 22u;
                float value306 = sqrt(max(asfloat((value305 >> 9u) + 0x3f800000u) - 1.0, 0.001));
                float product72 = abs(sum94) * (condition11 ? value306 : 0.0);
                float value307 = condition11 ? lerp(value284.x, value284.y, product72 / abs(sum94)) : value306
                    * value284.y;
                uint value308 = value305 * 0x2c9277b5u + 0xac564b05u;
                uint value309 = (value308 ^ value308 >> (value308 >> 28u) + 4u) * 0x108ef2d9u;
                uint value310 = value309 ^ value309 >> 22u;
                uint value311 = value305 * value310 * 0x2c9277b5u + 0xac564b05u;
                uint value312 = (value311 ^ value311 >> (value311 >> 28u) + 4u) * 0x108ef2d9u;
                float product73 = (asfloat(((value312 ^ value312 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
                float sum96 = value307 * cos(product73) + g_hemisphereParams0.x;
                float sum97 = value307 * sin(product73) + g_hemisphereParams0.z;
                float sum98 = value299 + (product72 - abs(sum94) * (condition11 ? 0.0 : -1.0) + g_hemisphereParams0.y);
                float value313 = g_positioningMode
                    ? dot(float3(product69, product70, sum95), float3(product64, sum92, value279.x))
                    + g_hemisphereParams0.x : dot(float3(sum96, sum97, sum98), float3(product64, sum92, value279.x))
                    + g_hemisphereParams0.x;
                float value314 = g_positioningMode
                    ? dot(float3(product69, sum95, product70), float3(sum91, value279.y, product65))
                    + g_hemisphereParams0.y : dot(float3(sum96, sum98, sum97), float3(sum91, value279.y, product65))
                    + g_hemisphereParams0.y;
                float value315 = g_positioningMode
                    ? dot(float3(product69, sum95, product70), float3(product71, value279.z, product66))
                    + g_hemisphereParams0.z : dot(float3(sum96, sum98, sum97),
                    float3(product71, value279.z, product66)) + g_hemisphereParams0.z;
                float3 direction5 = normalize(float3(value313, value314, value315));
                float value336;

                if (g_asymmetryEnabled)
                {
                    uint value316 = value242 * 0x2c9277b5u + 0xac564b05u;
                    uint value317 = (value316 ^ value316 >> (value316 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value318 = value317 ^ value317 >> 22u;
                    uint2 value319 = (value318 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint value320 = value319.x * value319.y + (value318 * 0x19660du + 0x3c6ef35fu);
                    uint value321 = value319.y * value320 + value319.x;
                    uint value322 = value320 * value321 + value319.y;
                    uint value323 = value321 >> 16u ^ value321;
                    uint value324 = value322 >> 16u ^ value322;
                    uint value325 = value323 * value324 + (value320 >> 16u ^ value320);
                    uint value326 = value324 * value325 + value323;
                    float sum99 = g_noiseParameters1.x * (asfloat((value325 >> 9u) + 0x3f800000u) - 1.0) + value313;
                    float sum100 = g_noiseParameters1.x * (asfloat((value326 >> 9u) + 0x3f800000u) - 1.0) + value314;
                    float sum101 = g_noiseParameters1.x
                        * (asfloat((value325 * value326 + value324 >> 9u) + 0x3f800000u) - 1.0) + value315;
                    float value327 = 1.0;
                    float value328 = 0.0;
                    float value329 = g_noiseParameters0.y;
                    int index5 = 0;
                    float value330 = 0.0;
                    float value331 = 0.0;
                    float value332 = 0.0;

                    [loop]
                    while (index5 < int(g_octaves))
                    {
                        float value333 = floor(value329 * sum99);
                        float value334 = floor(value329 * sum100);
                        float value335 = floor(value329 * sum101);
                        float sum102 = sum99 * value329 - value333;
                        float sum103 = sum100 * value329 - value334;
                        float sum104 = sum101 * value329 - value335;
                        float sum105 = sum104 - 1.0;
                        float sum106 = value333 - floor(value333 * 0.014492754) * 69.0;
                        float sum107 = value334 - floor(value334 * 0.014492754) * 69.0;
                        float sum108 = value335 - floor(value335 * 0.014492754) * 69.0;
                        float sum109 = sum106 + 50.0;
                        float sum110 = sum107 + 161.0;
                        float sum111 = (67.5 >= sum106 ? 1.0 : 0.0) * (sum106 + 1.0) + 50.0;
                        float sum112 = (67.5 >= sum107 ? 1.0 : 0.0) * (sum107 + 1.0) + 161.0;
                        float product74 = sum109 * sum109;
                        float product75 = sum110 * sum110;
                        float product76 = sum111 * sum111;
                        float product77 = sum112 * sum112;
                        float product78 = product75 * product74;
                        float product79 = product75 * product76;
                        float product80 = product77 * product74;
                        float product81 = product77 * product76;
                        float3 ratio7 = rcp(sum108 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio8 = rcp((67.5 >= sum108 ? 1.0 : 0.0) * (sum108 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float3 sum113 = frac(ratio7 * product78) - 0.49999;
                        float3 sum114 = frac(ratio7 * product79) - 0.49999;
                        float3 sum115 = frac(ratio7 * product80) - 0.49999;
                        float3 sum116 = frac(ratio7 * product81) - 0.49999;
                        float3 sum117 = frac(ratio8 * product78) - 0.49999;
                        float3 sum118 = frac(ratio8 * product79) - 0.49999;
                        float3 sum119 = frac(ratio8 * product80) - 0.49999;
                        float3 sum120 = frac(ratio8 * product81) - 0.49999;
                        float2 product82 = sum113.xz * sum113.xz;
                        float2 product83 = sum114.xz * sum114.xz;
                        float2 product84 = sum115.xz * sum115.xz;
                        float2 product85 = sum116.xz * sum116.xz;
                        float2 product86 = sum117.xz * sum117.xz;
                        float2 product87 = sum118.xz * sum118.xz;
                        float2 product88 = sum119.xz * sum119.xz;
                        float2 product89 = sum120.xz * sum120.xz;
                        float3 product90 = sum113 * rsqrt(product82.y + (product82.x + sum113.y * sum113.y));
                        float3 product91 = sum114 * rsqrt(product83.y + (product83.x + sum114.y * sum114.y));
                        float3 product93 = sum116 * rsqrt(product85.y + (product85.x + sum116.y * sum116.y));
                        float3 product92 = sum115 * rsqrt(product84.y + (product84.x + sum115.y * sum115.y));
                        float3 product94 = sum117 * rsqrt(product86.y + (product86.x + sum117.y * sum117.y));
                        float3 product95 = sum118 * rsqrt(product87.y + (product87.x + sum118.y * sum118.y));
                        float3 product97 = sum120 * rsqrt(product89.y + (product89.x + sum120.y * sum120.y));
                        float3 product96 = sum119 * rsqrt(product88.y + (product88.x + sum119.y * sum119.y));
                        float sum121 = sum102 - 1.0;
                        float2 sum122 = sum103 + float2(0.0, -1.0);
                        float sum123 = sum104 * product90.z + (sum102 * product90.x + product90.y * sum122.x);
                        float sum124 = sum104 * product92.z + (sum102 * product92.x + product92.y * sum122.y);
                        float sum125 = sum105 * product94.z + (sum102 * product94.x + product94.y * sum122.x);
                        float sum126 = sum105 * product96.z + (sum102 * product96.x + product96.y * sum122.y);
                        float sum127 = sum104 * product91.z + (sum121 * product91.x + product91.y * sum122.x) - sum123;
                        float3 sum128 = product91 - product90;
                        float sum129 = sum124 - sum123;
                        float3 sum130 = product92 - product90;
                        float sum131 = sum125 - sum123;
                        float3 sum132 = product94 - product90;
                        float3 sum133 = product93 - product92;
                        float sum134 = sum104 * product93.z + (sum121 * product93.x + product93.y * sum122.y) - sum124
                            - sum127;
                        float3 sum135 = product95 - product94;
                        float sum136 = sum105 * product95.z + (sum121 * product95.x + product95.y * sum122.x) - sum125;
                        float sum137 = sum136 - sum127;
                        float3 sum138 = sum135 - sum128;
                        float3 sum139 = product96 - product94;
                        float sum140 = sum126 - sum125 - sum129;
                        float3 sum141 = product97 - product96 - sum135 - (sum133 - sum128);
                        float sum142 = sum105 * product97.z + (sum121 * product97.x + product97.y * sum122.y) - sum126
                            - sum136 - sum134;
                        float product98 = sum102 * sum102;
                        float product99 = sum103 * sum103;
                        float product100 = sum104 * sum104;
                        float product101 = sum102 * product98 * (sum102 * (sum102 * 6.0 - 15.0) + 10.0);
                        float product102 = sum103 * product99 * (sum103 * (sum103 * 6.0 - 15.0) + 10.0);
                        float product103 = sum104 * product100 * (sum104 * (sum104 * 6.0 - 15.0) + 10.0);
                        float product104 = (sum102 * (sum102 * 30.0 - 60.0) + 30.0) * product98;
                        float product105 = (sum103 * (sum103 * 30.0 - 60.0) + 30.0) * product99;
                        float product106 = (sum104 * (sum104 * 30.0 - 60.0) + 30.0) * product100;
                        float product107 = sum134 * product102;
                        float3 sum143 = product103 * (product101 * (product102 * sum141 + sum138) + sum132)
                            + (product102 * lerp(sum130, sum139, product103)
                            + (product101 * lerp(sum128, sum133, product102) + product90));
                        float product108 = sum142 * product101;

                        value328 += value327;
                        value329 *= g_noiseParameters0.w;
                        index5 += 1;
                        value330 += value327 * (dot(float4(sum127, product107, product103 * sum137, product103
                            * (sum142 * product102)), product104.xxxx) + sum143.x) * 1.1547005;
                        value331 += value327 * (dot(float4(sum129, sum134 * product101, product103 * sum140, product103
                            * product108), product105.xxxx) + sum143.y) * 1.1547005;
                        value332 += value327 * (dot(float4(sum131, sum137 * product101, product102 * sum140, product102
                            * product108), product106.xxxx) + sum143.z) * 1.1547005;
                        value327 *= g_noiseParameters0.z;
                    }

                    float ratio9 = value330 / value328;
                    float ratio10 = value331 / value328;
                    float ratio11 = value332 / value328;
                    float sum144 = ratio9 * g_asymmetryInfluence.y + direction5.x;
                    float sum145 = ratio10 * g_asymmetryInfluence.y + direction5.y;
                    float sum146 = ratio11 * g_asymmetryInfluence.y + direction5.z;

                    value336 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(length(float3(ratio9, ratio10, ratio11)) * 0.984375 + 0.0078125, 0.5,
                        g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                    value313 += ratio9 * sum144 * g_asymmetryInfluence.x + ratio9 * g_noiseParameters1.z;
                    direction5 = float3(sum144, sum145, sum146);
                    value314 += ratio10 * sum145 * g_asymmetryInfluence.x + ratio10 * g_noiseParameters1.z;
                    value315 += ratio11 * sum146 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
                }
                else
                {
                    value336 = 1.0;
                }

                uint value337 = groupID.x << 5u;
                uint value338 = value337 + 32u;
                float product111 = value336 * ((value306 * (value283.x - 1.0) + 1.0) * value283.y);
                uint sensorDataStaticX1;
                uint4 sensorDataStaticSample2;

                if (!StickToTerrain)
                {
                    sensorDataStaticSample2 = g_sensorDataStatic.Load4(value338);
                }
                else
                {
                    sensorDataStaticX1 = g_sensorDataStatic.Load(value338);
                }

                uint2 sensorDataStaticXy1;

                if (!StickToTerrain)
                {
                    sensorDataStaticX1 = sensorDataStaticSample2.x;
                }
                else
                {
                    sensorDataStaticXy1 = g_sensorDataStatic.Load2(value338 + 8u);
                }

                if (!StickToTerrain)
                {
                    sensorDataStaticXy1 = sensorDataStaticSample2.zw;
                }

                uint2 value339 = sensorDataStaticXy1.y >> uint2(17u, 6u);
                float3 direction6 = normalize(float3(f16tof32(value339 & 32752u) * 2.0 - 1.0,
                    f16tof32(((sensorDataStaticXy1.y & 1023u) << 5) | 0u) * 2.0 - 1.0));
                float3 value340 = abs(direction6.y) >= 0.99999 ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float3 direction7 = normalize(value340.zxy * direction6 - direction6.zxy * value340);
                float3 sum147 = direction6 * direction7 - direction6.yzx * direction7.zxy;
                float dotProduct6 = dot(float4(value313, value314, value315, 1.0),
                    float4(direction7.z, sum147.y, direction6.x, asfloat(sensorDataStaticX1)));
                float dotProduct7 = dot(float4(value313, value314, value315, 1.0),
                    float4(direction7.y, sum147.x, direction6.z, asfloat(sensorDataStaticXy1.x)));
                float dotProduct8 = dot(direction5, float3(direction7.z, sum147.y, direction6.x));
                float dotProduct9 = dot(direction5, float3(direction7.x, sum147.z, direction6.y));
                float dotProduct10 = dot(direction5, float3(direction7.y, sum147.x, direction6.z));
                float value345;

                if (StickToTerrain)
                {
                    float sum148 = min(max(dotProduct6, g_atlasDescHM.bound.x), g_atlasDescHM.bound.z)
                        - g_atlasDescHM.bound.x;
                    float sum149 = min(max(dotProduct7, g_atlasDescHM.bound.y), g_atlasDescHM.bound.w)
                        - g_atlasDescHM.bound.y;
                    float2 sum150 = 1.0 / g_atlasDescHM.grid.zw - 1.0;
                    float value341 = min(sum150.x, max(floor(sum148 * g_atlasDescHM.grid.x), 0.0));
                    float value342 = min(sum150.y, max(floor(sum149 * g_atlasDescHM.grid.y), 0.0));
                    float sum151 = sum148 * g_atlasDescHM.grid.x - value341;
                    float sum152 = sum149 * g_atlasDescHM.grid.y - value342;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4(float2((value341 + 0.5) * g_atlasDescHM.grid.z, (value342 + 0.5)
                        * g_atlasDescHM.grid.w), 0.0, 0.0));
                    float value343 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value344 = floor(atlasIndirectHMSample1.x - value343 / g_atlasDescHM.grid.z);
                    float product109 = (value344 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x;
                    float product110 = (value343 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y;
                    float sum153 = (value344 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                    float sum154 = (value343 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                    value345 = tex2Dlod(atlasTilesHMSampler,
                        float4(float2(lerp(product109, (sum153 - 0.5) * g_atlasDescHM.tex.x, sum151),
                        lerp(product110, (sum154 - 0.5) * g_atlasDescHM.tex.y, sum152)), 0.0, 0.0)).x + g_terrainOffset;
                }
                else
                {
                    value345 = dot(float4(value313, value314, value315, 1.0),
                        float4(direction7.x, sum147.z, direction6.y, asfloat(sensorDataStaticSample2.y)));
                }

                float value346, value361, value360, value362, value363;
                uint value355;

                if (g_extendedEvents)
                {
                    uint4 sensorDataStaticSample3 = g_sensorDataStatic.Load4(value337 + 48u);

                    value346 = f16tof32(sensorDataStaticSample3.w >> 16u);

                    uint value347 = value310 * 0x2c9277b5u + 0xac564b05u;
                    uint value348 = (value347 ^ value347 >> (value347 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value349 = value348 ^ value348 >> 22u;
                    float particleCurvesX5 = asfloat((value349 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended8 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX5);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended8 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value346 * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product112 = product111 * blended8;
                    uint value350 = (g_syncVelocityAndInertia ? value310 : value349) * 0x2c9277b5u + 0xac564b05u;
                    uint value351 = (value350 ^ value350 >> (value350 >> 28u) + 4u) * 0x108ef2d9u;
                    uint value352 = value351 >> 22u;
                    uint value353 = value349 * 0x2c9277b5u + 0xac564b05u;
                    uint value354 = (value353 ^ value353 >> (value353 >> 28u) + 4u) * 0x108ef2d9u;

                    value355 = value354 ^ value354 >> 22u;

                    float3 product113 = direction6
                        * (asfloat(sensorDataStaticSample3.x)
                        * lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                        asfloat(((value351 ^ value352) >> 9u) + 0x3f800000u) - 1.0));

                    if (g_continuousPosition)
                    {
                        uint value356 = value355 * 0x2c9277b5u + 0xac564b05u;
                        uint value357 = (value356 ^ value356 >> (value356 >> 28u) + 4u) * 0x108ef2d9u;

                        value355 = value357 ^ value357 >> 22u;

                        float sum155 = asfloat((value355 >> 9u) + 0x3f800000u) - 1.0;
                        float2 product114 = asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(sensorDataStaticSample3.y >> uint2(17u, 6u) & 32752u) * 2.0 - 1.0) * sum155;

                        dotProduct6 += product114.x;
                        dotProduct7 += asfloat(sensorDataStaticSample3.z)
                            * (f16tof32(((sensorDataStaticSample3.y & 1023u) << 5) | 0u) * 2.0 - 1.0) * sum155;
                        value345 += product114.y;
                    }

                    value360 = g_inheritSize ? f16tof32(sensorDataStaticSample3.w & 65535u) : 1.0;
                    value361 = dotProduct8 * product112 + product113.x;
                    value362 = dotProduct9 * product112 + product113.y;
                    value363 = dotProduct10 * product112 + product113.z;
                }
                else
                {
                    uint value358 = value310 * 0x2c9277b5u + 0xac564b05u;
                    uint value359 = (value358 ^ value358 >> (value358 >> 28u) + 4u) * 0x108ef2d9u;

                    value355 = value359 ^ value359 >> 22u;

                    float particleCurvesX6 = asfloat((value355 >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useVelocityCurve)
                    {
                        particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
                    }

                    float blended9 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                        * g_initialSpeedModifier.y, particleCurvesX6);

                    if (g_useEmitterSpeedCurve)
                    {
                        blended9 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
                    }

                    float product115 = product111 * blended9;

                    value360 = 1.0;
                    value346 = g_normalizedEmitterAge;
                    value361 = product115 * dotProduct8;
                    value362 = product115 * dotProduct9;
                    value363 = product115 * dotProduct10;
                }

                uint value364 = value355 * 0x2c9277b5u + 0xac564b05u;
                uint value365 = (value364 ^ value364 >> (value364 >> 28u) + 4u) * 0x108ef2d9u;
                uint index6 = value365 ^ value365 >> 22u;
                float particleCurvesX7 = asfloat((index6 >> 9u) + 0x3f800000u) - 1.0;

                if (g_useLifetimeCurve)
                {
                    particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
                }

                float blended10 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                    particleCurvesX7);

                if (g_useEmitterLifetimeCurve)
                {
                    blended10 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(value346 * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
                }

                float dotProduct11 = dot(float3(value361, value362, value363), float3(value361, value362, value363));

                if (0.5 < g_survivability.z)
                {
                    uint value366 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value367 = (value366 ^ value366 >> (value366 >> 28u) + 4u) * 0x108ef2d9u;
                    uint index7 = value367 ^ value367 >> 22u;
                    float blended11 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                        - 1.0);

                    if (dotProduct11 < blended11 * blended11)
                    {
                        uint previous7;

                        g_counters.InterlockedAdd(value218, 1u, previous7);
                        g_deadList[previous7] = deadListValue1;
                    }
                    else
                    {
                        uint value368 = uint(min(blended10, 100.0) * 40.95);
                        uint previous8;

                        g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                        g_aliveList[previous8] = deadListValue1;

                        uint value369 = deadListValue1 * g_particleStride;
                        uint3 value370 = value369 + g_fieldOffsets[0].xyz;

                        g_particles.Store3(value370.x,
                            uint3(asuint(dotProduct6), asuint(value345), asuint(dotProduct7)));
                        g_particles.Store3(value370.z, uint3(asuint(value361), asuint(value362), asuint(value363)));
                        g_particles.Store(value370.y, (value368 << 20)
                            | (uint(min(float(value368) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                        if (g_useEmitterSizeCurve)
                        {
                            value360 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(value346 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                        }

                        bool condition12 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                        uint value371 = g_syncVelocityAndSize ? value310 : value355;
                        uint index8 = 0u;

                        [loop]
                        while (index8 < g_behaviourFieldsCount)
                        {
                            uint value372 = uint(g_behaviourFields[index8].w);
                            bool condition13 = value372 == g_fieldOffsets[1].z;
                            uint value373 = (condition12 && condition13 ? value371 : index7) * 0x2c9277b5u
                                + 0xac564b05u;
                            uint value374 = (value373 ^ value373 >> (value373 >> 28u) + 4u) * 0x108ef2d9u;
                            float particleCurvesX8 = asfloat(((value374 ^ value374 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                            if (g_useEmissionFieldsCurve)
                            {
                                particleCurvesX8 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                    float3(particleCurvesX8 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                    0.0).x;
                            }

                            g_particles.Store(value369 + value372,
                                asuint((condition13 ? value360 : 1.0)
                                * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX8)));

                            uint value375 = index7 * 0x2c9277b5u + 0xac564b05u;
                            uint value376 = (value375 ^ value375 >> (value375 >> 28u) + 4u) * 0x108ef2d9u;

                            index8 += 1u;
                            index7 = value376 ^ value376 >> 22u;
                        }

                        if (g_fieldOffsets[0].w != 0u)
                        {
                            uint2 value378 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                            uint2 value377 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                            uint value379 = value378.x * value378.y + value377.x;
                            uint value380 = value378.y * value379 + value378.x;
                            uint value381 = value379 * value380 + value378.y;
                            uint value382 = value380 >> 16u ^ value380;
                            uint value383 = value381 >> 16u ^ value381;
                            uint value384 = value382 * value383 + (value379 >> 16u ^ value379);
                            uint value385 = value383 * value384 + value382;
                            uint value386 = value384 >> 9u;
                            uint value387 = value385 >> 9u;
                            uint value388 = value384 * value385 + value383 >> 9u;
                            float3 value389 = g_randomAxis
                                ? float3(asfloat(value386 + 0x3f800000u) - 1.0, asfloat(value387 + 0x3f800000u) - 1.0,
                                asfloat(value388 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                            uint value390 = (value377.y ^ value377.y >> (value377.y >> 28u) + 4u) * 0x108ef2d9u;
                            float2 value391 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                                : g_rotationParams1.xy * 0.017453292;
                            uint value392 = (value390 ^ value390 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                            uint value393 = (value392 ^ value392 >> (value392 >> 28u) + 4u) * 0x108ef2d9u;
                            float sum156 = asfloat(((value393 ^ value393 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                            float blended12 = lerp(g_fromAngleModifier, g_toAngleModifier, sum156);
                            uint3 value394 = f32tof16(dot(value389, value389) < 1e-07 ? 0.5 : normalize(value389) * 0.5
                                + 0.5);
                            uint2 value395 = value394.xy << uint2(17u, 6u);

                            g_particles.Store2(value369 + g_fieldOffsets[0].w,
                                uint2(((value395.y & 0x1ffc00u & 0x1fffffu) | (value395.x & 0xffe00000u))
                                + (value394.z >> 5u & 1023u),
                                asuint(g_randomAngle ? blended12 : lerp(value391.x, value391.y, sum156))));
                        }

                        float4 value396;

                        if (condition8)
                        {
                            g_particles.Store3(value369 + g_fieldOffsets[2].z, asuint(value232));

                            float product116 = float(asuint(value231) >> 24u) * g_colorModifier.x;
                            float2 product117 = float2(asuint(value231) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                            value396 = g_injectAlbedoColor
                                ? float4(product116 * 0.003921569, product117 * 0.003921569,
                                float(asuint(value231) & 255u) * g_colorModifier.w * 0.003921569) : g_colorModifier;
                        }
                        else
                        {
                            value396 = g_colorModifier;
                        }

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            g_particles.Store3(value369 + g_fieldOffsets[3].y,
                                uint3(asuint(dotProduct6), asuint(value345), asuint(dotProduct7)));
                        }

                        if (g_useEmitterGradient)
                        {
                            value396 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                                float3(value346, 0.5, g_emitterGradient), 0.0);
                        }

                        if (g_fieldOffsets[2].w != 0u)
                        {
                            uint4 value397 = uint4(value396 * 255.0);

                            g_particles.Store(value369 + g_fieldOffsets[2].w, (value397.w & 255u)
                                | (((value397.x << 24) | ((((value397.y & 255u) << 16) | 0u) & 0xffffffu))
                                + (((value397.z & 255u) << 8) | 0u) & 0xffffff00u));
                        }

                        if (g_fieldOffsets[3].z != 0u)
                        {
                            uint3 value398 = f32tof16(normalize(float3(value361, value362, value363)) * 0.5 + 0.5);
                            uint2 value399 = value398.xy << uint2(17u, 6u);

                            g_particles.Store(value369 + g_fieldOffsets[3].z,
                                ((value399.y & 0x1ffc00u & 0x1fffffu) | (value399.x & 0xffe00000u))
                                + (value398.z >> 5u & 1023u));
                        }
                    }
                }
                else
                {
                    uint value400 = uint(min(blended10, 100.0) * 40.95);
                    uint previous9;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                    g_aliveList[previous9] = deadListValue1;

                    uint value401 = deadListValue1 * g_particleStride;
                    uint3 value402 = value401 + g_fieldOffsets[0].xyz;

                    g_particles.Store3(value402.x, uint3(asuint(dotProduct6), asuint(value345), asuint(dotProduct7)));
                    g_particles.Store3(value402.z, uint3(asuint(value361), asuint(value362), asuint(value363)));
                    g_particles.Store(value402.y, (value400 << 20)
                        | (uint(min(float(value400) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    if (g_useEmitterSizeCurve)
                    {
                        value360 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(value346 * 0.984375 + 0.0078125, 0.5, g_emitterSizeCurve), 0.0).x;
                    }

                    bool condition14 = g_syncLifetimeAndSize || g_syncVelocityAndSize;
                    uint value403 = g_syncVelocityAndSize ? value310 : value355;
                    uint index9 = 0u;

                    [loop]
                    while (index9 < g_behaviourFieldsCount)
                    {
                        uint value404 = uint(g_behaviourFields[index9].w);
                        bool condition15 = value404 == g_fieldOffsets[1].z;
                        uint value405 = (condition14 && condition15 ? value403 : index6) * 0x2c9277b5u + 0xac564b05u;
                        uint value406 = (value405 ^ value405 >> (value405 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value406 ^ value406 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z),
                                0.0).x;
                        }

                        g_particles.Store(value401 + value404,
                            asuint((condition15 ? value360 : 1.0)
                            * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX9)));

                        uint value407 = index6 * 0x2c9277b5u + 0xac564b05u;
                        uint value408 = (value407 ^ value407 >> (value407 >> 28u) + 4u) * 0x108ef2d9u;

                        index9 += 1u;
                        index6 = value408 ^ value408 >> 22u;
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value410 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value409 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value411 = value410.x * value410.y + value409.x;
                        uint value412 = value410.y * value411 + value410.x;
                        uint value413 = value411 * value412 + value410.y;
                        uint value414 = value412 >> 16u ^ value412;
                        uint value415 = value413 >> 16u ^ value413;
                        uint value416 = value414 * value415 + (value411 >> 16u ^ value411);
                        uint value417 = value415 * value416 + value414;
                        uint value418 = value416 >> 9u;
                        uint value419 = value417 >> 9u;
                        uint value420 = value416 * value417 + value415 >> 9u;
                        float3 value421 = g_randomAxis
                            ? float3(asfloat(value418 + 0x3f800000u) - 1.0, asfloat(value419 + 0x3f800000u) - 1.0,
                            asfloat(value420 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value422 = (value409.y ^ value409.y >> (value409.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value423 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value424 = (value422 ^ value422 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value425 = (value424 ^ value424 >> (value424 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum157 = asfloat(((value425 ^ value425 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended13 = lerp(g_fromAngleModifier, g_toAngleModifier, sum157);
                        uint3 value426 = f32tof16(dot(value421, value421) < 1e-07 ? 0.5 : normalize(value421) * 0.5
                            + 0.5);
                        uint2 value427 = value426.xy << uint2(17u, 6u);

                        g_particles.Store2(value401 + g_fieldOffsets[0].w,
                            uint2(((value427.y & 0x1ffc00u & 0x1fffffu) | (value427.x & 0xffe00000u))
                            + (value426.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended13 : lerp(value423.x, value423.y, sum157))));
                    }

                    float4 value428;

                    if (condition8)
                    {
                        g_particles.Store3(value401 + g_fieldOffsets[2].z, asuint(value232));

                        float product118 = float(asuint(value231) >> 24u) * g_colorModifier.x;
                        float2 product119 = float2(asuint(value231) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value428 = g_injectAlbedoColor
                            ? float4(product118 * 0.003921569, product119 * 0.003921569, float(asuint(value231) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value428 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value401 + g_fieldOffsets[3].y,
                            uint3(asuint(dotProduct6), asuint(value345), asuint(dotProduct7)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value428 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(value346, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value429 = uint4(value428 * 255.0);

                        g_particles.Store(value401 + g_fieldOffsets[2].w, (value429.w & 255u)
                            | (((value429.x << 24) | ((((value429.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value429.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value430 = f32tof16(normalize(float3(value361, value362, value363)) * 0.5 + 0.5);
                        uint2 value431 = value430.xy << uint2(17u, 6u);

                        g_particles.Store(value401 + g_fieldOffsets[3].z,
                            ((value431.y & 0x1ffc00u & 0x1fffffu) | (value431.x & 0xffe00000u))
                            + (value430.z >> 5u & 1023u));
                    }
                }
            }
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform uint AllowTinySpawn,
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
            uint4 value1 = g_particleEmitterSeed * uint4(0x2c9277b5u, 7313u, 7313u, 7313u)
                + uint4(0xac564b05u, 2048u, 2049u, 2050u);
            uint value2 = (value1.x ^ value1.x >> (value1.x >> 28u) + 4u) * 0x108ef2d9u;
            uint value3 = ((value2 ^ value2 >> 22u) + deadListValue) * 0x2c9277b5u + 0xac564b05u;
            uint value4 = (value3 ^ value3 >> (value3 >> 28u) + 4u) * 0x108ef2d9u;
            uint value5 = value4 ^ value4 >> 22u;
            bool condition = g_fieldOffsets[2].z != 0u;
            float value13;
            float3 value14;

            if (condition)
            {
                uint value6 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value7 = uint(float(uint(g_particleTime)) * 10024.0 + float(value5)) * 0x2c9277b5u + 0xac564b05u;
                uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
                uint value9 = value8 >> 22u;
                uint value10 = uint(float(value6) * (asfloat(((value8 ^ value9) >> 9u) + 0x3f800000u) - 1.0));
                uint value11 = value5 * 0x2c9277b5u + 0xac564b05u;
                uint value12 = (value11 ^ value11 >> (value11 >> 28u) + 4u) * 0x108ef2d9u;

                value13 = g_meshSamplesStatic[value10].normal.w;
                value5 = value12 ^ value12 >> 22u;
                value14 = mul(float4(g_meshSamplesStatic[value10].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value13 = 0.0;
                value14 = 0.0;
            }

            uint4 value15 = value1.yzwy * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
            uint value16 = value15.y * value15.z + value15.x;
            uint value17 = value15.z * value16 + value15.y;
            uint value18 = value16 * value17 + value15.z;
            uint value19 = value17 >> 16u ^ value17;
            uint value20 = value18 >> 16u ^ value18;
            uint value21 = value19 * value20 + (value16 >> 16u ^ value16);
            uint value22 = value20 * value21 + value19;
            float sum = asfloat((value21 >> 9u) + 0x3f800000u) - 1.0;
            float sum1 = asfloat((value22 >> 9u) + 0x3f800000u) - 1.0;
            float sum2 = asfloat((value21 * value22 + value20 >> 9u) + 0x3f800000u) - 1.0;
            uint value23 = (value15.w ^ value15.w >> (value15.w >> 28u) + 4u) * 0x108ef2d9u;
            uint value24 = value23 ^ value23 >> 22u;
            uint2 value25 = (value24 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint value26 = value25.x * value25.y + (value24 * 0x19660du + 0x3c6ef35fu);
            uint value27 = value25.y * value26 + value25.x;
            uint value28 = value26 * value27 + value25.y;
            uint value29 = value27 >> 16u ^ value27;
            uint value30 = value28 >> 16u ^ value28;
            uint value31 = value29 * value30 + (value26 >> 16u ^ value26);
            uint value32 = value30 * value31 + value29;
            float sum3 = asfloat((value31 >> 9u) + 0x3f800000u) - 1.5;
            float sum4 = asfloat((value32 >> 9u) + 0x3f800000u) - 1.5;
            float sum5 = asfloat((value31 * value32 + value30 >> 9u) + 0x3f800000u) - 1.5;
            float sum6 = sum * abs(g_randomizeEpicenterPos.x) * float((0.0 < sum3 ? 1 : 0) + (sum3 < 0.0 ? -1 : 0))
                + g_directionParams0.x;
            float sum7 = sum1 * abs(g_randomizeEpicenterPos.y) * float((0.0 < sum4 ? 1 : 0) + (sum4 < 0.0 ? -1 : 0))
                + g_directionParams0.y;
            float sum8 = sum2 * abs(g_randomizeEpicenterPos.z) * float((0.0 < sum5 ? 1 : 0) + (sum5 < 0.0 ? -1 : 0))
                + g_directionParams0.z;
            uint2 value34 = (value5 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint2 value33 = value5 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
            uint value35 = value34.x * value34.y + value33.x;
            uint value36 = value34.y * value35 + value34.x;
            uint value37 = value35 * value36 + value34.y;
            uint value38 = value36 >> 16u ^ value36;
            uint value39 = value37 >> 16u ^ value37;
            uint value40 = value38 * value39 + (value35 >> 16u ^ value35);
            uint value41 = value39 * value40 + value38;
            float product = (asfloat((value40 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.x);
            float product1 = (asfloat((value41 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.y);
            float product2 = (asfloat((value40 * value41 + value39 >> 9u) + 0x3f800000u) - 1.0)
                * abs(g_randomizeEpicenterDir.z);
            uint value42 = (value33.y ^ value33.y >> (value33.y >> 28u) + 4u) * 0x108ef2d9u;
            uint value43 = value42 ^ value42 >> 22u;
            uint2 value45 = (value43 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint2 value44 = value43 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
            uint value46 = value45.x * value45.y + value44.x;
            uint value47 = value45.y * value46 + value45.x;
            uint value48 = value46 * value47 + value45.y;
            uint value49 = value47 >> 16u ^ value47;
            uint value50 = value48 >> 16u ^ value48;
            uint value51 = value49 * value50 + (value46 >> 16u ^ value46);
            uint value52 = value50 * value51 + value49;
            float sum9 = asfloat((value51 >> 9u) + 0x3f800000u) - 1.5;
            float sum10 = asfloat((value52 >> 9u) + 0x3f800000u) - 1.5;
            float sum11 = asfloat((value51 * value52 + value50 >> 9u) + 0x3f800000u) - 1.5;
            float value53 = float((0.0 < sum9 ? 1 : 0) + (sum9 < 0.0 ? -1 : 0));
            float value54 = float((0.0 < sum10 ? 1 : 0) + (sum10 < 0.0 ? -1 : 0));
            float value55 = float((0.0 < sum11 ? 1 : 0) + (sum11 < 0.0 ? -1 : 0));
            uint value56 = (value44.y ^ value44.y >> (value44.y >> 28u) + 4u) * 0x108ef2d9u;
            float3 direction = normalize(float3(product * value53 + sum6 + g_epicenterOffsetModifier.x, product1
                * value54 + sum7 + g_epicenterOffsetModifier.y, product2 * value55 + sum8
                + g_epicenterOffsetModifier.z));
            uint value58 = (value56 ^ value56 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value59 = (value58 ^ value58 >> (value58 >> 28u) + 4u) * 0x108ef2d9u;
            uint value60 = value59 ^ value59 >> 22u;
            uint value62 = value60 * 0x2c9277b5u + 0xac564b05u;
            uint value63 = (value62 ^ value62 >> (value62 >> 28u) + 4u) * 0x108ef2d9u;
            uint value64 = value63 ^ value63 >> 22u;
            uint value68 = value64 * 0x2c9277b5u + 0xac564b05u;
            uint value69 = (value68 ^ value68 >> (value68 >> 28u) + 4u) * 0x108ef2d9u;
            uint value70 = value69 ^ value69 >> 22u;
            float sum14 = asfloat((value70 >> 9u) + 0x3f800000u) - 1.0;
            float2 value57 = g_tangentModifier >= 0.0 ? g_tangentModifier : float2(g_commonParams.x, 1.0);
            bool condition1 = value57.x < asfloat((value60 >> 9u) + 0x3f800000u) - 1.0;
            float3 value61 = condition1 ? direction.y * float3(0.0, 2.0, 0.0) - direction : g_hitDirectionType
                ? direction : float3(0.0, 1.0, 0.0);
            bool condition2 = (condition1 ? g_extraReflectionParams.x : g_extraHitParams.x) < asfloat((value64 >> 9u)
                + 0x3f800000u) - 1.0;
            float2 value66 = condition1 ? (condition2 ? g_radiusReflectionParams.xy : g_radiusReflectionParams.zw)
                : condition2 ? g_radiusHitParams.xy : g_radiusHitParams.zw;
            float4 value65 = condition1 ? g_baseReflectionParams : g_baseHitParams;
            float2 value67 = value61.z >= 0.0 ? float2(1.0, -1.0) : float2(-1.0, 1.0);
            float ratio = -1.0 / (value61.z + value67.x);
            float3 product3 = value61.yyx * value61.xyx;
            float product4 = ratio * product3.x;
            float sum12 = product3.y * ratio + value67.x;
            float sum13 = value67.x * product3.z * ratio + 1.0;
            float product5 = value67.x * product4;
            float product6 = value61.x * value67.y;
            float sum15 = value65.w - value65.z;
            float blended = lerp(value66.x, value66.y, sum14);
            uint value71 = value70 * 0x2c9277b5u + 0xac564b05u;
            uint value72 = (value71 ^ value71 >> (value71 >> 28u) + 4u) * 0x108ef2d9u;
            uint value73 = (value72 ^ value72 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value74 = (value73 ^ value73 >> (value73 >> 28u) + 4u) * 0x108ef2d9u;
            uint value75 = value74 ^ value74 >> 22u;
            float product7 = (asfloat((value75 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            uint value76 = value75 * 0x2c9277b5u + 0xac564b05u;
            uint value77 = (value76 ^ value76 >> (value76 >> 28u) + 4u) * 0x108ef2d9u;
            uint value78 = value77 ^ value77 >> 22u;
            float product8 = value57.y * blended * sqrt(max(asfloat((value78 >> 9u) + 0x3f800000u) - 1.0, 0.001));
            float product9 = product8 * cos(product7);
            float product10 = product8 * sin(product7);
            uint value79 = value78 * 0x2c9277b5u + 0xac564b05u;
            uint value80 = (value79 ^ value79 >> (value79 >> 28u) + 4u) * 0x108ef2d9u;
            float value81 = min(value65.w, value65.z);
            float sum16 = abs(sum15) * sum14 + value81;
            float product11 = value61.y * -1.0;
            uint value82 = (value80 ^ value80 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value83 = (value82 ^ value82 >> (value82 >> 28u) + 4u) * 0x108ef2d9u;
            uint value84 = value83 ^ value83 >> 22u;
            bool condition3 = 0.33 < asfloat((value84 >> 9u) + 0x3f800000u) - 1.0;
            uint value85 = value84 * 0x2c9277b5u + 0xac564b05u;
            uint value86 = (value85 ^ value85 >> (value85 >> 28u) + 4u) * 0x108ef2d9u;
            uint value87 = value86 ^ value86 >> 22u;
            float value88 = sqrt(max(asfloat((value87 >> 9u) + 0x3f800000u) - 1.0, 0.001));
            float product12 = abs(sum15) * (condition3 ? value88 : 0.0);
            float value89 = condition3 ? lerp(value66.x, value66.y, product12 / abs(sum15)) : value88 * value66.y;
            uint value90 = value87 * 0x2c9277b5u + 0xac564b05u;
            uint value91 = (value90 ^ value90 >> (value90 >> 28u) + 4u) * 0x108ef2d9u;
            uint value92 = value91 ^ value91 >> 22u;
            uint value93 = value87 * value92 * 0x2c9277b5u + 0xac564b05u;
            uint value94 = (value93 ^ value93 >> (value93 >> 28u) + 4u) * 0x108ef2d9u;
            float product13 = (asfloat(((value94 ^ value94 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            float sum17 = value89 * cos(product13) + g_hemisphereParams0.x;
            float sum18 = value89 * sin(product13) + g_hemisphereParams0.z;
            float sum19 = value81 + (product12 - abs(sum15) * (condition3 ? 0.0 : -1.0) + g_hemisphereParams0.y);
            float value95 = g_positioningMode
                ? dot(float3(product9, product10, sum16), float3(product4, sum13, value61.x)) + g_hemisphereParams0.x
                : dot(float3(sum17, sum18, sum19), float3(product4, sum13, value61.x)) + g_hemisphereParams0.x;
            float value96 = g_positioningMode
                ? dot(float3(product9, sum16, product10), float3(sum12, value61.y, product5)) + g_hemisphereParams0.y
                : dot(float3(sum17, sum19, sum18), float3(sum12, value61.y, product5)) + g_hemisphereParams0.y;
            float value97 = g_positioningMode
                ? dot(float3(product9, sum16, product10), float3(product11, value61.z, product6))
                + g_hemisphereParams0.z : dot(float3(sum17, sum19, sum18), float3(product11, value61.z, product6))
                + g_hemisphereParams0.z;
            float3 direction1 = normalize(float3(value95, value96, value97));
            float value118;

            if (g_asymmetryEnabled)
            {
                uint value98 = value24 * 0x2c9277b5u + 0xac564b05u;
                uint value99 = (value98 ^ value98 >> (value98 >> 28u) + 4u) * 0x108ef2d9u;
                uint value100 = value99 ^ value99 >> 22u;
                uint2 value101 = (value100 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value102 = value101.x * value101.y + (value100 * 0x19660du + 0x3c6ef35fu);
                uint value103 = value101.y * value102 + value101.x;
                uint value104 = value102 * value103 + value101.y;
                uint value105 = value103 >> 16u ^ value103;
                uint value106 = value104 >> 16u ^ value104;
                uint value107 = value105 * value106 + (value102 >> 16u ^ value102);
                uint value108 = value106 * value107 + value105;
                float sum20 = g_noiseParameters1.x * (asfloat((value107 >> 9u) + 0x3f800000u) - 1.0) + value95;
                float sum21 = g_noiseParameters1.x * (asfloat((value108 >> 9u) + 0x3f800000u) - 1.0) + value96;
                float sum22 = g_noiseParameters1.x
                    * (asfloat((value107 * value108 + value106 >> 9u) + 0x3f800000u) - 1.0) + value97;
                float value109 = 1.0;
                float value110 = 0.0;
                float value111 = g_noiseParameters0.y;
                int index = 0;
                float value112 = 0.0;
                float value113 = 0.0;
                float value114 = 0.0;

                [loop]
                while (index < int(g_octaves))
                {
                    float value115 = floor(value111 * sum20);
                    float value116 = floor(value111 * sum21);
                    float value117 = floor(value111 * sum22);
                    float sum23 = sum20 * value111 - value115;
                    float sum24 = sum21 * value111 - value116;
                    float sum25 = sum22 * value111 - value117;
                    float sum26 = sum25 - 1.0;
                    float sum27 = value115 - floor(value115 * 0.014492754) * 69.0;
                    float sum28 = value116 - floor(value116 * 0.014492754) * 69.0;
                    float sum29 = value117 - floor(value117 * 0.014492754) * 69.0;
                    float sum30 = sum27 + 50.0;
                    float sum31 = sum28 + 161.0;
                    float sum32 = (67.5 >= sum27 ? 1.0 : 0.0) * (sum27 + 1.0) + 50.0;
                    float sum33 = (67.5 >= sum28 ? 1.0 : 0.0) * (sum28 + 1.0) + 161.0;
                    float product14 = sum30 * sum30;
                    float product15 = sum31 * sum31;
                    float product16 = sum32 * sum32;
                    float product17 = sum33 * sum33;
                    float product18 = product15 * product14;
                    float product19 = product15 * product16;
                    float product20 = product17 * product14;
                    float product21 = product17 * product16;
                    float3 ratio1 = rcp(sum29 * float3(48.50039, 65.29412, 63.9346)
                        + float3(635.2987, 682.3575, 668.9265));
                    float3 ratio2 = rcp((67.5 >= sum29 ? 1.0 : 0.0) * (sum29 + 1.0)
                        * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                    float3 sum34 = frac(ratio1 * product18) - 0.49999;
                    float3 sum35 = frac(ratio1 * product19) - 0.49999;
                    float3 sum36 = frac(ratio1 * product20) - 0.49999;
                    float3 sum37 = frac(ratio1 * product21) - 0.49999;
                    float3 sum38 = frac(ratio2 * product18) - 0.49999;
                    float3 sum39 = frac(ratio2 * product19) - 0.49999;
                    float3 sum40 = frac(ratio2 * product20) - 0.49999;
                    float3 sum41 = frac(ratio2 * product21) - 0.49999;
                    float2 product22 = sum34.xz * sum34.xz;
                    float2 product23 = sum35.xz * sum35.xz;
                    float2 product24 = sum36.xz * sum36.xz;
                    float2 product25 = sum37.xz * sum37.xz;
                    float2 product26 = sum38.xz * sum38.xz;
                    float2 product27 = sum39.xz * sum39.xz;
                    float2 product28 = sum40.xz * sum40.xz;
                    float2 product29 = sum41.xz * sum41.xz;
                    float3 product30 = sum34 * rsqrt(product22.y + (product22.x + sum34.y * sum34.y));
                    float3 product31 = sum35 * rsqrt(product23.y + (product23.x + sum35.y * sum35.y));
                    float3 product33 = sum37 * rsqrt(product25.y + (product25.x + sum37.y * sum37.y));
                    float3 product32 = sum36 * rsqrt(product24.y + (product24.x + sum36.y * sum36.y));
                    float3 product34 = sum38 * rsqrt(product26.y + (product26.x + sum38.y * sum38.y));
                    float3 product35 = sum39 * rsqrt(product27.y + (product27.x + sum39.y * sum39.y));
                    float3 product37 = sum41 * rsqrt(product29.y + (product29.x + sum41.y * sum41.y));
                    float3 product36 = sum40 * rsqrt(product28.y + (product28.x + sum40.y * sum40.y));
                    float sum42 = sum23 - 1.0;
                    float2 sum43 = sum24 + float2(0.0, -1.0);
                    float sum44 = sum25 * product30.z + (sum23 * product30.x + product30.y * sum43.x);
                    float sum45 = sum25 * product32.z + (sum23 * product32.x + product32.y * sum43.y);
                    float sum46 = sum26 * product34.z + (sum23 * product34.x + product34.y * sum43.x);
                    float sum47 = sum26 * product36.z + (sum23 * product36.x + product36.y * sum43.y);
                    float sum48 = sum25 * product31.z + (sum42 * product31.x + product31.y * sum43.x) - sum44;
                    float3 sum49 = product31 - product30;
                    float sum50 = sum45 - sum44;
                    float3 sum51 = product32 - product30;
                    float sum52 = sum46 - sum44;
                    float3 sum53 = product34 - product30;
                    float3 sum54 = product33 - product32;
                    float sum55 = sum25 * product33.z + (sum42 * product33.x + product33.y * sum43.y) - sum45 - sum48;
                    float3 sum56 = product35 - product34;
                    float sum57 = sum26 * product35.z + (sum42 * product35.x + product35.y * sum43.x) - sum46;
                    float sum58 = sum57 - sum48;
                    float3 sum59 = sum56 - sum49;
                    float3 sum60 = product36 - product34;
                    float sum61 = sum47 - sum46 - sum50;
                    float3 sum62 = product37 - product36 - sum56 - (sum54 - sum49);
                    float sum63 = sum26 * product37.z + (sum42 * product37.x + product37.y * sum43.y) - sum47 - sum57
                        - sum55;
                    float product38 = sum23 * sum23;
                    float product39 = sum24 * sum24;
                    float product40 = sum25 * sum25;
                    float product41 = sum23 * product38 * (sum23 * (sum23 * 6.0 - 15.0) + 10.0);
                    float product42 = sum24 * product39 * (sum24 * (sum24 * 6.0 - 15.0) + 10.0);
                    float product43 = sum25 * product40 * (sum25 * (sum25 * 6.0 - 15.0) + 10.0);
                    float product44 = (sum23 * (sum23 * 30.0 - 60.0) + 30.0) * product38;
                    float product45 = (sum24 * (sum24 * 30.0 - 60.0) + 30.0) * product39;
                    float product46 = (sum25 * (sum25 * 30.0 - 60.0) + 30.0) * product40;
                    float product47 = sum55 * product42;
                    float3 sum64 = product43 * (product41 * (product42 * sum62 + sum59) + sum53)
                        + (product42 * lerp(sum51, sum60, product43)
                        + (product41 * lerp(sum49, sum54, product42) + product30));
                    float product48 = sum63 * product41;

                    value110 += value109;
                    value111 *= g_noiseParameters0.w;
                    index += 1;
                    value112 += value109 * (dot(float4(sum48, product47, product43 * sum58, product43
                        * (sum63 * product42)), product44.xxxx) + sum64.x) * 1.1547005;
                    value113 += value109 * (dot(float4(sum50, sum55 * product41, product43 * sum61, product43
                        * product48), product45.xxxx) + sum64.y) * 1.1547005;
                    value114 += value109 * (dot(float4(sum52, sum58 * product41, product42 * sum61, product42
                        * product48), product46.xxxx) + sum64.z) * 1.1547005;
                    value109 *= g_noiseParameters0.z;
                }

                float ratio3 = value112 / value110;
                float ratio4 = value113 / value110;
                float ratio5 = value114 / value110;
                float sum65 = ratio3 * g_asymmetryInfluence.y + direction1.x;
                float sum66 = ratio4 * g_asymmetryInfluence.y + direction1.y;
                float sum67 = ratio5 * g_asymmetryInfluence.y + direction1.z;

                value118 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio3, ratio4, ratio5)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value97 += ratio5 * sum67 * g_asymmetryInfluence.x + ratio5 * g_noiseParameters1.z;
                value95 += ratio3 * sum65 * g_asymmetryInfluence.x + ratio3 * g_noiseParameters1.z;
                value96 += ratio4 * sum66 * g_asymmetryInfluence.x + ratio4 * g_noiseParameters1.z;
                direction1 = float3(sum65, sum66, sum67);
            }
            else
            {
                value118 = 1.0;
            }

            float3 transformed = mul(direction1, (float3x3)g_emitterModel);
            uint value119 = value92 * 0x2c9277b5u + 0xac564b05u;
            uint value120 = (value119 ^ value119 >> (value119 >> 28u) + 4u) * 0x108ef2d9u;
            uint value121 = value120 ^ value120 >> 22u;
            float particleCurvesX = asfloat((value121 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useVelocityCurve)
            {
                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended1 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX);

            if (g_useEmitterSpeedCurve)
            {
                blended1 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product49 = value118 * ((value88 * (value65.x - 1.0) + 1.0) * value65.y) * blended1;
            uint value122 = (g_syncVelocityAndInertia ? value92 : value121) * 0x2c9277b5u + 0xac564b05u;
            uint value123 = (value122 ^ value122 >> (value122 >> 28u) + 4u) * 0x108ef2d9u;
            uint value124 = value123 >> 22u;
            uint value125 = value121 * 0x2c9277b5u + 0xac564b05u;
            uint value126 = (value125 ^ value125 >> (value125 >> 28u) + 4u) * 0x108ef2d9u;
            float3 sum68 = transformed * product49
                + lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value123 ^ value124) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value127 = (value126 ^ value126 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value128 = (value127 ^ value127 >> (value127 >> 28u) + 4u) * 0x108ef2d9u;
            uint value129 = value128 ^ value128 >> 22u;
            uint value130 = value129 * 0x2c9277b5u + 0xac564b05u;
            uint value131 = (value130 ^ value130 >> (value130 >> 28u) + 4u) * 0x108ef2d9u;
            uint index1 = value131 ^ value131 >> 22u;
            float particleCurvesX1 = asfloat((index1 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX1 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX1 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended2 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX1);

            if (g_useEmitterLifetimeCurve)
            {
                blended2 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float dotProduct = dot(sum68, sum68);

            if (0.5 < g_survivability.z)
            {
                uint value132 = index1 * 0x2c9277b5u + 0xac564b05u;
                uint value133 = (value132 ^ value132 >> (value132 >> 28u) + 4u) * 0x108ef2d9u;
                uint index2 = value133 ^ value133 >> 22u;
                float blended3 = lerp(g_survivability.x, g_survivability.y, asfloat((index2 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct < blended3 * blended3)
                {
                    uint previous2;

                    g_counters.InterlockedAdd(value, 1u, previous2);
                    g_deadList[previous2] = deadListValue;
                }
                else
                {
                    float2 transformed1 = mul(float4(float3(value95, value96, value97), 1.0), g_emitterModel).xz;
                    float3 value138 = g_continuousPosition ? (asfloat((value129 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum73 = transformed1 + value138.xz;
                    uint value139 = uint(min(blended2, 100.0) * 40.95);
                    uint previous3;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous3);
                    g_aliveList[previous3] = deadListValue;

                    uint value140 = deadListValue * g_particleStride;
                    uint3 value141 = value140 + g_fieldOffsets[0].xyz;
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
                    uint value142 = g_syncVelocityAndSize ? value92 : value129;
                    float value137;

                    if (StickToTerrain)
                    {
                        float2 sum69 = min(max(transformed1, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value134 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum69 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum70 = sum69 * g_atlasDescHM.grid.xy - value134;
                        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
                            float4((value134 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value135 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
                        float value136 = floor(atlasIndirectHMSample.x - value135 / g_atlasDescHM.grid.z);
                        float product50 = (value136 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product51 = (value135 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum71 = (value136 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                        float sum72 = (value135 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        value137 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product50, (sum71 - 0.5) * g_atlasDescHM.tex.x, sum70.x),
                            lerp(product51, (sum72 - 0.5) * g_atlasDescHM.tex.y, sum70.y)), 0.0, 0.0)).x
                            + g_terrainOffset;
                    }
                    else
                    {
                        value137 = mul(float4(float3(value95, value96, value97), 1.0), g_emitterModel).y;
                    }

                    float sum74 = value137 + value138.y;

                    g_particles.Store3(value141.x, uint3(asuint(sum73.x), asuint(sum74), asuint(sum73.y)));
                    g_particles.Store3(value141.z, asuint(sum68));
                    g_particles.Store(value141.y, (value139 << 20)
                        | (uint(min(float(value139) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index3 = 0u;

                    [loop]
                    while (index3 < g_behaviourFieldsCount)
                    {
                        uint value143 = uint(g_behaviourFields[index3].w);
                        bool condition5 = value143 == g_fieldOffsets[1].z;
                        uint value144 = (condition4 && condition5 ? value142 : index2) * 0x2c9277b5u + 0xac564b05u;
                        uint value145 = (value144 ^ value144 >> (value144 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX3 = asfloat(((value145 ^ value145 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX3 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX3 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index3].z),
                                0.0).x;
                        }

                        g_particles.Store(value140 + value143,
                            asuint((condition5 ? particleCurvesX2 : 1.0)
                            * lerp(g_behaviourFields[index3].x, g_behaviourFields[index3].y, particleCurvesX3)));

                        uint value146 = index2 * 0x2c9277b5u + 0xac564b05u;
                        uint value147 = (value146 ^ value146 >> (value146 >> 28u) + 4u) * 0x108ef2d9u;

                        index3 += 1u;
                        index2 = value147 ^ value147 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value140 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value149 = (index2 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value148 = index2 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value150 = value149.x * value149.y + value148.x;
                        uint value151 = value149.y * value150 + value149.x;
                        uint value152 = value150 * value151 + value149.y;
                        uint value153 = value151 >> 16u ^ value151;
                        uint value154 = value152 >> 16u ^ value152;
                        uint value155 = value153 * value154 + (value150 >> 16u ^ value150);
                        uint value156 = value154 * value155 + value153;
                        uint value157 = value155 >> 9u;
                        uint value158 = value156 >> 9u;
                        uint value159 = value155 * value156 + value154 >> 9u;
                        float3 value160 = g_randomAxis
                            ? float3(asfloat(value157 + 0x3f800000u) - 1.0, asfloat(value158 + 0x3f800000u) - 1.0,
                            asfloat(value159 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value161 = (value148.y ^ value148.y >> (value148.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value162 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value163 = (value161 ^ value161 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value164 = (value163 ^ value163 >> (value163 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum75 = asfloat(((value164 ^ value164 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended4 = lerp(g_fromAngleModifier, g_toAngleModifier, sum75);
                        uint3 value165 = f32tof16(dot(value160, value160) < 1e-07 ? 0.5 : normalize(value160) * 0.5
                            + 0.5);
                        uint2 value166 = value165.xy << uint2(17u, 6u);

                        g_particles.Store2(value140 + g_fieldOffsets[0].w,
                            uint2(((value166.y & 0x1ffc00u & 0x1fffffu) | (value166.x & 0xffe00000u))
                            + (value165.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended4 : lerp(value162.x, value162.y, sum75))));
                    }

                    float4 value167;

                    if (condition)
                    {
                        g_particles.Store3(value140 + g_fieldOffsets[2].z, asuint(value14));

                        float product52 = float(asuint(value13) >> 24u) * g_colorModifier.x;
                        float2 product53 = float2(asuint(value13) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value167 = g_injectAlbedoColor
                            ? float4(product52 * 0.003921569, product53 * 0.003921569, float(asuint(value13) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value167 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value140 + g_fieldOffsets[3].y,
                            uint3(asuint(sum73.x), asuint(sum74), asuint(sum73.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value167 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value168 = uint4(value167 * 255.0);

                        g_particles.Store(value140 + g_fieldOffsets[2].w, (value168.w & 255u)
                            | (((value168.x << 24) | ((((value168.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value168.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value169 = f32tof16(normalize(sum68) * 0.5 + 0.5);
                        uint2 value170 = value169.xy << uint2(17u, 6u);

                        g_particles.Store(value140 + g_fieldOffsets[3].z,
                            ((value170.y & 0x1ffc00u & 0x1fffffu) | (value170.x & 0xffe00000u))
                            + (value169.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 transformed2 = mul(float4(float3(value95, value96, value97), 1.0), g_emitterModel).xz;
                float3 value175 = g_continuousPosition ? (asfloat((value129 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum80 = transformed2 + value175.xz;
                uint value176 = uint(min(blended2, 100.0) * 40.95);
                uint previous4;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous4);
                g_aliveList[previous4] = deadListValue;

                uint value177 = deadListValue * g_particleStride;
                uint3 value178 = value177 + g_fieldOffsets[0].xyz;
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
                uint value179 = g_syncVelocityAndSize ? value92 : value129;
                float value174;

                if (StickToTerrain)
                {
                    float2 sum76 = min(max(transformed2, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value171 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum76 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum77 = sum76 * g_atlasDescHM.grid.xy - value171;
                    float4 atlasIndirectHMSample1 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value171 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value172 = floor(atlasIndirectHMSample1.x * g_atlasDescHM.grid.z);
                    float value173 = floor(atlasIndirectHMSample1.x - value172 / g_atlasDescHM.grid.z);
                    float product54 = (value173 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x;
                    float product55 = (value172 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y;
                    float sum78 = (value173 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                    float sum79 = (value172 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                    value174 = tex2Dlod(atlasTilesHMSampler,
                        float4(float2(lerp(product54, (sum78 - 0.5) * g_atlasDescHM.tex.x, sum77.x),
                        lerp(product55, (sum79 - 0.5) * g_atlasDescHM.tex.y, sum77.y)), 0.0, 0.0)).x + g_terrainOffset;
                }
                else
                {
                    value174 = mul(float4(float3(value95, value96, value97), 1.0), g_emitterModel).y;
                }

                float sum81 = value174 + value175.y;

                g_particles.Store3(value178.x, uint3(asuint(sum80.x), asuint(sum81), asuint(sum80.y)));
                g_particles.Store3(value178.z, asuint(sum68));
                g_particles.Store(value178.y, (value176 << 20)
                    | (uint(min(float(value176) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index4 = 0u;

                [loop]
                while (index4 < g_behaviourFieldsCount)
                {
                    uint value180 = uint(g_behaviourFields[index4].w);
                    bool condition7 = value180 == g_fieldOffsets[1].z;
                    uint value181 = (condition6 && condition7 ? value179 : index1) * 0x2c9277b5u + 0xac564b05u;
                    uint value182 = (value181 ^ value181 >> (value181 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX5 = asfloat(((value182 ^ value182 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX5 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX5 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index4].z), 0.0).x;
                    }

                    g_particles.Store(value177 + value180,
                        asuint((condition7 ? particleCurvesX4 : 1.0)
                        * lerp(g_behaviourFields[index4].x, g_behaviourFields[index4].y, particleCurvesX5)));

                    uint value183 = index1 * 0x2c9277b5u + 0xac564b05u;
                    uint value184 = (value183 ^ value183 >> (value183 >> 28u) + 4u) * 0x108ef2d9u;

                    index4 += 1u;
                    index1 = value184 ^ value184 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value177 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value186 = (index1 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value185 = index1 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value187 = value186.x * value186.y + value185.x;
                    uint value188 = value186.y * value187 + value186.x;
                    uint value189 = value187 * value188 + value186.y;
                    uint value190 = value188 >> 16u ^ value188;
                    uint value191 = value189 >> 16u ^ value189;
                    uint value192 = value190 * value191 + (value187 >> 16u ^ value187);
                    uint value193 = value191 * value192 + value190;
                    uint value194 = value192 >> 9u;
                    uint value195 = value193 >> 9u;
                    uint value196 = value192 * value193 + value191 >> 9u;
                    float3 value197 = g_randomAxis
                        ? float3(asfloat(value194 + 0x3f800000u) - 1.0, asfloat(value195 + 0x3f800000u) - 1.0,
                        asfloat(value196 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value198 = (value185.y ^ value185.y >> (value185.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value199 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value200 = (value198 ^ value198 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value201 = (value200 ^ value200 >> (value200 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum82 = asfloat(((value201 ^ value201 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended5 = lerp(g_fromAngleModifier, g_toAngleModifier, sum82);
                    uint3 value202 = f32tof16(dot(value197, value197) < 1e-07 ? 0.5 : normalize(value197) * 0.5 + 0.5);
                    uint2 value203 = value202.xy << uint2(17u, 6u);

                    g_particles.Store2(value177 + g_fieldOffsets[0].w,
                        uint2(((value203.y & 0x1ffc00u & 0x1fffffu) | (value203.x & 0xffe00000u))
                        + (value202.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended5 : lerp(value199.x, value199.y, sum82))));
                }

                float4 value204;

                if (condition)
                {
                    g_particles.Store3(value177 + g_fieldOffsets[2].z, asuint(value14));

                    float product56 = float(asuint(value13) >> 24u) * g_colorModifier.x;
                    float2 product57 = float2(asuint(value13) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value204 = g_injectAlbedoColor
                        ? float4(product56 * 0.003921569, product57 * 0.003921569, float(asuint(value13) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value204 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value177 + g_fieldOffsets[3].y,
                        uint3(asuint(sum80.x), asuint(sum81), asuint(sum80.y)));
                }

                if (g_useEmitterGradient)
                {
                    value204 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value205 = uint4(value204 * 255.0);

                    g_particles.Store(value177 + g_fieldOffsets[2].w, (value205.w & 255u)
                        | (((value205.x << 24) | ((((value205.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value205.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value206 = f32tof16(normalize(sum68) * 0.5 + 0.5);
                    uint2 value207 = value206.xy << uint2(17u, 6u);

                    g_particles.Store(value177 + g_fieldOffsets[3].z,
                        ((value207.y & 0x1ffc00u & 0x1fffffu) | (value207.x & 0xffe00000u))
                        + (value206.z >> 5u & 1023u));
                }
            }
        }
    }
    else if (dispatchThreadID.x < g_spawnLimit)
    {
        uint value208 = (g_systemGpuId << 5) | 8u;
        uint previous5;

        g_counters.InterlockedAdd(value208, 0xffffffffu, previous5);

        if (g_particleBufferCapacity < previous5 || previous5 == 0u)
        {
            g_counters.InterlockedAdd(value208, 1u);
        }
        else
        {
            uint deadListValue1 = g_deadList[previous5 + 0xffffffffu];
            uint4 value209 = g_particleEmitterSeed * uint4(0x2c9277b5u, 7313u, 7313u, 7313u)
                + uint4(0xac564b05u, 2048u, 2049u, 2050u);
            uint value210 = (value209.x ^ value209.x >> (value209.x >> 28u) + 4u) * 0x108ef2d9u;
            uint value211 = ((value210 ^ value210 >> 22u) + deadListValue1) * 0x2c9277b5u + 0xac564b05u;
            uint value212 = (value211 ^ value211 >> (value211 >> 28u) + 4u) * 0x108ef2d9u;
            uint value213 = value212 ^ value212 >> 22u;
            bool condition8 = g_fieldOffsets[2].z != 0u;
            float value221;
            float3 value222;

            if (condition8)
            {
                uint value214 = min(g_meshSamplesCounterStatic.Load(0u), g_meshSamplesCapacity);
                uint value215 = uint(float(uint(g_particleTime)) * 10024.0 + float(value213)) * 0x2c9277b5u
                    + 0xac564b05u;
                uint value216 = (value215 ^ value215 >> (value215 >> 28u) + 4u) * 0x108ef2d9u;
                uint value217 = value216 >> 22u;
                uint value218 = uint(float(value214) * (asfloat(((value216 ^ value217) >> 9u) + 0x3f800000u) - 1.0));
                uint value219 = value213 * 0x2c9277b5u + 0xac564b05u;
                uint value220 = (value219 ^ value219 >> (value219 >> 28u) + 4u) * 0x108ef2d9u;

                value221 = g_meshSamplesStatic[value218].normal.w;
                value213 = value220 ^ value220 >> 22u;
                value222 = mul(float4(g_meshSamplesStatic[value218].objPosition.xyz, 1.0), g_emitterModel).xyz;
            }
            else
            {
                value221 = 0.0;
                value222 = 0.0;
            }

            uint4 value223 = value209.yzwy * uint4(0x19660du, 0x19660du, 0x19660du, 0x2c9277b5u)
                + uint4(0x3c6ef35fu, 0x3c6ef35fu, 0x3c6ef35fu, 0xac564b05u);
            uint value224 = value223.y * value223.z + value223.x;
            uint value225 = value223.z * value224 + value223.y;
            uint value226 = value224 * value225 + value223.z;
            uint value227 = value225 >> 16u ^ value225;
            uint value228 = value226 >> 16u ^ value226;
            uint value229 = value227 * value228 + (value224 >> 16u ^ value224);
            uint value230 = value228 * value229 + value227;
            float sum83 = asfloat((value229 >> 9u) + 0x3f800000u) - 1.0;
            float sum84 = asfloat((value230 >> 9u) + 0x3f800000u) - 1.0;
            float sum85 = asfloat((value229 * value230 + value228 >> 9u) + 0x3f800000u) - 1.0;
            uint value231 = (value223.w ^ value223.w >> (value223.w >> 28u) + 4u) * 0x108ef2d9u;
            uint value232 = value231 ^ value231 >> 22u;
            uint2 value233 = (value232 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint value234 = value233.x * value233.y + (value232 * 0x19660du + 0x3c6ef35fu);
            uint value235 = value233.y * value234 + value233.x;
            uint value236 = value234 * value235 + value233.y;
            uint value237 = value235 >> 16u ^ value235;
            uint value238 = value236 >> 16u ^ value236;
            uint value239 = value237 * value238 + (value234 >> 16u ^ value234);
            uint value240 = value238 * value239 + value237;
            float sum86 = asfloat((value239 >> 9u) + 0x3f800000u) - 1.5;
            float sum87 = asfloat((value240 >> 9u) + 0x3f800000u) - 1.5;
            float sum88 = asfloat((value239 * value240 + value238 >> 9u) + 0x3f800000u) - 1.5;
            float sum89 = sum83 * abs(g_randomizeEpicenterPos.x)
                * float((0.0 < sum86 ? 1 : 0) + (sum86 < 0.0 ? -1 : 0)) + g_directionParams0.x;
            float sum90 = sum84 * abs(g_randomizeEpicenterPos.y)
                * float((0.0 < sum87 ? 1 : 0) + (sum87 < 0.0 ? -1 : 0)) + g_directionParams0.y;
            float sum91 = sum85 * abs(g_randomizeEpicenterPos.z)
                * float((0.0 < sum88 ? 1 : 0) + (sum88 < 0.0 ? -1 : 0)) + g_directionParams0.z;
            uint2 value242 = (value213 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint2 value241 = value213 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
            uint value243 = value242.x * value242.y + value241.x;
            uint value244 = value242.y * value243 + value242.x;
            uint value245 = value243 * value244 + value242.y;
            uint value246 = value244 >> 16u ^ value244;
            uint value247 = value245 >> 16u ^ value245;
            uint value248 = value246 * value247 + (value243 >> 16u ^ value243);
            uint value249 = value247 * value248 + value246;
            float product58 = (asfloat((value248 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.x);
            float product59 = (asfloat((value249 >> 9u) + 0x3f800000u) - 1.0) * abs(g_randomizeEpicenterDir.y);
            float product60 = (asfloat((value248 * value249 + value247 >> 9u) + 0x3f800000u) - 1.0)
                * abs(g_randomizeEpicenterDir.z);
            uint value250 = (value241.y ^ value241.y >> (value241.y >> 28u) + 4u) * 0x108ef2d9u;
            uint value251 = value250 ^ value250 >> 22u;
            uint2 value253 = (value251 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
            uint2 value252 = value251 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
            uint value254 = value253.x * value253.y + value252.x;
            uint value255 = value253.y * value254 + value253.x;
            uint value256 = value254 * value255 + value253.y;
            uint value257 = value255 >> 16u ^ value255;
            uint value258 = value256 >> 16u ^ value256;
            uint value259 = value257 * value258 + (value254 >> 16u ^ value254);
            uint value260 = value258 * value259 + value257;
            float sum92 = asfloat((value259 >> 9u) + 0x3f800000u) - 1.5;
            float sum93 = asfloat((value260 >> 9u) + 0x3f800000u) - 1.5;
            float sum94 = asfloat((value259 * value260 + value258 >> 9u) + 0x3f800000u) - 1.5;
            float value261 = float((0.0 < sum92 ? 1 : 0) + (sum92 < 0.0 ? -1 : 0));
            float value262 = float((0.0 < sum93 ? 1 : 0) + (sum93 < 0.0 ? -1 : 0));
            float value263 = float((0.0 < sum94 ? 1 : 0) + (sum94 < 0.0 ? -1 : 0));
            uint value264 = (value252.y ^ value252.y >> (value252.y >> 28u) + 4u) * 0x108ef2d9u;
            float3 direction2 = normalize(float3(product58 * value261 + sum89 + g_epicenterOffsetModifier.x, product59
                * value262 + sum90 + g_epicenterOffsetModifier.y, product60 * value263 + sum91
                + g_epicenterOffsetModifier.z));
            uint value266 = (value264 ^ value264 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value267 = (value266 ^ value266 >> (value266 >> 28u) + 4u) * 0x108ef2d9u;
            uint value268 = value267 ^ value267 >> 22u;
            uint value270 = value268 * 0x2c9277b5u + 0xac564b05u;
            uint value271 = (value270 ^ value270 >> (value270 >> 28u) + 4u) * 0x108ef2d9u;
            uint value272 = value271 ^ value271 >> 22u;
            uint value276 = value272 * 0x2c9277b5u + 0xac564b05u;
            uint value277 = (value276 ^ value276 >> (value276 >> 28u) + 4u) * 0x108ef2d9u;
            uint value278 = value277 ^ value277 >> 22u;
            float sum97 = asfloat((value278 >> 9u) + 0x3f800000u) - 1.0;
            float2 value265 = g_tangentModifier >= 0.0 ? g_tangentModifier : float2(g_commonParams.x, 1.0);
            bool condition9 = value265.x < asfloat((value268 >> 9u) + 0x3f800000u) - 1.0;
            float3 value269 = condition9 ? direction2.y * float3(0.0, 2.0, 0.0) - direction2 : g_hitDirectionType
                ? direction2 : float3(0.0, 1.0, 0.0);
            bool condition10 = (condition9 ? g_extraReflectionParams.x : g_extraHitParams.x) < asfloat((value272 >> 9u)
                + 0x3f800000u) - 1.0;
            float2 value274 = condition9 ? (condition10 ? g_radiusReflectionParams.xy : g_radiusReflectionParams.zw)
                : condition10 ? g_radiusHitParams.xy : g_radiusHitParams.zw;
            float4 value273 = condition9 ? g_baseReflectionParams : g_baseHitParams;
            float2 value275 = value269.z >= 0.0 ? float2(1.0, -1.0) : float2(-1.0, 1.0);
            float ratio6 = -1.0 / (value269.z + value275.x);
            float3 product61 = value269.yyx * value269.xyx;
            float product62 = ratio6 * product61.x;
            float sum95 = product61.y * ratio6 + value275.x;
            float sum96 = value275.x * product61.z * ratio6 + 1.0;
            float product63 = value275.x * product62;
            float product64 = value269.x * value275.y;
            float sum98 = value273.w - value273.z;
            float blended6 = lerp(value274.x, value274.y, sum97);
            uint value279 = value278 * 0x2c9277b5u + 0xac564b05u;
            uint value280 = (value279 ^ value279 >> (value279 >> 28u) + 4u) * 0x108ef2d9u;
            uint value281 = (value280 ^ value280 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value282 = (value281 ^ value281 >> (value281 >> 28u) + 4u) * 0x108ef2d9u;
            uint value283 = value282 ^ value282 >> 22u;
            float product65 = (asfloat((value283 >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            uint value284 = value283 * 0x2c9277b5u + 0xac564b05u;
            uint value285 = (value284 ^ value284 >> (value284 >> 28u) + 4u) * 0x108ef2d9u;
            uint value286 = value285 ^ value285 >> 22u;
            float product66 = value265.y * blended6 * sqrt(max(asfloat((value286 >> 9u) + 0x3f800000u) - 1.0, 0.001));
            float product67 = product66 * cos(product65);
            float product68 = product66 * sin(product65);
            uint value287 = value286 * 0x2c9277b5u + 0xac564b05u;
            uint value288 = (value287 ^ value287 >> (value287 >> 28u) + 4u) * 0x108ef2d9u;
            float value289 = min(value273.w, value273.z);
            float sum99 = abs(sum98) * sum97 + value289;
            float product69 = value269.y * -1.0;
            uint value290 = (value288 ^ value288 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value291 = (value290 ^ value290 >> (value290 >> 28u) + 4u) * 0x108ef2d9u;
            uint value292 = value291 ^ value291 >> 22u;
            bool condition11 = 0.33 < asfloat((value292 >> 9u) + 0x3f800000u) - 1.0;
            uint value293 = value292 * 0x2c9277b5u + 0xac564b05u;
            uint value294 = (value293 ^ value293 >> (value293 >> 28u) + 4u) * 0x108ef2d9u;
            uint value295 = value294 ^ value294 >> 22u;
            float value296 = sqrt(max(asfloat((value295 >> 9u) + 0x3f800000u) - 1.0, 0.001));
            float product70 = abs(sum98) * (condition11 ? value296 : 0.0);
            float value297 = condition11 ? lerp(value274.x, value274.y, product70 / abs(sum98)) : value296 * value274.y;
            uint value298 = value295 * 0x2c9277b5u + 0xac564b05u;
            uint value299 = (value298 ^ value298 >> (value298 >> 28u) + 4u) * 0x108ef2d9u;
            uint value300 = value299 ^ value299 >> 22u;
            uint value301 = value295 * value300 * 0x2c9277b5u + 0xac564b05u;
            uint value302 = (value301 ^ value301 >> (value301 >> 28u) + 4u) * 0x108ef2d9u;
            float product71 = (asfloat(((value302 ^ value302 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * 6.2831855;
            float sum100 = value297 * cos(product71) + g_hemisphereParams0.x;
            float sum101 = value297 * sin(product71) + g_hemisphereParams0.z;
            float sum102 = value289 + (product70 - abs(sum98) * (condition11 ? 0.0 : -1.0) + g_hemisphereParams0.y);
            float value303 = g_positioningMode
                ? dot(float3(product67, product68, sum99), float3(product62, sum96, value269.x))
                + g_hemisphereParams0.x : dot(float3(sum100, sum101, sum102), float3(product62, sum96, value269.x))
                + g_hemisphereParams0.x;
            float value304 = g_positioningMode
                ? dot(float3(product67, sum99, product68), float3(sum95, value269.y, product63))
                + g_hemisphereParams0.y : dot(float3(sum100, sum102, sum101), float3(sum95, value269.y, product63))
                + g_hemisphereParams0.y;
            float value305 = g_positioningMode
                ? dot(float3(product67, sum99, product68), float3(product69, value269.z, product64))
                + g_hemisphereParams0.z : dot(float3(sum100, sum102, sum101), float3(product69, value269.z, product64))
                + g_hemisphereParams0.z;
            float3 direction3 = normalize(float3(value303, value304, value305));
            float value326;

            if (g_asymmetryEnabled)
            {
                uint value306 = value232 * 0x2c9277b5u + 0xac564b05u;
                uint value307 = (value306 ^ value306 >> (value306 >> 28u) + 4u) * 0x108ef2d9u;
                uint value308 = value307 ^ value307 >> 22u;
                uint2 value309 = (value308 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint value310 = value309.x * value309.y + (value308 * 0x19660du + 0x3c6ef35fu);
                uint value311 = value309.y * value310 + value309.x;
                uint value312 = value310 * value311 + value309.y;
                uint value313 = value311 >> 16u ^ value311;
                uint value314 = value312 >> 16u ^ value312;
                uint value315 = value313 * value314 + (value310 >> 16u ^ value310);
                uint value316 = value314 * value315 + value313;
                float sum103 = g_noiseParameters1.x * (asfloat((value315 >> 9u) + 0x3f800000u) - 1.0) + value303;
                float sum104 = g_noiseParameters1.x * (asfloat((value316 >> 9u) + 0x3f800000u) - 1.0) + value304;
                float sum105 = g_noiseParameters1.x
                    * (asfloat((value315 * value316 + value314 >> 9u) + 0x3f800000u) - 1.0) + value305;
                float value317 = 1.0;
                float value318 = 0.0;
                float value319 = g_noiseParameters0.y;
                int index5 = 0;
                float value320 = 0.0;
                float value321 = 0.0;
                float value322 = 0.0;

                [loop]
                while (index5 < int(g_octaves))
                {
                    float value323 = floor(value319 * sum103);
                    float value324 = floor(value319 * sum104);
                    float value325 = floor(value319 * sum105);
                    float sum106 = sum103 * value319 - value323;
                    float sum107 = sum104 * value319 - value324;
                    float sum108 = sum105 * value319 - value325;
                    float sum109 = sum108 - 1.0;
                    float sum110 = value323 - floor(value323 * 0.014492754) * 69.0;
                    float sum111 = value324 - floor(value324 * 0.014492754) * 69.0;
                    float sum112 = value325 - floor(value325 * 0.014492754) * 69.0;
                    float sum113 = sum110 + 50.0;
                    float sum114 = sum111 + 161.0;
                    float sum115 = (67.5 >= sum110 ? 1.0 : 0.0) * (sum110 + 1.0) + 50.0;
                    float sum116 = (67.5 >= sum111 ? 1.0 : 0.0) * (sum111 + 1.0) + 161.0;
                    float product72 = sum113 * sum113;
                    float product73 = sum114 * sum114;
                    float product74 = sum115 * sum115;
                    float product75 = sum116 * sum116;
                    float product76 = product73 * product72;
                    float product77 = product73 * product74;
                    float product78 = product75 * product72;
                    float product79 = product75 * product74;
                    float3 ratio7 = rcp(sum112 * float3(48.50039, 65.29412, 63.9346)
                        + float3(635.2987, 682.3575, 668.9265));
                    float3 ratio8 = rcp((67.5 >= sum112 ? 1.0 : 0.0) * (sum112 + 1.0)
                        * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                    float3 sum117 = frac(ratio7 * product76) - 0.49999;
                    float3 sum118 = frac(ratio7 * product77) - 0.49999;
                    float3 sum119 = frac(ratio7 * product78) - 0.49999;
                    float3 sum120 = frac(ratio7 * product79) - 0.49999;
                    float3 sum121 = frac(ratio8 * product76) - 0.49999;
                    float3 sum122 = frac(ratio8 * product77) - 0.49999;
                    float3 sum123 = frac(ratio8 * product78) - 0.49999;
                    float3 sum124 = frac(ratio8 * product79) - 0.49999;
                    float2 product80 = sum117.xz * sum117.xz;
                    float2 product81 = sum118.xz * sum118.xz;
                    float2 product82 = sum119.xz * sum119.xz;
                    float2 product83 = sum120.xz * sum120.xz;
                    float2 product84 = sum121.xz * sum121.xz;
                    float2 product85 = sum122.xz * sum122.xz;
                    float2 product86 = sum123.xz * sum123.xz;
                    float2 product87 = sum124.xz * sum124.xz;
                    float3 product88 = sum117 * rsqrt(product80.y + (product80.x + sum117.y * sum117.y));
                    float3 product89 = sum118 * rsqrt(product81.y + (product81.x + sum118.y * sum118.y));
                    float3 product91 = sum120 * rsqrt(product83.y + (product83.x + sum120.y * sum120.y));
                    float3 product90 = sum119 * rsqrt(product82.y + (product82.x + sum119.y * sum119.y));
                    float3 product92 = sum121 * rsqrt(product84.y + (product84.x + sum121.y * sum121.y));
                    float3 product93 = sum122 * rsqrt(product85.y + (product85.x + sum122.y * sum122.y));
                    float3 product95 = sum124 * rsqrt(product87.y + (product87.x + sum124.y * sum124.y));
                    float3 product94 = sum123 * rsqrt(product86.y + (product86.x + sum123.y * sum123.y));
                    float sum125 = sum106 - 1.0;
                    float2 sum126 = sum107 + float2(0.0, -1.0);
                    float sum127 = sum108 * product88.z + (sum106 * product88.x + product88.y * sum126.x);
                    float sum128 = sum108 * product90.z + (sum106 * product90.x + product90.y * sum126.y);
                    float sum129 = sum109 * product92.z + (sum106 * product92.x + product92.y * sum126.x);
                    float sum130 = sum109 * product94.z + (sum106 * product94.x + product94.y * sum126.y);
                    float sum131 = sum108 * product89.z + (sum125 * product89.x + product89.y * sum126.x) - sum127;
                    float3 sum132 = product89 - product88;
                    float sum133 = sum128 - sum127;
                    float3 sum134 = product90 - product88;
                    float sum135 = sum129 - sum127;
                    float3 sum136 = product92 - product88;
                    float3 sum137 = product91 - product90;
                    float sum138 = sum108 * product91.z + (sum125 * product91.x + product91.y * sum126.y) - sum128
                        - sum131;
                    float3 sum139 = product93 - product92;
                    float sum140 = sum109 * product93.z + (sum125 * product93.x + product93.y * sum126.x) - sum129;
                    float sum141 = sum140 - sum131;
                    float3 sum142 = sum139 - sum132;
                    float3 sum143 = product94 - product92;
                    float sum144 = sum130 - sum129 - sum133;
                    float3 sum145 = product95 - product94 - sum139 - (sum137 - sum132);
                    float sum146 = sum109 * product95.z + (sum125 * product95.x + product95.y * sum126.y) - sum130
                        - sum140 - sum138;
                    float product96 = sum106 * sum106;
                    float product97 = sum107 * sum107;
                    float product98 = sum108 * sum108;
                    float product99 = sum106 * product96 * (sum106 * (sum106 * 6.0 - 15.0) + 10.0);
                    float product100 = sum107 * product97 * (sum107 * (sum107 * 6.0 - 15.0) + 10.0);
                    float product101 = sum108 * product98 * (sum108 * (sum108 * 6.0 - 15.0) + 10.0);
                    float product102 = (sum106 * (sum106 * 30.0 - 60.0) + 30.0) * product96;
                    float product103 = (sum107 * (sum107 * 30.0 - 60.0) + 30.0) * product97;
                    float product104 = (sum108 * (sum108 * 30.0 - 60.0) + 30.0) * product98;
                    float product105 = sum138 * product100;
                    float3 sum147 = product101 * (product99 * (product100 * sum145 + sum142) + sum136)
                        + (product100 * lerp(sum134, sum143, product101)
                        + (product99 * lerp(sum132, sum137, product100) + product88));
                    float product106 = sum146 * product99;

                    value318 += value317;
                    value319 *= g_noiseParameters0.w;
                    index5 += 1;
                    value320 += value317 * (dot(float4(sum131, product105, product101 * sum141, product101
                        * (sum146 * product100)), product102.xxxx) + sum147.x) * 1.1547005;
                    value321 += value317 * (dot(float4(sum133, sum138 * product99, product101 * sum144, product101
                        * product106), product103.xxxx) + sum147.y) * 1.1547005;
                    value322 += value317 * (dot(float4(sum135, sum141 * product99, product100 * sum144, product100
                        * product106), product104.xxxx) + sum147.z) * 1.1547005;
                    value317 *= g_noiseParameters0.z;
                }

                float ratio9 = value320 / value318;
                float ratio10 = value321 / value318;
                float ratio11 = value322 / value318;
                float sum148 = ratio9 * g_asymmetryInfluence.y + direction3.x;
                float sum149 = ratio10 * g_asymmetryInfluence.y + direction3.y;
                float sum150 = ratio11 * g_asymmetryInfluence.y + direction3.z;

                value326 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(length(float3(ratio9, ratio10, ratio11)) * 0.984375 + 0.0078125, 0.5,
                    g_noiseSpeedInfluenceCurve), 0.0).x * g_asymmetryInfluence.z + g_asymmetryInfluence.w;
                value303 += ratio9 * sum148 * g_asymmetryInfluence.x + ratio9 * g_noiseParameters1.z;
                direction3 = float3(sum148, sum149, sum150);
                value304 += ratio10 * sum149 * g_asymmetryInfluence.x + ratio10 * g_noiseParameters1.z;
                value305 += ratio11 * sum150 * g_asymmetryInfluence.x + ratio11 * g_noiseParameters1.z;
            }
            else
            {
                value326 = 1.0;
            }

            float3 transformed3 = mul(direction3, (float3x3)g_emitterModel);
            uint value327 = value300 * 0x2c9277b5u + 0xac564b05u;
            uint value328 = (value327 ^ value327 >> (value327 >> 28u) + 4u) * 0x108ef2d9u;
            uint value329 = value328 ^ value328 >> 22u;
            float particleCurvesX6 = asfloat((value329 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useVelocityCurve)
            {
                particleCurvesX6 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX6 * 0.984375 + 0.0078125, 0.5, g_velocityDistributionCurve), 0.0).x;
            }

            float blended7 = lerp(g_initialSpeedModifier.x * g_directionParams1.x, g_directionParams1.y
                * g_initialSpeedModifier.y, particleCurvesX6);

            if (g_useEmitterSpeedCurve)
            {
                blended7 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterSpeedCurve), 0.0).x;
            }

            float product107 = value326 * ((value296 * (value273.x - 1.0) + 1.0) * value273.y) * blended7;
            uint value330 = (g_syncVelocityAndInertia ? value300 : value329) * 0x2c9277b5u + 0xac564b05u;
            uint value331 = (value330 ^ value330 >> (value330 >> 28u) + 4u) * 0x108ef2d9u;
            uint value332 = value331 >> 22u;
            uint value333 = value329 * 0x2c9277b5u + 0xac564b05u;
            uint value334 = (value333 ^ value333 >> (value333 >> 28u) + 4u) * 0x108ef2d9u;
            float3 sum151 = transformed3 * product107
                + lerp(g_inertiaMultiplier.x, g_inertiaMultiplier.y,
                asfloat(((value331 ^ value332) >> 9u) + 0x3f800000u) - 1.0) * g_inertiaTransform.xyz;
            uint value335 = (value334 ^ value334 >> 22u) * 0x2c9277b5u + 0xac564b05u;
            uint value336 = (value335 ^ value335 >> (value335 >> 28u) + 4u) * 0x108ef2d9u;
            uint value337 = value336 ^ value336 >> 22u;
            uint value338 = value337 * 0x2c9277b5u + 0xac564b05u;
            uint value339 = (value338 ^ value338 >> (value338 >> 28u) + 4u) * 0x108ef2d9u;
            uint index6 = value339 ^ value339 >> 22u;
            float particleCurvesX7 = asfloat((index6 >> 9u) + 0x3f800000u) - 1.0;

            if (g_useLifetimeCurve)
            {
                particleCurvesX7 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(particleCurvesX7 * 0.984375 + 0.0078125, 0.5, g_lifetimeDistributionCurve), 0.0).x;
            }

            float blended8 = lerp(g_lifeTimeModifier.x * g_lifetime.x, g_lifetime.y * g_lifeTimeModifier.y,
                particleCurvesX7);

            if (g_useEmitterLifetimeCurve)
            {
                blended8 *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(g_normalizedEmitterAge * 0.984375 + 0.0078125, 0.5, g_emitterLifetimeCurve), 0.0).x;
            }

            float dotProduct1 = dot(sum151, sum151);

            if (0.5 < g_survivability.z)
            {
                uint value340 = index6 * 0x2c9277b5u + 0xac564b05u;
                uint value341 = (value340 ^ value340 >> (value340 >> 28u) + 4u) * 0x108ef2d9u;
                uint index7 = value341 ^ value341 >> 22u;
                float blended9 = lerp(g_survivability.x, g_survivability.y, asfloat((index7 >> 9u) + 0x3f800000u)
                    - 1.0);

                if (dotProduct1 < blended9 * blended9)
                {
                    uint previous7;

                    g_counters.InterlockedAdd(value208, 1u, previous7);
                    g_deadList[previous7] = deadListValue1;
                }
                else
                {
                    float2 transformed4 = mul(float4(float3(value303, value304, value305), 1.0), g_emitterModel).xz;
                    float3 value346 = g_continuousPosition ? (asfloat((value337 >> 9u) + 0x3f800000u) - 1.0)
                        * g_emitterDeltaPosition.xyz : 0.0;
                    float2 sum156 = transformed4 + value346.xz;
                    uint value347 = uint(min(blended8, 100.0) * 40.95);
                    uint previous8;

                    g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous8);
                    g_aliveList[previous8] = deadListValue1;

                    uint value348 = deadListValue1 * g_particleStride;
                    uint3 value349 = value348 + g_fieldOffsets[0].xyz;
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
                    uint value350 = g_syncVelocityAndSize ? value300 : value337;
                    float value345;

                    if (StickToTerrain)
                    {
                        float2 sum152 = min(max(transformed4, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                            - g_atlasDescHM.bound.xy;
                        float2 value342 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                            max(floor(sum152 * g_atlasDescHM.grid.xy), 0.0));
                        float2 sum153 = sum152 * g_atlasDescHM.grid.xy - value342;
                        float4 atlasIndirectHMSample2 = tex2Dlod(atlasIndirectHMSampler,
                            float4((value342 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                        float value343 = floor(atlasIndirectHMSample2.x * g_atlasDescHM.grid.z);
                        float value344 = floor(atlasIndirectHMSample2.x - value343 / g_atlasDescHM.grid.z);
                        float product108 = (value344 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.x;
                        float product109 = (value343 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                            * g_atlasDescHM.tex.y;
                        float sum154 = (value344 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                        float sum155 = (value343 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                        value345 = tex2Dlod(atlasTilesHMSampler,
                            float4(float2(lerp(product108, (sum154 - 0.5) * g_atlasDescHM.tex.x, sum153.x),
                            lerp(product109, (sum155 - 0.5) * g_atlasDescHM.tex.y, sum153.y)), 0.0, 0.0)).x
                            + g_terrainOffset;
                    }
                    else
                    {
                        value345 = mul(float4(float3(value303, value304, value305), 1.0), g_emitterModel).y;
                    }

                    float sum157 = value345 + value346.y;

                    g_particles.Store3(value349.x, uint3(asuint(sum156.x), asuint(sum157), asuint(sum156.y)));
                    g_particles.Store3(value349.z, asuint(sum151));
                    g_particles.Store(value349.y, (value347 << 20)
                        | (uint(min(float(value347) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                    uint index8 = 0u;

                    [loop]
                    while (index8 < g_behaviourFieldsCount)
                    {
                        uint value351 = uint(g_behaviourFields[index8].w);
                        bool condition13 = value351 == g_fieldOffsets[1].z;
                        uint value352 = (condition12 && condition13 ? value350 : index7) * 0x2c9277b5u + 0xac564b05u;
                        uint value353 = (value352 ^ value352 >> (value352 >> 28u) + 4u) * 0x108ef2d9u;
                        float particleCurvesX9 = asfloat(((value353 ^ value353 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                        if (g_useEmissionFieldsCurve)
                        {
                            particleCurvesX9 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                                float3(particleCurvesX9 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index8].z),
                                0.0).x;
                        }

                        g_particles.Store(value348 + value351,
                            asuint((condition13 ? particleCurvesX8 : 1.0)
                            * lerp(g_behaviourFields[index8].x, g_behaviourFields[index8].y, particleCurvesX9)));

                        uint value354 = index7 * 0x2c9277b5u + 0xac564b05u;
                        uint value355 = (value354 ^ value354 >> (value354 >> 28u) + 4u) * 0x108ef2d9u;

                        index8 += 1u;
                        index7 = value355 ^ value355 >> 22u;
                    }

                    if (LocalSpaceParticles)
                    {
                        g_particles.Store(value348 + g_fieldOffsets[2].y, g_emitterId);
                    }

                    if (g_fieldOffsets[0].w != 0u)
                    {
                        uint2 value357 = (index7 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                        uint2 value356 = index7 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                        uint value358 = value357.x * value357.y + value356.x;
                        uint value359 = value357.y * value358 + value357.x;
                        uint value360 = value358 * value359 + value357.y;
                        uint value361 = value359 >> 16u ^ value359;
                        uint value362 = value360 >> 16u ^ value360;
                        uint value363 = value361 * value362 + (value358 >> 16u ^ value358);
                        uint value364 = value362 * value363 + value361;
                        uint value365 = value363 >> 9u;
                        uint value366 = value364 >> 9u;
                        uint value367 = value363 * value364 + value362 >> 9u;
                        float3 value368 = g_randomAxis
                            ? float3(asfloat(value365 + 0x3f800000u) - 1.0, asfloat(value366 + 0x3f800000u) - 1.0,
                            asfloat(value367 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                        uint value369 = (value356.y ^ value356.y >> (value356.y >> 28u) + 4u) * 0x108ef2d9u;
                        float2 value370 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                            : g_rotationParams1.xy * 0.017453292;
                        uint value371 = (value369 ^ value369 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                        uint value372 = (value371 ^ value371 >> (value371 >> 28u) + 4u) * 0x108ef2d9u;
                        float sum158 = asfloat(((value372 ^ value372 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                        float blended10 = lerp(g_fromAngleModifier, g_toAngleModifier, sum158);
                        uint3 value373 = f32tof16(dot(value368, value368) < 1e-07 ? 0.5 : normalize(value368) * 0.5
                            + 0.5);
                        uint2 value374 = value373.xy << uint2(17u, 6u);

                        g_particles.Store2(value348 + g_fieldOffsets[0].w,
                            uint2(((value374.y & 0x1ffc00u & 0x1fffffu) | (value374.x & 0xffe00000u))
                            + (value373.z >> 5u & 1023u),
                            asuint(g_randomAngle ? blended10 : lerp(value370.x, value370.y, sum158))));
                    }

                    float4 value375;

                    if (condition8)
                    {
                        g_particles.Store3(value348 + g_fieldOffsets[2].z, asuint(value222));

                        float product110 = float(asuint(value221) >> 24u) * g_colorModifier.x;
                        float2 product111 = float2(asuint(value221) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                        value375 = g_injectAlbedoColor
                            ? float4(product110 * 0.003921569, product111 * 0.003921569, float(asuint(value221) & 255u)
                            * g_colorModifier.w * 0.003921569) : g_colorModifier;
                    }
                    else
                    {
                        value375 = g_colorModifier;
                    }

                    if (g_fieldOffsets[3].y != 0u)
                    {
                        g_particles.Store3(value348 + g_fieldOffsets[3].y,
                            uint3(asuint(sum156.x), asuint(sum157), asuint(sum156.y)));
                    }

                    if (g_useEmitterGradient)
                    {
                        value375 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                            float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                    }

                    if (g_fieldOffsets[2].w != 0u)
                    {
                        uint4 value376 = uint4(value375 * 255.0);

                        g_particles.Store(value348 + g_fieldOffsets[2].w, (value376.w & 255u)
                            | (((value376.x << 24) | ((((value376.y & 255u) << 16) | 0u) & 0xffffffu))
                            + (((value376.z & 255u) << 8) | 0u) & 0xffffff00u));
                    }

                    if (g_fieldOffsets[3].z != 0u)
                    {
                        uint3 value377 = f32tof16(normalize(sum151) * 0.5 + 0.5);
                        uint2 value378 = value377.xy << uint2(17u, 6u);

                        g_particles.Store(value348 + g_fieldOffsets[3].z,
                            ((value378.y & 0x1ffc00u & 0x1fffffu) | (value378.x & 0xffe00000u))
                            + (value377.z >> 5u & 1023u));
                    }
                }
            }
            else
            {
                float2 transformed5 = mul(float4(float3(value303, value304, value305), 1.0), g_emitterModel).xz;
                float3 value383 = g_continuousPosition ? (asfloat((value337 >> 9u) + 0x3f800000u) - 1.0)
                    * g_emitterDeltaPosition.xyz : 0.0;
                float2 sum163 = transformed5 + value383.xz;
                uint value384 = uint(min(blended8, 100.0) * 40.95);
                uint previous9;

                g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous9);
                g_aliveList[previous9] = deadListValue1;

                uint value385 = deadListValue1 * g_particleStride;
                uint3 value386 = value385 + g_fieldOffsets[0].xyz;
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
                uint value387 = g_syncVelocityAndSize ? value300 : value337;
                float value382;

                if (StickToTerrain)
                {
                    float2 sum159 = min(max(transformed5, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw)
                        - g_atlasDescHM.bound.xy;
                    float2 value379 = min(1.0 / g_atlasDescHM.grid.zw - 1.0,
                        max(floor(sum159 * g_atlasDescHM.grid.xy), 0.0));
                    float2 sum160 = sum159 * g_atlasDescHM.grid.xy - value379;
                    float4 atlasIndirectHMSample3 = tex2Dlod(atlasIndirectHMSampler,
                        float4((value379 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
                    float value380 = floor(atlasIndirectHMSample3.x * g_atlasDescHM.grid.z);
                    float value381 = floor(atlasIndirectHMSample3.x - value380 / g_atlasDescHM.grid.z);
                    float product112 = (value381 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.x;
                    float product113 = (value380 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5)
                        * g_atlasDescHM.tex.y;
                    float sum161 = (value381 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
                    float sum162 = (value380 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;

                    value382 = tex2Dlod(atlasTilesHMSampler,
                        float4(float2(lerp(product112, (sum161 - 0.5) * g_atlasDescHM.tex.x, sum160.x),
                        lerp(product113, (sum162 - 0.5) * g_atlasDescHM.tex.y, sum160.y)), 0.0, 0.0)).x
                        + g_terrainOffset;
                }
                else
                {
                    value382 = mul(float4(float3(value303, value304, value305), 1.0), g_emitterModel).y;
                }

                float sum164 = value382 + value383.y;

                g_particles.Store3(value386.x, uint3(asuint(sum163.x), asuint(sum164), asuint(sum163.y)));
                g_particles.Store3(value386.z, asuint(sum151));
                g_particles.Store(value386.y, (value384 << 20)
                    | (uint(min(float(value384) * 0.024420027, 100.0) * 10485.75) & 0xfffffu));

                uint index9 = 0u;

                [loop]
                while (index9 < g_behaviourFieldsCount)
                {
                    uint value388 = uint(g_behaviourFields[index9].w);
                    bool condition15 = value388 == g_fieldOffsets[1].z;
                    uint value389 = (condition14 && condition15 ? value387 : index6) * 0x2c9277b5u + 0xac564b05u;
                    uint value390 = (value389 ^ value389 >> (value389 >> 28u) + 4u) * 0x108ef2d9u;
                    float particleCurvesX11 = asfloat(((value390 ^ value390 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                    if (g_useEmissionFieldsCurve)
                    {
                        particleCurvesX11 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                            float3(particleCurvesX11 * 0.984375 + 0.0078125, 0.5, g_behaviourFields[index9].z), 0.0).x;
                    }

                    g_particles.Store(value385 + value388,
                        asuint((condition15 ? particleCurvesX10 : 1.0)
                        * lerp(g_behaviourFields[index9].x, g_behaviourFields[index9].y, particleCurvesX11)));

                    uint value391 = index6 * 0x2c9277b5u + 0xac564b05u;
                    uint value392 = (value391 ^ value391 >> (value391 >> 28u) + 4u) * 0x108ef2d9u;

                    index9 += 1u;
                    index6 = value392 ^ value392 >> 22u;
                }

                if (LocalSpaceParticles)
                {
                    g_particles.Store(value385 + g_fieldOffsets[2].y, g_emitterId);
                }

                if (g_fieldOffsets[0].w != 0u)
                {
                    uint2 value394 = (index6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                    uint2 value393 = index6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                    uint value395 = value394.x * value394.y + value393.x;
                    uint value396 = value394.y * value395 + value394.x;
                    uint value397 = value395 * value396 + value394.y;
                    uint value398 = value396 >> 16u ^ value396;
                    uint value399 = value397 >> 16u ^ value397;
                    uint value400 = value398 * value399 + (value395 >> 16u ^ value395);
                    uint value401 = value399 * value400 + value398;
                    uint value402 = value400 >> 9u;
                    uint value403 = value401 >> 9u;
                    uint value404 = value400 * value401 + value399 >> 9u;
                    float3 value405 = g_randomAxis
                        ? float3(asfloat(value402 + 0x3f800000u) - 1.0, asfloat(value403 + 0x3f800000u) - 1.0,
                        asfloat(value404 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
                    uint value406 = (value393.y ^ value393.y >> (value393.y >> 28u) + 4u) * 0x108ef2d9u;
                    float2 value407 = g_overrideRotation != 0u ? float2(g_fromAngleModifier, g_toAngleModifier)
                        : g_rotationParams1.xy * 0.017453292;
                    uint value408 = (value406 ^ value406 >> 22u) * 0x2c9277b5u + 0xac564b05u;
                    uint value409 = (value408 ^ value408 >> (value408 >> 28u) + 4u) * 0x108ef2d9u;
                    float sum165 = asfloat(((value409 ^ value409 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                    float blended11 = lerp(g_fromAngleModifier, g_toAngleModifier, sum165);
                    uint3 value410 = f32tof16(dot(value405, value405) < 1e-07 ? 0.5 : normalize(value405) * 0.5 + 0.5);
                    uint2 value411 = value410.xy << uint2(17u, 6u);

                    g_particles.Store2(value385 + g_fieldOffsets[0].w,
                        uint2(((value411.y & 0x1ffc00u & 0x1fffffu) | (value411.x & 0xffe00000u))
                        + (value410.z >> 5u & 1023u),
                        asuint(g_randomAngle ? blended11 : lerp(value407.x, value407.y, sum165))));
                }

                float4 value412;

                if (condition8)
                {
                    g_particles.Store3(value385 + g_fieldOffsets[2].z, asuint(value222));

                    float product114 = float(asuint(value221) >> 24u) * g_colorModifier.x;
                    float2 product115 = float2(asuint(value221) >> uint2(16u, 8u) & 255u) * g_colorModifier.yz;

                    value412 = g_injectAlbedoColor
                        ? float4(product114 * 0.003921569, product115 * 0.003921569, float(asuint(value221) & 255u)
                        * g_colorModifier.w * 0.003921569) : g_colorModifier;
                }
                else
                {
                    value412 = g_colorModifier;
                }

                if (g_fieldOffsets[3].y != 0u)
                {
                    g_particles.Store3(value385 + g_fieldOffsets[3].y,
                        uint3(asuint(sum163.x), asuint(sum164), asuint(sum163.y)));
                }

                if (g_useEmitterGradient)
                {
                    value412 *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
                        float3(g_normalizedEmitterAge, 0.5, g_emitterGradient), 0.0);
                }

                if (g_fieldOffsets[2].w != 0u)
                {
                    uint4 value413 = uint4(value412 * 255.0);

                    g_particles.Store(value385 + g_fieldOffsets[2].w, (value413.w & 255u)
                        | (((value413.x << 24) | ((((value413.y & 255u) << 16) | 0u) & 0xffffffu))
                        + (((value413.z & 255u) << 8) | 0u) & 0xffffff00u));
                }

                if (g_fieldOffsets[3].z != 0u)
                {
                    uint3 value414 = f32tof16(normalize(sum151) * 0.5 + 0.5);
                    uint2 value415 = value414.xy << uint2(17u, 6u);

                    g_particles.Store(value385 + g_fieldOffsets[3].z,
                        ((value415.y & 0x1ffc00u & 0x1fffffu) | (value415.x & 0xffe00000u))
                        + (value414.z >> 5u & 1023u));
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_allowTinySpawn, g_stickToTerrain);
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_allowTinySpawn, g_localSpaceParticles, g_stickToTerrain);
    }
}

