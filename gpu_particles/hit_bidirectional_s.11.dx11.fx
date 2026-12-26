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
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_meshSamplesStatic;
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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID, uniform uint AllowTinySpawn, uniform bool StickToTerrain)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;
    uint4 r18 = 0u;
    uint4 r19 = 0u;
    uint4 r20 = 0u;
    uint4 r21 = 0u;
    float4 fxo_cb_0[70];
    fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_cb_0[1] = float4(g_afAtlasTexture0DRRParams.x, g_afAtlasTexture0DRRParams.y, g_afAtlasTexture0DRRParams.z, g_afAtlasTexture0DRRParams.w);
    fxo_cb_0[2] = float4(g_afAtlasTexture1DRRParams.x, g_afAtlasTexture1DRRParams.y, g_afAtlasTexture1DRRParams.z, g_afAtlasTexture1DRRParams.w);
    fxo_cb_0[3] = float4(g_afAtlasTexture2DRRParams.x, g_afAtlasTexture2DRRParams.y, g_afAtlasTexture2DRRParams.z, g_afAtlasTexture2DRRParams.w);
    fxo_cb_0[4] = float4(g_afAtlasTexture3DRRParams.x, g_afAtlasTexture3DRRParams.y, g_afAtlasTexture3DRRParams.z, g_afAtlasTexture3DRRParams.w);
    fxo_cb_0[5] = float4(g_afAtlasTexturePrevFrame0DRRParams.x, g_afAtlasTexturePrevFrame0DRRParams.y, g_afAtlasTexturePrevFrame0DRRParams.z, g_afAtlasTexturePrevFrame0DRRParams.w);
    fxo_cb_0[6] = float4(g_afAtlasTexturePrevFrame1DRRParams.x, g_afAtlasTexturePrevFrame1DRRParams.y, g_afAtlasTexturePrevFrame1DRRParams.z, g_afAtlasTexturePrevFrame1DRRParams.w);
    fxo_cb_0[7] = float4(g_afAtlasTexturePrevFrame2DRRParams.x, g_afAtlasTexturePrevFrame2DRRParams.y, g_afAtlasTexturePrevFrame2DRRParams.z, g_afAtlasTexturePrevFrame2DRRParams.w);
    fxo_cb_0[8] = float4(g_afAtlasTexturePrevFrame3DRRParams.x, g_afAtlasTexturePrevFrame3DRRParams.y, g_afAtlasTexturePrevFrame3DRRParams.z, g_afAtlasTexturePrevFrame3DRRParams.w);
    fxo_cb_0[9] = float4(g_vtHeightMapFrustum0IndirectionTexMat[0][0], g_vtHeightMapFrustum0IndirectionTexMat[0][1], g_vtHeightMapFrustum0IndirectionTexMat[0][2], g_vtHeightMapFrustum0IndirectionTexMat[0][3]);
    fxo_cb_0[10] = float4(g_vtHeightMapFrustum0IndirectionTexMat[1][0], g_vtHeightMapFrustum0IndirectionTexMat[1][1], g_vtHeightMapFrustum0IndirectionTexMat[1][2], g_vtHeightMapFrustum0IndirectionTexMat[1][3]);
    fxo_cb_0[11] = float4(g_vtHeightMapFrustum0IndirectionTexMat[2][0], g_vtHeightMapFrustum0IndirectionTexMat[2][1], g_vtHeightMapFrustum0IndirectionTexMat[2][2], g_vtHeightMapFrustum0IndirectionTexMat[2][3]);
    fxo_cb_0[12] = float4(g_vtHeightMapFrustum0IndirectionTexMat[3][0], g_vtHeightMapFrustum0IndirectionTexMat[3][1], g_vtHeightMapFrustum0IndirectionTexMat[3][2], g_vtHeightMapFrustum0IndirectionTexMat[3][3]);
    fxo_cb_0[13] = float4(g_vtHeightMapFrustum0Params.x, g_vtHeightMapFrustum0Params.y, g_vtHeightMapFrustum0Params.z, g_vtHeightMapFrustum0Params.w);
    fxo_cb_0[14] = float4(g_vtHeightMapAtlas0Params.x, g_vtHeightMapAtlas0Params.y, g_vtHeightMapAtlas0Params.z, g_vtHeightMapAtlas0Params.w);
    fxo_cb_0[15] = float4(g_vtDisplacementFadeParams.x, g_vtDisplacementFadeParams.y, g_vtDisplacementFadeParams.z, g_vtDisplacementFadeParams.w);
    fxo_cb_0[16] = float4(g_vtHeightMapFrustum0IndirectionTextureDRRParams.x, g_vtHeightMapFrustum0IndirectionTextureDRRParams.y, g_vtHeightMapFrustum0IndirectionTextureDRRParams.z, g_vtHeightMapFrustum0IndirectionTextureDRRParams.w);
    fxo_cb_0[17] = float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w);
    fxo_cb_0[18] = float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u));
    fxo_cb_0[19] = float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve);
    fxo_cb_0[20] = float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f);
    fxo_cb_0[21] = float4(g_behaviourFields[0].x, g_behaviourFields[0].y, g_behaviourFields[0].z, g_behaviourFields[0].w);
    fxo_cb_0[22] = float4(g_behaviourFields[1].x, g_behaviourFields[1].y, g_behaviourFields[1].z, g_behaviourFields[1].w);
    fxo_cb_0[23] = float4(g_behaviourFields[2].x, g_behaviourFields[2].y, g_behaviourFields[2].z, g_behaviourFields[2].w);
    fxo_cb_0[24] = float4(g_behaviourFields[3].x, g_behaviourFields[3].y, g_behaviourFields[3].z, g_behaviourFields[3].w);
    fxo_cb_0[25] = float4(g_behaviourFields[4].x, g_behaviourFields[4].y, g_behaviourFields[4].z, g_behaviourFields[4].w);
    fxo_cb_0[26] = float4(g_behaviourFields[5].x, g_behaviourFields[5].y, g_behaviourFields[5].z, g_behaviourFields[5].w);
    fxo_cb_0[27] = float4(g_behaviourFields[6].x, g_behaviourFields[6].y, g_behaviourFields[6].z, g_behaviourFields[6].w);
    fxo_cb_0[28] = float4(g_behaviourFields[7].x, g_behaviourFields[7].y, g_behaviourFields[7].z, g_behaviourFields[7].w);
    fxo_cb_0[29] = float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation));
    fxo_cb_0[30] = float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier);
    fxo_cb_0[31] = float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier);
    fxo_cb_0[32] = float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y);
    fxo_cb_0[33] = float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w);
    fxo_cb_0[34] = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
    fxo_cb_0[35] = float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]);
    fxo_cb_0[36] = float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]);
    fxo_cb_0[37] = float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]);
    fxo_cb_0[38] = float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]);
    fxo_cb_0[39] = float4(g_inertiaTransform.x, g_inertiaTransform.y, g_inertiaTransform.z, g_inertiaTransform.w);
    fxo_cb_0[40] = float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w);
    fxo_cb_0[41] = float4(asfloat(g_emitterId), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[42] = float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w);
    fxo_cb_0[43] = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
    fxo_cb_0[44] = float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_cb_0[45] = float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w);
    fxo_cb_0[46] = float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w);
    fxo_cb_0[47] = float4(g_randomizeEpicenterPos.x, g_randomizeEpicenterPos.y, g_randomizeEpicenterPos.z, 0.0f);
    fxo_cb_0[48] = float4(g_randomizeEpicenterDir.x, g_randomizeEpicenterDir.y, g_randomizeEpicenterDir.z, 0.0f);
    fxo_cb_0[49] = float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w);
    fxo_cb_0[50] = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
    fxo_cb_0[51] = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
    fxo_cb_0[52] = float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset);
    fxo_cb_0[53] = float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u));
    fxo_cb_0[54] = float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u));
    fxo_cb_0[55] = float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f);
    fxo_cb_0[56] = float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w);
    fxo_cb_0[57] = float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w);
    fxo_cb_0[58] = float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w);
    fxo_cb_0[59] = float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f);
    fxo_cb_0[60] = float4(g_commonParams.x, g_commonParams.y, g_commonParams.z, g_commonParams.w);
    fxo_cb_0[61] = float4(asfloat((g_hitDirectionType) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[62] = float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w);
    fxo_cb_0[63] = float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w);
    fxo_cb_0[64] = float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w);
    fxo_cb_0[65] = float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w);
    fxo_cb_0[66] = float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w);
    fxo_cb_0[67] = float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w);
    fxo_cb_0[68] = float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w);
    fxo_cb_0[69] = float4(asfloat((g_positioningMode) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);
    if (AllowTinySpawn == 0) {

        uint4 fxo_tmp_ssa_s1 = (((uint4(dispatchThreadID, 0u).xxxx * (63u).xxxx) + asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).yyyy)));
        r0.x = asuint(((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    }
    else {

        uint4 fxo_tmp_ssa_s666 = asuint((asfloat(((asuint(uint4(groupThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).zzzz)))) ? 0xffffffffu : 0u)));
        r0.x = fxo_tmp_ssa_s666.x;
        if (asuint((r0.xxxx).x) != 0u) {
            return;
        }
        uint4 fxo_tmp_ssa_s1 = (((uint4(dispatchThreadID, 0u).xxxx * (63u).xxxx) + asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).yyyy)));
        r0.x = asuint(((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    }
    r0.y = (r0.xxxx >> ((28u).xxxx & 31u)).y;
    r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
    r0.y = (r0.xxxx >> (r0.yyyy & 31u)).y;
    uint4 fxo_tmp_expr_s2 = (asuint(r0.xxxx) ^ asuint(r0.yyyy));
    r0.x = (uint4(fxo_tmp_expr_s2.x, fxo_tmp_expr_s2.x, fxo_tmp_expr_s2.x, fxo_tmp_expr_s2.x) * asuint((5.638329e-29f).xxxx)).x;
    r0.y = (r0.xxxx >> ((22u).xxxx & 31u)).y;
    uint4 fxo_tmp_ssa_s3 = (asuint(r0.xxxx) ^ asuint(r0.yyyy));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
    r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s4 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s5 = asuint((fxo_tmp_precise_s4));
    uint fxo_tmp_expr_s6 = asuint(fxo_tmp_ssa_s5).x;
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).xxxx < asfloat(uint4(fxo_tmp_expr_s6, fxo_tmp_expr_s6, fxo_tmp_expr_s6, fxo_tmp_expr_s6)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s7.x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s8 = ((uint4)((asuint((8u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint fxo_atomic_previous_195;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_195);
            r0.x = fxo_tmp_ssa_s8.x;
            r1.x = (fxo_atomic_previous_195.xxxx).x;
        }
        else {
            uint fxo_atomic_previous_209;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_209);
            r0.x = fxo_tmp_ssa_s8.x;
            r1.x = (fxo_atomic_previous_209.xxxx).x;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint fxo_atomic_previous_177;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_177);
            r0.x = fxo_tmp_ssa_s8.x;
            r1.x = (fxo_atomic_previous_177.xxxx).x;
        }
        else {
            uint fxo_atomic_previous_191;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_191);
            r0.x = fxo_tmp_ssa_s8.x;
            r1.x = (fxo_atomic_previous_191.xxxx).x;
        }
    }
    r0.y = asuint((asfloat(((asint(r1.xxxx) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).zzzz)) < asuint(r1.xxxx))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s10 = (asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)) | asuint(uint4(r0.y, r0.y, r0.y, r0.y)));
    r0.y = fxo_tmp_ssa_s10.y;
    r0.z = fxo_tmp_ssa_s9.z;
    if (asuint((r0.yyyy).x) != 0u) {
        g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x);
        return;
    }
    r0.y = (asint((r1.xxxx + (4294967295u).xxxx))).y;
    uint4 fxo_tmp_ssa_s11 = asuint((asfloat(g_deadList[asuint(r0.yyyy).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s12 = (((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).yyyy) * uint4(747796405u, 7313u, 7313u, 7313u)) + uint4(2891336453u, 2048u, 2049u, 2050u)));
    r0.y = fxo_tmp_ssa_s11.y;
    r1.xyzw = fxo_tmp_ssa_s12.xyzw;
    r0.z = (r1.xxxx >> ((28u).xxxx & 31u)).z;
    r0.z = (asint((r0.zzzz + (4u).xxxx))).z;
    r0.z = (r1.xxxx >> (r0.zzzz & 31u)).z;
    uint4 fxo_tmp_expr_s13 = (asuint(r1.xxxx) ^ asuint(r0.zzzz));
    r0.z = (uint4(fxo_tmp_expr_s13.z, fxo_tmp_expr_s13.z, fxo_tmp_expr_s13.z, fxo_tmp_expr_s13.z) * asuint((5.638329e-29f).xxxx)).z;
    r0.w = (r0.zzzz >> ((22u).xxxx & 31u)).w;
    uint4 fxo_expr_3 = (asuint(r0.zzzz) ^ asuint(r0.wwww));
    uint4 fxo_expr_4 = uint4(fxo_expr_3.z, fxo_expr_3.z, fxo_expr_3.z, fxo_expr_3.z);
    uint4 fxo_tmp_expr_s16 = uint4(r0.y, r0.y, r0.y, r0.y);
    uint4 fxo_expr_6 = (fxo_expr_4 + fxo_tmp_expr_s16);
    r0.z = asuint(((uint4(asint(fxo_expr_6).z, asint(fxo_expr_6).z, asint(fxo_expr_6).z, asint(fxo_expr_6).z) * (747796405u).xxxx) + (2891336453u).xxxx)).z;
    r0.w = (r0.zzzz >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r0.zzzz >> (r0.wwww & 31u)).w;
    uint4 fxo_expr_7 = (asuint(r0.zzzz) ^ asuint(r0.wwww));
    r0.z = (uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) * asuint((5.638329e-29f).xxxx)).z;
    r0.w = (r0.zzzz >> ((22u).xxxx & 31u)).w;
    r2.x = (asuint(r0.zzzz) ^ asuint(r0.wwww)).x;
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz)).x) != 0u) {
        r0.z = asuint((asfloat(g_meshSamplesCounterStatic.Load4(asuint((0u).xxxx).x)).xxxx)).z;
        r0.z = ((uint4)(min(asuint(r0.zzzz), asuint(asuint(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).xxxx))))).z;
        r0.w = asuint((float4(r2.xxxx))).w;
        r1.x = asuint((asfloat(uint4(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy)))).x;
        r1.x = asuint((float4(r1.xxxx))).x;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s391 = mad(asfloat(r1.xxxx), (10024.0f).xxxx, asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s392 = asuint((fxo_tmp_precise_s391));
            r0.w = fxo_tmp_ssa_s392.w;
        }
        else {
            precise float4 fxo_tmp_precise_s667 = mad(asfloat(r1.xxxx), (10024.0f).xxxx, asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s668 = asuint((fxo_tmp_precise_s667));
            r0.w = fxo_tmp_ssa_s668.w;
        }
        r0.w = asuint((asfloat(uint4(asfloat(r0.wwww))))).w;
        r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
        r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
        r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
        r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s393 = (asfloat(r0.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));
            r0.w = fxo_tmp_ssa_s394.w;
        }
        else {
            precise float4 fxo_tmp_precise_s669 = (asfloat(r0.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s670 = asuint((fxo_tmp_precise_s669));
            r0.w = fxo_tmp_ssa_s670.w;
        }
        r0.z = asuint((float4(r0.zzzz))).z;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s395 = (asfloat(r0.zzzz) * asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));
            r0.z = fxo_tmp_ssa_s396.z;
        }
        else {
            precise float4 fxo_tmp_precise_s671 = (asfloat(r0.zzzz) * asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s672 = asuint((fxo_tmp_precise_s671));
            r0.z = fxo_tmp_ssa_s672.z;
        }
        r0.z = asuint((asfloat(uint4(asfloat(r0.zzzz))))).z;
        r3.xyz = asuint((asfloat(uint4(g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r0.z = asuint((asfloat(uint4(g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
        r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
        r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
        r2.x = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).x;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s397 = (asfloat(r3.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s398 = asuint((fxo_tmp_precise_s397));
            r4.xyz = fxo_tmp_ssa_s398.xyz;
            precise float4 fxo_tmp_precise_s399 = mad(asfloat(r3.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xyxz, asfloat(r4.xyxz));
            uint4 fxo_tmp_ssa_s400 = asuint((fxo_tmp_precise_s399));
            r3.xyw = fxo_tmp_ssa_s400.xyw;
            precise float4 fxo_tmp_precise_s401 = mad(asfloat(r3.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xyzx, asfloat(r3.xywx));
            uint4 fxo_tmp_ssa_s402 = asuint((fxo_tmp_precise_s401));
            r3.xyz = fxo_tmp_ssa_s402.xyz;
            precise float4 fxo_tmp_precise_s403 = (asfloat(r3.xyzx) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s404 = asuint((fxo_tmp_precise_s403));
            r3.xyz = fxo_tmp_ssa_s404.xyz;
        }
        else {
            precise float4 fxo_tmp_precise_s673 = (asfloat(r3.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s674 = asuint((fxo_tmp_precise_s673));
            r4.xyz = fxo_tmp_ssa_s674.xyz;
            precise float4 fxo_tmp_precise_s675 = mad(asfloat(r3.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xyxz, asfloat(r4.xyxz));
            uint4 fxo_tmp_ssa_s676 = asuint((fxo_tmp_precise_s675));
            r3.xyw = fxo_tmp_ssa_s676.xyw;
            precise float4 fxo_tmp_precise_s677 = mad(asfloat(r3.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xyzx, asfloat(r3.xywx));
            uint4 fxo_tmp_ssa_s678 = asuint((fxo_tmp_precise_s677));
            r3.xyz = fxo_tmp_ssa_s678.xyz;
            precise float4 fxo_tmp_precise_s679 = (asfloat(r3.xyzx) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s680 = asuint((fxo_tmp_precise_s679));
            r3.xyz = fxo_tmp_ssa_s680.xyz;
        }
    }
    else {
        r3.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r0.z = asuint(((0.0f).xxxx)).z;
    }
    int4 fxo_expr_8 = (r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_9 = (fxo_expr_8 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_10 = (r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_11 = (fxo_expr_10 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_12 = (fxo_expr_9.yyyy * fxo_expr_9.zzzz);
    int4 fxo_expr_13 = (fxo_expr_12 + fxo_expr_9.xxxx);
    int4 fxo_expr_14 = (fxo_expr_9.yyyy * fxo_expr_9.zzzz);
    int4 fxo_expr_15 = (fxo_expr_14 + fxo_expr_9.xxxx);
    uint4 fxo_expr_16 = uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x);
    int4 fxo_expr_17 = (fxo_expr_11.zzzz * fxo_expr_16);
    int4 fxo_expr_18 = (fxo_expr_17 + fxo_expr_11.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_701_0 = (((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * uint4(fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s26 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s26).xyzw;
            r4.x = asuint(((fxo_expr_9.yyyy * fxo_expr_9.zzzz) + fxo_expr_9.xxxx)).x;
            r4.y = asuint(((fxo_expr_11.zzzz * uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x)) + fxo_expr_11.yyyy)).y;
            r4.z = fxo_ssa_701_0.z;
        }
        else {
            uint4 fxo_ssa_715_0 = (((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * uint4(fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s26 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s26).xyzw;
            r4.x = asuint(((fxo_expr_9.yyyy * fxo_expr_9.zzzz) + fxo_expr_9.xxxx)).x;
            r4.y = asuint(((fxo_expr_11.zzzz * uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x)) + fxo_expr_11.yyyy)).y;
            r4.z = fxo_ssa_715_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_683_0 = (((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * uint4(fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s26 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s26).xyzw;
            r4.x = asuint(((fxo_expr_9.yyyy * fxo_expr_9.zzzz) + fxo_expr_9.xxxx)).x;
            r4.y = asuint(((fxo_expr_11.zzzz * uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x)) + fxo_expr_11.yyyy)).y;
            r4.z = fxo_ssa_683_0.z;
        }
        else {
            uint4 fxo_ssa_697_0 = (((uint4(fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x, fxo_expr_15.x) * uint4(fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s26 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s26).xyzw;
            r4.x = asuint(((fxo_expr_9.yyyy * fxo_expr_9.zzzz) + fxo_expr_9.xxxx)).x;
            r4.y = asuint(((fxo_expr_11.zzzz * uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x)) + fxo_expr_11.yyyy)).y;
            r4.z = fxo_ssa_697_0.z;
        }
    }
    r1.xyz = (r4.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
    uint4 fxo_tmp_expr_s27 = asuint(r1.xyzx);
    uint4 fxo_tmp_expr_s28 = asuint(r4.xyzx);
    uint4 fxo_tmp_expr_s29 = (fxo_tmp_expr_s27 ^ fxo_tmp_expr_s28);
    uint4 fxo_tmp_ssa_s30 = (((uint4(fxo_tmp_expr_s29.y, fxo_tmp_expr_s29.y, fxo_tmp_expr_s29.y, fxo_tmp_expr_s29.y) * uint4(fxo_tmp_expr_s29.z, fxo_tmp_expr_s29.z, fxo_tmp_expr_s29.z, fxo_tmp_expr_s29.z)) + uint4(fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.x, fxo_tmp_expr_s29.x)));
    uint4 fxo_expr_22 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_736_0 = (((uint4(fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z) * uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)) + uint4(fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y)));
            uint4 fxo_expr_23 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_745_0 = (((uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x) * uint4(fxo_ssa_736_0.y, fxo_ssa_736_0.y, fxo_ssa_736_0.y, fxo_ssa_736_0.y)) + uint4(fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z)));
            uint4 fxo_tmp_ssa_s34 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s34.xyz;
            r4.x = fxo_tmp_ssa_s30.x;
            r4.y = fxo_ssa_736_0.y;
            r4.z = fxo_ssa_745_0.z;
        }
        else {
            uint4 fxo_ssa_750_0 = (((uint4(fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z) * uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)) + uint4(fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y)));
            uint4 fxo_expr_23 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_759_0 = (((uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x) * uint4(fxo_ssa_750_0.y, fxo_ssa_750_0.y, fxo_ssa_750_0.y, fxo_ssa_750_0.y)) + uint4(fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z)));
            uint4 fxo_tmp_ssa_s34 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s34.xyz;
            r4.x = fxo_tmp_ssa_s30.x;
            r4.y = fxo_ssa_750_0.y;
            r4.z = fxo_ssa_759_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_718_0 = (((uint4(fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z) * uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)) + uint4(fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y)));
            uint4 fxo_expr_23 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_727_0 = (((uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x) * uint4(fxo_ssa_718_0.y, fxo_ssa_718_0.y, fxo_ssa_718_0.y, fxo_ssa_718_0.y)) + uint4(fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z)));
            uint4 fxo_tmp_ssa_s34 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s34.xyz;
            r4.x = fxo_tmp_ssa_s30.x;
            r4.y = fxo_ssa_718_0.y;
            r4.z = fxo_ssa_727_0.z;
        }
        else {
            uint4 fxo_ssa_732_0 = (((uint4(fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z, fxo_expr_22.z) * uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)) + uint4(fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y, fxo_expr_22.y)));
            uint4 fxo_expr_23 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_741_0 = (((uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x) * uint4(fxo_ssa_732_0.y, fxo_ssa_732_0.y, fxo_ssa_732_0.y, fxo_ssa_732_0.y)) + uint4(fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z, fxo_expr_23.z)));
            uint4 fxo_tmp_ssa_s34 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s34.xyz;
            r4.x = fxo_tmp_ssa_s30.x;
            r4.y = fxo_ssa_732_0.y;
            r4.z = fxo_ssa_741_0.z;
        }
    }
    r1.xyz = (r4.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
    r1.xyz = (asint((r1.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
    precise float4 fxo_tmp_precise_s35 = (asfloat(r1.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    precise float4 fxo_tmp_precise_s37 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).x, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).z, asuint(fxo_tmp_ssa_s36).x)) * abs(float4(g_randomizeEpicenterPos.x, g_randomizeEpicenterPos.y, g_randomizeEpicenterPos.z, 0.0f).xyzx));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));
    r1.xyz = asuint(fxo_tmp_ssa_s38).xyz;
    r0.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r1.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s39 = (asuint(r1.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s39.w, fxo_tmp_expr_s39.w, fxo_tmp_expr_s39.w, fxo_tmp_expr_s39.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    r4.x = (asuint(r0.wwww) ^ asuint(r1.wwww)).x;
    r4.yz = (asint((r4.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_25 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
    int4 fxo_expr_26 = (fxo_expr_25 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_868_0 = (((uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z) * uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w)) + uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_877_0 = (((uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w) * uint4(fxo_ssa_868_0.x, fxo_ssa_868_0.x, fxo_ssa_868_0.x, fxo_ssa_868_0.x)) + uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z)));
            int4 fxo_expr_29 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_30 = (fxo_expr_29 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_886_0 = (((uint4(fxo_ssa_868_0.x, fxo_ssa_868_0.x, fxo_ssa_868_0.x, fxo_ssa_868_0.x) * uint4(fxo_ssa_877_0.y, fxo_ssa_877_0.y, fxo_ssa_877_0.y, fxo_ssa_877_0.y)) + uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w)));
            uint4 fxo_tmp_ssa_s45 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s45).yzw;
            r5.x = fxo_ssa_868_0.x;
            r5.y = fxo_ssa_877_0.y;
            r5.z = fxo_ssa_886_0.z;
        }
        else {
            uint4 fxo_ssa_882_0 = (((uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z) * uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w)) + uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_891_0 = (((uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w) * uint4(fxo_ssa_882_0.x, fxo_ssa_882_0.x, fxo_ssa_882_0.x, fxo_ssa_882_0.x)) + uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z)));
            int4 fxo_expr_29 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_30 = (fxo_expr_29 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_900_0 = (((uint4(fxo_ssa_882_0.x, fxo_ssa_882_0.x, fxo_ssa_882_0.x, fxo_ssa_882_0.x) * uint4(fxo_ssa_891_0.y, fxo_ssa_891_0.y, fxo_ssa_891_0.y, fxo_ssa_891_0.y)) + uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w)));
            uint4 fxo_tmp_ssa_s45 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s45).yzw;
            r5.x = fxo_ssa_882_0.x;
            r5.y = fxo_ssa_891_0.y;
            r5.z = fxo_ssa_900_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_850_0 = (((uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z) * uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w)) + uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_859_0 = (((uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w) * uint4(fxo_ssa_850_0.x, fxo_ssa_850_0.x, fxo_ssa_850_0.x, fxo_ssa_850_0.x)) + uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z)));
            int4 fxo_expr_29 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_30 = (fxo_expr_29 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_868_0 = (((uint4(fxo_ssa_850_0.x, fxo_ssa_850_0.x, fxo_ssa_850_0.x, fxo_ssa_850_0.x) * uint4(fxo_ssa_859_0.y, fxo_ssa_859_0.y, fxo_ssa_859_0.y, fxo_ssa_859_0.y)) + uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w)));
            uint4 fxo_tmp_ssa_s45 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s45).yzw;
            r5.x = fxo_ssa_850_0.x;
            r5.y = fxo_ssa_859_0.y;
            r5.z = fxo_ssa_868_0.z;
        }
        else {
            uint4 fxo_ssa_864_0 = (((uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z) * uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w)) + uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_873_0 = (((uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w) * uint4(fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x)) + uint4(fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z, fxo_expr_28.z)));
            int4 fxo_expr_29 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_30 = (fxo_expr_29 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_882_0 = (((uint4(fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x) * uint4(fxo_ssa_873_0.y, fxo_ssa_873_0.y, fxo_ssa_873_0.y, fxo_ssa_873_0.y)) + uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w)));
            uint4 fxo_tmp_ssa_s45 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s45).yzw;
            r5.x = fxo_ssa_864_0.x;
            r5.y = fxo_ssa_873_0.y;
            r5.z = fxo_ssa_882_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
    uint4 fxo_expr_31 = asuint(r4.yyzw);
    uint4 fxo_tmp_expr_s47 = asuint(r5.xxyz);
    uint4 fxo_expr_33 = (fxo_expr_31 ^ fxo_tmp_expr_s47);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_912_0 = (((uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z) * uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)) + uint4(fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y)));
            uint4 fxo_expr_34 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_921_0 = (((uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w) * uint4(fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x)) + uint4(fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z)));
            uint4 fxo_expr_35 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_930_0 = (((uint4(fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x) * uint4(fxo_ssa_921_0.y, fxo_ssa_921_0.y, fxo_ssa_921_0.y, fxo_ssa_921_0.y)) + uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w)));
            uint4 fxo_tmp_ssa_s53 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s53.yzw;
            r5.x = fxo_ssa_912_0.x;
            r5.y = fxo_ssa_921_0.y;
            r5.z = fxo_ssa_930_0.z;
        }
        else {
            uint4 fxo_ssa_926_0 = (((uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z) * uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)) + uint4(fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y)));
            uint4 fxo_expr_34 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_935_0 = (((uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w) * uint4(fxo_ssa_926_0.x, fxo_ssa_926_0.x, fxo_ssa_926_0.x, fxo_ssa_926_0.x)) + uint4(fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z)));
            uint4 fxo_expr_35 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_944_0 = (((uint4(fxo_ssa_926_0.x, fxo_ssa_926_0.x, fxo_ssa_926_0.x, fxo_ssa_926_0.x) * uint4(fxo_ssa_935_0.y, fxo_ssa_935_0.y, fxo_ssa_935_0.y, fxo_ssa_935_0.y)) + uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w)));
            uint4 fxo_tmp_ssa_s53 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s53.yzw;
            r5.x = fxo_ssa_926_0.x;
            r5.y = fxo_ssa_935_0.y;
            r5.z = fxo_ssa_944_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_894_0 = (((uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z) * uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)) + uint4(fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y)));
            uint4 fxo_expr_34 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_903_0 = (((uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w) * uint4(fxo_ssa_894_0.x, fxo_ssa_894_0.x, fxo_ssa_894_0.x, fxo_ssa_894_0.x)) + uint4(fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z)));
            uint4 fxo_expr_35 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_912_0 = (((uint4(fxo_ssa_894_0.x, fxo_ssa_894_0.x, fxo_ssa_894_0.x, fxo_ssa_894_0.x) * uint4(fxo_ssa_903_0.y, fxo_ssa_903_0.y, fxo_ssa_903_0.y, fxo_ssa_903_0.y)) + uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w)));
            uint4 fxo_tmp_ssa_s53 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s53.yzw;
            r5.x = fxo_ssa_894_0.x;
            r5.y = fxo_ssa_903_0.y;
            r5.z = fxo_ssa_912_0.z;
        }
        else {
            uint4 fxo_ssa_908_0 = (((uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z) * uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)) + uint4(fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y, fxo_expr_33.y)));
            uint4 fxo_expr_34 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_917_0 = (((uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w) * uint4(fxo_ssa_908_0.x, fxo_ssa_908_0.x, fxo_ssa_908_0.x, fxo_ssa_908_0.x)) + uint4(fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z, fxo_expr_34.z)));
            uint4 fxo_expr_35 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_926_0 = (((uint4(fxo_ssa_908_0.x, fxo_ssa_908_0.x, fxo_ssa_908_0.x, fxo_ssa_908_0.x) * uint4(fxo_ssa_917_0.y, fxo_ssa_917_0.y, fxo_ssa_917_0.y, fxo_ssa_917_0.y)) + uint4(fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w, fxo_expr_35.w)));
            uint4 fxo_tmp_ssa_s53 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s53.yzw;
            r5.x = fxo_ssa_908_0.x;
            r5.y = fxo_ssa_917_0.y;
            r5.z = fxo_ssa_926_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
    r4.yzw = (asint((r4.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_959 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_959_0 = asuint((fxo_precise_959));
            uint4 fxo_expr_36 = asuint(fxo_ssa_959_0);
            uint4 fxo_expr_37 = uint4(fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w, fxo_expr_36.y);
            bool4 fxo_expr_38 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_37));
            float4 fxo_expr_39 = asfloat((fxo_expr_38) ? 0xffffffffu : 0u);
            uint4 fxo_expr_40 = uint4(fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w);
            bool4 fxo_expr_41 = (asfloat(fxo_expr_40) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_989_0 = (asint(((0u - uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).y, asuint(fxo_expr_39).z)) + uint4(asuint(fxo_expr_42).y, asuint(fxo_expr_42).y, asuint(fxo_expr_42).z, asuint(fxo_expr_42).w))));
            uint4 fxo_ssa_997_0 = asuint((float4(asint(uint4(fxo_ssa_989_0.y, fxo_ssa_989_0.y, fxo_ssa_989_0.z, fxo_ssa_989_0.w)))));
            precise float4 fxo_precise_1002 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_997_0.y, fxo_ssa_997_0.z, fxo_ssa_997_0.w, fxo_ssa_997_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_1002_0 = asuint((fxo_precise_1002));
            r1.xyz = asuint(fxo_ssa_1002_0).xyz;
            r4.yzw = fxo_ssa_997_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_959_0).y, asuint(fxo_ssa_959_0).z, asuint(fxo_ssa_959_0).w, asuint(fxo_ssa_959_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
        else {
            precise float4 fxo_precise_973 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_973_0 = asuint((fxo_precise_973));
            uint4 fxo_expr_36 = asuint(fxo_ssa_973_0);
            uint4 fxo_expr_37 = uint4(fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w, fxo_expr_36.y);
            bool4 fxo_expr_38 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_37));
            float4 fxo_expr_39 = asfloat((fxo_expr_38) ? 0xffffffffu : 0u);
            uint4 fxo_expr_40 = uint4(fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w);
            bool4 fxo_expr_41 = (asfloat(fxo_expr_40) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_1003_0 = (asint(((0u - uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).y, asuint(fxo_expr_39).z)) + uint4(asuint(fxo_expr_42).y, asuint(fxo_expr_42).y, asuint(fxo_expr_42).z, asuint(fxo_expr_42).w))));
            uint4 fxo_ssa_1011_0 = asuint((float4(asint(uint4(fxo_ssa_1003_0.y, fxo_ssa_1003_0.y, fxo_ssa_1003_0.z, fxo_ssa_1003_0.w)))));
            precise float4 fxo_precise_1016 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_1011_0.y, fxo_ssa_1011_0.z, fxo_ssa_1011_0.w, fxo_ssa_1011_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_1016_0 = asuint((fxo_precise_1016));
            r1.xyz = asuint(fxo_ssa_1016_0).xyz;
            r4.yzw = fxo_ssa_1011_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_973_0).y, asuint(fxo_ssa_973_0).z, asuint(fxo_ssa_973_0).w, asuint(fxo_ssa_973_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_941 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_941_0 = asuint((fxo_precise_941));
            uint4 fxo_expr_36 = asuint(fxo_ssa_941_0);
            uint4 fxo_expr_37 = uint4(fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w, fxo_expr_36.y);
            bool4 fxo_expr_38 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_37));
            float4 fxo_expr_39 = asfloat((fxo_expr_38) ? 0xffffffffu : 0u);
            uint4 fxo_expr_40 = uint4(fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w);
            bool4 fxo_expr_41 = (asfloat(fxo_expr_40) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_971_0 = (asint(((0u - uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).y, asuint(fxo_expr_39).z)) + uint4(asuint(fxo_expr_42).y, asuint(fxo_expr_42).y, asuint(fxo_expr_42).z, asuint(fxo_expr_42).w))));
            uint4 fxo_ssa_979_0 = asuint((float4(asint(uint4(fxo_ssa_971_0.y, fxo_ssa_971_0.y, fxo_ssa_971_0.z, fxo_ssa_971_0.w)))));
            precise float4 fxo_precise_984 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_979_0.y, fxo_ssa_979_0.z, fxo_ssa_979_0.w, fxo_ssa_979_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_984_0 = asuint((fxo_precise_984));
            r1.xyz = asuint(fxo_ssa_984_0).xyz;
            r4.yzw = fxo_ssa_979_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).z, asuint(fxo_ssa_941_0).w, asuint(fxo_ssa_941_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
        else {
            precise float4 fxo_precise_955 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_955_0 = asuint((fxo_precise_955));
            uint4 fxo_expr_36 = asuint(fxo_ssa_955_0);
            uint4 fxo_expr_37 = uint4(fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w, fxo_expr_36.y);
            bool4 fxo_expr_38 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_37));
            float4 fxo_expr_39 = asfloat((fxo_expr_38) ? 0xffffffffu : 0u);
            uint4 fxo_expr_40 = uint4(fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.w);
            bool4 fxo_expr_41 = (asfloat(fxo_expr_40) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_985_0 = (asint(((0u - uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).y, asuint(fxo_expr_39).z)) + uint4(asuint(fxo_expr_42).y, asuint(fxo_expr_42).y, asuint(fxo_expr_42).z, asuint(fxo_expr_42).w))));
            uint4 fxo_ssa_993_0 = asuint((float4(asint(uint4(fxo_ssa_985_0.y, fxo_ssa_985_0.y, fxo_ssa_985_0.z, fxo_ssa_985_0.w)))));
            precise float4 fxo_precise_998 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_993_0.y, fxo_ssa_993_0.z, fxo_ssa_993_0.w, fxo_ssa_993_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_998_0 = asuint((fxo_precise_998));
            r1.xyz = asuint(fxo_ssa_998_0).xyz;
            r4.yzw = fxo_ssa_993_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_955_0).y, asuint(fxo_ssa_955_0).z, asuint(fxo_ssa_955_0).w, asuint(fxo_ssa_955_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
    }
    r2.yz = (asint((r2.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_43 = (r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_44 = (fxo_expr_43 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_45 = (r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_46 = (fxo_expr_45 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_47 = (fxo_expr_44.yyyy * fxo_expr_44.zzzz);
    int4 fxo_expr_48 = (fxo_expr_47 + fxo_expr_44.xxxx);
    int4 fxo_expr_49 = (fxo_expr_44.yyyy * fxo_expr_44.zzzz);
    int4 fxo_expr_50 = (fxo_expr_49 + fxo_expr_44.xxxx);
    uint4 fxo_expr_51 = uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x);
    int4 fxo_expr_52 = (fxo_expr_46.zzzz * fxo_expr_51);
    int4 fxo_expr_53 = (fxo_expr_52 + fxo_expr_46.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1055_0 = (((uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) * uint4(fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s75 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s75).xyzw;
            r5.x = asuint(((fxo_expr_44.yyyy * fxo_expr_44.zzzz) + fxo_expr_44.xxxx)).x;
            r5.y = asuint(((fxo_expr_46.zzzz * uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)) + fxo_expr_46.yyyy)).y;
            r5.z = fxo_ssa_1055_0.z;
        }
        else {
            uint4 fxo_ssa_1069_0 = (((uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) * uint4(fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s75 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s75).xyzw;
            r5.x = asuint(((fxo_expr_44.yyyy * fxo_expr_44.zzzz) + fxo_expr_44.xxxx)).x;
            r5.y = asuint(((fxo_expr_46.zzzz * uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)) + fxo_expr_46.yyyy)).y;
            r5.z = fxo_ssa_1069_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1037_0 = (((uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) * uint4(fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s75 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s75).xyzw;
            r5.x = asuint(((fxo_expr_44.yyyy * fxo_expr_44.zzzz) + fxo_expr_44.xxxx)).x;
            r5.y = asuint(((fxo_expr_46.zzzz * uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)) + fxo_expr_46.yyyy)).y;
            r5.z = fxo_ssa_1037_0.z;
        }
        else {
            uint4 fxo_ssa_1051_0 = (((uint4(fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x, fxo_expr_50.x) * uint4(fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s75 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s75).xyzw;
            r5.x = asuint(((fxo_expr_44.yyyy * fxo_expr_44.zzzz) + fxo_expr_44.xxxx)).x;
            r5.y = asuint(((fxo_expr_46.zzzz * uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)) + fxo_expr_46.yyyy)).y;
            r5.z = fxo_ssa_1051_0.z;
        }
    }
    r2.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
    uint4 fxo_tmp_expr_s76 = asuint(r2.xyzx);
    uint4 fxo_tmp_expr_s77 = asuint(r5.xyzx);
    uint4 fxo_tmp_expr_s78 = (fxo_tmp_expr_s76 ^ fxo_tmp_expr_s77);
    uint4 fxo_tmp_ssa_s79 = (((uint4(fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y, fxo_tmp_expr_s78.y) * uint4(fxo_tmp_expr_s78.z, fxo_tmp_expr_s78.z, fxo_tmp_expr_s78.z, fxo_tmp_expr_s78.z)) + uint4(fxo_tmp_expr_s78.x, fxo_tmp_expr_s78.x, fxo_tmp_expr_s78.x, fxo_tmp_expr_s78.x)));
    uint4 fxo_expr_57 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1090_0 = (((uint4(fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z) * uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) + uint4(fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y)));
            uint4 fxo_expr_58 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_1099_0 = (((uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x) * uint4(fxo_ssa_1090_0.y, fxo_ssa_1090_0.y, fxo_ssa_1090_0.y, fxo_ssa_1090_0.y)) + uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z)));
            uint4 fxo_tmp_ssa_s83 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s83.xyz;
            r5.x = fxo_tmp_ssa_s79.x;
            r5.y = fxo_ssa_1090_0.y;
            r5.z = fxo_ssa_1099_0.z;
        }
        else {
            uint4 fxo_ssa_1104_0 = (((uint4(fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z) * uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) + uint4(fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y)));
            uint4 fxo_expr_58 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_1113_0 = (((uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x) * uint4(fxo_ssa_1104_0.y, fxo_ssa_1104_0.y, fxo_ssa_1104_0.y, fxo_ssa_1104_0.y)) + uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z)));
            uint4 fxo_tmp_ssa_s83 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s83.xyz;
            r5.x = fxo_tmp_ssa_s79.x;
            r5.y = fxo_ssa_1104_0.y;
            r5.z = fxo_ssa_1113_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1072_0 = (((uint4(fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z) * uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) + uint4(fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y)));
            uint4 fxo_expr_58 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_1081_0 = (((uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x) * uint4(fxo_ssa_1072_0.y, fxo_ssa_1072_0.y, fxo_ssa_1072_0.y, fxo_ssa_1072_0.y)) + uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z)));
            uint4 fxo_tmp_ssa_s83 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s83.xyz;
            r5.x = fxo_tmp_ssa_s79.x;
            r5.y = fxo_ssa_1072_0.y;
            r5.z = fxo_ssa_1081_0.z;
        }
        else {
            uint4 fxo_ssa_1086_0 = (((uint4(fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z, fxo_expr_57.z) * uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x)) + uint4(fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y, fxo_expr_57.y)));
            uint4 fxo_expr_58 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_1095_0 = (((uint4(fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x, fxo_tmp_ssa_s79.x) * uint4(fxo_ssa_1086_0.y, fxo_ssa_1086_0.y, fxo_ssa_1086_0.y, fxo_ssa_1086_0.y)) + uint4(fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z, fxo_expr_58.z)));
            uint4 fxo_tmp_ssa_s83 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s83.xyz;
            r5.x = fxo_tmp_ssa_s79.x;
            r5.y = fxo_ssa_1086_0.y;
            r5.z = fxo_ssa_1095_0.z;
        }
    }
    r2.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
    r2.xyz = (asint((r2.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
    precise float4 fxo_tmp_precise_s84 = (asfloat(r2.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
    precise float4 fxo_tmp_precise_s86 = (asfloat(uint4(asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).y, asuint(fxo_tmp_ssa_s85).z, asuint(fxo_tmp_ssa_s85).x)) * abs(float4(g_randomizeEpicenterDir.x, g_randomizeEpicenterDir.y, g_randomizeEpicenterDir.z, 0.0f).xyzx));
    uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
    r2.xyz = asuint(fxo_tmp_ssa_s87).xyz;
    r0.w = (r2.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r2.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s88 = (asuint(r2.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s88.w, fxo_tmp_expr_s88.w, fxo_tmp_expr_s88.w, fxo_tmp_expr_s88.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    r5.x = (asuint(r0.wwww) ^ asuint(r1.wwww)).x;
    r5.yz = (asint((r5.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_60 = (r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_61 = (fxo_expr_60 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_62 = (r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_63 = (fxo_expr_62 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_64 = (fxo_expr_61.yyyy * fxo_expr_61.zzzz);
    int4 fxo_expr_65 = (fxo_expr_64 + fxo_expr_61.xxxx);
    int4 fxo_expr_66 = (fxo_expr_61.yyyy * fxo_expr_61.zzzz);
    int4 fxo_expr_67 = (fxo_expr_66 + fxo_expr_61.xxxx);
    uint4 fxo_expr_68 = uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x);
    int4 fxo_expr_69 = (fxo_expr_63.zzzz * fxo_expr_68);
    int4 fxo_expr_70 = (fxo_expr_69 + fxo_expr_63.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1240_0 = (((uint4(fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x) * uint4(fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s97 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s97).xyzw;
            r6.x = asuint(((fxo_expr_61.yyyy * fxo_expr_61.zzzz) + fxo_expr_61.xxxx)).x;
            r6.y = asuint(((fxo_expr_63.zzzz * uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) + fxo_expr_63.yyyy)).y;
            r6.z = fxo_ssa_1240_0.z;
        }
        else {
            uint4 fxo_ssa_1254_0 = (((uint4(fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x) * uint4(fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s97 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s97).xyzw;
            r6.x = asuint(((fxo_expr_61.yyyy * fxo_expr_61.zzzz) + fxo_expr_61.xxxx)).x;
            r6.y = asuint(((fxo_expr_63.zzzz * uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) + fxo_expr_63.yyyy)).y;
            r6.z = fxo_ssa_1254_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1222_0 = (((uint4(fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x) * uint4(fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s97 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s97).xyzw;
            r6.x = asuint(((fxo_expr_61.yyyy * fxo_expr_61.zzzz) + fxo_expr_61.xxxx)).x;
            r6.y = asuint(((fxo_expr_63.zzzz * uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) + fxo_expr_63.yyyy)).y;
            r6.z = fxo_ssa_1222_0.z;
        }
        else {
            uint4 fxo_ssa_1236_0 = (((uint4(fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x, fxo_expr_67.x) * uint4(fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y, fxo_expr_70.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s97 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s97).xyzw;
            r6.x = asuint(((fxo_expr_61.yyyy * fxo_expr_61.zzzz) + fxo_expr_61.xxxx)).x;
            r6.y = asuint(((fxo_expr_63.zzzz * uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x)) + fxo_expr_63.yyyy)).y;
            r6.z = fxo_ssa_1236_0.z;
        }
    }
    r4.yzw = (r6.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
    uint4 fxo_expr_71 = asuint(r4.yyzw);
    uint4 fxo_tmp_expr_s98 = asuint(r6.xxyz);
    uint4 fxo_expr_73 = (fxo_expr_71 ^ fxo_tmp_expr_s98);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1266_0 = (((uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z) * uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)) + uint4(fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y)));
            uint4 fxo_expr_74 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1275_0 = (((uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w) * uint4(fxo_ssa_1266_0.x, fxo_ssa_1266_0.x, fxo_ssa_1266_0.x, fxo_ssa_1266_0.x)) + uint4(fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z)));
            uint4 fxo_expr_75 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1284_0 = (((uint4(fxo_ssa_1266_0.x, fxo_ssa_1266_0.x, fxo_ssa_1266_0.x, fxo_ssa_1266_0.x) * uint4(fxo_ssa_1275_0.y, fxo_ssa_1275_0.y, fxo_ssa_1275_0.y, fxo_ssa_1275_0.y)) + uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w)));
            uint4 fxo_tmp_ssa_s104 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s104.yzw;
            r5.x = fxo_ssa_1266_0.x;
            r5.y = fxo_ssa_1275_0.y;
            r5.z = fxo_ssa_1284_0.z;
        }
        else {
            uint4 fxo_ssa_1280_0 = (((uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z) * uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)) + uint4(fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y)));
            uint4 fxo_expr_74 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1289_0 = (((uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w) * uint4(fxo_ssa_1280_0.x, fxo_ssa_1280_0.x, fxo_ssa_1280_0.x, fxo_ssa_1280_0.x)) + uint4(fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z)));
            uint4 fxo_expr_75 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1298_0 = (((uint4(fxo_ssa_1280_0.x, fxo_ssa_1280_0.x, fxo_ssa_1280_0.x, fxo_ssa_1280_0.x) * uint4(fxo_ssa_1289_0.y, fxo_ssa_1289_0.y, fxo_ssa_1289_0.y, fxo_ssa_1289_0.y)) + uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w)));
            uint4 fxo_tmp_ssa_s104 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s104.yzw;
            r5.x = fxo_ssa_1280_0.x;
            r5.y = fxo_ssa_1289_0.y;
            r5.z = fxo_ssa_1298_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1248_0 = (((uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z) * uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)) + uint4(fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y)));
            uint4 fxo_expr_74 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1257_0 = (((uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w) * uint4(fxo_ssa_1248_0.x, fxo_ssa_1248_0.x, fxo_ssa_1248_0.x, fxo_ssa_1248_0.x)) + uint4(fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z)));
            uint4 fxo_expr_75 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1266_0 = (((uint4(fxo_ssa_1248_0.x, fxo_ssa_1248_0.x, fxo_ssa_1248_0.x, fxo_ssa_1248_0.x) * uint4(fxo_ssa_1257_0.y, fxo_ssa_1257_0.y, fxo_ssa_1257_0.y, fxo_ssa_1257_0.y)) + uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w)));
            uint4 fxo_tmp_ssa_s104 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s104.yzw;
            r5.x = fxo_ssa_1248_0.x;
            r5.y = fxo_ssa_1257_0.y;
            r5.z = fxo_ssa_1266_0.z;
        }
        else {
            uint4 fxo_ssa_1262_0 = (((uint4(fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z, fxo_expr_73.z) * uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)) + uint4(fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y, fxo_expr_73.y)));
            uint4 fxo_expr_74 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1271_0 = (((uint4(fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w, fxo_expr_74.w) * uint4(fxo_ssa_1262_0.x, fxo_ssa_1262_0.x, fxo_ssa_1262_0.x, fxo_ssa_1262_0.x)) + uint4(fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z, fxo_expr_74.z)));
            uint4 fxo_expr_75 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1280_0 = (((uint4(fxo_ssa_1262_0.x, fxo_ssa_1262_0.x, fxo_ssa_1262_0.x, fxo_ssa_1262_0.x) * uint4(fxo_ssa_1271_0.y, fxo_ssa_1271_0.y, fxo_ssa_1271_0.y, fxo_ssa_1271_0.y)) + uint4(fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w, fxo_expr_75.w)));
            uint4 fxo_tmp_ssa_s104 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s104.yzw;
            r5.x = fxo_ssa_1262_0.x;
            r5.y = fxo_ssa_1271_0.y;
            r5.z = fxo_ssa_1280_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
    r4.yzw = (asint((r4.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1313 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1313_0 = asuint((fxo_precise_1313));
            uint4 fxo_ssa_1323_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1313_0).y, asuint(fxo_ssa_1313_0).z, asuint(fxo_ssa_1313_0).w, asuint(fxo_ssa_1313_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1333_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1313_0).y, asuint(fxo_ssa_1313_0).y, asuint(fxo_ssa_1313_0).z, asuint(fxo_ssa_1313_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_76 = uint4(fxo_ssa_1323_0.x, fxo_ssa_1323_0.x, fxo_ssa_1323_0.y, fxo_ssa_1323_0.z);
            uint4 fxo_expr_77 = uint4(fxo_ssa_1333_0.y, fxo_ssa_1333_0.y, fxo_ssa_1333_0.z, fxo_ssa_1333_0.w);
            uint4 fxo_expr_78 = ((0u - fxo_expr_76) + fxo_expr_77);
            uint4 fxo_ssa_1351_0 = asuint((float4(asint(uint4(asint(fxo_expr_78).y, asint(fxo_expr_78).y, asint(fxo_expr_78).z, asint(fxo_expr_78).w)))));
            r4.yzw = fxo_ssa_1351_0.yzw;
            r5.xyz = fxo_ssa_1323_0.xyz;
        }
        else {
            precise float4 fxo_precise_1327 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1327_0 = asuint((fxo_precise_1327));
            uint4 fxo_ssa_1337_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1327_0).y, asuint(fxo_ssa_1327_0).z, asuint(fxo_ssa_1327_0).w, asuint(fxo_ssa_1327_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1347_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1327_0).y, asuint(fxo_ssa_1327_0).y, asuint(fxo_ssa_1327_0).z, asuint(fxo_ssa_1327_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_76 = uint4(fxo_ssa_1337_0.x, fxo_ssa_1337_0.x, fxo_ssa_1337_0.y, fxo_ssa_1337_0.z);
            uint4 fxo_expr_77 = uint4(fxo_ssa_1347_0.y, fxo_ssa_1347_0.y, fxo_ssa_1347_0.z, fxo_ssa_1347_0.w);
            uint4 fxo_expr_78 = ((0u - fxo_expr_76) + fxo_expr_77);
            uint4 fxo_ssa_1365_0 = asuint((float4(asint(uint4(asint(fxo_expr_78).y, asint(fxo_expr_78).y, asint(fxo_expr_78).z, asint(fxo_expr_78).w)))));
            r4.yzw = fxo_ssa_1365_0.yzw;
            r5.xyz = fxo_ssa_1337_0.xyz;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1295 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1295_0 = asuint((fxo_precise_1295));
            uint4 fxo_ssa_1305_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1295_0).y, asuint(fxo_ssa_1295_0).z, asuint(fxo_ssa_1295_0).w, asuint(fxo_ssa_1295_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1315_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1295_0).y, asuint(fxo_ssa_1295_0).y, asuint(fxo_ssa_1295_0).z, asuint(fxo_ssa_1295_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_76 = uint4(fxo_ssa_1305_0.x, fxo_ssa_1305_0.x, fxo_ssa_1305_0.y, fxo_ssa_1305_0.z);
            uint4 fxo_expr_77 = uint4(fxo_ssa_1315_0.y, fxo_ssa_1315_0.y, fxo_ssa_1315_0.z, fxo_ssa_1315_0.w);
            uint4 fxo_expr_78 = ((0u - fxo_expr_76) + fxo_expr_77);
            uint4 fxo_ssa_1333_0 = asuint((float4(asint(uint4(asint(fxo_expr_78).y, asint(fxo_expr_78).y, asint(fxo_expr_78).z, asint(fxo_expr_78).w)))));
            r4.yzw = fxo_ssa_1333_0.yzw;
            r5.xyz = fxo_ssa_1305_0.xyz;
        }
        else {
            precise float4 fxo_precise_1309 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1309_0 = asuint((fxo_precise_1309));
            uint4 fxo_ssa_1319_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1309_0).y, asuint(fxo_ssa_1309_0).z, asuint(fxo_ssa_1309_0).w, asuint(fxo_ssa_1309_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1329_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1309_0).y, asuint(fxo_ssa_1309_0).y, asuint(fxo_ssa_1309_0).z, asuint(fxo_ssa_1309_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_76 = uint4(fxo_ssa_1319_0.x, fxo_ssa_1319_0.x, fxo_ssa_1319_0.y, fxo_ssa_1319_0.z);
            uint4 fxo_expr_77 = uint4(fxo_ssa_1329_0.y, fxo_ssa_1329_0.y, fxo_ssa_1329_0.z, fxo_ssa_1329_0.w);
            uint4 fxo_expr_78 = ((0u - fxo_expr_76) + fxo_expr_77);
            uint4 fxo_ssa_1347_0 = asuint((float4(asint(uint4(asint(fxo_expr_78).y, asint(fxo_expr_78).y, asint(fxo_expr_78).z, asint(fxo_expr_78).w)))));
            r4.yzw = fxo_ssa_1347_0.yzw;
            r5.xyz = fxo_ssa_1319_0.xyz;
        }
    }
    r0.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r5.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s111 = (asuint(r5.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s111.w, fxo_tmp_expr_s111.w, fxo_tmp_expr_s111.w, fxo_tmp_expr_s111.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    precise float4 fxo_tmp_precise_s112 = mad(asfloat(r2.xyzx), asfloat(r4.yzwy), asfloat(r1.xyzx));
    uint4 fxo_tmp_ssa_s113 = asuint((fxo_tmp_precise_s112));
    precise float4 fxo_tmp_precise_s114 = (asfloat(uint4(asuint(fxo_tmp_ssa_s113).x, asuint(fxo_tmp_ssa_s113).y, asuint(fxo_tmp_ssa_s113).z, asuint(fxo_tmp_ssa_s113).x)) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).xyzx);
    uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
    uint4 fxo_tmp_expr_s116 = asuint(fxo_tmp_ssa_s115);
    uint4 fxo_tmp_expr_s117 = uint4(fxo_tmp_expr_s116.x, fxo_tmp_expr_s116.y, fxo_tmp_expr_s116.z, fxo_tmp_expr_s116.x);
    float4 fxo_tmp_expr_s118 = asfloat(fxo_tmp_expr_s117);
    float4 fxo_tmp_expr_s119 = dot(fxo_tmp_expr_s118.xyz, fxo_tmp_expr_s118.xyz).xxxx;
    uint4 fxo_tmp_ssa_s120 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s119).w, asuint(fxo_tmp_expr_s119).w, asuint(fxo_tmp_expr_s119).w, asuint(fxo_tmp_expr_s119).w)))));
    precise float4 fxo_tmp_precise_s121 = (asfloat(uint4(fxo_tmp_ssa_s120.w, fxo_tmp_ssa_s120.w, fxo_tmp_ssa_s120.w, fxo_tmp_ssa_s120.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).y, asuint(fxo_tmp_ssa_s115).z, asuint(fxo_tmp_ssa_s115).x)));
    uint4 fxo_tmp_ssa_s122 = asuint((fxo_tmp_precise_s121));
    uint fxo_tmp_expr_s123 = asuint(fxo_tmp_ssa_s122).y;
    precise float4 fxo_tmp_precise_s124 = mad(asfloat(uint4(fxo_tmp_expr_s123, fxo_tmp_expr_s123, fxo_tmp_expr_s123, fxo_tmp_expr_s123)), float4(0.0f, 2.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s122).x, asuint(fxo_tmp_ssa_s122).y, asuint(fxo_tmp_ssa_s122).z, asuint(fxo_tmp_ssa_s122).x))));
    uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
    float4 fxo_tmp_expr_s126 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
    bool4 fxo_tmp_expr_s127 = (fxo_tmp_expr_s126.xxyx >= float4(0.0f, 0.0f, 0.0f, 0.0f));
    float4 fxo_tmp_expr_s128 = asfloat((fxo_tmp_expr_s127) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s129 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s128).y, asuint(fxo_tmp_expr_s128).y, asuint(fxo_tmp_expr_s128).y, asuint(fxo_tmp_expr_s128).y))) != 0u ? float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f).xxxx : float4(g_commonParams.x, g_commonParams.y, g_commonParams.z, g_commonParams.w).xxxx));
    uint4 fxo_expr_88 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = asuint(((uint4(fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w, fxo_expr_88.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r1.xyz = asuint(fxo_tmp_ssa_s122).xyz;
    r1.w = fxo_tmp_ssa_s129.w;
    r2.xyz = asuint(fxo_tmp_ssa_s125).xyz;
    r4.yz = asuint(asfloat(((float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f).xxyx >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).yz;
    r2.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r2.w = (asint((r2.wwww + (4u).xxxx))).w;
    r2.w = (r0.wwww >> (r2.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s131 = (asuint(r0.wwww) ^ asuint(r2.wwww));
    r0.w = (uint4(fxo_tmp_expr_s131.w, fxo_tmp_expr_s131.w, fxo_tmp_expr_s131.w, fxo_tmp_expr_s131.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s132 = (asuint(r0.wwww) ^ asuint(r2.wwww));
    r0.w = fxo_tmp_ssa_s132.w;
    r2.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
    precise float4 fxo_tmp_precise_s133 = (asfloat(r2.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
    uint fxo_tmp_expr_s135 = asuint(fxo_tmp_ssa_s134).w;
    uint4 fxo_tmp_ssa_s136 = asuint((asuint(float4(asfloat((g_hitDirectionType) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(r1.x, r1.y, r1.z, r1.x)) : float4(0.0f, 1.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_expr_s137 = uint4(fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135);
    bool4 fxo_tmp_expr_s138 = (asfloat(r1.wwww) < asfloat(fxo_tmp_expr_s137));
    float4 fxo_tmp_expr_s139 = asfloat((fxo_tmp_expr_s138) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s140 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s139).w, asuint(fxo_tmp_expr_s139).w, asuint(fxo_tmp_expr_s139).w, asuint(fxo_tmp_expr_s139).w))) != 0u ? asfloat(uint4(r2.x, r2.y, r2.z, r2.x)) : asfloat(uint4(fxo_tmp_ssa_s136.x, fxo_tmp_ssa_s136.y, fxo_tmp_ssa_s136.z, fxo_tmp_ssa_s136.x))));
    uint4 fxo_ssa_11 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s142 = asuint(asfloat(((asfloat(r1.wwww) < asfloat(uint4(fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135, fxo_tmp_expr_s135)))) ? 0xffffffffu : 0u));
    r0.w = asuint(fxo_ssa_11).w;
    r1.xyz = fxo_tmp_ssa_s140.xyz;
    r1.w = fxo_tmp_ssa_s142.w;
    r2.w = asuint(fxo_tmp_ssa_s134).w;
    r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
    r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s143 = (asuint(r0.wwww) ^ asuint(r2.xxxx));
    r0.w = (uint4(fxo_tmp_expr_s143.w, fxo_tmp_expr_s143.w, fxo_tmp_expr_s143.w, fxo_tmp_expr_s143.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s144 = (asuint(r0.wwww) ^ asuint(r2.xxxx));
    r0.w = fxo_tmp_ssa_s144.w;
    r2.x = (r0.wwww >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s145 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
    uint4 fxo_tmp_ssa_s147 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w).xxxx : float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w).xxxx));
    uint fxo_tmp_expr_s148 = asuint(fxo_tmp_ssa_s146).x;
    uint4 fxo_tmp_ssa_s149 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s147.y, fxo_tmp_ssa_s147.y, fxo_tmp_ssa_s147.y, fxo_tmp_ssa_s147.y)) < asfloat(uint4(fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148, fxo_tmp_expr_s148)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s150 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x))) != 0u ? float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).xxyx : float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).zzwz));
    uint4 fxo_tmp_ssa_s151 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x, fxo_tmp_ssa_s149.x))) != 0u ? float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).xxxy : float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).zzzw));
    uint4 fxo_tmp_ssa_s152 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).zwzz : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).zwzz));
    uint4 fxo_tmp_ssa_s153 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(fxo_tmp_ssa_s150.y, fxo_tmp_ssa_s150.y, fxo_tmp_ssa_s150.y, fxo_tmp_ssa_s150.z)) : asfloat(uint4(fxo_tmp_ssa_s151.x, fxo_tmp_ssa_s151.x, fxo_tmp_ssa_s151.x, fxo_tmp_ssa_s151.w))));
    uint4 fxo_tmp_ssa_s154 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).yxyy : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).yxyy));
    bool4 fxo_tmp_expr_s155 = (asfloat(r1.zzzz) >= (0.0f).xxxx);
    float4 fxo_tmp_expr_s156 = asfloat((fxo_tmp_expr_s155) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s157 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s156).w, asuint(fxo_tmp_expr_s156).w, asuint(fxo_tmp_expr_s156).w, asuint(fxo_tmp_expr_s156).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, -1.0f) : float4(0.0f, 0.0f, -1.0f, 1.0f)));
    precise float4 fxo_tmp_precise_s158 = (asfloat(uint4(r1.z, r1.z, r1.z, r1.z)) + asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)));
    uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
    uint fxo_tmp_expr_s160 = asuint(fxo_tmp_ssa_s159).w;
    precise float4 fxo_tmp_precise_s161 = ((-1.0f).xxxx / asfloat(uint4(fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160)));
    uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
    precise float4 fxo_tmp_precise_s163 = (asfloat(uint4(r1.y, r1.y, r1.x, r1.y)) * asfloat(uint4(r1.x, r1.y, r1.x, r1.x)));
    uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
    uint fxo_tmp_expr_s165 = asuint(fxo_tmp_ssa_s162).w;
    precise float4 fxo_tmp_precise_s166 = (asfloat(uint4(fxo_tmp_expr_s165, fxo_tmp_expr_s165, fxo_tmp_expr_s165, fxo_tmp_expr_s165)) * asfloat(uint4(asuint(fxo_tmp_ssa_s164).x, asuint(fxo_tmp_ssa_s164).x, asuint(fxo_tmp_ssa_s164).x, asuint(fxo_tmp_ssa_s164).x)));
    uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
    precise float4 fxo_tmp_precise_s168 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s164).y, asuint(fxo_tmp_ssa_s164).y, asuint(fxo_tmp_ssa_s164).y, asuint(fxo_tmp_ssa_s164).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w)), asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)));
    uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
    precise float4 fxo_tmp_precise_s170 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s164).z, asuint(fxo_tmp_ssa_s164).z, asuint(fxo_tmp_ssa_s164).z, asuint(fxo_tmp_ssa_s164).z)));
    uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
    precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).w, asuint(fxo_tmp_ssa_s171).w, asuint(fxo_tmp_ssa_s171).w, asuint(fxo_tmp_ssa_s171).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w)), (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
    precise float4 fxo_tmp_precise_s174 = (asfloat(uint4(fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s157.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).x)));
    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
    precise float4 fxo_tmp_precise_s176 = (asfloat(uint4(r1.x, r1.x, r1.x, r1.x)) * asfloat(uint4(fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w, fxo_tmp_ssa_s157.w)));
    uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
    uint4 fxo_ssa_14 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    r0.w = asuint(fxo_ssa_14).w;
    r1.w = asuint(fxo_tmp_ssa_s162).w;
    r2.xy = fxo_tmp_ssa_s154.xy;
    r2.zw = fxo_tmp_ssa_s157.zw;
    r3.w = asuint(fxo_tmp_ssa_s171).w;
    r5.xy = fxo_tmp_ssa_s152.xy;
    r5.zw = fxo_tmp_ssa_s153.zw;
    r6.xy = asuint(fxo_tmp_ssa_s164).xy;
    r6.z = asuint(fxo_tmp_ssa_s177).z;
    r7.x = asuint(fxo_tmp_ssa_s167).x;
    r7.z = asuint(fxo_tmp_ssa_s173).z;
    r8.x = asuint(fxo_tmp_ssa_s169).x;
    r8.z = asuint(fxo_tmp_ssa_s175).z;
    r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
    uint4 fxo_expr_100 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = (uint4(fxo_expr_100.w, fxo_expr_100.w, fxo_expr_100.w, fxo_expr_100.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_ssa_15 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = fxo_ssa_15.w;
    r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1899 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1899_0 = asuint((fxo_precise_1899));
            precise float4 fxo_tmp_precise_s181 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            precise float4 fxo_precise_1924 = mad(asfloat(uint4(asuint(fxo_ssa_1899_0).w, asuint(fxo_ssa_1899_0).w, asuint(fxo_ssa_1899_0).w, asuint(fxo_ssa_1899_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1924_0 = asuint((fxo_precise_1924));
            precise float4 fxo_tmp_expr_s185 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s186 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s185.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1933 = (asfloat(uint4(asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w)) * asfloat(uint4(asuint(fxo_ssa_1924_0).y, asuint(fxo_ssa_1924_0).y, asuint(fxo_ssa_1924_0).y, asuint(fxo_ssa_1924_0).y)));
            uint4 fxo_ssa_1933_0 = asuint((fxo_precise_1933));
            uint4 fxo_ssa_16 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_16).w;
            r1.w = asuint(fxo_ssa_1899_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s182).zw;
            r3.w = asuint(fxo_ssa_1933_0).w;
            r4.y = asuint(fxo_ssa_1924_0).y;
        }
        else {
            precise float4 fxo_precise_1913 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1913_0 = asuint((fxo_precise_1913));
            precise float4 fxo_tmp_precise_s181 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            precise float4 fxo_precise_1938 = mad(asfloat(uint4(asuint(fxo_ssa_1913_0).w, asuint(fxo_ssa_1913_0).w, asuint(fxo_ssa_1913_0).w, asuint(fxo_ssa_1913_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1938_0 = asuint((fxo_precise_1938));
            precise float4 fxo_tmp_expr_s185 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s186 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s185.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1947 = (asfloat(uint4(asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w)) * asfloat(uint4(asuint(fxo_ssa_1938_0).y, asuint(fxo_ssa_1938_0).y, asuint(fxo_ssa_1938_0).y, asuint(fxo_ssa_1938_0).y)));
            uint4 fxo_ssa_1947_0 = asuint((fxo_precise_1947));
            uint4 fxo_ssa_16 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_16).w;
            r1.w = asuint(fxo_ssa_1913_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s182).zw;
            r3.w = asuint(fxo_ssa_1947_0).w;
            r4.y = asuint(fxo_ssa_1938_0).y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1881 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1881_0 = asuint((fxo_precise_1881));
            precise float4 fxo_tmp_precise_s181 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            precise float4 fxo_precise_1906 = mad(asfloat(uint4(asuint(fxo_ssa_1881_0).w, asuint(fxo_ssa_1881_0).w, asuint(fxo_ssa_1881_0).w, asuint(fxo_ssa_1881_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1906_0 = asuint((fxo_precise_1906));
            precise float4 fxo_tmp_expr_s185 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s186 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s185.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1915 = (asfloat(uint4(asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w)) * asfloat(uint4(asuint(fxo_ssa_1906_0).y, asuint(fxo_ssa_1906_0).y, asuint(fxo_ssa_1906_0).y, asuint(fxo_ssa_1906_0).y)));
            uint4 fxo_ssa_1915_0 = asuint((fxo_precise_1915));
            uint4 fxo_ssa_16 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_16).w;
            r1.w = asuint(fxo_ssa_1881_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s182).zw;
            r3.w = asuint(fxo_ssa_1915_0).w;
            r4.y = asuint(fxo_ssa_1906_0).y;
        }
        else {
            precise float4 fxo_precise_1895 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1895_0 = asuint((fxo_precise_1895));
            precise float4 fxo_tmp_precise_s181 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s182 = asuint((fxo_tmp_precise_s181));
            precise float4 fxo_precise_1920 = mad(asfloat(uint4(asuint(fxo_ssa_1895_0).w, asuint(fxo_ssa_1895_0).w, asuint(fxo_ssa_1895_0).w, asuint(fxo_ssa_1895_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w, asuint(fxo_tmp_ssa_s182).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1920_0 = asuint((fxo_precise_1920));
            precise float4 fxo_tmp_expr_s185 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s186 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s185.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1929 = (asfloat(uint4(asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w, asuint(fxo_tmp_expr_s186).w)) * asfloat(uint4(asuint(fxo_ssa_1920_0).y, asuint(fxo_ssa_1920_0).y, asuint(fxo_ssa_1920_0).y, asuint(fxo_ssa_1920_0).y)));
            uint4 fxo_ssa_1929_0 = asuint((fxo_precise_1929));
            uint4 fxo_ssa_16 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_16).w;
            r1.w = asuint(fxo_ssa_1895_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s182).zw;
            r3.w = asuint(fxo_ssa_1929_0).w;
            r4.y = asuint(fxo_ssa_1920_0).y;
        }
    }
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_103 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_103.w, fxo_expr_103.w, fxo_expr_103.w, fxo_expr_103.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_expr_104 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = asuint(((uint4(fxo_expr_104.w, fxo_expr_104.w, fxo_expr_104.w, fxo_expr_104.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_105 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_ssa_17 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = fxo_ssa_17.w;
    r4.y = (r0.wwww >> ((9u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2072 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2072_0 = asuint((fxo_precise_2072));
            precise float4 fxo_precise_2079 = (asfloat(uint4(asuint(fxo_ssa_2072_0).y, asuint(fxo_ssa_2072_0).y, asuint(fxo_ssa_2072_0).y, asuint(fxo_ssa_2072_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_2079_0 = asuint((fxo_precise_2079));
            uint4 fxo_ssa_18 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_18).w;
            r4.y = asuint(fxo_ssa_2079_0).y;
        }
        else {
            precise float4 fxo_precise_2086 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2086_0 = asuint((fxo_precise_2086));
            precise float4 fxo_precise_2093 = (asfloat(uint4(asuint(fxo_ssa_2086_0).y, asuint(fxo_ssa_2086_0).y, asuint(fxo_ssa_2086_0).y, asuint(fxo_ssa_2086_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_2093_0 = asuint((fxo_precise_2093));
            uint4 fxo_ssa_18 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_18).w;
            r4.y = asuint(fxo_ssa_2093_0).y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2054 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2054_0 = asuint((fxo_precise_2054));
            precise float4 fxo_precise_2061 = (asfloat(uint4(asuint(fxo_ssa_2054_0).y, asuint(fxo_ssa_2054_0).y, asuint(fxo_ssa_2054_0).y, asuint(fxo_ssa_2054_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_2061_0 = asuint((fxo_precise_2061));
            uint4 fxo_ssa_18 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_18).w;
            r4.y = asuint(fxo_ssa_2061_0).y;
        }
        else {
            precise float4 fxo_precise_2068 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2068_0 = asuint((fxo_precise_2068));
            precise float4 fxo_precise_2075 = (asfloat(uint4(asuint(fxo_ssa_2068_0).y, asuint(fxo_ssa_2068_0).y, asuint(fxo_ssa_2068_0).y, asuint(fxo_ssa_2068_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_2075_0 = asuint((fxo_precise_2075));
            uint4 fxo_ssa_18 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_18).w;
            r4.y = asuint(fxo_ssa_2075_0).y;
        }
    }
    r4.z = (r0.wwww >> ((28u).xxxx & 31u)).z;
    r4.z = (asint((r4.zzzz + (4u).xxxx))).z;
    r4.z = (r0.wwww >> (r4.zzzz & 31u)).z;
    uint4 fxo_tmp_expr_s195 = (asuint(r0.wwww) ^ asuint(r4.zzzz));
    r0.w = (uint4(fxo_tmp_expr_s195.w, fxo_tmp_expr_s195.w, fxo_tmp_expr_s195.w, fxo_tmp_expr_s195.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.z = (r0.wwww >> ((22u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s196 = (asuint(r0.wwww) ^ asuint(r4.zzzz));
    r0.w = fxo_tmp_ssa_s196.w;
    r4.z = (r0.wwww >> ((9u).xxxx & 31u)).z;
    r4.z = (asint((r4.zzzz + (1065353216u).xxxx))).z;
    precise float4 fxo_tmp_precise_s197 = (asfloat(r4.zzzz) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
    uint4 fxo_tmp_ssa_s199 = asuint((max(asfloat(uint4(asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).z, asuint(fxo_tmp_ssa_s198).z)), (0.001f).xxxx)));
    uint4 fxo_tmp_ssa_s200 = asuint((sqrt(asfloat(uint4(fxo_tmp_ssa_s199.z, fxo_tmp_ssa_s199.z, fxo_tmp_ssa_s199.z, fxo_tmp_ssa_s199.z)))));
    precise float4 fxo_tmp_precise_s201 = (asfloat(r3.wwww) * asfloat(uint4(fxo_tmp_ssa_s200.z, fxo_tmp_ssa_s200.z, fxo_tmp_ssa_s200.z, fxo_tmp_ssa_s200.z)));
    uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
    precise float4 fxo_tmp_precise_s203 = (asfloat(uint4(asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w)) * asfloat(uint4(asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x)));
    uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
    precise float4 fxo_tmp_precise_s205 = (asfloat(uint4(asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w, asuint(fxo_tmp_ssa_s202).w)) * asfloat(uint4(asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x)));
    uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
    uint4 fxo_ssa_20 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s207 = asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y)))));
    r0.w = asuint(fxo_ssa_20).w;
    r3.w = asuint(fxo_tmp_ssa_s202).w;
    r4.z = fxo_tmp_ssa_s200.z;
    r9.x = fxo_tmp_ssa_s207.x;
    r10.x = asuint(fxo_tmp_ssa_s204).x;
    r10.z = asuint(fxo_tmp_ssa_s206).z;
    r3.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r3.w = (asint((r3.wwww + (4u).xxxx))).w;
    r3.w = (r0.wwww >> (r3.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s208 = (asuint(r0.wwww) ^ asuint(r3.wwww));
    r0.w = (uint4(fxo_tmp_expr_s208.w, fxo_tmp_expr_s208.w, fxo_tmp_expr_s208.w, fxo_tmp_expr_s208.w) * asuint((5.638329e-29f).xxxx)).w;
    r3.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s209 = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx))));
    precise float4 fxo_tmp_precise_s210 = mad(abs(asfloat(r2.zzzz)), asfloat(r1.wwww), asfloat(uint4(fxo_tmp_ssa_s209.w, fxo_tmp_ssa_s209.w, fxo_tmp_ssa_s209.w, fxo_tmp_ssa_s209.w)));
    uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
    uint4 fxo_tmp_ssa_s212 = (asuint(r0.wwww) ^ asuint(r3.wwww));
    r0.w = fxo_tmp_ssa_s212.w;
    r3.w = fxo_tmp_ssa_s209.w;
    r10.y = asuint(fxo_tmp_ssa_s211).y;
    r7.w = r1.xxxx.w;
    r9.x = asuint(dot(asfloat(r10.xzyx).xyz, asfloat(r7.xzwx).xyz).xxxx).x;
    r8.y = r1.yyyy.y;
    precise float4 fxo_tmp_precise_s213 = (asfloat(r1.yzyy) * float4(-1.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s214 = asuint((fxo_tmp_precise_s213));
    precise float4 fxo_tmp_precise_s215 = (asfloat(uint4(r9.x, asuint(dot(asfloat(r10.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx).y, asuint(dot(asfloat(r10.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s214).x, asuint(fxo_tmp_ssa_s214).y, r6.z, asuint(fxo_tmp_ssa_s214).x)).xyz).xxxx).z, r9.x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s216 = asuint((fxo_tmp_precise_s215));
    uint4 fxo_ssa_23 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s217 = asuint(dot(asfloat(r10.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s214).x, asuint(fxo_tmp_ssa_s214).y, r6.z, asuint(fxo_tmp_ssa_s214).x)).xyz).xxxx);
    r0.w = asuint(fxo_ssa_23).w;
    r1.xyz = asuint(fxo_tmp_ssa_s216).xyz;
    r6.xy = asuint(fxo_tmp_ssa_s214).xy;
    r9.y = asuint(dot(asfloat(r10.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx).y;
    r9.z = fxo_tmp_ssa_s217.z;
    r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
    uint4 fxo_expr_108 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = (uint4(fxo_expr_108.w, fxo_expr_108.w, fxo_expr_108.w, fxo_expr_108.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_ssa_25 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = fxo_ssa_25.w;
    r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2404 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2404_0 = asuint((fxo_precise_2404));
            uint4 fxo_ssa_26 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_26).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2404_0).w, asuint(fxo_ssa_2404_0).w, asuint(fxo_ssa_2404_0).w, asuint(fxo_ssa_2404_0).w)))) ? 0xffffffffu : 0u)).w;
        }
        else {
            precise float4 fxo_precise_2418 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2418_0 = asuint((fxo_precise_2418));
            uint4 fxo_ssa_26 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_26).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2418_0).w, asuint(fxo_ssa_2418_0).w, asuint(fxo_ssa_2418_0).w, asuint(fxo_ssa_2418_0).w)))) ? 0xffffffffu : 0u)).w;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2386 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2386_0 = asuint((fxo_precise_2386));
            uint4 fxo_ssa_26 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_26).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2386_0).w, asuint(fxo_ssa_2386_0).w, asuint(fxo_ssa_2386_0).w, asuint(fxo_ssa_2386_0).w)))) ? 0xffffffffu : 0u)).w;
        }
        else {
            precise float4 fxo_precise_2400 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2400_0 = asuint((fxo_precise_2400));
            uint4 fxo_ssa_26 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_26).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2400_0).w, asuint(fxo_ssa_2400_0).w, asuint(fxo_ssa_2400_0).w, asuint(fxo_ssa_2400_0).w)))) ? 0xffffffffu : 0u)).w;
        }
    }
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_109 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_109.w, fxo_expr_109.w, fxo_expr_109.w, fxo_expr_109.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_ssa_27 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = fxo_ssa_27.w;
    r4.y = (r0.wwww >> ((9u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2491 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2491_0 = asuint((fxo_precise_2491));
            uint4 fxo_ssa_2498_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2491_0).y, asuint(fxo_ssa_2491_0).y, asuint(fxo_ssa_2491_0).y, asuint(fxo_ssa_2491_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2505_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2498_0.y, fxo_ssa_2498_0.y, fxo_ssa_2498_0.y, fxo_ssa_2498_0.y)))));
            r4.y = fxo_ssa_2505_0.y;
        }
        else {
            precise float4 fxo_precise_2505 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2505_0 = asuint((fxo_precise_2505));
            uint4 fxo_ssa_2512_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2505_0).y, asuint(fxo_ssa_2505_0).y, asuint(fxo_ssa_2505_0).y, asuint(fxo_ssa_2505_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2519_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2512_0.y, fxo_ssa_2512_0.y, fxo_ssa_2512_0.y, fxo_ssa_2512_0.y)))));
            r4.y = fxo_ssa_2519_0.y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2473 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2473_0 = asuint((fxo_precise_2473));
            uint4 fxo_ssa_2480_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2473_0).y, asuint(fxo_ssa_2473_0).y, asuint(fxo_ssa_2473_0).y, asuint(fxo_ssa_2473_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2487_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2480_0.y, fxo_ssa_2480_0.y, fxo_ssa_2480_0.y, fxo_ssa_2480_0.y)))));
            r4.y = fxo_ssa_2487_0.y;
        }
        else {
            precise float4 fxo_precise_2487 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2487_0 = asuint((fxo_precise_2487));
            uint4 fxo_ssa_2494_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2487_0).y, asuint(fxo_ssa_2487_0).y, asuint(fxo_ssa_2487_0).y, asuint(fxo_ssa_2487_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2501_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2494_0.y, fxo_ssa_2494_0.y, fxo_ssa_2494_0.y, fxo_ssa_2494_0.y)))));
            r4.y = fxo_ssa_2501_0.y;
        }
    }
    r4.z = ((r1.wwww & r4.yyyy)).z;
    precise float4 fxo_tmp_precise_s220 = (abs(asfloat(r2.zzzz)) * asfloat(r4.zzzz));
    uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
    precise float4 fxo_tmp_precise_s222 = (asfloat(uint4(asuint(fxo_tmp_ssa_s221).z, asuint(fxo_tmp_ssa_s221).z, asuint(fxo_tmp_ssa_s221).z, asuint(fxo_tmp_ssa_s221).z)) / abs(asfloat(r2.zzzz)));
    uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
    precise float4 fxo_tmp_precise_s224 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s223).x, asuint(fxo_tmp_ssa_s223).x, asuint(fxo_tmp_ssa_s223).x, asuint(fxo_tmp_ssa_s223).x)), asfloat(r2.wwww), asfloat(uint4(r5.z, r5.z, r5.z, r5.z)));
    uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
    precise float4 fxo_tmp_precise_s226 = (asfloat(uint4(r4.y, r4.y, r4.y, r4.y)) * asfloat(uint4(r5.w, r5.w, r5.w, r5.w)));
    uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
    uint4 fxo_tmp_ssa_s228 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s225).w, asuint(fxo_tmp_ssa_s225).w, asuint(fxo_tmp_ssa_s225).w, asuint(fxo_tmp_ssa_s225).w)) : asfloat(uint4(asuint(fxo_tmp_ssa_s227).x, asuint(fxo_tmp_ssa_s227).x, asuint(fxo_tmp_ssa_s227).x, asuint(fxo_tmp_ssa_s227).x))));
    uint4 fxo_tmp_ssa_s229 = asuint((asuint(asfloat(r1.wwww)) != 0u ? (0.0f).xxxx : (-1.0f).xxxx));
    r1.w = fxo_tmp_ssa_s228.w;
    r2.w = asuint(((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r4.z = asuint(fxo_tmp_ssa_s221).z;
    r4.w = fxo_tmp_ssa_s229.w;
    r5.x = asuint(fxo_tmp_ssa_s227).x;
    r5.x = (r2.wwww >> ((28u).xxxx & 31u)).x;
    r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
    r5.x = (r2.wwww >> (r5.xxxx & 31u)).x;
    uint4 fxo_expr_110 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    r2.w = (uint4(fxo_expr_110.w, fxo_expr_110.w, fxo_expr_110.w, fxo_expr_110.w) * asuint((5.638329e-29f).xxxx)).w;
    r5.x = (r2.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_expr_111 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    uint4 fxo_expr_112 = uint4(fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w);
    uint fxo_expr_113 = (r0.wwww * fxo_expr_112).w;
    uint4 fxo_tmp_ssa_s233 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    r0.w = asuint(((uint4(fxo_expr_113, fxo_expr_113, fxo_expr_113, fxo_expr_113) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r2.w = fxo_tmp_ssa_s233.w;
    r5.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
    r5.x = (r0.wwww >> (r5.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s234 = (asuint(r0.wwww) ^ asuint(r5.xxxx));
    r0.w = (uint4(fxo_tmp_expr_s234.w, fxo_tmp_expr_s234.w, fxo_tmp_expr_s234.w, fxo_tmp_expr_s234.w) * asuint((5.638329e-29f).xxxx)).w;
    r5.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s235 = (asuint(r0.wwww) ^ asuint(r5.xxxx));
    r0.w = fxo_tmp_ssa_s235.w;
    r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
    precise float4 fxo_tmp_precise_s236 = (asfloat(r0.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
    precise float4 fxo_tmp_precise_s238 = (asfloat(uint4(asuint(fxo_tmp_ssa_s237).w, asuint(fxo_tmp_ssa_s237).w, asuint(fxo_tmp_ssa_s237).w, asuint(fxo_tmp_ssa_s237).w)) * (6.2831855f).xxxx);
    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
    precise float4 fxo_tmp_precise_s240 = (asfloat(r1.wwww) * asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x)));
    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
    precise float4 fxo_tmp_precise_s242 = mad((-abs(asfloat(r2.zzzz))), asfloat(r4.wwww), asfloat(r4.zzzz));
    uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
    precise float4 fxo_tmp_precise_s244 = (asfloat(r1.wwww) * asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w, asuint(fxo_tmp_ssa_s239).w))))).x)));
    uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
    precise float4 fxo_tmp_precise_s246 = (asfloat(uint4(asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s245).z, asuint(fxo_tmp_ssa_s241).x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
    precise float4 fxo_tmp_precise_s248 = (asfloat(r3.wwww) + asfloat(uint4(asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).y)));
    uint4 fxo_tmp_ssa_s249 = asuint((fxo_tmp_precise_s248));
    uint4 fxo_tmp_expr_s250 = asuint(fxo_tmp_ssa_s247);
    uint4 fxo_tmp_expr_s251 = uint4(fxo_tmp_expr_s250.x, fxo_tmp_expr_s250.z, asuint(fxo_tmp_ssa_s249).w, fxo_tmp_expr_s250.x);
    uint4 fxo_tmp_expr_s252 = asuint(dot(asfloat(fxo_tmp_expr_s251).xyz, asfloat(r7.xzwx).xyz).xxxx);
    uint4 fxo_tmp_expr_s253 = uint4(fxo_tmp_expr_s250.x, asuint(fxo_tmp_ssa_s249).w, fxo_tmp_expr_s250.z, fxo_tmp_expr_s250.x);
    precise float4 fxo_tmp_precise_s254 = (asfloat(uint4(fxo_tmp_expr_s252.x, asuint(dot(asfloat(fxo_tmp_expr_s253).xyz, asfloat(r8.xyzx).xyz).xxxx).y, asuint(dot(asfloat(fxo_tmp_expr_s253).xyz, asfloat(r6.xyzx).xyz).xxxx).z, fxo_tmp_expr_s252.x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s255 = asuint((fxo_tmp_precise_s254));
    uint4 fxo_tmp_ssa_s256 = asuint((asuint(float4(asfloat((g_positioningMode) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(r1.xyzx) : asfloat(uint4(asuint(fxo_tmp_ssa_s255).x, asuint(fxo_tmp_ssa_s255).y, asuint(fxo_tmp_ssa_s255).z, asuint(fxo_tmp_ssa_s255).x))));
    uint4 fxo_tmp_expr_s257 = uint4(fxo_tmp_ssa_s256.x, fxo_tmp_ssa_s256.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.x);
    float4 fxo_tmp_expr_s258 = asfloat(fxo_tmp_expr_s257);
    float4 fxo_tmp_expr_s259 = dot(fxo_tmp_expr_s258.xyz, fxo_tmp_expr_s258.xyz).xxxx;
    uint4 fxo_tmp_ssa_s260 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s259).w, asuint(fxo_tmp_expr_s259).w, asuint(fxo_tmp_expr_s259).w, asuint(fxo_tmp_expr_s259).w)))));
    precise float4 fxo_tmp_precise_s261 = (asfloat(uint4(fxo_tmp_ssa_s260.w, fxo_tmp_ssa_s260.w, fxo_tmp_ssa_s260.w, fxo_tmp_ssa_s260.w)) * asfloat(uint4(fxo_tmp_ssa_s256.x, fxo_tmp_ssa_s256.y, fxo_tmp_ssa_s256.z, fxo_tmp_ssa_s256.x)));
    uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
    uint4 fxo_tmp_ssa_s263 = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s249).w, asuint(fxo_tmp_ssa_s247).x)).xyz, asfloat(r7.xzwx).xyz).xxxx);
    r0.w = fxo_tmp_ssa_s260.w;
    r1.xyz = fxo_tmp_ssa_s256.xyz;
    r5.xyz = asuint(fxo_tmp_ssa_s262).xyz;
    r5.w = asuint(fxo_tmp_ssa_s249).w;
    r7.x = fxo_tmp_ssa_s263.x;
    r7.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s249).w, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s247).x)).xyz, asfloat(r8.xyzx).xyz).xxxx).y;
    r7.z = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s249).w, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s247).x)).xyz, asfloat(r6.xyzx).xyz).xxxx).z;
    r9.x = asuint(fxo_tmp_ssa_s241).x;
    r9.y = asuint(fxo_tmp_ssa_s243).y;
    r9.z = asuint(fxo_tmp_ssa_s245).z;
    if (asuint((asuint(float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).zzzz)).x) != 0u) {
        r0.w = (((r4.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r2.z = (r0.wwww >> ((28u).xxxx & 31u)).z;
        r2.z = (asint((r2.zzzz + (4u).xxxx))).z;
        r2.z = (r0.wwww >> (r2.zzzz & 31u)).z;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.zzzz)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r2.z = (r0.wwww >> ((22u).xxxx & 31u)).z;
        r6.x = ((uint4)((asuint(r0.wwww) ^ asuint(r2.zzzz)))).x;
        r6.yz = (asint((r6.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
        r4.xzw = (((r6.xxyz * uint4(1664525u, 0u, 1664525u, 1664525u)) + uint4(1013904223u, 0u, 1013904223u, 1013904223u))).xzw;
        r6.x = (((r4.zzzz * r4.wwww) + r4.xxxx)).x;
        r6.y = (((r4.wwww * r6.xxxx) + r4.zzzz)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r4.wwww)).z;
        r4.xzw = (r6.xxyz >> (uint4(16u, 0u, 16u, 16u) & 31u)).xzw;
        r4.xzw = ((uint4)((asuint(r4.xxzw) ^ asuint(r6.xxyz)))).xzw;
        r6.x = (((r4.zzzz * r4.wwww) + r4.xxxx)).x;
        r6.y = (((r4.wwww * r6.xxxx) + r4.zzzz)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r4.wwww)).z;
        r4.xzw = (r6.xxyz >> (uint4(9u, 0u, 9u, 9u) & 31u)).xzw;
        r4.xzw = (asint((r4.xxzw + uint4(1065353216u, 0u, 1065353216u, 1065353216u)))).xzw;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s405 = (asfloat(r4.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s406 = asuint((fxo_tmp_precise_s405));
            r4.xzw = fxo_tmp_ssa_s406.xzw;
            precise float4 fxo_tmp_precise_s407 = mad(float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).xxxx, asfloat(r4.xxzw), asfloat(r1.xxyz));
            uint4 fxo_tmp_ssa_s408 = asuint((fxo_tmp_precise_s407));
            r4.xzw = fxo_tmp_ssa_s408.xzw;
        }
        else {
            precise float4 fxo_tmp_precise_s681 = (asfloat(r4.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s682 = asuint((fxo_tmp_precise_s681));
            r4.xzw = fxo_tmp_ssa_s682.xzw;
            precise float4 fxo_tmp_precise_s683 = mad(float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).xxxx, asfloat(r4.xxzw), asfloat(r1.xxyz));
            uint4 fxo_tmp_ssa_s684 = asuint((fxo_tmp_precise_s683));
            r4.xzw = fxo_tmp_ssa_s684.xzw;
        }
        r6.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r0.w = asuint(((1.0f).xxxx)).w;
        r2.z = asuint(((0.0f).xxxx)).z;
        r3.w = asuint((float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).yyyy)).w;
        r5.w = asuint(((0.0f).xxxx)).w;
        while (true) {
            r6.w = asuint((asfloat(((asint(r5.wwww) >= asint(asuint(float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f).xxxx)))) ? 0xffffffffu : 0u))).w;
            if (asuint((r6.wwww).x) != 0u) {
                break;
            }
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s425 = (asfloat(r3.wwww) * asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s426 = asuint((fxo_tmp_precise_s425));
                r7.xyz = fxo_tmp_ssa_s426.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s701 = (asfloat(r3.wwww) * asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s702 = asuint((fxo_tmp_precise_s701));
                r7.xyz = fxo_tmp_ssa_s702.xyz;
            }
            r7.xyz = asuint((floor(asfloat(r7.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s427 = mad(asfloat(r4.xzwx), asfloat(r3.wwww), (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s428 = asuint((fxo_tmp_precise_s427));
                r8.xyz = fxo_tmp_ssa_s428.xyz;
                precise float4 fxo_tmp_precise_s429 = (asfloat(r8.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s430 = asuint((fxo_tmp_precise_s429));
                r6.w = fxo_tmp_ssa_s430.w;
                precise float4 fxo_tmp_precise_s431 = (asfloat(r7.xyzx) * float4(0.014492754f, 0.014492754f, 0.014492754f, 0.0f));
                uint4 fxo_tmp_ssa_s432 = asuint((fxo_tmp_precise_s431));
                r9.xyz = fxo_tmp_ssa_s432.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s703 = mad(asfloat(r4.xzwx), asfloat(r3.wwww), (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s704 = asuint((fxo_tmp_precise_s703));
                r8.xyz = fxo_tmp_ssa_s704.xyz;
                precise float4 fxo_tmp_precise_s705 = (asfloat(r8.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s706 = asuint((fxo_tmp_precise_s705));
                r6.w = fxo_tmp_ssa_s706.w;
                precise float4 fxo_tmp_precise_s707 = (asfloat(r7.xyzx) * float4(0.014492754f, 0.014492754f, 0.014492754f, 0.0f));
                uint4 fxo_tmp_ssa_s708 = asuint((fxo_tmp_precise_s707));
                r9.xyz = fxo_tmp_ssa_s708.xyz;
            }
            r9.xyz = asuint((floor(asfloat(r9.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s433 = mad((-asfloat(r9.xyzx)), float4(69.0f, 69.0f, 69.0f, 0.0f), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s434 = asuint((fxo_tmp_precise_s433));
                r7.xyz = fxo_tmp_ssa_s434.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s709 = mad((-asfloat(r9.xyzx)), float4(69.0f, 69.0f, 69.0f, 0.0f), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s710 = asuint((fxo_tmp_precise_s709));
                r7.xyz = fxo_tmp_ssa_s710.xyz;
            }
            r9.xyz = asuint((asfloat(((float4(67.5f, 67.5f, 67.5f, 0.0f) >= asfloat(r7.xyzx))) ? 0xffffffffu : 0u))).xyz;
            r9.xyz = ((r9.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s435 = (asfloat(r7.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
                r10.xyz = fxo_tmp_ssa_s436.xyz;
                precise float4 fxo_tmp_precise_s437 = (asfloat(r9.xyzx) * asfloat(r10.xyzx));
                uint4 fxo_tmp_ssa_s438 = asuint((fxo_tmp_precise_s437));
                r9.xyz = fxo_tmp_ssa_s438.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s711 = (asfloat(r7.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s712 = asuint((fxo_tmp_precise_s711));
                r10.xyz = fxo_tmp_ssa_s712.xyz;
                precise float4 fxo_tmp_precise_s713 = (asfloat(r9.xyzx) * asfloat(r10.xyzx));
                uint4 fxo_tmp_ssa_s714 = asuint((fxo_tmp_precise_s713));
                r9.xyz = fxo_tmp_ssa_s714.xyz;
            }
            r10.xy = r7.xyxx.xy;
            r10.zw = r9.xxxy.zw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s439 = (asfloat(r10) + float4(50.0f, 161.0f, 50.0f, 161.0f));
                r10.xyzw = asuint((fxo_tmp_precise_s439)).xyzw;
                precise float4 fxo_tmp_precise_s440 = (asfloat(r10) * asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s440)).xyzw;
                precise float4 fxo_tmp_precise_s441 = (asfloat(r10.yyww) * asfloat(r10.xzxz));
                r10.xyzw = asuint((fxo_tmp_precise_s441)).xyzw;
                precise float4 fxo_tmp_precise_s442 = mad(asfloat(r7.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s443 = asuint((fxo_tmp_precise_s442));
                r7.xyz = fxo_tmp_ssa_s443.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s715 = (asfloat(r10) + float4(50.0f, 161.0f, 50.0f, 161.0f));
                r10.xyzw = asuint((fxo_tmp_precise_s715)).xyzw;
                precise float4 fxo_tmp_precise_s716 = (asfloat(r10) * asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s716)).xyzw;
                precise float4 fxo_tmp_precise_s717 = (asfloat(r10.yyww) * asfloat(r10.xzxz));
                r10.xyzw = asuint((fxo_tmp_precise_s717)).xyzw;
                precise float4 fxo_tmp_precise_s718 = mad(asfloat(r7.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s719 = asuint((fxo_tmp_precise_s718));
                r7.xyz = fxo_tmp_ssa_s719.xyz;
            }
            r7.xyz = asuint(((1.0f / asfloat(r7.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s444 = mad(asfloat(r9.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s445 = asuint((fxo_tmp_precise_s444));
                r9.xyz = fxo_tmp_ssa_s445.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s720 = mad(asfloat(r9.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s721 = asuint((fxo_tmp_precise_s720));
                r9.xyz = fxo_tmp_ssa_s721.xyz;
            }
            r9.xyz = asuint(((1.0f / asfloat(r9.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s446 = (asfloat(r7.xxxx) * asfloat(r10));
                r11.xyzw = asuint((fxo_tmp_precise_s446)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s722 = (asfloat(r7.xxxx) * asfloat(r10));
                r11.xyzw = asuint((fxo_tmp_precise_s722)).xyzw;
            }
            r11.xyzw = asuint((frac(asfloat(r11)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s447 = (asfloat(r7.yyyy) * asfloat(r10));
                r12.xyzw = asuint((fxo_tmp_precise_s447)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s723 = (asfloat(r7.yyyy) * asfloat(r10));
                r12.xyzw = asuint((fxo_tmp_precise_s723)).xyzw;
            }
            r12.xyzw = asuint((frac(asfloat(r12)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s448 = (asfloat(r7.zzzz) * asfloat(r10));
                r7.xyzw = asuint((fxo_tmp_precise_s448)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s724 = (asfloat(r7.zzzz) * asfloat(r10));
                r7.xyzw = asuint((fxo_tmp_precise_s724)).xyzw;
            }
            r7.xyzw = asuint((frac(asfloat(r7)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s449 = (asfloat(r9.xxxx) * asfloat(r10));
                r13.xyzw = asuint((fxo_tmp_precise_s449)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s725 = (asfloat(r9.xxxx) * asfloat(r10));
                r13.xyzw = asuint((fxo_tmp_precise_s725)).xyzw;
            }
            r13.xyzw = asuint((frac(asfloat(r13)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s450 = (asfloat(r9.yyyy) * asfloat(r10));
                r14.xyzw = asuint((fxo_tmp_precise_s450)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s726 = (asfloat(r9.yyyy) * asfloat(r10));
                r14.xyzw = asuint((fxo_tmp_precise_s726)).xyzw;
            }
            r14.xyzw = asuint((frac(asfloat(r14)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s451 = (asfloat(r9.zzzz) * asfloat(r10));
                r9.xyzw = asuint((fxo_tmp_precise_s451)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s727 = (asfloat(r9.zzzz) * asfloat(r10));
                r9.xyzw = asuint((fxo_tmp_precise_s727)).xyzw;
            }
            r9.xyzw = asuint((frac(asfloat(r9)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s452 = (asfloat(r11) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r10.xyzw = asuint((fxo_tmp_precise_s452)).xyzw;
                precise float4 fxo_tmp_precise_s453 = (asfloat(r12) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r11.xyzw = asuint((fxo_tmp_precise_s453)).xyzw;
                precise float4 fxo_tmp_precise_s454 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r7.xyzw = asuint((fxo_tmp_precise_s454)).xyzw;
                precise float4 fxo_tmp_precise_s455 = (asfloat(r13) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r12.xyzw = asuint((fxo_tmp_precise_s455)).xyzw;
                precise float4 fxo_tmp_precise_s456 = (asfloat(r14) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r13.xyzw = asuint((fxo_tmp_precise_s456)).xyzw;
                precise float4 fxo_tmp_precise_s457 = (asfloat(r9) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r9.xyzw = asuint((fxo_tmp_precise_s457)).xyzw;
                precise float4 fxo_tmp_precise_s458 = (asfloat(r11) * asfloat(r11));
                r14.xyzw = asuint((fxo_tmp_precise_s458)).xyzw;
                precise float4 fxo_tmp_precise_s459 = mad(asfloat(r10), asfloat(r10), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s459)).xyzw;
                precise float4 fxo_tmp_precise_s460 = mad(asfloat(r7), asfloat(r7), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s460)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s728 = (asfloat(r11) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r10.xyzw = asuint((fxo_tmp_precise_s728)).xyzw;
                precise float4 fxo_tmp_precise_s729 = (asfloat(r12) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r11.xyzw = asuint((fxo_tmp_precise_s729)).xyzw;
                precise float4 fxo_tmp_precise_s730 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r7.xyzw = asuint((fxo_tmp_precise_s730)).xyzw;
                precise float4 fxo_tmp_precise_s731 = (asfloat(r13) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r12.xyzw = asuint((fxo_tmp_precise_s731)).xyzw;
                precise float4 fxo_tmp_precise_s732 = (asfloat(r14) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r13.xyzw = asuint((fxo_tmp_precise_s732)).xyzw;
                precise float4 fxo_tmp_precise_s733 = (asfloat(r9) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r9.xyzw = asuint((fxo_tmp_precise_s733)).xyzw;
                precise float4 fxo_tmp_precise_s734 = (asfloat(r11) * asfloat(r11));
                r14.xyzw = asuint((fxo_tmp_precise_s734)).xyzw;
                precise float4 fxo_tmp_precise_s735 = mad(asfloat(r10), asfloat(r10), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s735)).xyzw;
                precise float4 fxo_tmp_precise_s736 = mad(asfloat(r7), asfloat(r7), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s736)).xyzw;
            }
            r14.xyzw = asuint((rsqrt(asfloat(r14)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s461 = (asfloat(r13) * asfloat(r13));
                r15.xyzw = asuint((fxo_tmp_precise_s461)).xyzw;
                precise float4 fxo_tmp_precise_s462 = mad(asfloat(r12), asfloat(r12), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s462)).xyzw;
                precise float4 fxo_tmp_precise_s463 = mad(asfloat(r9), asfloat(r9), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s463)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s737 = (asfloat(r13) * asfloat(r13));
                r15.xyzw = asuint((fxo_tmp_precise_s737)).xyzw;
                precise float4 fxo_tmp_precise_s738 = mad(asfloat(r12), asfloat(r12), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s738)).xyzw;
                precise float4 fxo_tmp_precise_s739 = mad(asfloat(r9), asfloat(r9), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s739)).xyzw;
            }
            r15.xyzw = asuint((rsqrt(asfloat(r15)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s464 = (asfloat(r10) * asfloat(r14));
                r10.xyzw = asuint((fxo_tmp_precise_s464)).xyzw;
                precise float4 fxo_tmp_precise_s465 = (asfloat(r11) * asfloat(r14));
                r11.xyzw = asuint((fxo_tmp_precise_s465)).xyzw;
                precise float4 fxo_tmp_precise_s466 = (asfloat(r7.xywz) * asfloat(r14.xywz));
                r7.xyzw = asuint((fxo_tmp_precise_s466)).xyzw;
                precise float4 fxo_tmp_precise_s467 = (asfloat(r12) * asfloat(r15));
                r12.xyzw = asuint((fxo_tmp_precise_s467)).xyzw;
                precise float4 fxo_tmp_precise_s468 = (asfloat(r13) * asfloat(r15));
                r13.xyzw = asuint((fxo_tmp_precise_s468)).xyzw;
                precise float4 fxo_tmp_precise_s469 = (asfloat(r9.xywz) * asfloat(r15.xywz));
                r9.xyzw = asuint((fxo_tmp_precise_s469)).xyzw;
                precise float4 fxo_tmp_precise_s470 = (asfloat(r8.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s471 = asuint((fxo_tmp_precise_s470));
                r8.w = fxo_tmp_ssa_s471.w;
                precise float4 fxo_tmp_precise_s472 = (asfloat(r8.yyyy) + float4(0.0f, 0.0f, -1.0f, -1.0f));
                r14.xyzw = asuint((fxo_tmp_precise_s472)).xyzw;
                precise float4 fxo_tmp_precise_s473 = (asfloat(r11) * asfloat(r14.yyww));
                r15.xyzw = asuint((fxo_tmp_precise_s473)).xyzw;
                precise float4 fxo_tmp_precise_s474 = mad(asfloat(r8.xwxw), asfloat(r10), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s474)).xyzw;
                precise float4 fxo_tmp_precise_s475 = mad(asfloat(r8.zzzz), asfloat(r7.xywz), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s475)).xyzw;
                precise float4 fxo_tmp_precise_s476 = (asfloat(r13) * asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s476)).xyzw;
                precise float4 fxo_tmp_precise_s477 = mad(asfloat(r8.xwxw), asfloat(r12), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s477)).xyzw;
                precise float4 fxo_tmp_precise_s478 = mad(asfloat(r6.wwww), asfloat(r9.xywz), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s478)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s740 = (asfloat(r10) * asfloat(r14));
                r10.xyzw = asuint((fxo_tmp_precise_s740)).xyzw;
                precise float4 fxo_tmp_precise_s741 = (asfloat(r11) * asfloat(r14));
                r11.xyzw = asuint((fxo_tmp_precise_s741)).xyzw;
                precise float4 fxo_tmp_precise_s742 = (asfloat(r7.xywz) * asfloat(r14.xywz));
                r7.xyzw = asuint((fxo_tmp_precise_s742)).xyzw;
                precise float4 fxo_tmp_precise_s743 = (asfloat(r12) * asfloat(r15));
                r12.xyzw = asuint((fxo_tmp_precise_s743)).xyzw;
                precise float4 fxo_tmp_precise_s744 = (asfloat(r13) * asfloat(r15));
                r13.xyzw = asuint((fxo_tmp_precise_s744)).xyzw;
                precise float4 fxo_tmp_precise_s745 = (asfloat(r9.xywz) * asfloat(r15.xywz));
                r9.xyzw = asuint((fxo_tmp_precise_s745)).xyzw;
                precise float4 fxo_tmp_precise_s746 = (asfloat(r8.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s747 = asuint((fxo_tmp_precise_s746));
                r8.w = fxo_tmp_ssa_s747.w;
                precise float4 fxo_tmp_precise_s748 = (asfloat(r8.yyyy) + float4(0.0f, 0.0f, -1.0f, -1.0f));
                r14.xyzw = asuint((fxo_tmp_precise_s748)).xyzw;
                precise float4 fxo_tmp_precise_s749 = (asfloat(r11) * asfloat(r14.yyww));
                r15.xyzw = asuint((fxo_tmp_precise_s749)).xyzw;
                precise float4 fxo_tmp_precise_s750 = mad(asfloat(r8.xwxw), asfloat(r10), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s750)).xyzw;
                precise float4 fxo_tmp_precise_s751 = mad(asfloat(r8.zzzz), asfloat(r7.xywz), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s751)).xyzw;
                precise float4 fxo_tmp_precise_s752 = (asfloat(r13) * asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s752)).xyzw;
                precise float4 fxo_tmp_precise_s753 = mad(asfloat(r8.xwxw), asfloat(r12), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s753)).xyzw;
                precise float4 fxo_tmp_precise_s754 = mad(asfloat(r6.wwww), asfloat(r9.xywz), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s754)).xyzw;
            }
            r16.x = r15.xxxx.x;
            r16.y = r10.xxxx.y;
            r16.z = r11.xxxx.z;
            r16.w = r7.xxxx.w;
            r17.x = r15.yyyy.x;
            r17.y = r10.yyyy.y;
            r17.z = r11.yyyy.z;
            r17.w = r7.yyyy.w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s479 = ((-asfloat(r16)) + asfloat(r17));
                r17.xyzw = asuint((fxo_tmp_precise_s479)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s755 = ((-asfloat(r16)) + asfloat(r17));
                r17.xyzw = asuint((fxo_tmp_precise_s755)).xyzw;
            }
            r18.w = r15.zzzz.w;
            r18.x = r10.zzzz.x;
            r18.y = r11.zzzz.y;
            r18.z = r7.wwww.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s480 = ((-asfloat(r16)) + asfloat(r18.wxyz));
                r19.xyzw = asuint((fxo_tmp_precise_s480)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s756 = ((-asfloat(r16)) + asfloat(r18.wxyz));
                r19.xyzw = asuint((fxo_tmp_precise_s756)).xyzw;
            }
            r20.x = r14.xxxx.x;
            r20.y = r12.xxxx.y;
            r20.z = r13.xxxx.z;
            r20.w = r9.xxxx.w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s481 = ((-asfloat(r16)) + asfloat(r20));
                r21.xyzw = asuint((fxo_tmp_precise_s481)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s757 = ((-asfloat(r16)) + asfloat(r20));
                r21.xyzw = asuint((fxo_tmp_precise_s757)).xyzw;
            }
            r7.w = r15.wwww.w;
            r7.x = r10.wwww.x;
            r7.y = r11.wwww.y;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s482 = ((-asfloat(r18)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s482)).xyzw;
                precise float4 fxo_tmp_precise_s483 = ((-asfloat(r17.yzwx)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s483)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s758 = ((-asfloat(r18)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s758)).xyzw;
                precise float4 fxo_tmp_precise_s759 = ((-asfloat(r17.yzwx)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s759)).xyzw;
            }
            r10.w = r14.yyyy.w;
            r10.x = r12.yyyy.x;
            r10.y = r13.yyyy.y;
            r10.z = r9.yyyy.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s484 = ((-asfloat(r20.yzwx)) + asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s484)).xyzw;
                precise float4 fxo_tmp_precise_s485 = ((-asfloat(r17)) + asfloat(r10.wxyz));
                r11.xyzw = asuint((fxo_tmp_precise_s485)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s760 = ((-asfloat(r20.yzwx)) + asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s760)).xyzw;
                precise float4 fxo_tmp_precise_s761 = ((-asfloat(r17)) + asfloat(r10.wxyz));
                r11.xyzw = asuint((fxo_tmp_precise_s761)).xyzw;
            }
            r15.w = r14.zzzz.w;
            r15.x = r12.zzzz.x;
            r15.y = r13.zzzz.y;
            r15.z = r9.wwww.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s486 = ((-asfloat(r20)) + asfloat(r15.wxyz));
                r18.xyzw = asuint((fxo_tmp_precise_s486)).xyzw;
                precise float4 fxo_tmp_precise_s487 = ((-asfloat(r19.yzxw)) + asfloat(r18.yzxw));
                r18.xyzw = asuint((fxo_tmp_precise_s487)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s762 = ((-asfloat(r20)) + asfloat(r15.wxyz));
                r18.xyzw = asuint((fxo_tmp_precise_s762)).xyzw;
                precise float4 fxo_tmp_precise_s763 = ((-asfloat(r19.yzxw)) + asfloat(r18.yzxw));
                r18.xyzw = asuint((fxo_tmp_precise_s763)).xyzw;
            }
            r9.w = r14.wwww.w;
            r9.x = r12.wwww.x;
            r9.y = r13.wwww.y;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s488 = ((-asfloat(r15)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s488)).xyzw;
                precise float4 fxo_tmp_precise_s489 = ((-asfloat(r10)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s489)).xyzw;
                precise float4 fxo_tmp_precise_s490 = ((-asfloat(r7)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s490)).xyzw;
                precise float4 fxo_tmp_precise_s491 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                uint4 fxo_tmp_ssa_s492 = asuint((fxo_tmp_precise_s491));
                r10.xyz = fxo_tmp_ssa_s492.xyz;
                if (StickToTerrain == true) {
                    precise float4 fxo_precise_3787 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3787_0 = asuint((fxo_precise_3787));
                    r12.xyz = fxo_ssa_3787_0.xyz;
                }
                else {
                    precise float4 fxo_precise_3769 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3769_0 = asuint((fxo_precise_3769));
                    r12.xyz = fxo_ssa_3769_0.xyz;
                }
                precise float4 fxo_tmp_precise_s495 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                uint4 fxo_tmp_ssa_s496 = asuint((fxo_tmp_precise_s495));
                r13.xyz = fxo_tmp_ssa_s496.xyz;
                precise float4 fxo_tmp_precise_s497 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                uint4 fxo_tmp_ssa_s498 = asuint((fxo_tmp_precise_s497));
                r13.xyz = fxo_tmp_ssa_s498.xyz;
                precise float4 fxo_tmp_precise_s499 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                uint4 fxo_tmp_ssa_s500 = asuint((fxo_tmp_precise_s499));
                r12.xyz = fxo_tmp_ssa_s500.xyz;
                precise float4 fxo_tmp_precise_s501 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                uint4 fxo_tmp_ssa_s502 = asuint((fxo_tmp_precise_s501));
                r13.xyz = fxo_tmp_ssa_s502.xyz;
                precise float4 fxo_tmp_precise_s503 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                uint4 fxo_tmp_ssa_s504 = asuint((fxo_tmp_precise_s503));
                r8.xyz = fxo_tmp_ssa_s504.xyz;
                if (StickToTerrain == true) {
                    precise float4 fxo_precise_3855 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3855_0 = asuint((fxo_precise_3855));
                    r8.xyz = fxo_ssa_3855_0.xyz;
                }
                else {
                    precise float4 fxo_precise_3837 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3837_0 = asuint((fxo_precise_3837));
                    r8.xyz = fxo_ssa_3837_0.xyz;
                }
                precise float4 fxo_tmp_precise_s505 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                uint4 fxo_tmp_ssa_s506 = asuint((fxo_tmp_precise_s505));
                r10.y = fxo_tmp_ssa_s506.y;
                precise float4 fxo_tmp_precise_s507 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                uint4 fxo_tmp_ssa_s508 = asuint((fxo_tmp_precise_s507));
                r7.xyz = fxo_tmp_ssa_s508.xyz;
                precise float4 fxo_tmp_precise_s509 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                uint4 fxo_tmp_ssa_s510 = asuint((fxo_tmp_precise_s509));
                r7.xyz = fxo_tmp_ssa_s510.xyz;
                precise float4 fxo_tmp_precise_s511 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                uint4 fxo_tmp_ssa_s512 = asuint((fxo_tmp_precise_s511));
                r13.xyz = fxo_tmp_ssa_s512.xyz;
                precise float4 fxo_tmp_precise_s513 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s514 = asuint((fxo_tmp_precise_s513));
                r7.xyz = fxo_tmp_ssa_s514.xyz;
                precise float4 fxo_tmp_precise_s515 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                uint4 fxo_tmp_ssa_s516 = asuint((fxo_tmp_precise_s515));
                r13.w = fxo_tmp_ssa_s516.w;
                precise float4 fxo_tmp_precise_s517 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                uint4 fxo_tmp_ssa_s518 = asuint((fxo_tmp_precise_s517));
                r9.xyz = fxo_tmp_ssa_s518.xyz;
                precise float4 fxo_tmp_precise_s519 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                uint4 fxo_tmp_ssa_s520 = asuint((fxo_tmp_precise_s519));
                r9.xyz = fxo_tmp_ssa_s520.xyz;
                precise float4 fxo_tmp_precise_s521 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s522 = asuint((fxo_tmp_precise_s521));
                r7.xyz = fxo_tmp_ssa_s522.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s764 = ((-asfloat(r15)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s764)).xyzw;
                precise float4 fxo_tmp_precise_s765 = ((-asfloat(r10)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s765)).xyzw;
                precise float4 fxo_tmp_precise_s766 = ((-asfloat(r7)) + asfloat(r9));
                r9.xyzw = asuint((fxo_tmp_precise_s766)).xyzw;
                precise float4 fxo_tmp_precise_s767 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                uint4 fxo_tmp_ssa_s768 = asuint((fxo_tmp_precise_s767));
                r10.xyz = fxo_tmp_ssa_s768.xyz;
                if (StickToTerrain == true) {
                    precise float4 fxo_precise_3801 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3801_0 = asuint((fxo_precise_3801));
                    r12.xyz = fxo_ssa_3801_0.xyz;
                }
                else {
                    precise float4 fxo_precise_3783 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3783_0 = asuint((fxo_precise_3783));
                    r12.xyz = fxo_ssa_3783_0.xyz;
                }
                precise float4 fxo_tmp_precise_s771 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                uint4 fxo_tmp_ssa_s772 = asuint((fxo_tmp_precise_s771));
                r13.xyz = fxo_tmp_ssa_s772.xyz;
                precise float4 fxo_tmp_precise_s773 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                uint4 fxo_tmp_ssa_s774 = asuint((fxo_tmp_precise_s773));
                r13.xyz = fxo_tmp_ssa_s774.xyz;
                precise float4 fxo_tmp_precise_s775 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                uint4 fxo_tmp_ssa_s776 = asuint((fxo_tmp_precise_s775));
                r12.xyz = fxo_tmp_ssa_s776.xyz;
                precise float4 fxo_tmp_precise_s777 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                uint4 fxo_tmp_ssa_s778 = asuint((fxo_tmp_precise_s777));
                r13.xyz = fxo_tmp_ssa_s778.xyz;
                precise float4 fxo_tmp_precise_s779 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                uint4 fxo_tmp_ssa_s780 = asuint((fxo_tmp_precise_s779));
                r8.xyz = fxo_tmp_ssa_s780.xyz;
                if (StickToTerrain == true) {
                    precise float4 fxo_precise_3869 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3869_0 = asuint((fxo_precise_3869));
                    r8.xyz = fxo_ssa_3869_0.xyz;
                }
                else {
                    precise float4 fxo_precise_3851 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3851_0 = asuint((fxo_precise_3851));
                    r8.xyz = fxo_ssa_3851_0.xyz;
                }
                precise float4 fxo_tmp_precise_s781 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                uint4 fxo_tmp_ssa_s782 = asuint((fxo_tmp_precise_s781));
                r10.y = fxo_tmp_ssa_s782.y;
                precise float4 fxo_tmp_precise_s783 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                uint4 fxo_tmp_ssa_s784 = asuint((fxo_tmp_precise_s783));
                r7.xyz = fxo_tmp_ssa_s784.xyz;
                precise float4 fxo_tmp_precise_s785 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                uint4 fxo_tmp_ssa_s786 = asuint((fxo_tmp_precise_s785));
                r7.xyz = fxo_tmp_ssa_s786.xyz;
                precise float4 fxo_tmp_precise_s787 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                uint4 fxo_tmp_ssa_s788 = asuint((fxo_tmp_precise_s787));
                r13.xyz = fxo_tmp_ssa_s788.xyz;
                precise float4 fxo_tmp_precise_s789 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s790 = asuint((fxo_tmp_precise_s789));
                r7.xyz = fxo_tmp_ssa_s790.xyz;
                precise float4 fxo_tmp_precise_s791 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                uint4 fxo_tmp_ssa_s792 = asuint((fxo_tmp_precise_s791));
                r13.w = fxo_tmp_ssa_s792.w;
                precise float4 fxo_tmp_precise_s793 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                uint4 fxo_tmp_ssa_s794 = asuint((fxo_tmp_precise_s793));
                r9.xyz = fxo_tmp_ssa_s794.xyz;
                precise float4 fxo_tmp_precise_s795 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                uint4 fxo_tmp_ssa_s796 = asuint((fxo_tmp_precise_s795));
                r9.xyz = fxo_tmp_ssa_s796.xyz;
                precise float4 fxo_tmp_precise_s797 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s798 = asuint((fxo_tmp_precise_s797));
                r7.xyz = fxo_tmp_ssa_s798.xyz;
            }
            r13.z = r11.xxxx.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s523 = (asfloat(r12.zzzz) * asfloat(r13.zzzw));
                uint4 fxo_tmp_ssa_s524 = asuint((fxo_tmp_precise_s523));
                r10.zw = fxo_tmp_ssa_s524.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s799 = (asfloat(r12.zzzz) * asfloat(r13.zzzw));
                uint4 fxo_tmp_ssa_s800 = asuint((fxo_tmp_precise_s799));
                r10.zw = fxo_tmp_ssa_s800.zw;
            }
            r10.x = r17.xxxx.x;
            r6.w = asuint((dot(asfloat(r10).xyzw, asfloat(r8.xxxx).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s525 = (asfloat(r6.wwww) + asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s526 = asuint((fxo_tmp_precise_s525));
                r9.x = fxo_tmp_ssa_s526.x;
                precise float4 fxo_tmp_precise_s527 = (asfloat(r7.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s528 = asuint((fxo_tmp_precise_s527));
                r19.y = fxo_tmp_ssa_s528.y;
                precise float4 fxo_tmp_precise_s529 = (asfloat(r9.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s530 = asuint((fxo_tmp_precise_s529));
                r18.w = fxo_tmp_ssa_s530.w;
                precise float4 fxo_tmp_precise_s531 = (asfloat(r12.zzzz) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s532 = asuint((fxo_tmp_precise_s531));
                r19.zw = fxo_tmp_ssa_s532.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s801 = (asfloat(r6.wwww) + asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s802 = asuint((fxo_tmp_precise_s801));
                r9.x = fxo_tmp_ssa_s802.x;
                precise float4 fxo_tmp_precise_s803 = (asfloat(r7.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s804 = asuint((fxo_tmp_precise_s803));
                r19.y = fxo_tmp_ssa_s804.y;
                precise float4 fxo_tmp_precise_s805 = (asfloat(r9.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s806 = asuint((fxo_tmp_precise_s805));
                r18.w = fxo_tmp_ssa_s806.w;
                precise float4 fxo_tmp_precise_s807 = (asfloat(r12.zzzz) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s808 = asuint((fxo_tmp_precise_s807));
                r19.zw = fxo_tmp_ssa_s808.zw;
            }
            r6.w = asuint((dot(asfloat(r19).xyzw, asfloat(r8.yyyy).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s533 = (asfloat(r6.wwww) + asfloat(r7.yyyy));
                uint4 fxo_tmp_ssa_s534 = asuint((fxo_tmp_precise_s533));
                r9.y = fxo_tmp_ssa_s534.y;
                precise float4 fxo_tmp_precise_s535 = (asfloat(r11.xxxx) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s536 = asuint((fxo_tmp_precise_s535));
                r21.y = fxo_tmp_ssa_s536.y;
                precise float4 fxo_tmp_precise_s537 = (asfloat(r12.yyyy) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s538 = asuint((fxo_tmp_precise_s537));
                r21.zw = fxo_tmp_ssa_s538.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s809 = (asfloat(r6.wwww) + asfloat(r7.yyyy));
                uint4 fxo_tmp_ssa_s810 = asuint((fxo_tmp_precise_s809));
                r9.y = fxo_tmp_ssa_s810.y;
                precise float4 fxo_tmp_precise_s811 = (asfloat(r11.xxxx) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s812 = asuint((fxo_tmp_precise_s811));
                r21.y = fxo_tmp_ssa_s812.y;
                precise float4 fxo_tmp_precise_s813 = (asfloat(r12.yyyy) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s814 = asuint((fxo_tmp_precise_s813));
                r21.zw = fxo_tmp_ssa_s814.zw;
            }
            r6.w = asuint((dot(asfloat(r21).xyzw, asfloat(r8.zzzz).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s539 = (asfloat(r6.wwww) + asfloat(r7.zzzz));
                uint4 fxo_tmp_ssa_s540 = asuint((fxo_tmp_precise_s539));
                r9.z = fxo_tmp_ssa_s540.z;
                precise float4 fxo_tmp_precise_s541 = (asfloat(r0.wwww) * asfloat(r9.xyzx));
                uint4 fxo_tmp_ssa_s542 = asuint((fxo_tmp_precise_s541));
                r7.xyz = fxo_tmp_ssa_s542.xyz;
                precise float4 fxo_tmp_precise_s543 = mad(asfloat(r7.xyzx), float4(1.1547005f, 1.1547005f, 1.1547005f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s544 = asuint((fxo_tmp_precise_s543));
                r6.xyz = fxo_tmp_ssa_s544.xyz;
                precise float4 fxo_tmp_precise_s545 = (asfloat(r0.wwww) + asfloat(r2.zzzz));
                uint4 fxo_tmp_ssa_s546 = asuint((fxo_tmp_precise_s545));
                r2.z = fxo_tmp_ssa_s546.z;
                precise float4 fxo_tmp_precise_s547 = (asfloat(r0.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).zzzz);
                uint4 fxo_tmp_ssa_s548 = asuint((fxo_tmp_precise_s547));
                r0.w = fxo_tmp_ssa_s548.w;
                precise float4 fxo_tmp_precise_s549 = (asfloat(r3.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).wwww);
                uint4 fxo_tmp_ssa_s550 = asuint((fxo_tmp_precise_s549));
                r3.w = fxo_tmp_ssa_s550.w;
            }
            else {
                precise float4 fxo_tmp_precise_s815 = (asfloat(r6.wwww) + asfloat(r7.zzzz));
                uint4 fxo_tmp_ssa_s816 = asuint((fxo_tmp_precise_s815));
                r9.z = fxo_tmp_ssa_s816.z;
                precise float4 fxo_tmp_precise_s817 = (asfloat(r0.wwww) * asfloat(r9.xyzx));
                uint4 fxo_tmp_ssa_s818 = asuint((fxo_tmp_precise_s817));
                r7.xyz = fxo_tmp_ssa_s818.xyz;
                precise float4 fxo_tmp_precise_s819 = mad(asfloat(r7.xyzx), float4(1.1547005f, 1.1547005f, 1.1547005f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s820 = asuint((fxo_tmp_precise_s819));
                r6.xyz = fxo_tmp_ssa_s820.xyz;
                precise float4 fxo_tmp_precise_s821 = (asfloat(r0.wwww) + asfloat(r2.zzzz));
                uint4 fxo_tmp_ssa_s822 = asuint((fxo_tmp_precise_s821));
                r2.z = fxo_tmp_ssa_s822.z;
                precise float4 fxo_tmp_precise_s823 = (asfloat(r0.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).zzzz);
                uint4 fxo_tmp_ssa_s824 = asuint((fxo_tmp_precise_s823));
                r0.w = fxo_tmp_ssa_s824.w;
                precise float4 fxo_tmp_precise_s825 = (asfloat(r3.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).wwww);
                uint4 fxo_tmp_ssa_s826 = asuint((fxo_tmp_precise_s825));
                r3.w = fxo_tmp_ssa_s826.w;
            }
            r5.w = (asint((r5.wwww + (1u).xxxx))).w;
        }
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s409 = (asfloat(r6.xxyz) / asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
            r4.xzw = fxo_tmp_ssa_s410.xzw;
        }
        else {
            precise float4 fxo_tmp_precise_s685 = (asfloat(r6.xxyz) / asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s686 = asuint((fxo_tmp_precise_s685));
            r4.xzw = fxo_tmp_ssa_s686.xzw;
        }
        r0.w = asuint((dot(asfloat(r4.xzwx).xyz, asfloat(r4.xzwx).xyz).xxxx)).w;
        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s411 = mad(asfloat(r4.xzwx), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).yyyy, asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));
            r5.xyz = fxo_tmp_ssa_s412.xyz;
            precise float4 fxo_tmp_precise_s413 = (asfloat(r4.xzwx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));
            r6.xyz = fxo_tmp_ssa_s414.xyz;
            precise float4 fxo_tmp_precise_s415 = (asfloat(r4.xxzw) * float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).zzzz);
            uint4 fxo_tmp_ssa_s416 = asuint((fxo_tmp_precise_s415));
            r4.xzw = fxo_tmp_ssa_s416.xzw;
            precise float4 fxo_tmp_precise_s417 = mad(asfloat(r6.xxyz), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).xxxx, asfloat(r4.xxzw));
            uint4 fxo_tmp_ssa_s418 = asuint((fxo_tmp_precise_s417));
            r4.xzw = fxo_tmp_ssa_s418.xzw;
            precise float4 fxo_tmp_precise_s419 = (asfloat(r1.xyzx) + asfloat(r4.xzwx));
            uint4 fxo_tmp_ssa_s420 = asuint((fxo_tmp_precise_s419));
            r1.xyz = fxo_tmp_ssa_s420.xyz;
            precise float4 fxo_tmp_precise_s421 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s422 = asuint((fxo_tmp_precise_s421));
            r6.x = fxo_tmp_ssa_s422.x;
        }
        else {
            precise float4 fxo_tmp_precise_s687 = mad(asfloat(r4.xzwx), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).yyyy, asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s688 = asuint((fxo_tmp_precise_s687));
            r5.xyz = fxo_tmp_ssa_s688.xyz;
            precise float4 fxo_tmp_precise_s689 = (asfloat(r4.xzwx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s690 = asuint((fxo_tmp_precise_s689));
            r6.xyz = fxo_tmp_ssa_s690.xyz;
            precise float4 fxo_tmp_precise_s691 = (asfloat(r4.xxzw) * float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).zzzz);
            uint4 fxo_tmp_ssa_s692 = asuint((fxo_tmp_precise_s691));
            r4.xzw = fxo_tmp_ssa_s692.xzw;
            precise float4 fxo_tmp_precise_s693 = mad(asfloat(r6.xxyz), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).xxxx, asfloat(r4.xxzw));
            uint4 fxo_tmp_ssa_s694 = asuint((fxo_tmp_precise_s693));
            r4.xzw = fxo_tmp_ssa_s694.xzw;
            precise float4 fxo_tmp_precise_s695 = (asfloat(r1.xyzx) + asfloat(r4.xzwx));
            uint4 fxo_tmp_ssa_s696 = asuint((fxo_tmp_precise_s695));
            r1.xyz = fxo_tmp_ssa_s696.xyz;
            precise float4 fxo_tmp_precise_s697 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s698 = asuint((fxo_tmp_precise_s697));
            r6.x = fxo_tmp_ssa_s698.x;
        }
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f).yyyy)).z;
        r0.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s423 = mad(asfloat(r0.wwww), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).zzzz, float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).wwww);
            uint4 fxo_tmp_ssa_s424 = asuint((fxo_tmp_precise_s423));
            r0.w = fxo_tmp_ssa_s424.w;
        }
        else {
            precise float4 fxo_tmp_precise_s699 = mad(asfloat(r0.wwww), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).zzzz, float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).wwww);
            uint4 fxo_tmp_ssa_s700 = asuint((fxo_tmp_precise_s699));
            r0.w = fxo_tmp_ssa_s700.w;
        }
    }
    else {
        r0.w = asuint(((1.0f).xxxx)).w;
    }
    r2.z = (uint4(groupID, 0u).xxxx << ((5u).xxxx & 31u)).z;
    r3.w = (asint((r2.zzzz + (32u).xxxx))).w;
    if (StickToTerrain == true) {
        uint4 fxo_tmp_ssa_s264 = asuint((asfloat(g_sensorDataStatic.Load4(asuint(r3.wwww).x)).xxxx));
        r6.w = fxo_tmp_ssa_s264.w;
        r3.w = (asint((r3.wwww + (8u).xxxx))).w;
        uint4 fxo_tmp_ssa_s265 = asuint((asfloat(g_sensorDataStatic.Load4(asuint(r3.wwww).x)).yxxx));
        r7.x = fxo_tmp_ssa_s265.x;
        r7.w = fxo_tmp_ssa_s265.w;
        r4.xz = (r7.xxxx >> (uint4(17u, 0u, 6u, 0u) & 31u)).xz;
    }
    else {
        uint4 fxo_tmp_ssa_s942 = asuint((asfloat(g_sensorDataStatic.Load4(asuint(r3.wwww).x)).xywz));
        r6.xyzw = fxo_tmp_ssa_s942.xyzw;
        r4.xz = (r6.zzzz >> (uint4(17u, 0u, 6u, 0u) & 31u)).xz;
    }
    r4.xz = ((r4.xxzx & uint4(32752u, 0u, 32752u, 0u))).xz;
    uint4 fxo_tmp_ssa_s266 = asuint((float4(f16tof32(asuint(r4.xzxx).x), f16tof32(asuint(r4.xzxx).y), f16tof32(asuint(r4.xzxx).z), f16tof32(asuint(r4.xzxx).w))));
    if (StickToTerrain == true) {
        uint4 fxo_tmp_ssa_s267 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r7.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
        uint4 fxo_tmp_ssa_s268 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w, fxo_tmp_ssa_s267.w)).w))));
        precise float4 fxo_tmp_precise_s269 = mad(asfloat(uint4(fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s268.z)), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
        uint4 fxo_tmp_expr_s271 = asuint(fxo_tmp_ssa_s270);
        uint4 fxo_tmp_expr_s272 = uint4(fxo_tmp_expr_s271.x, fxo_tmp_expr_s271.z, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.x);
        float4 fxo_tmp_expr_s273 = asfloat(fxo_tmp_expr_s272);
        float4 fxo_tmp_expr_s274 = dot(fxo_tmp_expr_s273.xyz, fxo_tmp_expr_s273.xyz).xxxx;
        uint4 fxo_tmp_ssa_s275 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s274).w, asuint(fxo_tmp_expr_s274).w, asuint(fxo_tmp_expr_s274).w, asuint(fxo_tmp_expr_s274).w)))));
        precise float4 fxo_tmp_precise_s276 = (asfloat(uint4(fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w, fxo_tmp_ssa_s275.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s270).x, asuint(fxo_tmp_ssa_s270).x, asuint(fxo_tmp_ssa_s270).z, asuint(fxo_tmp_ssa_s270).w)));
        uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
        uint4 fxo_tmp_expr_s278 = asuint(fxo_tmp_ssa_s277);
        uint4 fxo_tmp_expr_s279 = uint4(fxo_tmp_expr_s278.z, fxo_tmp_expr_s278.z, fxo_tmp_expr_s278.z, fxo_tmp_expr_s278.z);
        float4 fxo_tmp_expr_s280 = abs(asfloat(fxo_tmp_expr_s279));
        bool4 fxo_tmp_expr_s281 = (fxo_tmp_expr_s280 >= (0.99999f).xxxx);
        float4 fxo_tmp_expr_s282 = asfloat((fxo_tmp_expr_s281) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s283 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s282).w, asuint(fxo_tmp_expr_s282).w, asuint(fxo_tmp_expr_s282).w, asuint(fxo_tmp_expr_s282).w))) != 0u ? float4(1.0f, 0.0f, 0.0f, 0.0f) : float4(0.0f, 1.0f, 0.0f, 0.0f)));
        precise float4 fxo_tmp_precise_s284 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).w, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).z, asuint(fxo_tmp_ssa_s277).w)) * asfloat(uint4(fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.y, fxo_tmp_ssa_s283.z, fxo_tmp_ssa_s283.x)));
        uint4 fxo_tmp_ssa_s285 = asuint((fxo_tmp_precise_s284));
        precise float4 fxo_tmp_precise_s286 = mad(asfloat(uint4(fxo_tmp_ssa_s283.z, fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.y, fxo_tmp_ssa_s283.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).z, asuint(fxo_tmp_ssa_s277).w, asuint(fxo_tmp_ssa_s277).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s285).x, asuint(fxo_tmp_ssa_s285).y, asuint(fxo_tmp_ssa_s285).z, asuint(fxo_tmp_ssa_s285).x))));
        uint4 fxo_tmp_ssa_s287 = asuint((fxo_tmp_precise_s286));
        uint4 fxo_tmp_expr_s288 = asuint(fxo_tmp_ssa_s287);
        uint4 fxo_tmp_expr_s289 = uint4(fxo_tmp_expr_s288.x, fxo_tmp_expr_s288.y, fxo_tmp_expr_s288.z, fxo_tmp_expr_s288.x);
        float4 fxo_tmp_expr_s290 = asfloat(fxo_tmp_expr_s289);
        float4 fxo_tmp_expr_s291 = dot(fxo_tmp_expr_s290.xyz, fxo_tmp_expr_s290.xyz).xxxx;
        uint4 fxo_tmp_ssa_s292 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s291).w, asuint(fxo_tmp_expr_s291).w, asuint(fxo_tmp_expr_s291).w, asuint(fxo_tmp_expr_s291).w)))));
        precise float4 fxo_tmp_precise_s293 = (asfloat(uint4(fxo_tmp_ssa_s292.w, fxo_tmp_ssa_s292.w, fxo_tmp_ssa_s292.w, fxo_tmp_ssa_s292.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s287).x, asuint(fxo_tmp_ssa_s287).y, asuint(fxo_tmp_ssa_s287).z, asuint(fxo_tmp_ssa_s287).x)));
        uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
        precise float4 fxo_tmp_precise_s295 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).w, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).z, asuint(fxo_tmp_ssa_s277).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).x)));
        uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
        precise float4 fxo_tmp_precise_s297 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s277).z, asuint(fxo_tmp_ssa_s277).w, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s296).x, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).x))));
        uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
        uint4 fxo_tmp_ssa_s299 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_expr_s300 = uint4(r1.x, r1.y, r1.z, fxo_tmp_ssa_s299.w);
        uint4 fxo_tmp_expr_s301 = uint4(asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s298).x, asuint(fxo_tmp_ssa_s277).x, r6.w);
        float4 fxo_tmp_expr_s302 = dot(asfloat(fxo_tmp_expr_s300).xyzw, asfloat(fxo_tmp_expr_s301).xyzw).xxxx;
        uint4 fxo_tmp_ssa_s303 = asuint((max(asfloat(uint4(asuint(fxo_tmp_expr_s302).x, asuint(dot(asfloat(fxo_tmp_expr_s300).xyzw, asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s277).w, r7.w)).xyzw).xxxx).z, asuint(fxo_tmp_expr_s302).x, asuint(fxo_tmp_expr_s302).x)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx)));
        uint4 fxo_tmp_ssa_s304 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s303.x, fxo_tmp_ssa_s303.y, fxo_tmp_ssa_s303.x, fxo_tmp_ssa_s303.x)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zwzz)));
        precise float4 fxo_tmp_precise_s305 = (asfloat(uint4(fxo_tmp_ssa_s304.x, fxo_tmp_ssa_s304.y, fxo_tmp_ssa_s304.x, fxo_tmp_ssa_s304.x)) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xyxx));
        uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
        precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).y)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxxy);
        uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
        uint4 fxo_tmp_ssa_s309 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s308).z, asuint(fxo_tmp_ssa_s308).z, asuint(fxo_tmp_ssa_s308).z, asuint(fxo_tmp_ssa_s308).w)))));
        precise float4 fxo_tmp_precise_s310 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
        uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
        precise float4 fxo_tmp_precise_s312 = (asfloat(uint4(asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).y, asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).x)) + float4(-1.0f, -1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s313 = asuint((fxo_tmp_precise_s312));
        uint4 fxo_tmp_ssa_s314 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s309.z, fxo_tmp_ssa_s309.z, fxo_tmp_ssa_s309.z, fxo_tmp_ssa_s309.w)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
        uint4 fxo_tmp_ssa_s315 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).y)), asfloat(uint4(fxo_tmp_ssa_s314.z, fxo_tmp_ssa_s314.z, fxo_tmp_ssa_s314.z, fxo_tmp_ssa_s314.w)))));
        precise float4 fxo_tmp_precise_s316 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).x, asuint(fxo_tmp_ssa_s306).x)), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx, (-asfloat(uint4(fxo_tmp_ssa_s315.z, fxo_tmp_ssa_s315.w, fxo_tmp_ssa_s315.z, fxo_tmp_ssa_s315.z))));
        uint4 fxo_tmp_ssa_s317 = asuint((fxo_tmp_precise_s316));
        precise float4 fxo_tmp_precise_s318 = (asfloat(uint4(fxo_tmp_ssa_s315.z, fxo_tmp_ssa_s315.z, fxo_tmp_ssa_s315.z, fxo_tmp_ssa_s315.w)) + float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s319 = asuint((fxo_tmp_precise_s318));
        precise float4 fxo_tmp_precise_s320 = (asfloat(uint4(asuint(fxo_tmp_ssa_s319).z, asuint(fxo_tmp_ssa_s319).z, asuint(fxo_tmp_ssa_s319).z, asuint(fxo_tmp_ssa_s319).w)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw);
        uint4 fxo_tmp_ssa_s321 = asuint((fxo_tmp_precise_s320));
        uint4 fxo_tmp_ssa_s322 = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s321).z, asuint(fxo_tmp_ssa_s321).w, asuint(fxo_tmp_ssa_s321).z, asuint(fxo_tmp_ssa_s321).z)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
        precise float4 fxo_tmp_precise_s323 = (asfloat(uint4(fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
        uint4 fxo_tmp_ssa_s325 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).w)))));
        precise float4 fxo_tmp_precise_s326 = (asfloat(uint4(fxo_tmp_ssa_s325.y, fxo_tmp_ssa_s325.y, fxo_tmp_ssa_s325.y, fxo_tmp_ssa_s325.y)) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s327 = asuint((fxo_tmp_precise_s326));
        precise float4 fxo_tmp_precise_s328 = (asfloat(uint4(fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w, fxo_tmp_ssa_s322.w)) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s327).w, asuint(fxo_tmp_ssa_s327).w, asuint(fxo_tmp_ssa_s327).w, asuint(fxo_tmp_ssa_s327).w))));
        uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
        uint4 fxo_tmp_ssa_s330 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w, asuint(fxo_tmp_ssa_s329).w)))));
        precise float4 fxo_tmp_precise_s331 = mad(asfloat(uint4(fxo_tmp_ssa_s330.x, fxo_tmp_ssa_s330.x, fxo_tmp_ssa_s330.x, fxo_tmp_ssa_s325.y)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
        precise float4 fxo_tmp_precise_s333 = (asfloat(uint4(asuint(fxo_tmp_ssa_s332).z, asuint(fxo_tmp_ssa_s332).z, asuint(fxo_tmp_ssa_s332).z, asuint(fxo_tmp_ssa_s332).w)) + float4(0.0f, 0.0f, 0.5f, 0.5f));
        uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
        precise float4 fxo_tmp_precise_s335 = (asfloat(uint4(asuint(fxo_tmp_ssa_s334).z, asuint(fxo_tmp_ssa_s334).z, asuint(fxo_tmp_ssa_s334).z, asuint(fxo_tmp_ssa_s334).w)) * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy);
        uint4 fxo_tmp_ssa_s336 = asuint((fxo_tmp_precise_s335));
        precise float4 fxo_tmp_precise_s337 = (asfloat(uint4(fxo_tmp_ssa_s330.x, fxo_tmp_ssa_s325.y, fxo_tmp_ssa_s330.x, fxo_tmp_ssa_s330.x)) + float4(1.0f, 1.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
        precise float4 fxo_tmp_precise_s339 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s338).x, asuint(fxo_tmp_ssa_s338).y, asuint(fxo_tmp_ssa_s338).x, asuint(fxo_tmp_ssa_s338).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
        uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
        precise float4 fxo_tmp_precise_s341 = (asfloat(uint4(asuint(fxo_tmp_ssa_s340).x, asuint(fxo_tmp_ssa_s340).y, asuint(fxo_tmp_ssa_s340).x, asuint(fxo_tmp_ssa_s340).x)) + float4(-0.5f, -0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
        precise float4 fxo_tmp_precise_s343 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s342).x, asuint(fxo_tmp_ssa_s342).y, asuint(fxo_tmp_ssa_s342).x, asuint(fxo_tmp_ssa_s342).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s336).z, asuint(fxo_tmp_ssa_s336).w, asuint(fxo_tmp_ssa_s336).z, asuint(fxo_tmp_ssa_s336).z))));
        uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));
        precise float4 fxo_tmp_precise_s345 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s317).x, asuint(fxo_tmp_ssa_s317).y, asuint(fxo_tmp_ssa_s317).x, asuint(fxo_tmp_ssa_s317).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s344).x, asuint(fxo_tmp_ssa_s344).y, asuint(fxo_tmp_ssa_s344).x, asuint(fxo_tmp_ssa_s344).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s336).z, asuint(fxo_tmp_ssa_s336).w, asuint(fxo_tmp_ssa_s336).z, asuint(fxo_tmp_ssa_s336).z)));
        uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
        uint4 fxo_tmp_ssa_s347 = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s346).x, asuint(fxo_tmp_ssa_s346).y, asuint(fxo_tmp_ssa_s346).x, asuint(fxo_tmp_ssa_s346).x)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
        precise float4 fxo_tmp_precise_s348 = (asfloat(uint4(fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w, fxo_tmp_ssa_s347.w)) + float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).wwww);
        uint4 fxo_tmp_ssa_s349 = asuint((fxo_tmp_precise_s348));
        precise float4 fxo_tmp_precise_s350 = (asfloat(r2.yyyy) + (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s351 = asuint((fxo_tmp_precise_s350));
        precise float4 fxo_tmp_precise_s352 = mad(asfloat(uint4(r4.y, r4.y, r4.y, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w)), (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s353 = asuint((fxo_tmp_precise_s352));
        precise float4 fxo_tmp_precise_s354 = (asfloat(uint4(asuint(fxo_tmp_ssa_s353).w, asuint(fxo_tmp_ssa_s353).w, asuint(fxo_tmp_ssa_s353).w, asuint(fxo_tmp_ssa_s353).w)) * asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s355 = asuint((fxo_tmp_precise_s354));
        precise float4 fxo_tmp_precise_s356 = (asfloat(r0.wwww) * asfloat(uint4(asuint(fxo_tmp_ssa_s355).w, asuint(fxo_tmp_ssa_s355).w, asuint(fxo_tmp_ssa_s355).w, asuint(fxo_tmp_ssa_s355).w)));
        uint4 fxo_tmp_ssa_s357 = asuint((fxo_tmp_precise_s356));
        uint4 fxo_tmp_ssa_s358 = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s298).x, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s294).z)).xyz).xxxx);
        uint4 fxo_tmp_ssa_s359 = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s277).z, asuint(fxo_tmp_ssa_s294).x)).xyz).xxxx);
        uint4 fxo_tmp_ssa_s360 = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s277).w, asuint(fxo_tmp_ssa_s294).y)).xyz).xxxx);
        uint4 fxo_tmp_ssa_s361 = asuint(dot(asfloat(uint4(r1.x, r1.y, r1.z, fxo_tmp_ssa_s299.w)).xyzw, asfloat(uint4(asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s298).x, asuint(fxo_tmp_ssa_s277).x, r6.w)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s362 = asuint(dot(asfloat(uint4(r1.x, r1.y, r1.z, fxo_tmp_ssa_s299.w)).xyzw, asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s277).w, r7.w)).xyzw).xxxx);
        r0.w = asuint(fxo_tmp_ssa_s357).w;
        r1.x = fxo_tmp_ssa_s358.x;
        r1.y = fxo_tmp_ssa_s359.y;
        r1.z = fxo_tmp_ssa_s360.z;
        r1.w = asuint(fxo_tmp_ssa_s355).w;
        r3.w = asuint(fxo_tmp_ssa_s327).w;
        r4.xzw = asuint(fxo_tmp_ssa_s277).xzw;
        r5.xy = asuint(fxo_tmp_ssa_s346).xy;
        r5.zw = asuint(fxo_tmp_ssa_s336).zw;
        r6.xy = asuint(fxo_tmp_ssa_s344).xy;
        r6.z = asuint(fxo_tmp_ssa_s277).x;
        r7.x = asuint(fxo_tmp_ssa_s294).y;
        r7.y = asuint(fxo_tmp_ssa_s298).z;
        r7.z = asuint(fxo_tmp_ssa_s277).w;
        r8.xyz = asuint(fxo_tmp_ssa_s294).xyz;
        r9.x = asuint(fxo_tmp_ssa_s294).x;
        r9.y = asuint(fxo_tmp_ssa_s298).y;
        r9.z = asuint(fxo_tmp_ssa_s277).z;
        r10.x = fxo_tmp_ssa_s361.x;
        r10.y = asuint(fxo_tmp_ssa_s349).y;
        r10.z = fxo_tmp_ssa_s362.z;
    }
    else {
        uint4 fxo_tmp_ssa_s943 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r6.zzzz) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
        uint4 fxo_tmp_ssa_s944 = asuint((float4(f16tof32(asuint(uint4(fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w)).x), f16tof32(asuint(uint4(fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w)).y), f16tof32(asuint(uint4(fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w)).z), f16tof32(asuint(uint4(fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w, fxo_tmp_ssa_s943.w)).w))));
        precise float4 fxo_tmp_precise_s945 = mad(asfloat(uint4(fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.x, fxo_tmp_ssa_s266.y, fxo_tmp_ssa_s944.z)), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s946 = asuint((fxo_tmp_precise_s945));
        uint4 fxo_tmp_expr_s947 = asuint(fxo_tmp_ssa_s946);
        uint4 fxo_tmp_expr_s948 = uint4(fxo_tmp_expr_s947.x, fxo_tmp_expr_s947.z, fxo_tmp_expr_s947.w, fxo_tmp_expr_s947.x);
        float4 fxo_tmp_expr_s949 = asfloat(fxo_tmp_expr_s948);
        float4 fxo_tmp_expr_s950 = dot(fxo_tmp_expr_s949.xyz, fxo_tmp_expr_s949.xyz).xxxx;
        uint4 fxo_tmp_ssa_s951 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s950).w, asuint(fxo_tmp_expr_s950).w, asuint(fxo_tmp_expr_s950).w, asuint(fxo_tmp_expr_s950).w)))));
        precise float4 fxo_tmp_precise_s952 = (asfloat(uint4(fxo_tmp_ssa_s951.w, fxo_tmp_ssa_s951.w, fxo_tmp_ssa_s951.w, fxo_tmp_ssa_s951.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s946).x, asuint(fxo_tmp_ssa_s946).x, asuint(fxo_tmp_ssa_s946).z, asuint(fxo_tmp_ssa_s946).w)));
        uint4 fxo_tmp_ssa_s953 = asuint((fxo_tmp_precise_s952));
        uint4 fxo_tmp_expr_s954 = asuint(fxo_tmp_ssa_s953);
        uint4 fxo_tmp_expr_s955 = uint4(fxo_tmp_expr_s954.z, fxo_tmp_expr_s954.z, fxo_tmp_expr_s954.z, fxo_tmp_expr_s954.z);
        float4 fxo_tmp_expr_s956 = abs(asfloat(fxo_tmp_expr_s955));
        bool4 fxo_tmp_expr_s957 = (fxo_tmp_expr_s956 >= (0.99999f).xxxx);
        float4 fxo_tmp_expr_s958 = asfloat((fxo_tmp_expr_s957) ? 0xffffffffu : 0u);
        uint4 fxo_tmp_ssa_s959 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s958).w, asuint(fxo_tmp_expr_s958).w, asuint(fxo_tmp_expr_s958).w, asuint(fxo_tmp_expr_s958).w))) != 0u ? float4(1.0f, 0.0f, 0.0f, 0.0f) : float4(0.0f, 1.0f, 0.0f, 0.0f)));
        precise float4 fxo_tmp_precise_s960 = (asfloat(uint4(asuint(fxo_tmp_ssa_s953).w, asuint(fxo_tmp_ssa_s953).x, asuint(fxo_tmp_ssa_s953).z, asuint(fxo_tmp_ssa_s953).w)) * asfloat(uint4(fxo_tmp_ssa_s959.x, fxo_tmp_ssa_s959.y, fxo_tmp_ssa_s959.z, fxo_tmp_ssa_s959.x)));
        uint4 fxo_tmp_ssa_s961 = asuint((fxo_tmp_precise_s960));
        precise float4 fxo_tmp_precise_s962 = mad(asfloat(uint4(fxo_tmp_ssa_s959.z, fxo_tmp_ssa_s959.x, fxo_tmp_ssa_s959.y, fxo_tmp_ssa_s959.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s953).x, asuint(fxo_tmp_ssa_s953).z, asuint(fxo_tmp_ssa_s953).w, asuint(fxo_tmp_ssa_s953).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s961).x, asuint(fxo_tmp_ssa_s961).y, asuint(fxo_tmp_ssa_s961).z, asuint(fxo_tmp_ssa_s961).x))));
        uint4 fxo_tmp_ssa_s963 = asuint((fxo_tmp_precise_s962));
        uint4 fxo_tmp_expr_s964 = asuint(fxo_tmp_ssa_s963);
        uint4 fxo_tmp_expr_s965 = uint4(fxo_tmp_expr_s964.x, fxo_tmp_expr_s964.y, fxo_tmp_expr_s964.z, fxo_tmp_expr_s964.x);
        float4 fxo_tmp_expr_s966 = asfloat(fxo_tmp_expr_s965);
        float4 fxo_tmp_expr_s967 = dot(fxo_tmp_expr_s966.xyz, fxo_tmp_expr_s966.xyz).xxxx;
        uint4 fxo_tmp_ssa_s968 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s967).w, asuint(fxo_tmp_expr_s967).w, asuint(fxo_tmp_expr_s967).w, asuint(fxo_tmp_expr_s967).w)))));
        precise float4 fxo_tmp_precise_s969 = (asfloat(uint4(fxo_tmp_ssa_s968.w, fxo_tmp_ssa_s968.w, fxo_tmp_ssa_s968.w, fxo_tmp_ssa_s968.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s963).x, asuint(fxo_tmp_ssa_s963).y, asuint(fxo_tmp_ssa_s963).z, asuint(fxo_tmp_ssa_s963).x)));
        uint4 fxo_tmp_ssa_s970 = asuint((fxo_tmp_precise_s969));
        precise float4 fxo_tmp_precise_s971 = (asfloat(uint4(asuint(fxo_tmp_ssa_s953).w, asuint(fxo_tmp_ssa_s953).x, asuint(fxo_tmp_ssa_s953).z, asuint(fxo_tmp_ssa_s953).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s970).x, asuint(fxo_tmp_ssa_s970).y, asuint(fxo_tmp_ssa_s970).z, asuint(fxo_tmp_ssa_s970).x)));
        uint4 fxo_tmp_ssa_s972 = asuint((fxo_tmp_precise_s971));
        precise float4 fxo_tmp_precise_s973 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s953).z, asuint(fxo_tmp_ssa_s953).w, asuint(fxo_tmp_ssa_s953).x, asuint(fxo_tmp_ssa_s953).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s970).y, asuint(fxo_tmp_ssa_s970).z, asuint(fxo_tmp_ssa_s970).x, asuint(fxo_tmp_ssa_s970).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s972).x, asuint(fxo_tmp_ssa_s972).y, asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).x))));
        uint4 fxo_tmp_ssa_s974 = asuint((fxo_tmp_precise_s973));
        uint4 fxo_tmp_ssa_s299 = asuint(((1.0f).xxxx));
        r1.w = fxo_tmp_ssa_s299.w;
        r3.w = fxo_tmp_ssa_s968.w;
        r4.xzw = asuint(fxo_tmp_ssa_s953).xzw;
        r7.xyz = asuint(fxo_tmp_ssa_s970).xyz;
        r8.xyz = asuint(fxo_tmp_ssa_s974).xyz;
        r9.x = asuint(fxo_tmp_ssa_s970).z;
        r9.y = asuint(fxo_tmp_ssa_s974).x;
        r9.z = asuint(fxo_tmp_ssa_s953).x;
    }
    if (StickToTerrain == false) {
        r9.w = r6.xxxx.w;
        r10.x = asuint(dot(asfloat(r1).xyzw, asfloat(r9).xyzw).xxxx).x;
        r11.x = r7.xxxx.x;
        r11.y = r8.yyyy.y;
        r11.z = r4.zzzz.z;
        r11.w = r6.yyyy.w;
        r10.y = asuint(dot(asfloat(r1).xyzw, asfloat(r11).xyzw).xxxx).y;
        r6.x = r7.yyyy.x;
        r6.y = r8.zzzz.y;
        r6.z = r4.wwww.z;
        precise float4 fxo_tmp_precise_s350 = (asfloat(r2.yyyy) + (-1.0f).xxxx);
        uint4 fxo_tmp_ssa_s351 = asuint((fxo_tmp_precise_s350));
        precise float4 fxo_tmp_precise_s975 = mad(asfloat(r4.yyyy), asfloat(uint4(asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w, asuint(fxo_tmp_ssa_s351).w)), (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s976 = asuint((fxo_tmp_precise_s975));
        precise float4 fxo_tmp_precise_s977 = (asfloat(uint4(asuint(fxo_tmp_ssa_s976).w, asuint(fxo_tmp_ssa_s976).w, asuint(fxo_tmp_ssa_s976).w, asuint(fxo_tmp_ssa_s976).w)) * asfloat(r2.xxxx));
        uint4 fxo_tmp_ssa_s978 = asuint((fxo_tmp_precise_s977));
        precise float4 fxo_tmp_precise_s979 = (asfloat(r0.wwww) * asfloat(uint4(asuint(fxo_tmp_ssa_s978).w, asuint(fxo_tmp_ssa_s978).w, asuint(fxo_tmp_ssa_s978).w, asuint(fxo_tmp_ssa_s978).w)));
        uint4 fxo_tmp_ssa_s980 = asuint((fxo_tmp_precise_s979));
        uint4 fxo_tmp_ssa_s981 = asuint(dot(asfloat(r1).xyzw, asfloat(r6).xyzw).xxxx);
        r0.w = asuint(fxo_tmp_ssa_s980).w;
        r1.x = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(r9.xyzx).xyz).xxxx).x;
        r1.y = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(r11.xyzx).xyz).xxxx).y;
        r1.z = asuint(dot(asfloat(r5.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx).z;
        r1.w = asuint(fxo_tmp_ssa_s978).w;
        r10.z = fxo_tmp_ssa_s981.z;
    }
    if (asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).zzzz)).x) != 0u) {
        r1.w = (asint((r2.zzzz + (48u).xxxx))).w;
        r5.xyzw = asuint((asfloat(g_sensorDataStatic.Load4(asuint(r1.wwww).x)).xyzw)).xyzw;
        r1.w = ((r5.wwww & (65535u).xxxx)).w;
        r2.x = (r5.wwww >> ((16u).xxxx & 31u)).x;
        r1.w = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w)))).w;
        r2.x = asuint((float4(f16tof32(asuint(r2.xxxx).x), f16tof32(asuint(r2.xxxx).y), f16tof32(asuint(r2.xxxx).z), f16tof32(asuint(r2.xxxx).w)))).x;
        r1.w = asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r1.wwww) : (1.0f).xxxx)).w;
        r3.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r4.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
        r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
        r4.y = (r3.wwww >> (r4.yyyy & 31u)).y;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r4.yyyy)))).w;
        r3.w = ((r3.wwww * asuint((5.638329e-29f).xxxx))).w;
        r4.y = (r3.wwww >> ((22u).xxxx & 31u)).y;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r4.yyyy)))).w;
        r4.y = (r3.wwww >> ((9u).xxxx & 31u)).y;
        r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s551 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s552 = asuint((fxo_tmp_precise_s551));
                r4.y = fxo_tmp_ssa_s552.y;
            }
            else {
                precise float4 fxo_tmp_precise_s827 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s828 = asuint((fxo_tmp_precise_s827));
                r4.y = fxo_tmp_ssa_s828.y;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s982 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s983 = asuint((fxo_tmp_precise_s982));
                r4.y = fxo_tmp_ssa_s983.y;
            }
            else {
                precise float4 fxo_tmp_precise_s1097 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1098 = asuint((fxo_tmp_precise_s1097));
                r4.y = fxo_tmp_ssa_s1098.y;
            }
        }
        if (asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s574 = mad(asfloat(r4.yyyy), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s575 = asuint((fxo_tmp_precise_s574));
                    r6.x = fxo_tmp_ssa_s575.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s850 = mad(asfloat(r4.yyyy), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s851 = asuint((fxo_tmp_precise_s850));
                    r6.x = fxo_tmp_ssa_s851.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1005 = mad(asfloat(r4.yyyy), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1006 = asuint((fxo_tmp_precise_s1005));
                    r6.x = fxo_tmp_ssa_s1006.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s1120 = mad(asfloat(r4.yyyy), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1121 = asuint((fxo_tmp_precise_s1120));
                    r6.x = fxo_tmp_ssa_s1121.x;
                }
            }
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).yyyy)).z;
            r4.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s553 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s554 = asuint((fxo_tmp_precise_s553));
                r5.w = fxo_tmp_ssa_s554.w;
                precise float4 fxo_tmp_precise_s555 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.wwww)));
                uint4 fxo_tmp_ssa_s556 = asuint((fxo_tmp_precise_s555));
                r6.x = fxo_tmp_ssa_s556.x;
                precise float4 fxo_tmp_precise_s557 = mad(asfloat(r4.yyyy), asfloat(r6.xxxx), asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s558 = asuint((fxo_tmp_precise_s557));
                r4.y = fxo_tmp_ssa_s558.y;
            }
            else {
                precise float4 fxo_tmp_precise_s829 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s830 = asuint((fxo_tmp_precise_s829));
                r5.w = fxo_tmp_ssa_s830.w;
                precise float4 fxo_tmp_precise_s831 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.wwww)));
                uint4 fxo_tmp_ssa_s832 = asuint((fxo_tmp_precise_s831));
                r6.x = fxo_tmp_ssa_s832.x;
                precise float4 fxo_tmp_precise_s833 = mad(asfloat(r4.yyyy), asfloat(r6.xxxx), asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s834 = asuint((fxo_tmp_precise_s833));
                r4.y = fxo_tmp_ssa_s834.y;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s984 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s985 = asuint((fxo_tmp_precise_s984));
                r5.w = fxo_tmp_ssa_s985.w;
                precise float4 fxo_tmp_precise_s986 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.wwww)));
                uint4 fxo_tmp_ssa_s987 = asuint((fxo_tmp_precise_s986));
                r6.x = fxo_tmp_ssa_s987.x;
                precise float4 fxo_tmp_precise_s988 = mad(asfloat(r4.yyyy), asfloat(r6.xxxx), asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s989 = asuint((fxo_tmp_precise_s988));
                r4.y = fxo_tmp_ssa_s989.y;
            }
            else {
                precise float4 fxo_tmp_precise_s1099 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s1100 = asuint((fxo_tmp_precise_s1099));
                r5.w = fxo_tmp_ssa_s1100.w;
                precise float4 fxo_tmp_precise_s1101 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.wwww)));
                uint4 fxo_tmp_ssa_s1102 = asuint((fxo_tmp_precise_s1101));
                r6.x = fxo_tmp_ssa_s1102.x;
                precise float4 fxo_tmp_precise_s1103 = mad(asfloat(r4.yyyy), asfloat(r6.xxxx), asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s1104 = asuint((fxo_tmp_precise_s1103));
                r4.y = fxo_tmp_ssa_s1104.y;
            }
        }
        if (asuint((asuint(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s576 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s577 = asuint((fxo_tmp_precise_s576));
                    r6.x = fxo_tmp_ssa_s577.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s852 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s853 = asuint((fxo_tmp_precise_s852));
                    r6.x = fxo_tmp_ssa_s853.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1007 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1008 = asuint((fxo_tmp_precise_s1007));
                    r6.x = fxo_tmp_ssa_s1008.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s1122 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1123 = asuint((fxo_tmp_precise_s1122));
                    r6.x = fxo_tmp_ssa_s1123.x;
                }
            }
            r6.y = asuint(((0.5f).xxxx)).y;
            r6.z = asuint((float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).wwww)).z;
            r5.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s578 = (asfloat(r4.yyyy) * asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s579 = asuint((fxo_tmp_precise_s578));
                    r4.y = fxo_tmp_ssa_s579.y;
                }
                else {
                    precise float4 fxo_tmp_precise_s854 = (asfloat(r4.yyyy) * asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s855 = asuint((fxo_tmp_precise_s854));
                    r4.y = fxo_tmp_ssa_s855.y;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1009 = (asfloat(r4.yyyy) * asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s1010 = asuint((fxo_tmp_precise_s1009));
                    r4.y = fxo_tmp_ssa_s1010.y;
                }
                else {
                    precise float4 fxo_tmp_precise_s1124 = (asfloat(r4.yyyy) * asfloat(r5.wwww));
                    uint4 fxo_tmp_ssa_s1125 = asuint((fxo_tmp_precise_s1124));
                    r4.y = fxo_tmp_ssa_s1125.y;
                }
            }
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s559 = (asfloat(r0.wwww) * asfloat(r4.yyyy));
                uint4 fxo_tmp_ssa_s560 = asuint((fxo_tmp_precise_s559));
                r4.y = fxo_tmp_ssa_s560.y;
            }
            else {
                precise float4 fxo_tmp_precise_s835 = (asfloat(r0.wwww) * asfloat(r4.yyyy));
                uint4 fxo_tmp_ssa_s836 = asuint((fxo_tmp_precise_s835));
                r4.y = fxo_tmp_ssa_s836.y;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s990 = (asfloat(r0.wwww) * asfloat(r4.yyyy));
                uint4 fxo_tmp_ssa_s991 = asuint((fxo_tmp_precise_s990));
                r4.y = fxo_tmp_ssa_s991.y;
            }
            else {
                precise float4 fxo_tmp_precise_s1105 = (asfloat(r0.wwww) * asfloat(r4.yyyy));
                uint4 fxo_tmp_ssa_s1106 = asuint((fxo_tmp_precise_s1105));
                r4.y = fxo_tmp_ssa_s1106.y;
            }
        }
        r5.w = asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(r2.wwww) : asfloat(r3.wwww))).w;
        r5.w = (((r5.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r6.x = (r5.wwww >> ((28u).xxxx & 31u)).x;
        r6.x = (asint((r6.xxxx + (4u).xxxx))).x;
        r6.x = (r5.wwww >> (r6.xxxx & 31u)).x;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.xxxx)))).w;
        r5.w = ((r5.wwww * asuint((5.638329e-29f).xxxx))).w;
        r6.x = (r5.wwww >> ((22u).xxxx & 31u)).x;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.xxxx)))).w;
        r5.w = (r5.wwww >> ((9u).xxxx & 31u)).w;
        r5.w = (asint((r5.wwww + (1065353216u).xxxx))).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s561 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s562 = asuint((fxo_tmp_precise_s561));
                r5.w = fxo_tmp_ssa_s562.w;
                precise float4 fxo_tmp_expr_s563 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
                precise float4 fxo_tmp_precise_s564 = ((-fxo_tmp_expr_s563.xxxx) + fxo_tmp_expr_s563.yyyy);
                uint4 fxo_tmp_ssa_s565 = asuint((fxo_tmp_precise_s564));
                r6.x = fxo_tmp_ssa_s565.x;
                precise float4 fxo_tmp_precise_s566 = mad(asfloat(r5.wwww), asfloat(r6.xxxx), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
                uint4 fxo_tmp_ssa_s567 = asuint((fxo_tmp_precise_s566));
                r5.w = fxo_tmp_ssa_s567.w;
            }
            else {
                precise float4 fxo_tmp_precise_s837 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s838 = asuint((fxo_tmp_precise_s837));
                r5.w = fxo_tmp_ssa_s838.w;
                precise float4 fxo_tmp_expr_s839 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
                precise float4 fxo_tmp_precise_s840 = ((-fxo_tmp_expr_s839.xxxx) + fxo_tmp_expr_s839.yyyy);
                uint4 fxo_tmp_ssa_s841 = asuint((fxo_tmp_precise_s840));
                r6.x = fxo_tmp_ssa_s841.x;
                precise float4 fxo_tmp_precise_s842 = mad(asfloat(r5.wwww), asfloat(r6.xxxx), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
                uint4 fxo_tmp_ssa_s843 = asuint((fxo_tmp_precise_s842));
                r5.w = fxo_tmp_ssa_s843.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s992 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s993 = asuint((fxo_tmp_precise_s992));
                r5.w = fxo_tmp_ssa_s993.w;
                precise float4 fxo_tmp_expr_s994 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
                precise float4 fxo_tmp_precise_s995 = ((-fxo_tmp_expr_s994.xxxx) + fxo_tmp_expr_s994.yyyy);
                uint4 fxo_tmp_ssa_s996 = asuint((fxo_tmp_precise_s995));
                r6.x = fxo_tmp_ssa_s996.x;
                precise float4 fxo_tmp_precise_s997 = mad(asfloat(r5.wwww), asfloat(r6.xxxx), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
                uint4 fxo_tmp_ssa_s998 = asuint((fxo_tmp_precise_s997));
                r5.w = fxo_tmp_ssa_s998.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1107 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1108 = asuint((fxo_tmp_precise_s1107));
                r5.w = fxo_tmp_ssa_s1108.w;
                precise float4 fxo_tmp_expr_s1109 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
                precise float4 fxo_tmp_precise_s1110 = ((-fxo_tmp_expr_s1109.xxxx) + fxo_tmp_expr_s1109.yyyy);
                uint4 fxo_tmp_ssa_s1111 = asuint((fxo_tmp_precise_s1110));
                r6.x = fxo_tmp_ssa_s1111.x;
                precise float4 fxo_tmp_precise_s1112 = mad(asfloat(r5.wwww), asfloat(r6.xxxx), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
                uint4 fxo_tmp_ssa_s1113 = asuint((fxo_tmp_precise_s1112));
                r5.w = fxo_tmp_ssa_s1113.w;
            }
        }
        r3.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r6.x = (r3.wwww >> ((28u).xxxx & 31u)).x;
        r6.x = (asint((r6.xxxx + (4u).xxxx))).x;
        r6.x = (r3.wwww >> (r6.xxxx & 31u)).x;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r6.xxxx)))).w;
        r3.w = ((r3.wwww * asuint((5.638329e-29f).xxxx))).w;
        r6.x = (r3.wwww >> ((22u).xxxx & 31u)).x;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r6.xxxx)))).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s568 = (asfloat(r5.xxxx) * asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s569 = asuint((fxo_tmp_precise_s568));
                r5.x = fxo_tmp_ssa_s569.x;
                precise float4 fxo_tmp_precise_s570 = (asfloat(r4.xxzw) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s571 = asuint((fxo_tmp_precise_s570));
                r4.xzw = fxo_tmp_ssa_s571.xzw;
                precise float4 fxo_tmp_precise_s572 = mad(asfloat(r1.xyzx), asfloat(r4.yyyy), asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s573 = asuint((fxo_tmp_precise_s572));
                r4.xyz = fxo_tmp_ssa_s573.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s844 = (asfloat(r5.xxxx) * asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s845 = asuint((fxo_tmp_precise_s844));
                r5.x = fxo_tmp_ssa_s845.x;
                precise float4 fxo_tmp_precise_s846 = (asfloat(r4.xxzw) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s847 = asuint((fxo_tmp_precise_s846));
                r4.xzw = fxo_tmp_ssa_s847.xzw;
                precise float4 fxo_tmp_precise_s848 = mad(asfloat(r1.xyzx), asfloat(r4.yyyy), asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s849 = asuint((fxo_tmp_precise_s848));
                r4.xyz = fxo_tmp_ssa_s849.xyz;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s999 = (asfloat(r5.xxxx) * asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s1000 = asuint((fxo_tmp_precise_s999));
                r5.x = fxo_tmp_ssa_s1000.x;
                precise float4 fxo_tmp_precise_s1001 = (asfloat(r4.xxzw) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1002 = asuint((fxo_tmp_precise_s1001));
                r4.xzw = fxo_tmp_ssa_s1002.xzw;
                precise float4 fxo_tmp_precise_s1003 = mad(asfloat(r1.xyzx), asfloat(r4.yyyy), asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s1004 = asuint((fxo_tmp_precise_s1003));
                r4.xyz = fxo_tmp_ssa_s1004.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s1114 = (asfloat(r5.xxxx) * asfloat(r5.wwww));
                uint4 fxo_tmp_ssa_s1115 = asuint((fxo_tmp_precise_s1114));
                r5.x = fxo_tmp_ssa_s1115.x;
                precise float4 fxo_tmp_precise_s1116 = (asfloat(r4.xxzw) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1117 = asuint((fxo_tmp_precise_s1116));
                r4.xzw = fxo_tmp_ssa_s1117.xzw;
                precise float4 fxo_tmp_precise_s1118 = mad(asfloat(r1.xyzx), asfloat(r4.yyyy), asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s1119 = asuint((fxo_tmp_precise_s1118));
                r4.xyz = fxo_tmp_ssa_s1119.xyz;
            }
        }
        if (asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).xxxx)).x) != 0u) {
            r5.xw = (r5.yyyy >> (uint4(17u, 0u, 0u, 6u) & 31u)).xw;
            r5.xw = ((r5.xxxw & uint4(32752u, 0u, 0u, 32752u))).xw;
            r6.xy = asuint((float4(f16tof32(asuint(r5.xwxx).x), f16tof32(asuint(r5.xwxx).y), f16tof32(asuint(r5.xwxx).z), f16tof32(asuint(r5.xwxx).w)))).xy;
            r4.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r5.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
            r6.z = asuint((float4(f16tof32(asuint(r4.wwww).x), f16tof32(asuint(r4.wwww).y), f16tof32(asuint(r4.wwww).z), f16tof32(asuint(r4.wwww).w)))).z;
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s580 = mad(asfloat(r6.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s581 = asuint((fxo_tmp_precise_s580));
                    r5.xyw = fxo_tmp_ssa_s581.xyw;
                    precise float4 fxo_tmp_precise_s582 = (asfloat(r5.zzzz) * asfloat(r5.xywx));
                    uint4 fxo_tmp_ssa_s583 = asuint((fxo_tmp_precise_s582));
                    r5.xyz = fxo_tmp_ssa_s583.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s856 = mad(asfloat(r6.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s857 = asuint((fxo_tmp_precise_s856));
                    r5.xyw = fxo_tmp_ssa_s857.xyw;
                    precise float4 fxo_tmp_precise_s858 = (asfloat(r5.zzzz) * asfloat(r5.xywx));
                    uint4 fxo_tmp_ssa_s859 = asuint((fxo_tmp_precise_s858));
                    r5.xyz = fxo_tmp_ssa_s859.xyz;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1011 = mad(asfloat(r6.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s1012 = asuint((fxo_tmp_precise_s1011));
                    r5.xyw = fxo_tmp_ssa_s1012.xyw;
                    precise float4 fxo_tmp_precise_s1013 = (asfloat(r5.zzzz) * asfloat(r5.xywx));
                    uint4 fxo_tmp_ssa_s1014 = asuint((fxo_tmp_precise_s1013));
                    r5.xyz = fxo_tmp_ssa_s1014.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s1126 = mad(asfloat(r6.xyxz), float4(2.0f, 2.0f, 0.0f, 2.0f), float4(-1.0f, -1.0f, 0.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s1127 = asuint((fxo_tmp_precise_s1126));
                    r5.xyw = fxo_tmp_ssa_s1127.xyw;
                    precise float4 fxo_tmp_precise_s1128 = (asfloat(r5.zzzz) * asfloat(r5.xywx));
                    uint4 fxo_tmp_ssa_s1129 = asuint((fxo_tmp_precise_s1128));
                    r5.xyz = fxo_tmp_ssa_s1129.xyz;
                }
            }
            r4.w = (((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
            r5.w = (r4.wwww >> ((28u).xxxx & 31u)).w;
            r5.w = (asint((r5.wwww + (4u).xxxx))).w;
            r5.w = (r4.wwww >> (r5.wwww & 31u)).w;
            r4.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.wwww)))).w;
            r4.w = ((r4.wwww * asuint((5.638329e-29f).xxxx))).w;
            r5.w = (r4.wwww >> ((22u).xxxx & 31u)).w;
            r3.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.wwww)))).w;
            r4.w = (r3.wwww >> ((9u).xxxx & 31u)).w;
            r4.w = (asint((r4.wwww + (1065353216u).xxxx))).w;
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s584 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s585 = asuint((fxo_tmp_precise_s584));
                    r4.w = fxo_tmp_ssa_s585.w;
                    precise float4 fxo_tmp_precise_s586 = mad(asfloat(r5.xyzx), asfloat(r4.wwww), asfloat(r10.xyzx));
                    uint4 fxo_tmp_ssa_s587 = asuint((fxo_tmp_precise_s586));
                    r10.xyz = fxo_tmp_ssa_s587.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s860 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s861 = asuint((fxo_tmp_precise_s860));
                    r4.w = fxo_tmp_ssa_s861.w;
                    precise float4 fxo_tmp_precise_s862 = mad(asfloat(r5.xyzx), asfloat(r4.wwww), asfloat(r10.xyzx));
                    uint4 fxo_tmp_ssa_s863 = asuint((fxo_tmp_precise_s862));
                    r10.xyz = fxo_tmp_ssa_s863.xyz;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1015 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s1016 = asuint((fxo_tmp_precise_s1015));
                    r4.w = fxo_tmp_ssa_s1016.w;
                    precise float4 fxo_tmp_precise_s1017 = mad(asfloat(r5.xyzx), asfloat(r4.wwww), asfloat(r10.xyzx));
                    uint4 fxo_tmp_ssa_s1018 = asuint((fxo_tmp_precise_s1017));
                    r10.xyz = fxo_tmp_ssa_s1018.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s1130 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s1131 = asuint((fxo_tmp_precise_s1130));
                    r4.w = fxo_tmp_ssa_s1131.w;
                    precise float4 fxo_tmp_precise_s1132 = mad(asfloat(r5.xyzx), asfloat(r4.wwww), asfloat(r10.xyzx));
                    uint4 fxo_tmp_ssa_s1133 = asuint((fxo_tmp_precise_s1132));
                    r10.xyz = fxo_tmp_ssa_s1133.xyz;
                }
            }
        }
    }
    else {
        r4.w = (((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r5.x = (r4.wwww >> ((28u).xxxx & 31u)).x;
        r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
        r5.x = (r4.wwww >> (r5.xxxx & 31u)).x;
        r4.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.xxxx)))).w;
        r4.w = ((r4.wwww * asuint((5.638329e-29f).xxxx))).w;
        r5.x = (r4.wwww >> ((22u).xxxx & 31u)).x;
        r3.w = ((uint4)((asuint(r4.wwww) ^ asuint(r5.xxxx)))).w;
        r4.w = (r3.wwww >> ((9u).xxxx & 31u)).w;
        r4.w = (asint((r4.wwww + (1065353216u).xxxx))).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s588 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s589 = asuint((fxo_tmp_precise_s588));
                r4.w = fxo_tmp_ssa_s589.w;
            }
            else {
                precise float4 fxo_tmp_precise_s864 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s865 = asuint((fxo_tmp_precise_s864));
                r4.w = fxo_tmp_ssa_s865.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1019 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1020 = asuint((fxo_tmp_precise_s1019));
                r4.w = fxo_tmp_ssa_s1020.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1134 = (asfloat(r4.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1135 = asuint((fxo_tmp_precise_s1134));
                r4.w = fxo_tmp_ssa_s1135.w;
            }
        }
        if (asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s600 = mad(asfloat(r4.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s601 = asuint((fxo_tmp_precise_s600));
                    r5.x = fxo_tmp_ssa_s601.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s876 = mad(asfloat(r4.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s877 = asuint((fxo_tmp_precise_s876));
                    r5.x = fxo_tmp_ssa_s877.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1031 = mad(asfloat(r4.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1032 = asuint((fxo_tmp_precise_s1031));
                    r5.x = fxo_tmp_ssa_s1032.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s1146 = mad(asfloat(r4.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1147 = asuint((fxo_tmp_precise_s1146));
                    r5.x = fxo_tmp_ssa_s1147.x;
                }
            }
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).yyyy)).z;
            r4.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s590 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s591 = asuint((fxo_tmp_precise_s590));
                r5.x = fxo_tmp_ssa_s591.x;
                precise float4 fxo_tmp_precise_s592 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.xxxx)));
                uint4 fxo_tmp_ssa_s593 = asuint((fxo_tmp_precise_s592));
                r5.y = fxo_tmp_ssa_s593.y;
                precise float4 fxo_tmp_precise_s594 = mad(asfloat(r4.wwww), asfloat(r5.yyyy), asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s595 = asuint((fxo_tmp_precise_s594));
                r4.w = fxo_tmp_ssa_s595.w;
            }
            else {
                precise float4 fxo_tmp_precise_s866 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s867 = asuint((fxo_tmp_precise_s866));
                r5.x = fxo_tmp_ssa_s867.x;
                precise float4 fxo_tmp_precise_s868 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.xxxx)));
                uint4 fxo_tmp_ssa_s869 = asuint((fxo_tmp_precise_s868));
                r5.y = fxo_tmp_ssa_s869.y;
                precise float4 fxo_tmp_precise_s870 = mad(asfloat(r4.wwww), asfloat(r5.yyyy), asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s871 = asuint((fxo_tmp_precise_s870));
                r4.w = fxo_tmp_ssa_s871.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1021 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s1022 = asuint((fxo_tmp_precise_s1021));
                r5.x = fxo_tmp_ssa_s1022.x;
                precise float4 fxo_tmp_precise_s1023 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.xxxx)));
                uint4 fxo_tmp_ssa_s1024 = asuint((fxo_tmp_precise_s1023));
                r5.y = fxo_tmp_ssa_s1024.y;
                precise float4 fxo_tmp_precise_s1025 = mad(asfloat(r4.wwww), asfloat(r5.yyyy), asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1026 = asuint((fxo_tmp_precise_s1025));
                r4.w = fxo_tmp_ssa_s1026.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1136 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s1137 = asuint((fxo_tmp_precise_s1136));
                r5.x = fxo_tmp_ssa_s1137.x;
                precise float4 fxo_tmp_precise_s1138 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(r5.xxxx)));
                uint4 fxo_tmp_ssa_s1139 = asuint((fxo_tmp_precise_s1138));
                r5.y = fxo_tmp_ssa_s1139.y;
                precise float4 fxo_tmp_precise_s1140 = mad(asfloat(r4.wwww), asfloat(r5.yyyy), asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1141 = asuint((fxo_tmp_precise_s1140));
                r4.w = fxo_tmp_ssa_s1141.w;
            }
        }
        if (asuint((asuint(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s602 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s603 = asuint((fxo_tmp_precise_s602));
                    r5.x = fxo_tmp_ssa_s603.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s878 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s879 = asuint((fxo_tmp_precise_s878));
                    r5.x = fxo_tmp_ssa_s879.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1033 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1034 = asuint((fxo_tmp_precise_s1033));
                    r5.x = fxo_tmp_ssa_s1034.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s1148 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1149 = asuint((fxo_tmp_precise_s1148));
                    r5.x = fxo_tmp_ssa_s1149.x;
                }
            }
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).wwww)).z;
            r5.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s604 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                    uint4 fxo_tmp_ssa_s605 = asuint((fxo_tmp_precise_s604));
                    r4.w = fxo_tmp_ssa_s605.w;
                }
                else {
                    precise float4 fxo_tmp_precise_s880 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                    uint4 fxo_tmp_ssa_s881 = asuint((fxo_tmp_precise_s880));
                    r4.w = fxo_tmp_ssa_s881.w;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1035 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                    uint4 fxo_tmp_ssa_s1036 = asuint((fxo_tmp_precise_s1035));
                    r4.w = fxo_tmp_ssa_s1036.w;
                }
                else {
                    precise float4 fxo_tmp_precise_s1150 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                    uint4 fxo_tmp_ssa_s1151 = asuint((fxo_tmp_precise_s1150));
                    r4.w = fxo_tmp_ssa_s1151.w;
                }
            }
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s596 = (asfloat(r0.wwww) * asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s597 = asuint((fxo_tmp_precise_s596));
                r0.w = fxo_tmp_ssa_s597.w;
                precise float4 fxo_tmp_precise_s598 = (asfloat(r0.wwww) * asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s599 = asuint((fxo_tmp_precise_s598));
                r4.xyz = fxo_tmp_ssa_s599.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s872 = (asfloat(r0.wwww) * asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s873 = asuint((fxo_tmp_precise_s872));
                r0.w = fxo_tmp_ssa_s873.w;
                precise float4 fxo_tmp_precise_s874 = (asfloat(r0.wwww) * asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s875 = asuint((fxo_tmp_precise_s874));
                r4.xyz = fxo_tmp_ssa_s875.xyz;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1027 = (asfloat(r0.wwww) * asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s1028 = asuint((fxo_tmp_precise_s1027));
                r0.w = fxo_tmp_ssa_s1028.w;
                precise float4 fxo_tmp_precise_s1029 = (asfloat(r0.wwww) * asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s1030 = asuint((fxo_tmp_precise_s1029));
                r4.xyz = fxo_tmp_ssa_s1030.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s1142 = (asfloat(r0.wwww) * asfloat(r4.wwww));
                uint4 fxo_tmp_ssa_s1143 = asuint((fxo_tmp_precise_s1142));
                r0.w = fxo_tmp_ssa_s1143.w;
                precise float4 fxo_tmp_precise_s1144 = (asfloat(r0.wwww) * asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s1145 = asuint((fxo_tmp_precise_s1144));
                r4.xyz = fxo_tmp_ssa_s1145.xyz;
            }
        }
        r1.w = asuint(((1.0f).xxxx)).w;
        r2.x = asuint((float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz)).x;
    }
    r0.w = asuint(((r3.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
    r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s363 = (asuint(r0.wwww) ^ asuint(r1.xxxx));
    r0.w = (uint4(fxo_tmp_expr_s363.w, fxo_tmp_expr_s363.w, fxo_tmp_expr_s363.w, fxo_tmp_expr_s363.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s364 = (asuint(r0.wwww) ^ asuint(r1.xxxx));
    r0.w = fxo_tmp_ssa_s364.w;
    r1.x = (r0.wwww >> ((9u).xxxx & 31u)).x;
    r1.x = (asint((r1.xxxx + (1065353216u).xxxx))).x;
    precise float4 fxo_tmp_precise_s365 = (asfloat(r1.xxxx) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));
    r1.x = asuint(fxo_tmp_ssa_s366).x;
    if (asuint((asuint(float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).xxxx)).x) != 0u) {
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s606 = mad(asfloat(r1.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s607 = asuint((fxo_tmp_precise_s606));
                r5.x = fxo_tmp_ssa_s607.x;
            }
            else {
                precise float4 fxo_tmp_precise_s882 = mad(asfloat(r1.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s883 = asuint((fxo_tmp_precise_s882));
                r5.x = fxo_tmp_ssa_s883.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1037 = mad(asfloat(r1.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1038 = asuint((fxo_tmp_precise_s1037));
                r5.x = fxo_tmp_ssa_s1038.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1152 = mad(asfloat(r1.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1153 = asuint((fxo_tmp_precise_s1152));
                r5.x = fxo_tmp_ssa_s1153.x;
            }
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).zzzz)).z;
        r1.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
    }
    precise float4 fxo_tmp_precise_s367 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).xxxx * float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w).xxxx);
    uint4 fxo_tmp_ssa_s368 = asuint((fxo_tmp_precise_s367));
    precise float4 fxo_tmp_precise_s369 = mad(float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).yyyy, (-asfloat(uint4(asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y))));
    uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));
    precise float4 fxo_tmp_precise_s371 = mad(asfloat(uint4(r1.x, r1.x, r1.x, r1.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s370).z, asuint(fxo_tmp_ssa_s370).z, asuint(fxo_tmp_ssa_s370).z, asuint(fxo_tmp_ssa_s370).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y, asuint(fxo_tmp_ssa_s368).y)));
    uint4 fxo_tmp_ssa_s372 = asuint((fxo_tmp_precise_s371));
    r1.x = asuint(fxo_tmp_ssa_s372).x;
    r1.y = asuint(fxo_tmp_ssa_s368).y;
    r1.z = asuint(fxo_tmp_ssa_s370).z;
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).xxxx)).x) != 0u) {
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s608 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s609 = asuint((fxo_tmp_precise_s608));
                r5.x = fxo_tmp_ssa_s609.x;
            }
            else {
                precise float4 fxo_tmp_precise_s884 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s885 = asuint((fxo_tmp_precise_s884));
                r5.x = fxo_tmp_ssa_s885.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1039 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1040 = asuint((fxo_tmp_precise_s1039));
                r5.x = fxo_tmp_ssa_s1040.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1154 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1155 = asuint((fxo_tmp_precise_s1154));
                r5.x = fxo_tmp_ssa_s1155.x;
            }
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).xxxx)).z;
        r1.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s610 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s611 = asuint((fxo_tmp_precise_s610));
                r1.x = fxo_tmp_ssa_s611.x;
            }
            else {
                precise float4 fxo_tmp_precise_s886 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s887 = asuint((fxo_tmp_precise_s886));
                r1.x = fxo_tmp_ssa_s887.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1041 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s1042 = asuint((fxo_tmp_precise_s1041));
                r1.x = fxo_tmp_ssa_s1042.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1156 = (asfloat(r1.yyyy) * asfloat(r1.xxxx));
                uint4 fxo_tmp_ssa_s1157 = asuint((fxo_tmp_precise_s1156));
                r1.x = fxo_tmp_ssa_s1157.x;
            }
        }
    }
    r1.y = asuint(dot(asfloat(r4.xyzx).xyz, asfloat(r4.xyzx).xyz).xxxx).y;
    r1.z = asuint(asfloat((((0.5f).xxxx < float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).zzzz)) ? 0xffffffffu : 0u)).z;
    if (asuint((r1.zzzz).x) != 0u) {
        r1.z = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).z;
        r4.w = (r1.zzzz >> ((28u).xxxx & 31u)).w;
        r4.w = (asint((r4.wwww + (4u).xxxx))).w;
        r4.w = (r1.zzzz >> (r4.wwww & 31u)).w;
        r1.z = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.wwww)))).z;
        r1.z = ((r1.zzzz * asuint((5.638329e-29f).xxxx))).z;
        r4.w = (r1.zzzz >> ((22u).xxxx & 31u)).w;
        r0.w = ((uint4)((asuint(r1.zzzz) ^ asuint(r4.wwww)))).w;
        r1.z = (r0.wwww >> ((9u).xxxx & 31u)).z;
        r1.z = (asint((r1.zzzz + (1065353216u).xxxx))).z;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s612 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s613 = asuint((fxo_tmp_precise_s612));
                r1.z = fxo_tmp_ssa_s613.z;
                precise float4 fxo_tmp_expr_s614 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
                precise float4 fxo_tmp_precise_s615 = ((-fxo_tmp_expr_s614.xxxx) + fxo_tmp_expr_s614.yyyy);
                uint4 fxo_tmp_ssa_s616 = asuint((fxo_tmp_precise_s615));
                r4.w = fxo_tmp_ssa_s616.w;
                precise float4 fxo_tmp_precise_s617 = mad(asfloat(r1.zzzz), asfloat(r4.wwww), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
                uint4 fxo_tmp_ssa_s618 = asuint((fxo_tmp_precise_s617));
                r1.z = fxo_tmp_ssa_s618.z;
                precise float4 fxo_tmp_precise_s619 = (asfloat(r1.zzzz) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s620 = asuint((fxo_tmp_precise_s619));
                r1.z = fxo_tmp_ssa_s620.z;
            }
            else {
                precise float4 fxo_tmp_precise_s888 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s889 = asuint((fxo_tmp_precise_s888));
                r1.z = fxo_tmp_ssa_s889.z;
                precise float4 fxo_tmp_expr_s890 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
                precise float4 fxo_tmp_precise_s891 = ((-fxo_tmp_expr_s890.xxxx) + fxo_tmp_expr_s890.yyyy);
                uint4 fxo_tmp_ssa_s892 = asuint((fxo_tmp_precise_s891));
                r4.w = fxo_tmp_ssa_s892.w;
                precise float4 fxo_tmp_precise_s893 = mad(asfloat(r1.zzzz), asfloat(r4.wwww), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
                uint4 fxo_tmp_ssa_s894 = asuint((fxo_tmp_precise_s893));
                r1.z = fxo_tmp_ssa_s894.z;
                precise float4 fxo_tmp_precise_s895 = (asfloat(r1.zzzz) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s896 = asuint((fxo_tmp_precise_s895));
                r1.z = fxo_tmp_ssa_s896.z;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1043 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1044 = asuint((fxo_tmp_precise_s1043));
                r1.z = fxo_tmp_ssa_s1044.z;
                precise float4 fxo_tmp_expr_s1045 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
                precise float4 fxo_tmp_precise_s1046 = ((-fxo_tmp_expr_s1045.xxxx) + fxo_tmp_expr_s1045.yyyy);
                uint4 fxo_tmp_ssa_s1047 = asuint((fxo_tmp_precise_s1046));
                r4.w = fxo_tmp_ssa_s1047.w;
                precise float4 fxo_tmp_precise_s1048 = mad(asfloat(r1.zzzz), asfloat(r4.wwww), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
                uint4 fxo_tmp_ssa_s1049 = asuint((fxo_tmp_precise_s1048));
                r1.z = fxo_tmp_ssa_s1049.z;
                precise float4 fxo_tmp_precise_s1050 = (asfloat(r1.zzzz) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s1051 = asuint((fxo_tmp_precise_s1050));
                r1.z = fxo_tmp_ssa_s1051.z;
            }
            else {
                precise float4 fxo_tmp_precise_s1158 = (asfloat(r1.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1159 = asuint((fxo_tmp_precise_s1158));
                r1.z = fxo_tmp_ssa_s1159.z;
                precise float4 fxo_tmp_expr_s1160 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
                precise float4 fxo_tmp_precise_s1161 = ((-fxo_tmp_expr_s1160.xxxx) + fxo_tmp_expr_s1160.yyyy);
                uint4 fxo_tmp_ssa_s1162 = asuint((fxo_tmp_precise_s1161));
                r4.w = fxo_tmp_ssa_s1162.w;
                precise float4 fxo_tmp_precise_s1163 = mad(asfloat(r1.zzzz), asfloat(r4.wwww), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
                uint4 fxo_tmp_ssa_s1164 = asuint((fxo_tmp_precise_s1163));
                r1.z = fxo_tmp_ssa_s1164.z;
                precise float4 fxo_tmp_precise_s1165 = (asfloat(r1.zzzz) * asfloat(r1.zzzz));
                uint4 fxo_tmp_ssa_s1166 = asuint((fxo_tmp_precise_s1165));
                r1.z = fxo_tmp_ssa_s1166.z;
            }
        }
        r1.z = asuint((asfloat(((asfloat(r1.yyyy) < asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    uint fxo_atomic_previous_5900;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5900);
                    r5.x = (fxo_atomic_previous_5900.xxxx).x;
                }
                else {
                    uint fxo_atomic_previous_5914;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5914);
                    r5.x = (fxo_atomic_previous_5914.xxxx).x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    uint fxo_atomic_previous_5634;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5634);
                    r5.x = (fxo_atomic_previous_5634.xxxx).x;
                }
                else {
                    uint fxo_atomic_previous_5648;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5648);
                    r5.x = (fxo_atomic_previous_5648.xxxx).x;
                }
            }
            g_deadList[asuint(r5.xxxx).x] = asuint(r0.yyyy).x;
            return;
        }
    }
    r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((5u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s373 = asuint((min(asfloat(r1.xxxx), (100.0f).xxxx)));
    precise float4 fxo_tmp_precise_s374 = (asfloat(uint4(fxo_tmp_ssa_s373.x, fxo_tmp_ssa_s373.x, fxo_tmp_ssa_s373.x, fxo_tmp_ssa_s373.x)) * (40.95f).xxxx);
    uint4 fxo_tmp_ssa_s375 = asuint((fxo_tmp_precise_s374));
    uint4 fxo_tmp_ssa_s376 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s375).x, asuint(fxo_tmp_ssa_s375).x, asuint(fxo_tmp_ssa_s375).x, asuint(fxo_tmp_ssa_s375).x))))));
    uint4 fxo_tmp_ssa_s377 = asuint((float4(uint4(fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x))));
    precise float4 fxo_tmp_precise_s378 = (asfloat(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)) * (0.024420027f).xxxx);
    uint4 fxo_tmp_ssa_s379 = asuint((fxo_tmp_precise_s378));
    uint4 fxo_tmp_ssa_s380 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).z, asuint(fxo_tmp_ssa_s379).z)), (100.0f).xxxx)));
    precise float4 fxo_tmp_precise_s381 = (asfloat(uint4(fxo_tmp_ssa_s380.z, fxo_tmp_ssa_s380.z, fxo_tmp_ssa_s380.z, fxo_tmp_ssa_s380.z)) * (10485.75f).xxxx);
    uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
    uint4 fxo_tmp_ssa_s383 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s382).z, asuint(fxo_tmp_ssa_s382).z, asuint(fxo_tmp_ssa_s382).z, asuint(fxo_tmp_ssa_s382).z))))));
    uint4 fxo_tmp_ssa_s384 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s383.z, fxo_tmp_ssa_s383.z, fxo_tmp_ssa_s383.z, fxo_tmp_ssa_s383.z)) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x, fxo_tmp_ssa_s376.x)) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u)))));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint fxo_atomic_previous_5990;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5990);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5990.xxxx).x, (fxo_atomic_previous_5990.xxxx).x, (fxo_atomic_previous_5990.xxxx).x, (fxo_atomic_previous_5990.xxxx).x)).x] = asuint(r0.yyyy).x;
        }
        else {
            uint fxo_atomic_previous_6004;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_6004);
            g_aliveList[asuint(uint4((fxo_atomic_previous_6004.xxxx).x, (fxo_atomic_previous_6004.xxxx).x, (fxo_atomic_previous_6004.xxxx).x, (fxo_atomic_previous_6004.xxxx).x)).x] = asuint(r0.yyyy).x;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint fxo_atomic_previous_5724;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5724);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5724.xxxx).x, (fxo_atomic_previous_5724.xxxx).x, (fxo_atomic_previous_5724.xxxx).x, (fxo_atomic_previous_5724.xxxx).x)).x] = asuint(r0.yyyy).x;
        }
        else {
            uint fxo_atomic_previous_5738;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5738);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5738.xxxx).x, (fxo_atomic_previous_5738.xxxx).x, (fxo_atomic_previous_5738.xxxx).x, (fxo_atomic_previous_5738.xxxx).x)).x] = asuint(r0.yyyy).x;
        }
    }
    uint4 fxo_tmp_ssa_s385 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xzyx)));
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x)).x + 0u, asuint(r10.xyzx).x);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x)).x + 4u, asuint(r10.xyzx).y);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x, fxo_tmp_ssa_s385.x)).x + 8u, asuint(r10.xyzx).z);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y)).x + 0u, asuint(r4.xyzx).x);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y)).x + 4u, asuint(r4.xyzx).y);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y, fxo_tmp_ssa_s385.y)).x + 8u, asuint(r4.xyzx).z);
    g_particles.Store(asuint(uint4(fxo_tmp_ssa_s385.z, fxo_tmp_ssa_s385.z, fxo_tmp_ssa_s385.z, fxo_tmp_ssa_s385.z)).x + 0u, asuint(uint4(fxo_tmp_ssa_s384.x, fxo_tmp_ssa_s384.x, fxo_tmp_ssa_s384.x, fxo_tmp_ssa_s384.x)).x);
    r1.x = fxo_tmp_ssa_s384.x;
    r1.z = fxo_tmp_ssa_s383.z;
    r5.xyz = fxo_tmp_ssa_s385.xyz;
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).yyyy)).x) != 0u) {
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s621 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s622 = asuint((fxo_tmp_precise_s621));
                r5.x = fxo_tmp_ssa_s622.x;
            }
            else {
                precise float4 fxo_tmp_precise_s897 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s898 = asuint((fxo_tmp_precise_s897));
                r5.x = fxo_tmp_ssa_s898.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1052 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1053 = asuint((fxo_tmp_precise_s1052));
                r5.x = fxo_tmp_ssa_s1053.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1167 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s1168 = asuint((fxo_tmp_precise_s1167));
                r5.x = fxo_tmp_ssa_s1168.x;
            }
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).yyyy)).z;
        r0.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s623 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s624 = asuint((fxo_tmp_precise_s623));
                r1.w = fxo_tmp_ssa_s624.w;
            }
            else {
                precise float4 fxo_tmp_precise_s899 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s900 = asuint((fxo_tmp_precise_s899));
                r1.w = fxo_tmp_ssa_s900.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1054 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s1055 = asuint((fxo_tmp_precise_s1054));
                r1.w = fxo_tmp_ssa_s1055.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1169 = (asfloat(r0.xxxx) * asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s1170 = asuint((fxo_tmp_precise_s1169));
                r1.w = fxo_tmp_ssa_s1170.w;
            }
        }
    }
    uint4 fxo_tmp_ssa_s386 = ((uint4)((asuint(asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).wwww)) | asuint(asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).zzzz)))));
    uint4 fxo_tmp_ssa_s387 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r2.wwww) : asfloat(r3.wwww)));
    uint4 fxo_tmp_ssa_s388 = asuint(((0.5f).xxxx));
    uint4 fxo_tmp_ssa_s389 = asuint((float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).yyyy));
    r0.x = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s386.x, fxo_tmp_ssa_s386.x, fxo_tmp_ssa_s386.x, fxo_tmp_ssa_s386.x)) != asint((0u).xxxx))) ? 0xffffffffu : 0u)).x;
    r1.x = fxo_tmp_ssa_s387.x;
    r1.z = fxo_tmp_ssa_s389.z;
    r5.y = fxo_tmp_ssa_s388.y;
    r6.x = r0.wwww.x;
    uint4 fxo_tmp_ssa_s390 = asuint(((0.0f).xxxx));
    r2.w = fxo_tmp_ssa_s390.w;
    while (true) {
        r3.w = asuint((asfloat(((asuint(r2.wwww) >= asuint(asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).xxxx)))) ? 0xffffffffu : 0u))).w;
        if (asuint((r3.wwww).x) != 0u) {
            break;
        }
        r3.w = asuint((asfloat(uint4(fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].wwww)))).w;
        r4.w = asuint((asfloat(((asint(r3.wwww) == asint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).w;
        r5.w = ((r0.xxxx & r4.wwww)).w;
        r5.w = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r1.xxxx) : asfloat(r6.xxxx))).w;
        r5.w = (((r5.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r6.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
        r6.w = (asint((r6.wwww + (4u).xxxx))).w;
        r6.w = (r5.wwww >> (r6.wwww & 31u)).w;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
        r5.w = ((r5.wwww * asuint((5.638329e-29f).xxxx))).w;
        r6.w = (r5.wwww >> ((22u).xxxx & 31u)).w;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
        r5.w = (r5.wwww >> ((9u).xxxx & 31u)).w;
        r5.w = (asint((r5.wwww + (1065353216u).xxxx))).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s625 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s626 = asuint((fxo_tmp_precise_s625));
                r5.w = fxo_tmp_ssa_s626.w;
            }
            else {
                precise float4 fxo_tmp_precise_s901 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s902 = asuint((fxo_tmp_precise_s901));
                r5.w = fxo_tmp_ssa_s902.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1056 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1057 = asuint((fxo_tmp_precise_s1056));
                r5.w = fxo_tmp_ssa_s1057.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1171 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1172 = asuint((fxo_tmp_precise_s1171));
                r5.w = fxo_tmp_ssa_s1172.w;
            }
        }
        if (asuint((r1.zzzz).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s633 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s634 = asuint((fxo_tmp_precise_s633));
                    r5.x = fxo_tmp_ssa_s634.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s909 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s910 = asuint((fxo_tmp_precise_s909));
                    r5.x = fxo_tmp_ssa_s910.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s1064 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1065 = asuint((fxo_tmp_precise_s1064));
                    r5.x = fxo_tmp_ssa_s1065.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s1179 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s1180 = asuint((fxo_tmp_precise_s1179));
                    r5.x = fxo_tmp_ssa_s1180.x;
                }
            }
            r5.z = asuint((fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].zzzz)).z;
            r5.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s627 = ((-fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].yyyy);
                uint4 fxo_tmp_ssa_s628 = asuint((fxo_tmp_precise_s627));
                r5.x = fxo_tmp_ssa_s628.x;
                precise float4 fxo_tmp_precise_s629 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx);
                uint4 fxo_tmp_ssa_s630 = asuint((fxo_tmp_precise_s629));
                r5.x = fxo_tmp_ssa_s630.x;
            }
            else {
                precise float4 fxo_tmp_precise_s903 = ((-fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].yyyy);
                uint4 fxo_tmp_ssa_s904 = asuint((fxo_tmp_precise_s903));
                r5.x = fxo_tmp_ssa_s904.x;
                precise float4 fxo_tmp_precise_s905 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx);
                uint4 fxo_tmp_ssa_s906 = asuint((fxo_tmp_precise_s905));
                r5.x = fxo_tmp_ssa_s906.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1058 = ((-fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].yyyy);
                uint4 fxo_tmp_ssa_s1059 = asuint((fxo_tmp_precise_s1058));
                r5.x = fxo_tmp_ssa_s1059.x;
                precise float4 fxo_tmp_precise_s1060 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx);
                uint4 fxo_tmp_ssa_s1061 = asuint((fxo_tmp_precise_s1060));
                r5.x = fxo_tmp_ssa_s1061.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1173 = ((-fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].yyyy);
                uint4 fxo_tmp_ssa_s1174 = asuint((fxo_tmp_precise_s1173));
                r5.x = fxo_tmp_ssa_s1174.x;
                precise float4 fxo_tmp_precise_s1175 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r2.wwww)).x))].xxxx);
                uint4 fxo_tmp_ssa_s1176 = asuint((fxo_tmp_precise_s1175));
                r5.x = fxo_tmp_ssa_s1176.x;
            }
        }
        r4.w = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r1.wwww) : (1.0f).xxxx)).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s631 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s632 = asuint((fxo_tmp_precise_s631));
                r4.w = fxo_tmp_ssa_s632.w;
            }
            else {
                precise float4 fxo_tmp_precise_s907 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s908 = asuint((fxo_tmp_precise_s907));
                r4.w = fxo_tmp_ssa_s908.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1062 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1063 = asuint((fxo_tmp_precise_s1062));
                r4.w = fxo_tmp_ssa_s1063.w;
            }
            else {
                precise float4 fxo_tmp_precise_s1177 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s1178 = asuint((fxo_tmp_precise_s1177));
                r4.w = fxo_tmp_ssa_s1178.w;
            }
        }
        r3.w = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + r3.wwww)).w;
        g_particles.Store(asuint(r3.wwww).x + 0u, asuint(r4.wwww).x);
        r3.w = (((r6.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r4.w = (r3.wwww >> ((28u).xxxx & 31u)).w;
        r4.w = (asint((r4.wwww + (4u).xxxx))).w;
        r4.w = (r3.wwww >> (r4.wwww & 31u)).w;
        r3.w = ((uint4)((asuint(r3.wwww) ^ asuint(r4.wwww)))).w;
        r3.w = ((r3.wwww * asuint((5.638329e-29f).xxxx))).w;
        r4.w = (r3.wwww >> ((22u).xxxx & 31u)).w;
        r6.x = ((uint4)((asuint(r3.wwww) ^ asuint(r4.wwww)))).x;
        r2.w = (asint((r2.wwww + (1u).xxxx))).w;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r6.yz = (asint((r6.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
        r5.xyzw = (((r6.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
        r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
        r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
        r1.xzw = (r6.xxyz >> (uint4(16u, 0u, 16u, 16u) & 31u)).xzw;
        r1.xzw = ((uint4)((asuint(r1.xxzw) ^ asuint(r6.xxyz)))).xzw;
        r5.x = (((r1.zzzz * r1.wwww) + r1.xxxx)).x;
        r5.y = (((r1.wwww * r5.xxxx) + r1.zzzz)).y;
        r5.z = (((r5.xxxx * r5.yyyy) + r1.wwww)).z;
        r1.xzw = (r5.xxyz >> (uint4(9u, 0u, 9u, 9u) & 31u)).xzw;
        r1.xzw = (asint((r1.xxzw + uint4(1065353216u, 0u, 1065353216u, 1065353216u)))).xzw;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s635 = (asfloat(r1.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s636 = asuint((fxo_tmp_precise_s635));
                r1.xzw = fxo_tmp_ssa_s636.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s911 = (asfloat(r1.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s912 = asuint((fxo_tmp_precise_s911));
                r1.xzw = fxo_tmp_ssa_s912.xzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1066 = (asfloat(r1.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s1067 = asuint((fxo_tmp_precise_s1066));
                r1.xzw = fxo_tmp_ssa_s1067.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1181 = (asfloat(r1.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s1182 = asuint((fxo_tmp_precise_s1181));
                r1.xzw = fxo_tmp_ssa_s1182.xzw;
            }
        }
        r1.xzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r1.xxzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).xzw;
        r0.x = asuint((dot(asfloat(r1.xzwx).xyz, asfloat(r1.xzwx).xyz).xxxx)).x;
        r0.w = asuint((asfloat(((asfloat(r0.xxxx) < (1e-07f).xxxx)) ? 0xffffffffu : 0u))).w;
        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s637 = (asfloat(r0.xxxx) * asfloat(r1.xxzw));
                uint4 fxo_tmp_ssa_s638 = asuint((fxo_tmp_precise_s637));
                r1.xzw = fxo_tmp_ssa_s638.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s913 = (asfloat(r0.xxxx) * asfloat(r1.xxzw));
                uint4 fxo_tmp_ssa_s914 = asuint((fxo_tmp_precise_s913));
                r1.xzw = fxo_tmp_ssa_s914.xzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1068 = (asfloat(r0.xxxx) * asfloat(r1.xxzw));
                uint4 fxo_tmp_ssa_s1069 = asuint((fxo_tmp_precise_s1068));
                r1.xzw = fxo_tmp_ssa_s1069.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1183 = (asfloat(r0.xxxx) * asfloat(r1.xxzw));
                uint4 fxo_tmp_ssa_s1184 = asuint((fxo_tmp_precise_s1183));
                r1.xzw = fxo_tmp_ssa_s1184.xzw;
            }
        }
        r0.x = (r5.wwww >> ((28u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (4u).xxxx))).x;
        r0.x = (r5.wwww >> (r0.xxxx & 31u)).x;
        r0.x = ((uint4)((asuint(r5.wwww) ^ asuint(r0.xxxx)))).x;
        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
        r2.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r2.wwww)))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s639 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s640 = asuint((fxo_tmp_precise_s639));
                r5.xy = fxo_tmp_ssa_s640.xy;
            }
            else {
                precise float4 fxo_tmp_precise_s915 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s916 = asuint((fxo_tmp_precise_s915));
                r5.xy = fxo_tmp_ssa_s916.xy;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1070 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s1071 = asuint((fxo_tmp_precise_s1070));
                r5.xy = fxo_tmp_ssa_s1071.xy;
            }
            else {
                precise float4 fxo_tmp_precise_s1185 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s1186 = asuint((fxo_tmp_precise_s1185));
                r5.xy = fxo_tmp_ssa_s1186.xy;
            }
        }
        r2.w = asuint((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).wwww) != 0u ? float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww : asfloat(r5.xxxx))).w;
        r3.w = asuint((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).wwww) != 0u ? float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww : asfloat(r5.yyyy))).w;
        r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
        r4.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
        r4.w = (asint((r4.wwww + (4u).xxxx))).w;
        r4.w = (r0.xxxx >> (r4.wwww & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r4.wwww)))).x;
        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
        r4.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r4.wwww)))).x;
        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s641 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s642 = asuint((fxo_tmp_precise_s641));
                r0.x = fxo_tmp_ssa_s642.x;
                precise float4 fxo_tmp_precise_s643 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s644 = asuint((fxo_tmp_precise_s643));
                r4.w = fxo_tmp_ssa_s644.w;
                precise float4 fxo_tmp_precise_s645 = mad(asfloat(r0.xxxx), asfloat(r4.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s646 = asuint((fxo_tmp_precise_s645));
                r4.w = fxo_tmp_ssa_s646.w;
                precise float4 fxo_tmp_precise_s647 = ((-asfloat(r2.wwww)) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s648 = asuint((fxo_tmp_precise_s647));
                r3.w = fxo_tmp_ssa_s648.w;
                precise float4 fxo_tmp_precise_s649 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s650 = asuint((fxo_tmp_precise_s649));
                r0.x = fxo_tmp_ssa_s650.x;
            }
            else {
                precise float4 fxo_tmp_precise_s917 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s918 = asuint((fxo_tmp_precise_s917));
                r0.x = fxo_tmp_ssa_s918.x;
                precise float4 fxo_tmp_precise_s919 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s920 = asuint((fxo_tmp_precise_s919));
                r4.w = fxo_tmp_ssa_s920.w;
                precise float4 fxo_tmp_precise_s921 = mad(asfloat(r0.xxxx), asfloat(r4.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s922 = asuint((fxo_tmp_precise_s921));
                r4.w = fxo_tmp_ssa_s922.w;
                precise float4 fxo_tmp_precise_s923 = ((-asfloat(r2.wwww)) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s924 = asuint((fxo_tmp_precise_s923));
                r3.w = fxo_tmp_ssa_s924.w;
                precise float4 fxo_tmp_precise_s925 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s926 = asuint((fxo_tmp_precise_s925));
                r0.x = fxo_tmp_ssa_s926.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1072 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1073 = asuint((fxo_tmp_precise_s1072));
                r0.x = fxo_tmp_ssa_s1073.x;
                precise float4 fxo_tmp_precise_s1074 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s1075 = asuint((fxo_tmp_precise_s1074));
                r4.w = fxo_tmp_ssa_s1075.w;
                precise float4 fxo_tmp_precise_s1076 = mad(asfloat(r0.xxxx), asfloat(r4.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s1077 = asuint((fxo_tmp_precise_s1076));
                r4.w = fxo_tmp_ssa_s1077.w;
                precise float4 fxo_tmp_precise_s1078 = ((-asfloat(r2.wwww)) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s1079 = asuint((fxo_tmp_precise_s1078));
                r3.w = fxo_tmp_ssa_s1079.w;
                precise float4 fxo_tmp_precise_s1080 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s1081 = asuint((fxo_tmp_precise_s1080));
                r0.x = fxo_tmp_ssa_s1081.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1187 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1188 = asuint((fxo_tmp_precise_s1187));
                r0.x = fxo_tmp_ssa_s1188.x;
                precise float4 fxo_tmp_precise_s1189 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s1190 = asuint((fxo_tmp_precise_s1189));
                r4.w = fxo_tmp_ssa_s1190.w;
                precise float4 fxo_tmp_precise_s1191 = mad(asfloat(r0.xxxx), asfloat(r4.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                uint4 fxo_tmp_ssa_s1192 = asuint((fxo_tmp_precise_s1191));
                r4.w = fxo_tmp_ssa_s1192.w;
                precise float4 fxo_tmp_precise_s1193 = ((-asfloat(r2.wwww)) + asfloat(r3.wwww));
                uint4 fxo_tmp_ssa_s1194 = asuint((fxo_tmp_precise_s1193));
                r3.w = fxo_tmp_ssa_s1194.w;
                precise float4 fxo_tmp_precise_s1195 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s1196 = asuint((fxo_tmp_precise_s1195));
                r0.x = fxo_tmp_ssa_s1196.x;
            }
        }
        r5.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r4.wwww) : asfloat(r0.xxxx))).y;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s651 = mad(asfloat(r1.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s652 = asuint((fxo_tmp_precise_s651));
                r1.xzw = fxo_tmp_ssa_s652.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s927 = mad(asfloat(r1.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s928 = asuint((fxo_tmp_precise_s927));
                r1.xzw = fxo_tmp_ssa_s928.xzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1082 = mad(asfloat(r1.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s1083 = asuint((fxo_tmp_precise_s1082));
                r1.xzw = fxo_tmp_ssa_s1083.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1197 = mad(asfloat(r1.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s1198 = asuint((fxo_tmp_precise_s1197));
                r1.xzw = fxo_tmp_ssa_s1198.xzw;
            }
        }
        r1.xzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.5f, 0.0f, 0.5f, 0.5f) : asfloat(r1.xxzw))).xzw;
        r1.xzw = asuint((asfloat(uint4(f32tof16(asfloat(r1.xxzw).x), f32tof16(asfloat(r1.xxzw).y), f32tof16(asfloat(r1.xxzw).z), f32tof16(asfloat(r1.xxzw).w))))).xzw;
        r0.xw = (r1.xxxz << (uint4(17u, 0u, 0u, 6u) & 31u)).xw;
        r0.w = ((r0.wwww & (2096128u).xxxx)).w;
        r1.x = ((uint4)((asuint(r1.wwww) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).x;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r0.wwww) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r5.x = (asint((r0.xxxx + r1.xxxx))).x;
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r5.xyxx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r5.xyxx).y);
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz)).x) != 0u) {
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r3.xyzx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r3.xyzx).y);
        g_particles.Store(asuint(r0.xxxx).x + 8u, asuint(r3.xyzx).z);
        r0.x = (r0.zzzz >> ((24u).xxxx & 31u)).x;
        r0.x = asuint((float4(r0.xxxx))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s653 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                uint4 fxo_tmp_ssa_s654 = asuint((fxo_tmp_precise_s653));
                r3.x = fxo_tmp_ssa_s654.x;
            }
            else {
                precise float4 fxo_tmp_precise_s929 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                uint4 fxo_tmp_ssa_s930 = asuint((fxo_tmp_precise_s929));
                r3.x = fxo_tmp_ssa_s930.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1084 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                uint4 fxo_tmp_ssa_s1085 = asuint((fxo_tmp_precise_s1084));
                r3.x = fxo_tmp_ssa_s1085.x;
            }
            else {
                precise float4 fxo_tmp_precise_s1199 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                uint4 fxo_tmp_ssa_s1200 = asuint((fxo_tmp_precise_s1199));
                r3.x = fxo_tmp_ssa_s1200.x;
            }
        }
        r0.xw = ((uint4)((asuint(r0.zzzz) >> (asuint(uint4(16u, 0u, 0u, 8u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 0u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 0u, 8u)), 32u) != 0u))))).xw;
        r0.xw = asuint((float4(r0.xxxw))).xw;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s655 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                uint4 fxo_tmp_ssa_s656 = asuint((fxo_tmp_precise_s655));
                r3.yz = fxo_tmp_ssa_s656.yz;
            }
            else {
                precise float4 fxo_tmp_precise_s931 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                uint4 fxo_tmp_ssa_s932 = asuint((fxo_tmp_precise_s931));
                r3.yz = fxo_tmp_ssa_s932.yz;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1086 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                uint4 fxo_tmp_ssa_s1087 = asuint((fxo_tmp_precise_s1086));
                r3.yz = fxo_tmp_ssa_s1087.yz;
            }
            else {
                precise float4 fxo_tmp_precise_s1201 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                uint4 fxo_tmp_ssa_s1202 = asuint((fxo_tmp_precise_s1201));
                r3.yz = fxo_tmp_ssa_s1202.yz;
            }
        }
        r0.x = ((r0.zzzz & (255u).xxxx)).x;
        r0.x = asuint((float4(r0.xxxx))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s657 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                uint4 fxo_tmp_ssa_s658 = asuint((fxo_tmp_precise_s657));
                r3.w = fxo_tmp_ssa_s658.w;
                precise float4 fxo_tmp_precise_s659 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                r3.xyzw = asuint((fxo_tmp_precise_s659)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s933 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                uint4 fxo_tmp_ssa_s934 = asuint((fxo_tmp_precise_s933));
                r3.w = fxo_tmp_ssa_s934.w;
                precise float4 fxo_tmp_precise_s935 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                r3.xyzw = asuint((fxo_tmp_precise_s935)).xyzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1088 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                uint4 fxo_tmp_ssa_s1089 = asuint((fxo_tmp_precise_s1088));
                r3.w = fxo_tmp_ssa_s1089.w;
                precise float4 fxo_tmp_precise_s1090 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                r3.xyzw = asuint((fxo_tmp_precise_s1090)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1203 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                uint4 fxo_tmp_ssa_s1204 = asuint((fxo_tmp_precise_s1203));
                r3.w = fxo_tmp_ssa_s1204.w;
                precise float4 fxo_tmp_precise_s1205 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                r3.xyzw = asuint((fxo_tmp_precise_s1205)).xyzw;
            }
        }
        r3.xyzw = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3) : float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w))).xyzw;
    }
    else {
        r3.xyzw = asuint((float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w))).xyzw;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).yyyy)).x) != 0u) {
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).yyyy))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r10.xyzx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r10.xyzx).y);
        g_particles.Store(asuint(r0.xxxx).x + 8u, asuint(r10.xyzx).z);
    }
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).zzzz)).x) != 0u) {
        r2.y = asuint(((0.5f).xxxx)).y;
        r2.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).zzzz)).z;
        r2.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s660 = (asfloat(r2) * asfloat(r3));
                r3.xyzw = asuint((fxo_tmp_precise_s660)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s936 = (asfloat(r2) * asfloat(r3));
                r3.xyzw = asuint((fxo_tmp_precise_s936)).xyzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1091 = (asfloat(r2) * asfloat(r3));
                r3.xyzw = asuint((fxo_tmp_precise_s1091)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1206 = (asfloat(r2) * asfloat(r3));
                r3.xyzw = asuint((fxo_tmp_precise_s1206)).xyzw;
            }
        }
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)).x) != 0u) {
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s661 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                r2.xyzw = asuint((fxo_tmp_precise_s661)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s937 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                r2.xyzw = asuint((fxo_tmp_precise_s937)).xyzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1092 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                r2.xyzw = asuint((fxo_tmp_precise_s1092)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1207 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                r2.xyzw = asuint((fxo_tmp_precise_s1207)).xyzw;
            }
        }
        r2.xyzw = asuint((asfloat(uint4(asfloat(r2))))).xyzw;
        r0.xz = ((uint4)((asuint(uint4(0u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u))) | ((asuint(r2.yyzy) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u))))).xz;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u))) | ((asuint(r2.xxxx) << (asuint((24u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u))))).x;
        r0.x = (asint((r0.xxxx + r0.zzzz))).x;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r2.wwww) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r0.z = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww))).z;
        g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r0.xxxx).x);
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).zzzz)).x) != 0u) {
        r0.x = asuint((rsqrt(asfloat(r1.yyyy)))).x;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s662 = (asfloat(r0.xxxx) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s663 = asuint((fxo_tmp_precise_s662));
                r0.xzw = fxo_tmp_ssa_s663.xzw;
                precise float4 fxo_tmp_precise_s664 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s665 = asuint((fxo_tmp_precise_s664));
                r0.xzw = fxo_tmp_ssa_s665.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s938 = (asfloat(r0.xxxx) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s939 = asuint((fxo_tmp_precise_s938));
                r0.xzw = fxo_tmp_ssa_s939.xzw;
                precise float4 fxo_tmp_precise_s940 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s941 = asuint((fxo_tmp_precise_s940));
                r0.xzw = fxo_tmp_ssa_s941.xzw;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s1093 = (asfloat(r0.xxxx) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s1094 = asuint((fxo_tmp_precise_s1093));
                r0.xzw = fxo_tmp_ssa_s1094.xzw;
                precise float4 fxo_tmp_precise_s1095 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s1096 = asuint((fxo_tmp_precise_s1095));
                r0.xzw = fxo_tmp_ssa_s1096.xzw;
            }
            else {
                precise float4 fxo_tmp_precise_s1208 = (asfloat(r0.xxxx) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s1209 = asuint((fxo_tmp_precise_s1208));
                r0.xzw = fxo_tmp_ssa_s1209.xzw;
                precise float4 fxo_tmp_precise_s1210 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                uint4 fxo_tmp_ssa_s1211 = asuint((fxo_tmp_precise_s1210));
                r0.xzw = fxo_tmp_ssa_s1211.xzw;
            }
        }
        r0.xzw = asuint((asfloat(uint4(f32tof16(asfloat(r0.xxzw).x), f32tof16(asfloat(r0.xxzw).y), f32tof16(asfloat(r0.xxzw).z), f32tof16(asfloat(r0.xxzw).w))))).xzw;
        r0.xz = (r0.xxzx << (uint4(17u, 0u, 6u, 0u) & 31u)).xz;
        r0.z = ((r0.zzzz & (2096128u).xxxx)).z;
        r0.w = ((uint4)((asuint(r0.wwww) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).w;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r0.zzzz) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r0.x = (asint((r0.xxxx + r0.wwww))).x;
        r0.y = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).zzzz))).y;
        g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r0.xxxx).x);
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform uint AllowTinySpawn, uniform bool LocalSpaceParticles, uniform bool StickToTerrain)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;
    uint4 r12 = 0u;
    uint4 r13 = 0u;
    uint4 r14 = 0u;
    uint4 r15 = 0u;
    uint4 r16 = 0u;
    uint4 r17 = 0u;
    uint4 r18 = 0u;
    uint4 r19 = 0u;
    uint4 r20 = 0u;
    uint4 r21 = 0u;
    float4 fxo_cb_0[70];
    fxo_cb_0[0] = float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, 0.0f, 0.0f);
    fxo_cb_0[1] = float4(g_afAtlasTexture0DRRParams.x, g_afAtlasTexture0DRRParams.y, g_afAtlasTexture0DRRParams.z, g_afAtlasTexture0DRRParams.w);
    fxo_cb_0[2] = float4(g_afAtlasTexture1DRRParams.x, g_afAtlasTexture1DRRParams.y, g_afAtlasTexture1DRRParams.z, g_afAtlasTexture1DRRParams.w);
    fxo_cb_0[3] = float4(g_afAtlasTexture2DRRParams.x, g_afAtlasTexture2DRRParams.y, g_afAtlasTexture2DRRParams.z, g_afAtlasTexture2DRRParams.w);
    fxo_cb_0[4] = float4(g_afAtlasTexture3DRRParams.x, g_afAtlasTexture3DRRParams.y, g_afAtlasTexture3DRRParams.z, g_afAtlasTexture3DRRParams.w);
    fxo_cb_0[5] = float4(g_afAtlasTexturePrevFrame0DRRParams.x, g_afAtlasTexturePrevFrame0DRRParams.y, g_afAtlasTexturePrevFrame0DRRParams.z, g_afAtlasTexturePrevFrame0DRRParams.w);
    fxo_cb_0[6] = float4(g_afAtlasTexturePrevFrame1DRRParams.x, g_afAtlasTexturePrevFrame1DRRParams.y, g_afAtlasTexturePrevFrame1DRRParams.z, g_afAtlasTexturePrevFrame1DRRParams.w);
    fxo_cb_0[7] = float4(g_afAtlasTexturePrevFrame2DRRParams.x, g_afAtlasTexturePrevFrame2DRRParams.y, g_afAtlasTexturePrevFrame2DRRParams.z, g_afAtlasTexturePrevFrame2DRRParams.w);
    fxo_cb_0[8] = float4(g_afAtlasTexturePrevFrame3DRRParams.x, g_afAtlasTexturePrevFrame3DRRParams.y, g_afAtlasTexturePrevFrame3DRRParams.z, g_afAtlasTexturePrevFrame3DRRParams.w);
    fxo_cb_0[9] = float4(g_vtHeightMapFrustum0IndirectionTexMat[0][0], g_vtHeightMapFrustum0IndirectionTexMat[0][1], g_vtHeightMapFrustum0IndirectionTexMat[0][2], g_vtHeightMapFrustum0IndirectionTexMat[0][3]);
    fxo_cb_0[10] = float4(g_vtHeightMapFrustum0IndirectionTexMat[1][0], g_vtHeightMapFrustum0IndirectionTexMat[1][1], g_vtHeightMapFrustum0IndirectionTexMat[1][2], g_vtHeightMapFrustum0IndirectionTexMat[1][3]);
    fxo_cb_0[11] = float4(g_vtHeightMapFrustum0IndirectionTexMat[2][0], g_vtHeightMapFrustum0IndirectionTexMat[2][1], g_vtHeightMapFrustum0IndirectionTexMat[2][2], g_vtHeightMapFrustum0IndirectionTexMat[2][3]);
    fxo_cb_0[12] = float4(g_vtHeightMapFrustum0IndirectionTexMat[3][0], g_vtHeightMapFrustum0IndirectionTexMat[3][1], g_vtHeightMapFrustum0IndirectionTexMat[3][2], g_vtHeightMapFrustum0IndirectionTexMat[3][3]);
    fxo_cb_0[13] = float4(g_vtHeightMapFrustum0Params.x, g_vtHeightMapFrustum0Params.y, g_vtHeightMapFrustum0Params.z, g_vtHeightMapFrustum0Params.w);
    fxo_cb_0[14] = float4(g_vtHeightMapAtlas0Params.x, g_vtHeightMapAtlas0Params.y, g_vtHeightMapAtlas0Params.z, g_vtHeightMapAtlas0Params.w);
    fxo_cb_0[15] = float4(g_vtDisplacementFadeParams.x, g_vtDisplacementFadeParams.y, g_vtDisplacementFadeParams.z, g_vtDisplacementFadeParams.w);
    fxo_cb_0[16] = float4(g_vtHeightMapFrustum0IndirectionTextureDRRParams.x, g_vtHeightMapFrustum0IndirectionTextureDRRParams.y, g_vtHeightMapFrustum0IndirectionTextureDRRParams.z, g_vtHeightMapFrustum0IndirectionTextureDRRParams.w);
    fxo_cb_0[17] = float4(g_tessZoomThresholdAndScale.x, g_tessZoomThresholdAndScale.y, g_tessZoomThresholdAndScale.z, g_tessZoomThresholdAndScale.w);
    fxo_cb_0[18] = float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u));
    fxo_cb_0[19] = float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve);
    fxo_cb_0[20] = float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f);
    fxo_cb_0[21] = float4(g_behaviourFields[0].x, g_behaviourFields[0].y, g_behaviourFields[0].z, g_behaviourFields[0].w);
    fxo_cb_0[22] = float4(g_behaviourFields[1].x, g_behaviourFields[1].y, g_behaviourFields[1].z, g_behaviourFields[1].w);
    fxo_cb_0[23] = float4(g_behaviourFields[2].x, g_behaviourFields[2].y, g_behaviourFields[2].z, g_behaviourFields[2].w);
    fxo_cb_0[24] = float4(g_behaviourFields[3].x, g_behaviourFields[3].y, g_behaviourFields[3].z, g_behaviourFields[3].w);
    fxo_cb_0[25] = float4(g_behaviourFields[4].x, g_behaviourFields[4].y, g_behaviourFields[4].z, g_behaviourFields[4].w);
    fxo_cb_0[26] = float4(g_behaviourFields[5].x, g_behaviourFields[5].y, g_behaviourFields[5].z, g_behaviourFields[5].w);
    fxo_cb_0[27] = float4(g_behaviourFields[6].x, g_behaviourFields[6].y, g_behaviourFields[6].z, g_behaviourFields[6].w);
    fxo_cb_0[28] = float4(g_behaviourFields[7].x, g_behaviourFields[7].y, g_behaviourFields[7].z, g_behaviourFields[7].w);
    fxo_cb_0[29] = float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation));
    fxo_cb_0[30] = float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier);
    fxo_cb_0[31] = float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier);
    fxo_cb_0[32] = float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y);
    fxo_cb_0[33] = float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w);
    fxo_cb_0[34] = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
    fxo_cb_0[35] = float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]);
    fxo_cb_0[36] = float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]);
    fxo_cb_0[37] = float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]);
    fxo_cb_0[38] = float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]);
    fxo_cb_0[39] = float4(g_inertiaTransform.x, g_inertiaTransform.y, g_inertiaTransform.z, g_inertiaTransform.w);
    fxo_cb_0[40] = float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w);
    fxo_cb_0[41] = float4(asfloat(g_emitterId), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[42] = float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w);
    fxo_cb_0[43] = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
    fxo_cb_0[44] = float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f);
    fxo_cb_0[45] = float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w);
    fxo_cb_0[46] = float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w);
    fxo_cb_0[47] = float4(g_randomizeEpicenterPos.x, g_randomizeEpicenterPos.y, g_randomizeEpicenterPos.z, 0.0f);
    fxo_cb_0[48] = float4(g_randomizeEpicenterDir.x, g_randomizeEpicenterDir.y, g_randomizeEpicenterDir.z, 0.0f);
    fxo_cb_0[49] = float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w);
    fxo_cb_0[50] = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
    fxo_cb_0[51] = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
    fxo_cb_0[52] = float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset);
    fxo_cb_0[53] = float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u));
    fxo_cb_0[54] = float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u));
    fxo_cb_0[55] = float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f);
    fxo_cb_0[56] = float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w);
    fxo_cb_0[57] = float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w);
    fxo_cb_0[58] = float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w);
    fxo_cb_0[59] = float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f);
    fxo_cb_0[60] = float4(g_commonParams.x, g_commonParams.y, g_commonParams.z, g_commonParams.w);
    fxo_cb_0[61] = float4(asfloat((g_hitDirectionType) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);
    fxo_cb_0[62] = float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w);
    fxo_cb_0[63] = float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w);
    fxo_cb_0[64] = float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w);
    fxo_cb_0[65] = float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w);
    fxo_cb_0[66] = float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w);
    fxo_cb_0[67] = float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w);
    fxo_cb_0[68] = float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w);
    fxo_cb_0[69] = float4(asfloat((g_positioningMode) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {

            uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((8u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
            uint fxo_atomic_previous_86;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_86);
            r0.x = fxo_tmp_ssa_s1.x;
            r1.x = (fxo_atomic_previous_86.xxxx).x;
        }
        else {

            uint4 fxo_tmp_ssa_s608 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).zzzz)))) ? 0xffffffffu : 0u)));
            r0.x = fxo_tmp_ssa_s608.x;
            if (asuint((r0.xxxx).x) != 0u) {
                return;
            }
            uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((8u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
            uint fxo_atomic_previous_100;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_100);
            r0.x = fxo_tmp_ssa_s1.x;
            r1.x = (fxo_atomic_previous_100.xxxx).x;
        }
    }
    else {
        if (AllowTinySpawn == 0) {

            uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((8u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
            uint fxo_atomic_previous_68;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_68);
            r0.x = fxo_tmp_ssa_s1.x;
            r1.x = (fxo_atomic_previous_68.xxxx).x;
        }
        else {

            uint4 fxo_tmp_ssa_s608 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).zzzz)))) ? 0xffffffffu : 0u)));
            r0.x = fxo_tmp_ssa_s608.x;
            if (asuint((r0.xxxx).x) != 0u) {
                return;
            }
            uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((8u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
            uint fxo_atomic_previous_82;
            g_counters.InterlockedAdd(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x, asuint((4294967295u).xxxx).x, fxo_atomic_previous_82);
            r0.x = fxo_tmp_ssa_s1.x;
            r1.x = (fxo_atomic_previous_82.xxxx).x;
        }
    }
    r0.y = asuint((asfloat(((asint(r1.xxxx) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).y;
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).zzzz)) < asuint(r1.xxxx))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s3 = (asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)) | asuint(uint4(r0.y, r0.y, r0.y, r0.y)));
    r0.y = fxo_tmp_ssa_s3.y;
    r0.z = fxo_tmp_ssa_s2.z;
    if (asuint((r0.yyyy).x) != 0u) {
        g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x);
        return;
    }
    r0.y = (asint((r1.xxxx + (4294967295u).xxxx))).y;
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_deadList[asuint(r0.yyyy).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s5 = (((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).yyyy) * uint4(747796405u, 7313u, 7313u, 7313u)) + uint4(2891336453u, 2048u, 2049u, 2050u)));
    r0.y = fxo_tmp_ssa_s4.y;
    r1.xyzw = fxo_tmp_ssa_s5.xyzw;
    r0.z = (r1.xxxx >> ((28u).xxxx & 31u)).z;
    r0.z = (asint((r0.zzzz + (4u).xxxx))).z;
    r0.z = (r1.xxxx >> (r0.zzzz & 31u)).z;
    uint4 fxo_tmp_expr_s6 = (asuint(r1.xxxx) ^ asuint(r0.zzzz));
    r0.z = (uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z) * asuint((5.638329e-29f).xxxx)).z;
    r0.w = (r0.zzzz >> ((22u).xxxx & 31u)).w;
    uint4 fxo_expr_1 = (asuint(r0.zzzz) ^ asuint(r0.wwww));
    uint4 fxo_expr_2 = uint4(fxo_expr_1.z, fxo_expr_1.z, fxo_expr_1.z, fxo_expr_1.z);
    uint4 fxo_tmp_expr_s9 = uint4(r0.y, r0.y, r0.y, r0.y);
    uint4 fxo_expr_4 = (fxo_expr_2 + fxo_tmp_expr_s9);
    r0.z = asuint(((uint4(asint(fxo_expr_4).z, asint(fxo_expr_4).z, asint(fxo_expr_4).z, asint(fxo_expr_4).z) * (747796405u).xxxx) + (2891336453u).xxxx)).z;
    r0.w = (r0.zzzz >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r0.zzzz >> (r0.wwww & 31u)).w;
    uint4 fxo_expr_5 = (asuint(r0.zzzz) ^ asuint(r0.wwww));
    r0.z = (uint4(fxo_expr_5.z, fxo_expr_5.z, fxo_expr_5.z, fxo_expr_5.z) * asuint((5.638329e-29f).xxxx)).z;
    r0.w = (r0.zzzz >> ((22u).xxxx & 31u)).w;
    r2.x = (asuint(r0.zzzz) ^ asuint(r0.wwww)).x;
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz)).x) != 0u) {
        r0.z = asuint((asfloat(g_meshSamplesCounterStatic.Load4(asuint((0u).xxxx).x)).xxxx)).z;
        r0.z = ((uint4)(min(asuint(r0.zzzz), asuint(asuint(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).xxxx))))).z;
        r0.w = asuint((float4(r2.xxxx))).w;
        r1.x = asuint((asfloat(uint4(float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy)))).x;
        r1.x = asuint((float4(r1.xxxx))).x;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s384 = mad(asfloat(r1.xxxx), (10024.0f).xxxx, asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s385 = asuint((fxo_tmp_precise_s384));
            r0.w = fxo_tmp_ssa_s385.w;
        }
        else {
            precise float4 fxo_tmp_precise_s609 = mad(asfloat(r1.xxxx), (10024.0f).xxxx, asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s610 = asuint((fxo_tmp_precise_s609));
            r0.w = fxo_tmp_ssa_s610.w;
        }
        r0.w = asuint((asfloat(uint4(asfloat(r0.wwww))))).w;
        r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
        r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
        r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
        r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s386 = (asfloat(r0.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s387 = asuint((fxo_tmp_precise_s386));
            r0.w = fxo_tmp_ssa_s387.w;
        }
        else {
            precise float4 fxo_tmp_precise_s611 = (asfloat(r0.wwww) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s612 = asuint((fxo_tmp_precise_s611));
            r0.w = fxo_tmp_ssa_s612.w;
        }
        r0.z = asuint((float4(r0.zzzz))).z;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s388 = (asfloat(r0.zzzz) * asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s389 = asuint((fxo_tmp_precise_s388));
            r0.z = fxo_tmp_ssa_s389.z;
        }
        else {
            precise float4 fxo_tmp_precise_s613 = (asfloat(r0.zzzz) * asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s614 = asuint((fxo_tmp_precise_s613));
            r0.z = fxo_tmp_ssa_s614.z;
        }
        r0.z = asuint((asfloat(uint4(asfloat(r0.zzzz))))).z;
        r3.xyz = asuint((asfloat(uint4(g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r0.z = asuint((asfloat(uint4(g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u], g_meshSamplesStatic[asuint(r0.zzzz).x].words[(asuint((28u).xxxx).x >> 2u) + 0u])))).z;
        r0.w = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r1.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
        r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
        r1.x = (r0.wwww >> (r1.xxxx & 31u)).x;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r1.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
        r2.x = ((uint4)((asuint(r0.wwww) ^ asuint(r1.xxxx)))).x;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s390 = (asfloat(r3.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s391 = asuint((fxo_tmp_precise_s390));
            r4.xyz = fxo_tmp_ssa_s391.xyz;
            precise float4 fxo_tmp_precise_s392 = mad(asfloat(r3.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xyxz, asfloat(r4.xyxz));
            uint4 fxo_tmp_ssa_s393 = asuint((fxo_tmp_precise_s392));
            r3.xyw = fxo_tmp_ssa_s393.xyw;
            precise float4 fxo_tmp_precise_s394 = mad(asfloat(r3.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xyzx, asfloat(r3.xywx));
            uint4 fxo_tmp_ssa_s395 = asuint((fxo_tmp_precise_s394));
            r3.xyz = fxo_tmp_ssa_s395.xyz;
            precise float4 fxo_tmp_precise_s396 = (asfloat(r3.xyzx) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s397 = asuint((fxo_tmp_precise_s396));
            r3.xyz = fxo_tmp_ssa_s397.xyz;
        }
        else {
            precise float4 fxo_tmp_precise_s615 = (asfloat(r3.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s616 = asuint((fxo_tmp_precise_s615));
            r4.xyz = fxo_tmp_ssa_s616.xyz;
            precise float4 fxo_tmp_precise_s617 = mad(asfloat(r3.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xyxz, asfloat(r4.xyxz));
            uint4 fxo_tmp_ssa_s618 = asuint((fxo_tmp_precise_s617));
            r3.xyw = fxo_tmp_ssa_s618.xyw;
            precise float4 fxo_tmp_precise_s619 = mad(asfloat(r3.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xyzx, asfloat(r3.xywx));
            uint4 fxo_tmp_ssa_s620 = asuint((fxo_tmp_precise_s619));
            r3.xyz = fxo_tmp_ssa_s620.xyz;
            precise float4 fxo_tmp_precise_s621 = (asfloat(r3.xyzx) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xyzx);
            uint4 fxo_tmp_ssa_s622 = asuint((fxo_tmp_precise_s621));
            r3.xyz = fxo_tmp_ssa_s622.xyz;
        }
    }
    else {
        r3.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r0.z = asuint(((0.0f).xxxx)).z;
    }
    int4 fxo_expr_6 = (r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_7 = (fxo_expr_6 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_8 = (r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_9 = (fxo_expr_8 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_10 = (fxo_expr_7.yyyy * fxo_expr_7.zzzz);
    int4 fxo_expr_11 = (fxo_expr_10 + fxo_expr_7.xxxx);
    int4 fxo_expr_12 = (fxo_expr_7.yyyy * fxo_expr_7.zzzz);
    int4 fxo_expr_13 = (fxo_expr_12 + fxo_expr_7.xxxx);
    uint4 fxo_expr_14 = uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x);
    int4 fxo_expr_15 = (fxo_expr_9.zzzz * fxo_expr_14);
    int4 fxo_expr_16 = (fxo_expr_15 + fxo_expr_9.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_592_0 = (((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) * uint4(fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s19 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s19).xyzw;
            r4.x = asuint(((fxo_expr_7.yyyy * fxo_expr_7.zzzz) + fxo_expr_7.xxxx)).x;
            r4.y = asuint(((fxo_expr_9.zzzz * uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x)) + fxo_expr_9.yyyy)).y;
            r4.z = fxo_ssa_592_0.z;
        }
        else {
            uint4 fxo_ssa_606_0 = (((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) * uint4(fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s19 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s19).xyzw;
            r4.x = asuint(((fxo_expr_7.yyyy * fxo_expr_7.zzzz) + fxo_expr_7.xxxx)).x;
            r4.y = asuint(((fxo_expr_9.zzzz * uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x)) + fxo_expr_9.yyyy)).y;
            r4.z = fxo_ssa_606_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_574_0 = (((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) * uint4(fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s19 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s19).xyzw;
            r4.x = asuint(((fxo_expr_7.yyyy * fxo_expr_7.zzzz) + fxo_expr_7.xxxx)).x;
            r4.y = asuint(((fxo_expr_9.zzzz * uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x)) + fxo_expr_9.yyyy)).y;
            r4.z = fxo_ssa_574_0.z;
        }
        else {
            uint4 fxo_ssa_588_0 = (((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) * uint4(fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y)) + ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s19 = ((r1.yzwy * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r1.xyzw = asuint(fxo_tmp_ssa_s19).xyzw;
            r4.x = asuint(((fxo_expr_7.yyyy * fxo_expr_7.zzzz) + fxo_expr_7.xxxx)).x;
            r4.y = asuint(((fxo_expr_9.zzzz * uint4(fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x, fxo_expr_11.x)) + fxo_expr_9.yyyy)).y;
            r4.z = fxo_ssa_588_0.z;
        }
    }
    r1.xyz = (r4.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
    uint4 fxo_tmp_expr_s20 = asuint(r1.xyzx);
    uint4 fxo_tmp_expr_s21 = asuint(r4.xyzx);
    uint4 fxo_tmp_expr_s22 = (fxo_tmp_expr_s20 ^ fxo_tmp_expr_s21);
    uint4 fxo_tmp_ssa_s23 = (((uint4(fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y) * uint4(fxo_tmp_expr_s22.z, fxo_tmp_expr_s22.z, fxo_tmp_expr_s22.z, fxo_tmp_expr_s22.z)) + uint4(fxo_tmp_expr_s22.x, fxo_tmp_expr_s22.x, fxo_tmp_expr_s22.x, fxo_tmp_expr_s22.x)));
    uint4 fxo_expr_20 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_627_0 = (((uint4(fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z) * uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) + uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y)));
            uint4 fxo_expr_21 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_636_0 = (((uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x) * uint4(fxo_ssa_627_0.y, fxo_ssa_627_0.y, fxo_ssa_627_0.y, fxo_ssa_627_0.y)) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)));
            uint4 fxo_tmp_ssa_s27 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s27.xyz;
            r4.x = fxo_tmp_ssa_s23.x;
            r4.y = fxo_ssa_627_0.y;
            r4.z = fxo_ssa_636_0.z;
        }
        else {
            uint4 fxo_ssa_641_0 = (((uint4(fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z) * uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) + uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y)));
            uint4 fxo_expr_21 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_650_0 = (((uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x) * uint4(fxo_ssa_641_0.y, fxo_ssa_641_0.y, fxo_ssa_641_0.y, fxo_ssa_641_0.y)) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)));
            uint4 fxo_tmp_ssa_s27 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s27.xyz;
            r4.x = fxo_tmp_ssa_s23.x;
            r4.y = fxo_ssa_641_0.y;
            r4.z = fxo_ssa_650_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_609_0 = (((uint4(fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z) * uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) + uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y)));
            uint4 fxo_expr_21 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_618_0 = (((uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x) * uint4(fxo_ssa_609_0.y, fxo_ssa_609_0.y, fxo_ssa_609_0.y, fxo_ssa_609_0.y)) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)));
            uint4 fxo_tmp_ssa_s27 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s27.xyz;
            r4.x = fxo_tmp_ssa_s23.x;
            r4.y = fxo_ssa_609_0.y;
            r4.z = fxo_ssa_618_0.z;
        }
        else {
            uint4 fxo_ssa_623_0 = (((uint4(fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z, fxo_expr_20.z) * uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) + uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y)));
            uint4 fxo_expr_21 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            uint4 fxo_ssa_632_0 = (((uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x) * uint4(fxo_ssa_623_0.y, fxo_ssa_623_0.y, fxo_ssa_623_0.y, fxo_ssa_623_0.y)) + uint4(fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z, fxo_expr_21.z)));
            uint4 fxo_tmp_ssa_s27 = (asuint(r1.xyzx) ^ asuint(r4.xyzx));
            r1.xyz = fxo_tmp_ssa_s27.xyz;
            r4.x = fxo_tmp_ssa_s23.x;
            r4.y = fxo_ssa_623_0.y;
            r4.z = fxo_ssa_632_0.z;
        }
    }
    r1.xyz = (r4.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
    r1.xyz = (asint((r1.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
    precise float4 fxo_tmp_precise_s28 = (asfloat(r1.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
    precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x)) * abs(float4(g_randomizeEpicenterPos.x, g_randomizeEpicenterPos.y, g_randomizeEpicenterPos.z, 0.0f).xyzx));
    uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
    r1.xyz = asuint(fxo_tmp_ssa_s31).xyz;
    r0.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r1.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s32 = (asuint(r1.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s32.w, fxo_tmp_expr_s32.w, fxo_tmp_expr_s32.w, fxo_tmp_expr_s32.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    r4.x = (asuint(r0.wwww) ^ asuint(r1.wwww)).x;
    r4.yz = (asint((r4.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_23 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
    int4 fxo_expr_24 = (fxo_expr_23 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_759_0 = (((uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z) * uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w)) + uint4(fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y)));
            int4 fxo_expr_25 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_26 = (fxo_expr_25 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_768_0 = (((uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w) * uint4(fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x)) + uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_777_0 = (((uint4(fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x) * uint4(fxo_ssa_768_0.y, fxo_ssa_768_0.y, fxo_ssa_768_0.y, fxo_ssa_768_0.y)) + uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w)));
            uint4 fxo_tmp_ssa_s38 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s38).yzw;
            r5.x = fxo_ssa_759_0.x;
            r5.y = fxo_ssa_768_0.y;
            r5.z = fxo_ssa_777_0.z;
        }
        else {
            uint4 fxo_ssa_773_0 = (((uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z) * uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w)) + uint4(fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y)));
            int4 fxo_expr_25 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_26 = (fxo_expr_25 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_782_0 = (((uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w) * uint4(fxo_ssa_773_0.x, fxo_ssa_773_0.x, fxo_ssa_773_0.x, fxo_ssa_773_0.x)) + uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_791_0 = (((uint4(fxo_ssa_773_0.x, fxo_ssa_773_0.x, fxo_ssa_773_0.x, fxo_ssa_773_0.x) * uint4(fxo_ssa_782_0.y, fxo_ssa_782_0.y, fxo_ssa_782_0.y, fxo_ssa_782_0.y)) + uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w)));
            uint4 fxo_tmp_ssa_s38 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s38).yzw;
            r5.x = fxo_ssa_773_0.x;
            r5.y = fxo_ssa_782_0.y;
            r5.z = fxo_ssa_791_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_741_0 = (((uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z) * uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w)) + uint4(fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y)));
            int4 fxo_expr_25 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_26 = (fxo_expr_25 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_750_0 = (((uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w) * uint4(fxo_ssa_741_0.x, fxo_ssa_741_0.x, fxo_ssa_741_0.x, fxo_ssa_741_0.x)) + uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_759_0 = (((uint4(fxo_ssa_741_0.x, fxo_ssa_741_0.x, fxo_ssa_741_0.x, fxo_ssa_741_0.x) * uint4(fxo_ssa_750_0.y, fxo_ssa_750_0.y, fxo_ssa_750_0.y, fxo_ssa_750_0.y)) + uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w)));
            uint4 fxo_tmp_ssa_s38 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s38).yzw;
            r5.x = fxo_ssa_741_0.x;
            r5.y = fxo_ssa_750_0.y;
            r5.z = fxo_ssa_759_0.z;
        }
        else {
            uint4 fxo_ssa_755_0 = (((uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z) * uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w)) + uint4(fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y, fxo_expr_24.y)));
            int4 fxo_expr_25 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_26 = (fxo_expr_25 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_764_0 = (((uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w) * uint4(fxo_ssa_755_0.x, fxo_ssa_755_0.x, fxo_ssa_755_0.x, fxo_ssa_755_0.x)) + uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z)));
            int4 fxo_expr_27 = (r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u));
            int4 fxo_expr_28 = (fxo_expr_27 + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            uint4 fxo_ssa_773_0 = (((uint4(fxo_ssa_755_0.x, fxo_ssa_755_0.x, fxo_ssa_755_0.x, fxo_ssa_755_0.x) * uint4(fxo_ssa_764_0.y, fxo_ssa_764_0.y, fxo_ssa_764_0.y, fxo_ssa_764_0.y)) + uint4(fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w, fxo_expr_28.w)));
            uint4 fxo_tmp_ssa_s38 = ((r4.xxyz * uint4(0u, 1664525u, 1664525u, 1664525u)) + uint4(0u, 1013904223u, 1013904223u, 1013904223u));
            r4.yzw = asuint(fxo_tmp_ssa_s38).yzw;
            r5.x = fxo_ssa_755_0.x;
            r5.y = fxo_ssa_764_0.y;
            r5.z = fxo_ssa_773_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
    uint4 fxo_expr_29 = asuint(r4.yyzw);
    uint4 fxo_tmp_expr_s40 = asuint(r5.xxyz);
    uint4 fxo_expr_31 = (fxo_expr_29 ^ fxo_tmp_expr_s40);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_803_0 = (((uint4(fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z) * uint4(fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w)) + uint4(fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y)));
            uint4 fxo_expr_32 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_812_0 = (((uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w) * uint4(fxo_ssa_803_0.x, fxo_ssa_803_0.x, fxo_ssa_803_0.x, fxo_ssa_803_0.x)) + uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z)));
            uint4 fxo_expr_33 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_821_0 = (((uint4(fxo_ssa_803_0.x, fxo_ssa_803_0.x, fxo_ssa_803_0.x, fxo_ssa_803_0.x) * uint4(fxo_ssa_812_0.y, fxo_ssa_812_0.y, fxo_ssa_812_0.y, fxo_ssa_812_0.y)) + uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)));
            uint4 fxo_tmp_ssa_s46 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s46.yzw;
            r5.x = fxo_ssa_803_0.x;
            r5.y = fxo_ssa_812_0.y;
            r5.z = fxo_ssa_821_0.z;
        }
        else {
            uint4 fxo_ssa_817_0 = (((uint4(fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z) * uint4(fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w)) + uint4(fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y)));
            uint4 fxo_expr_32 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_826_0 = (((uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w) * uint4(fxo_ssa_817_0.x, fxo_ssa_817_0.x, fxo_ssa_817_0.x, fxo_ssa_817_0.x)) + uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z)));
            uint4 fxo_expr_33 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_835_0 = (((uint4(fxo_ssa_817_0.x, fxo_ssa_817_0.x, fxo_ssa_817_0.x, fxo_ssa_817_0.x) * uint4(fxo_ssa_826_0.y, fxo_ssa_826_0.y, fxo_ssa_826_0.y, fxo_ssa_826_0.y)) + uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)));
            uint4 fxo_tmp_ssa_s46 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s46.yzw;
            r5.x = fxo_ssa_817_0.x;
            r5.y = fxo_ssa_826_0.y;
            r5.z = fxo_ssa_835_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_785_0 = (((uint4(fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z) * uint4(fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w)) + uint4(fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y)));
            uint4 fxo_expr_32 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_794_0 = (((uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w) * uint4(fxo_ssa_785_0.x, fxo_ssa_785_0.x, fxo_ssa_785_0.x, fxo_ssa_785_0.x)) + uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z)));
            uint4 fxo_expr_33 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_803_0 = (((uint4(fxo_ssa_785_0.x, fxo_ssa_785_0.x, fxo_ssa_785_0.x, fxo_ssa_785_0.x) * uint4(fxo_ssa_794_0.y, fxo_ssa_794_0.y, fxo_ssa_794_0.y, fxo_ssa_794_0.y)) + uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)));
            uint4 fxo_tmp_ssa_s46 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s46.yzw;
            r5.x = fxo_ssa_785_0.x;
            r5.y = fxo_ssa_794_0.y;
            r5.z = fxo_ssa_803_0.z;
        }
        else {
            uint4 fxo_ssa_799_0 = (((uint4(fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z, fxo_expr_31.z) * uint4(fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w, fxo_expr_31.w)) + uint4(fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y, fxo_expr_31.y)));
            uint4 fxo_expr_32 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_808_0 = (((uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w) * uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)) + uint4(fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z, fxo_expr_32.z)));
            uint4 fxo_expr_33 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            uint4 fxo_ssa_817_0 = (((uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x) * uint4(fxo_ssa_808_0.y, fxo_ssa_808_0.y, fxo_ssa_808_0.y, fxo_ssa_808_0.y)) + uint4(fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w, fxo_expr_33.w)));
            uint4 fxo_tmp_ssa_s46 = (asuint(r4.yyzw) ^ asuint(r5.xxyz));
            r4.yzw = fxo_tmp_ssa_s46.yzw;
            r5.x = fxo_ssa_799_0.x;
            r5.y = fxo_ssa_808_0.y;
            r5.z = fxo_ssa_817_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
    r4.yzw = (asint((r4.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_850 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_850_0 = asuint((fxo_precise_850));
            uint4 fxo_expr_34 = asuint(fxo_ssa_850_0);
            uint4 fxo_expr_35 = uint4(fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w, fxo_expr_34.y);
            bool4 fxo_expr_36 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_35));
            float4 fxo_expr_37 = asfloat((fxo_expr_36) ? 0xffffffffu : 0u);
            uint4 fxo_expr_38 = uint4(fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w);
            bool4 fxo_expr_39 = (asfloat(fxo_expr_38) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_880_0 = (asint(((0u - uint4(asuint(fxo_expr_37).x, asuint(fxo_expr_37).x, asuint(fxo_expr_37).y, asuint(fxo_expr_37).z)) + uint4(asuint(fxo_expr_40).y, asuint(fxo_expr_40).y, asuint(fxo_expr_40).z, asuint(fxo_expr_40).w))));
            uint4 fxo_ssa_888_0 = asuint((float4(asint(uint4(fxo_ssa_880_0.y, fxo_ssa_880_0.y, fxo_ssa_880_0.z, fxo_ssa_880_0.w)))));
            precise float4 fxo_precise_893 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_888_0.y, fxo_ssa_888_0.z, fxo_ssa_888_0.w, fxo_ssa_888_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_893_0 = asuint((fxo_precise_893));
            r1.xyz = asuint(fxo_ssa_893_0).xyz;
            r4.yzw = fxo_ssa_888_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_850_0).y, asuint(fxo_ssa_850_0).z, asuint(fxo_ssa_850_0).w, asuint(fxo_ssa_850_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
        else {
            precise float4 fxo_precise_864 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_864_0 = asuint((fxo_precise_864));
            uint4 fxo_expr_34 = asuint(fxo_ssa_864_0);
            uint4 fxo_expr_35 = uint4(fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w, fxo_expr_34.y);
            bool4 fxo_expr_36 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_35));
            float4 fxo_expr_37 = asfloat((fxo_expr_36) ? 0xffffffffu : 0u);
            uint4 fxo_expr_38 = uint4(fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w);
            bool4 fxo_expr_39 = (asfloat(fxo_expr_38) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_894_0 = (asint(((0u - uint4(asuint(fxo_expr_37).x, asuint(fxo_expr_37).x, asuint(fxo_expr_37).y, asuint(fxo_expr_37).z)) + uint4(asuint(fxo_expr_40).y, asuint(fxo_expr_40).y, asuint(fxo_expr_40).z, asuint(fxo_expr_40).w))));
            uint4 fxo_ssa_902_0 = asuint((float4(asint(uint4(fxo_ssa_894_0.y, fxo_ssa_894_0.y, fxo_ssa_894_0.z, fxo_ssa_894_0.w)))));
            precise float4 fxo_precise_907 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_902_0.y, fxo_ssa_902_0.z, fxo_ssa_902_0.w, fxo_ssa_902_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_907_0 = asuint((fxo_precise_907));
            r1.xyz = asuint(fxo_ssa_907_0).xyz;
            r4.yzw = fxo_ssa_902_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_864_0).y, asuint(fxo_ssa_864_0).z, asuint(fxo_ssa_864_0).w, asuint(fxo_ssa_864_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_832 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_832_0 = asuint((fxo_precise_832));
            uint4 fxo_expr_34 = asuint(fxo_ssa_832_0);
            uint4 fxo_expr_35 = uint4(fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w, fxo_expr_34.y);
            bool4 fxo_expr_36 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_35));
            float4 fxo_expr_37 = asfloat((fxo_expr_36) ? 0xffffffffu : 0u);
            uint4 fxo_expr_38 = uint4(fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w);
            bool4 fxo_expr_39 = (asfloat(fxo_expr_38) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_862_0 = (asint(((0u - uint4(asuint(fxo_expr_37).x, asuint(fxo_expr_37).x, asuint(fxo_expr_37).y, asuint(fxo_expr_37).z)) + uint4(asuint(fxo_expr_40).y, asuint(fxo_expr_40).y, asuint(fxo_expr_40).z, asuint(fxo_expr_40).w))));
            uint4 fxo_ssa_870_0 = asuint((float4(asint(uint4(fxo_ssa_862_0.y, fxo_ssa_862_0.y, fxo_ssa_862_0.z, fxo_ssa_862_0.w)))));
            precise float4 fxo_precise_875 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_870_0.y, fxo_ssa_870_0.z, fxo_ssa_870_0.w, fxo_ssa_870_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_875_0 = asuint((fxo_precise_875));
            r1.xyz = asuint(fxo_ssa_875_0).xyz;
            r4.yzw = fxo_ssa_870_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_832_0).y, asuint(fxo_ssa_832_0).z, asuint(fxo_ssa_832_0).w, asuint(fxo_ssa_832_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
        else {
            precise float4 fxo_precise_846 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_846_0 = asuint((fxo_precise_846));
            uint4 fxo_expr_34 = asuint(fxo_ssa_846_0);
            uint4 fxo_expr_35 = uint4(fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w, fxo_expr_34.y);
            bool4 fxo_expr_36 = (float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(fxo_expr_35));
            float4 fxo_expr_37 = asfloat((fxo_expr_36) ? 0xffffffffu : 0u);
            uint4 fxo_expr_38 = uint4(fxo_expr_34.y, fxo_expr_34.y, fxo_expr_34.z, fxo_expr_34.w);
            bool4 fxo_expr_39 = (asfloat(fxo_expr_38) < float4(0.0f, 0.0f, 0.0f, 0.0f));
            float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
            uint4 fxo_ssa_876_0 = (asint(((0u - uint4(asuint(fxo_expr_37).x, asuint(fxo_expr_37).x, asuint(fxo_expr_37).y, asuint(fxo_expr_37).z)) + uint4(asuint(fxo_expr_40).y, asuint(fxo_expr_40).y, asuint(fxo_expr_40).z, asuint(fxo_expr_40).w))));
            uint4 fxo_ssa_884_0 = asuint((float4(asint(uint4(fxo_ssa_876_0.y, fxo_ssa_876_0.y, fxo_ssa_876_0.z, fxo_ssa_876_0.w)))));
            precise float4 fxo_precise_889 = mad(asfloat(r1.xyzx), asfloat(uint4(fxo_ssa_884_0.y, fxo_ssa_884_0.z, fxo_ssa_884_0.w, fxo_ssa_884_0.y)), float4(g_directionParams0.x, g_directionParams0.y, g_directionParams0.z, g_directionParams0.w).xyzx);
            uint4 fxo_ssa_889_0 = asuint((fxo_precise_889));
            r1.xyz = asuint(fxo_ssa_889_0).xyz;
            r4.yzw = fxo_ssa_884_0.yzw;
            r5.xyz = asuint(asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_846_0).y, asuint(fxo_ssa_846_0).z, asuint(fxo_ssa_846_0).w, asuint(fxo_ssa_846_0).y)))) ? 0xffffffffu : 0u)).xyz;
        }
    }
    r2.yz = (asint((r2.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_41 = (r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_42 = (fxo_expr_41 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_43 = (r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_44 = (fxo_expr_43 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_45 = (fxo_expr_42.yyyy * fxo_expr_42.zzzz);
    int4 fxo_expr_46 = (fxo_expr_45 + fxo_expr_42.xxxx);
    int4 fxo_expr_47 = (fxo_expr_42.yyyy * fxo_expr_42.zzzz);
    int4 fxo_expr_48 = (fxo_expr_47 + fxo_expr_42.xxxx);
    uint4 fxo_expr_49 = uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x);
    int4 fxo_expr_50 = (fxo_expr_44.zzzz * fxo_expr_49);
    int4 fxo_expr_51 = (fxo_expr_50 + fxo_expr_44.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_946_0 = (((uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x) * uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s68 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s68).xyzw;
            r5.x = asuint(((fxo_expr_42.yyyy * fxo_expr_42.zzzz) + fxo_expr_42.xxxx)).x;
            r5.y = asuint(((fxo_expr_44.zzzz * uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x)) + fxo_expr_44.yyyy)).y;
            r5.z = fxo_ssa_946_0.z;
        }
        else {
            uint4 fxo_ssa_960_0 = (((uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x) * uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s68 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s68).xyzw;
            r5.x = asuint(((fxo_expr_42.yyyy * fxo_expr_42.zzzz) + fxo_expr_42.xxxx)).x;
            r5.y = asuint(((fxo_expr_44.zzzz * uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x)) + fxo_expr_44.yyyy)).y;
            r5.z = fxo_ssa_960_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_928_0 = (((uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x) * uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s68 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s68).xyzw;
            r5.x = asuint(((fxo_expr_42.yyyy * fxo_expr_42.zzzz) + fxo_expr_42.xxxx)).x;
            r5.y = asuint(((fxo_expr_44.zzzz * uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x)) + fxo_expr_44.yyyy)).y;
            r5.z = fxo_ssa_928_0.z;
        }
        else {
            uint4 fxo_ssa_942_0 = (((uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x) * uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y)) + ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s68 = ((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r2.xyzw = asuint(fxo_tmp_ssa_s68).xyzw;
            r5.x = asuint(((fxo_expr_42.yyyy * fxo_expr_42.zzzz) + fxo_expr_42.xxxx)).x;
            r5.y = asuint(((fxo_expr_44.zzzz * uint4(fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x, fxo_expr_46.x)) + fxo_expr_44.yyyy)).y;
            r5.z = fxo_ssa_942_0.z;
        }
    }
    r2.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
    uint4 fxo_tmp_expr_s69 = asuint(r2.xyzx);
    uint4 fxo_tmp_expr_s70 = asuint(r5.xyzx);
    uint4 fxo_tmp_expr_s71 = (fxo_tmp_expr_s69 ^ fxo_tmp_expr_s70);
    uint4 fxo_tmp_ssa_s72 = (((uint4(fxo_tmp_expr_s71.y, fxo_tmp_expr_s71.y, fxo_tmp_expr_s71.y, fxo_tmp_expr_s71.y) * uint4(fxo_tmp_expr_s71.z, fxo_tmp_expr_s71.z, fxo_tmp_expr_s71.z, fxo_tmp_expr_s71.z)) + uint4(fxo_tmp_expr_s71.x, fxo_tmp_expr_s71.x, fxo_tmp_expr_s71.x, fxo_tmp_expr_s71.x)));
    uint4 fxo_expr_55 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_981_0 = (((uint4(fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z) * uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x)) + uint4(fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y)));
            uint4 fxo_expr_56 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_990_0 = (((uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x) * uint4(fxo_ssa_981_0.y, fxo_ssa_981_0.y, fxo_ssa_981_0.y, fxo_ssa_981_0.y)) + uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z)));
            uint4 fxo_tmp_ssa_s76 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s76.xyz;
            r5.x = fxo_tmp_ssa_s72.x;
            r5.y = fxo_ssa_981_0.y;
            r5.z = fxo_ssa_990_0.z;
        }
        else {
            uint4 fxo_ssa_995_0 = (((uint4(fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z) * uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x)) + uint4(fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y)));
            uint4 fxo_expr_56 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_1004_0 = (((uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x) * uint4(fxo_ssa_995_0.y, fxo_ssa_995_0.y, fxo_ssa_995_0.y, fxo_ssa_995_0.y)) + uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z)));
            uint4 fxo_tmp_ssa_s76 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s76.xyz;
            r5.x = fxo_tmp_ssa_s72.x;
            r5.y = fxo_ssa_995_0.y;
            r5.z = fxo_ssa_1004_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_963_0 = (((uint4(fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z) * uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x)) + uint4(fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y)));
            uint4 fxo_expr_56 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_972_0 = (((uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x) * uint4(fxo_ssa_963_0.y, fxo_ssa_963_0.y, fxo_ssa_963_0.y, fxo_ssa_963_0.y)) + uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z)));
            uint4 fxo_tmp_ssa_s76 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s76.xyz;
            r5.x = fxo_tmp_ssa_s72.x;
            r5.y = fxo_ssa_963_0.y;
            r5.z = fxo_ssa_972_0.z;
        }
        else {
            uint4 fxo_ssa_977_0 = (((uint4(fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z, fxo_expr_55.z) * uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x)) + uint4(fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y, fxo_expr_55.y)));
            uint4 fxo_expr_56 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            uint4 fxo_ssa_986_0 = (((uint4(fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x, fxo_tmp_ssa_s72.x) * uint4(fxo_ssa_977_0.y, fxo_ssa_977_0.y, fxo_ssa_977_0.y, fxo_ssa_977_0.y)) + uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z)));
            uint4 fxo_tmp_ssa_s76 = (asuint(r2.xyzx) ^ asuint(r5.xyzx));
            r2.xyz = fxo_tmp_ssa_s76.xyz;
            r5.x = fxo_tmp_ssa_s72.x;
            r5.y = fxo_ssa_977_0.y;
            r5.z = fxo_ssa_986_0.z;
        }
    }
    r2.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
    r2.xyz = (asint((r2.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
    precise float4 fxo_tmp_precise_s77 = (asfloat(r2.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
    precise float4 fxo_tmp_precise_s79 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).x, asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).x)) * abs(float4(g_randomizeEpicenterDir.x, g_randomizeEpicenterDir.y, g_randomizeEpicenterDir.z, 0.0f).xyzx));
    uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
    r2.xyz = asuint(fxo_tmp_ssa_s80).xyz;
    r0.w = (r2.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r2.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s81 = (asuint(r2.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w, fxo_tmp_expr_s81.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    r5.x = (asuint(r0.wwww) ^ asuint(r1.wwww)).x;
    r5.yz = (asint((r5.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
    int4 fxo_expr_58 = (r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_59 = (fxo_expr_58 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_60 = (r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u));
    int4 fxo_expr_61 = (fxo_expr_60 + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
    int4 fxo_expr_62 = (fxo_expr_59.yyyy * fxo_expr_59.zzzz);
    int4 fxo_expr_63 = (fxo_expr_62 + fxo_expr_59.xxxx);
    int4 fxo_expr_64 = (fxo_expr_59.yyyy * fxo_expr_59.zzzz);
    int4 fxo_expr_65 = (fxo_expr_64 + fxo_expr_59.xxxx);
    uint4 fxo_expr_66 = uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x);
    int4 fxo_expr_67 = (fxo_expr_61.zzzz * fxo_expr_66);
    int4 fxo_expr_68 = (fxo_expr_67 + fxo_expr_61.yyyy);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1131_0 = (((uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x) * uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s90 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s90).xyzw;
            r6.x = asuint(((fxo_expr_59.yyyy * fxo_expr_59.zzzz) + fxo_expr_59.xxxx)).x;
            r6.y = asuint(((fxo_expr_61.zzzz * uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x)) + fxo_expr_61.yyyy)).y;
            r6.z = fxo_ssa_1131_0.z;
        }
        else {
            uint4 fxo_ssa_1145_0 = (((uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x) * uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s90 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s90).xyzw;
            r6.x = asuint(((fxo_expr_59.yyyy * fxo_expr_59.zzzz) + fxo_expr_59.xxxx)).x;
            r6.y = asuint(((fxo_expr_61.zzzz * uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x)) + fxo_expr_61.yyyy)).y;
            r6.z = fxo_ssa_1145_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1113_0 = (((uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x) * uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s90 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s90).xyzw;
            r6.x = asuint(((fxo_expr_59.yyyy * fxo_expr_59.zzzz) + fxo_expr_59.xxxx)).x;
            r6.y = asuint(((fxo_expr_61.zzzz * uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x)) + fxo_expr_61.yyyy)).y;
            r6.z = fxo_ssa_1113_0.z;
        }
        else {
            uint4 fxo_ssa_1127_0 = (((uint4(fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x, fxo_expr_65.x) * uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y)) + ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u)).zzzz));
            uint4 fxo_tmp_ssa_s90 = ((r5.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u));
            r5.xyzw = asuint(fxo_tmp_ssa_s90).xyzw;
            r6.x = asuint(((fxo_expr_59.yyyy * fxo_expr_59.zzzz) + fxo_expr_59.xxxx)).x;
            r6.y = asuint(((fxo_expr_61.zzzz * uint4(fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x, fxo_expr_63.x)) + fxo_expr_61.yyyy)).y;
            r6.z = fxo_ssa_1127_0.z;
        }
    }
    r4.yzw = (r6.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
    uint4 fxo_expr_69 = asuint(r4.yyzw);
    uint4 fxo_tmp_expr_s91 = asuint(r6.xxyz);
    uint4 fxo_expr_71 = (fxo_expr_69 ^ fxo_tmp_expr_s91);
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1157_0 = (((uint4(fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z) * uint4(fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w)) + uint4(fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y)));
            uint4 fxo_expr_72 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1166_0 = (((uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w) * uint4(fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x)) + uint4(fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z)));
            uint4 fxo_expr_73 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1175_0 = (((uint4(fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x) * uint4(fxo_ssa_1166_0.y, fxo_ssa_1166_0.y, fxo_ssa_1166_0.y, fxo_ssa_1166_0.y)) + uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)));
            uint4 fxo_tmp_ssa_s97 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s97.yzw;
            r5.x = fxo_ssa_1157_0.x;
            r5.y = fxo_ssa_1166_0.y;
            r5.z = fxo_ssa_1175_0.z;
        }
        else {
            uint4 fxo_ssa_1171_0 = (((uint4(fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z) * uint4(fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w)) + uint4(fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y)));
            uint4 fxo_expr_72 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1180_0 = (((uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w) * uint4(fxo_ssa_1171_0.x, fxo_ssa_1171_0.x, fxo_ssa_1171_0.x, fxo_ssa_1171_0.x)) + uint4(fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z)));
            uint4 fxo_expr_73 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1189_0 = (((uint4(fxo_ssa_1171_0.x, fxo_ssa_1171_0.x, fxo_ssa_1171_0.x, fxo_ssa_1171_0.x) * uint4(fxo_ssa_1180_0.y, fxo_ssa_1180_0.y, fxo_ssa_1180_0.y, fxo_ssa_1180_0.y)) + uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)));
            uint4 fxo_tmp_ssa_s97 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s97.yzw;
            r5.x = fxo_ssa_1171_0.x;
            r5.y = fxo_ssa_1180_0.y;
            r5.z = fxo_ssa_1189_0.z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            uint4 fxo_ssa_1139_0 = (((uint4(fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z) * uint4(fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w)) + uint4(fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y)));
            uint4 fxo_expr_72 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1148_0 = (((uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w) * uint4(fxo_ssa_1139_0.x, fxo_ssa_1139_0.x, fxo_ssa_1139_0.x, fxo_ssa_1139_0.x)) + uint4(fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z)));
            uint4 fxo_expr_73 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1157_0 = (((uint4(fxo_ssa_1139_0.x, fxo_ssa_1139_0.x, fxo_ssa_1139_0.x, fxo_ssa_1139_0.x) * uint4(fxo_ssa_1148_0.y, fxo_ssa_1148_0.y, fxo_ssa_1148_0.y, fxo_ssa_1148_0.y)) + uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)));
            uint4 fxo_tmp_ssa_s97 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s97.yzw;
            r5.x = fxo_ssa_1139_0.x;
            r5.y = fxo_ssa_1148_0.y;
            r5.z = fxo_ssa_1157_0.z;
        }
        else {
            uint4 fxo_ssa_1153_0 = (((uint4(fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z, fxo_expr_71.z) * uint4(fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w, fxo_expr_71.w)) + uint4(fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y, fxo_expr_71.y)));
            uint4 fxo_expr_72 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1162_0 = (((uint4(fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w, fxo_expr_72.w) * uint4(fxo_ssa_1153_0.x, fxo_ssa_1153_0.x, fxo_ssa_1153_0.x, fxo_ssa_1153_0.x)) + uint4(fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z, fxo_expr_72.z)));
            uint4 fxo_expr_73 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            uint4 fxo_ssa_1171_0 = (((uint4(fxo_ssa_1153_0.x, fxo_ssa_1153_0.x, fxo_ssa_1153_0.x, fxo_ssa_1153_0.x) * uint4(fxo_ssa_1162_0.y, fxo_ssa_1162_0.y, fxo_ssa_1162_0.y, fxo_ssa_1162_0.y)) + uint4(fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w, fxo_expr_73.w)));
            uint4 fxo_tmp_ssa_s97 = (asuint(r4.yyzw) ^ asuint(r6.xxyz));
            r4.yzw = fxo_tmp_ssa_s97.yzw;
            r5.x = fxo_ssa_1153_0.x;
            r5.y = fxo_ssa_1162_0.y;
            r5.z = fxo_ssa_1171_0.z;
        }
    }
    r4.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
    r4.yzw = (asint((r4.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1204 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1204_0 = asuint((fxo_precise_1204));
            uint4 fxo_ssa_1214_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1204_0).y, asuint(fxo_ssa_1204_0).z, asuint(fxo_ssa_1204_0).w, asuint(fxo_ssa_1204_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1224_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1204_0).y, asuint(fxo_ssa_1204_0).y, asuint(fxo_ssa_1204_0).z, asuint(fxo_ssa_1204_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_74 = uint4(fxo_ssa_1214_0.x, fxo_ssa_1214_0.x, fxo_ssa_1214_0.y, fxo_ssa_1214_0.z);
            uint4 fxo_expr_75 = uint4(fxo_ssa_1224_0.y, fxo_ssa_1224_0.y, fxo_ssa_1224_0.z, fxo_ssa_1224_0.w);
            uint4 fxo_expr_76 = ((0u - fxo_expr_74) + fxo_expr_75);
            uint4 fxo_ssa_1242_0 = asuint((float4(asint(uint4(asint(fxo_expr_76).y, asint(fxo_expr_76).y, asint(fxo_expr_76).z, asint(fxo_expr_76).w)))));
            r4.yzw = fxo_ssa_1242_0.yzw;
            r5.xyz = fxo_ssa_1214_0.xyz;
        }
        else {
            precise float4 fxo_precise_1218 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1218_0 = asuint((fxo_precise_1218));
            uint4 fxo_ssa_1228_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1218_0).y, asuint(fxo_ssa_1218_0).z, asuint(fxo_ssa_1218_0).w, asuint(fxo_ssa_1218_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1238_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1218_0).y, asuint(fxo_ssa_1218_0).y, asuint(fxo_ssa_1218_0).z, asuint(fxo_ssa_1218_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_74 = uint4(fxo_ssa_1228_0.x, fxo_ssa_1228_0.x, fxo_ssa_1228_0.y, fxo_ssa_1228_0.z);
            uint4 fxo_expr_75 = uint4(fxo_ssa_1238_0.y, fxo_ssa_1238_0.y, fxo_ssa_1238_0.z, fxo_ssa_1238_0.w);
            uint4 fxo_expr_76 = ((0u - fxo_expr_74) + fxo_expr_75);
            uint4 fxo_ssa_1256_0 = asuint((float4(asint(uint4(asint(fxo_expr_76).y, asint(fxo_expr_76).y, asint(fxo_expr_76).z, asint(fxo_expr_76).w)))));
            r4.yzw = fxo_ssa_1256_0.yzw;
            r5.xyz = fxo_ssa_1228_0.xyz;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1186 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1186_0 = asuint((fxo_precise_1186));
            uint4 fxo_ssa_1196_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1186_0).y, asuint(fxo_ssa_1186_0).z, asuint(fxo_ssa_1186_0).w, asuint(fxo_ssa_1186_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1206_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1186_0).y, asuint(fxo_ssa_1186_0).y, asuint(fxo_ssa_1186_0).z, asuint(fxo_ssa_1186_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_74 = uint4(fxo_ssa_1196_0.x, fxo_ssa_1196_0.x, fxo_ssa_1196_0.y, fxo_ssa_1196_0.z);
            uint4 fxo_expr_75 = uint4(fxo_ssa_1206_0.y, fxo_ssa_1206_0.y, fxo_ssa_1206_0.z, fxo_ssa_1206_0.w);
            uint4 fxo_expr_76 = ((0u - fxo_expr_74) + fxo_expr_75);
            uint4 fxo_ssa_1224_0 = asuint((float4(asint(uint4(asint(fxo_expr_76).y, asint(fxo_expr_76).y, asint(fxo_expr_76).z, asint(fxo_expr_76).w)))));
            r4.yzw = fxo_ssa_1224_0.yzw;
            r5.xyz = fxo_ssa_1196_0.xyz;
        }
        else {
            precise float4 fxo_precise_1200 = (asfloat(r4.yyzw) + float4(0.0f, -1.5f, -1.5f, -1.5f));
            uint4 fxo_ssa_1200_0 = asuint((fxo_precise_1200));
            uint4 fxo_ssa_1210_0 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) < asfloat(uint4(asuint(fxo_ssa_1200_0).y, asuint(fxo_ssa_1200_0).z, asuint(fxo_ssa_1200_0).w, asuint(fxo_ssa_1200_0).y)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1220_0 = asuint((asfloat(((asfloat(uint4(asuint(fxo_ssa_1200_0).y, asuint(fxo_ssa_1200_0).y, asuint(fxo_ssa_1200_0).z, asuint(fxo_ssa_1200_0).w)) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
            uint4 fxo_expr_74 = uint4(fxo_ssa_1210_0.x, fxo_ssa_1210_0.x, fxo_ssa_1210_0.y, fxo_ssa_1210_0.z);
            uint4 fxo_expr_75 = uint4(fxo_ssa_1220_0.y, fxo_ssa_1220_0.y, fxo_ssa_1220_0.z, fxo_ssa_1220_0.w);
            uint4 fxo_expr_76 = ((0u - fxo_expr_74) + fxo_expr_75);
            uint4 fxo_ssa_1238_0 = asuint((float4(asint(uint4(asint(fxo_expr_76).y, asint(fxo_expr_76).y, asint(fxo_expr_76).z, asint(fxo_expr_76).w)))));
            r4.yzw = fxo_ssa_1238_0.yzw;
            r5.xyz = fxo_ssa_1210_0.xyz;
        }
    }
    r0.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
    r0.w = (r5.wwww >> (r0.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s104 = (asuint(r5.wwww) ^ asuint(r0.wwww));
    r0.w = (uint4(fxo_tmp_expr_s104.w, fxo_tmp_expr_s104.w, fxo_tmp_expr_s104.w, fxo_tmp_expr_s104.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r2.xyzx), asfloat(r4.yzwy), asfloat(r1.xyzx));
    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
    precise float4 fxo_tmp_precise_s107 = (asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).xyzx);
    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
    uint4 fxo_tmp_expr_s109 = asuint(fxo_tmp_ssa_s108);
    uint4 fxo_tmp_expr_s110 = uint4(fxo_tmp_expr_s109.x, fxo_tmp_expr_s109.y, fxo_tmp_expr_s109.z, fxo_tmp_expr_s109.x);
    float4 fxo_tmp_expr_s111 = asfloat(fxo_tmp_expr_s110);
    float4 fxo_tmp_expr_s112 = dot(fxo_tmp_expr_s111.xyz, fxo_tmp_expr_s111.xyz).xxxx;
    uint4 fxo_tmp_ssa_s113 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w, asuint(fxo_tmp_expr_s112).w)))));
    precise float4 fxo_tmp_precise_s114 = (asfloat(uint4(fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w, fxo_tmp_ssa_s113.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x)));
    uint4 fxo_tmp_ssa_s115 = asuint((fxo_tmp_precise_s114));
    uint fxo_tmp_expr_s116 = asuint(fxo_tmp_ssa_s115).y;
    precise float4 fxo_tmp_precise_s117 = mad(asfloat(uint4(fxo_tmp_expr_s116, fxo_tmp_expr_s116, fxo_tmp_expr_s116, fxo_tmp_expr_s116)), float4(0.0f, 2.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s115).x, asuint(fxo_tmp_ssa_s115).y, asuint(fxo_tmp_ssa_s115).z, asuint(fxo_tmp_ssa_s115).x))));
    uint4 fxo_tmp_ssa_s118 = asuint((fxo_tmp_precise_s117));
    float4 fxo_tmp_expr_s119 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
    bool4 fxo_tmp_expr_s120 = (fxo_tmp_expr_s119.xxyx >= float4(0.0f, 0.0f, 0.0f, 0.0f));
    float4 fxo_tmp_expr_s121 = asfloat((fxo_tmp_expr_s120) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s122 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s121).y, asuint(fxo_tmp_expr_s121).y, asuint(fxo_tmp_expr_s121).y, asuint(fxo_tmp_expr_s121).y))) != 0u ? float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f).xxxx : float4(g_commonParams.x, g_commonParams.y, g_commonParams.z, g_commonParams.w).xxxx));
    uint4 fxo_expr_86 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = asuint(((uint4(fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w, fxo_expr_86.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r1.xyz = asuint(fxo_tmp_ssa_s115).xyz;
    r1.w = fxo_tmp_ssa_s122.w;
    r2.xyz = asuint(fxo_tmp_ssa_s118).xyz;
    r4.yz = asuint(asfloat(((float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f).xxyx >= float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)).yz;
    r2.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r2.w = (asint((r2.wwww + (4u).xxxx))).w;
    r2.w = (r0.wwww >> (r2.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s124 = (asuint(r0.wwww) ^ asuint(r2.wwww));
    r0.w = (uint4(fxo_tmp_expr_s124.w, fxo_tmp_expr_s124.w, fxo_tmp_expr_s124.w, fxo_tmp_expr_s124.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s125 = (asuint(r0.wwww) ^ asuint(r2.wwww));
    r0.w = fxo_tmp_ssa_s125.w;
    r2.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r2.w = (asint((r2.wwww + (1065353216u).xxxx))).w;
    precise float4 fxo_tmp_precise_s126 = (asfloat(r2.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
    uint fxo_tmp_expr_s128 = asuint(fxo_tmp_ssa_s127).w;
    uint4 fxo_tmp_ssa_s129 = asuint((asuint(float4(asfloat((g_hitDirectionType) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(uint4(r1.x, r1.y, r1.z, r1.x)) : float4(0.0f, 1.0f, 0.0f, 0.0f)));
    uint4 fxo_tmp_expr_s130 = uint4(fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128);
    bool4 fxo_tmp_expr_s131 = (asfloat(r1.wwww) < asfloat(fxo_tmp_expr_s130));
    float4 fxo_tmp_expr_s132 = asfloat((fxo_tmp_expr_s131) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s133 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s132).w, asuint(fxo_tmp_expr_s132).w, asuint(fxo_tmp_expr_s132).w, asuint(fxo_tmp_expr_s132).w))) != 0u ? asfloat(uint4(r2.x, r2.y, r2.z, r2.x)) : asfloat(uint4(fxo_tmp_ssa_s129.x, fxo_tmp_ssa_s129.y, fxo_tmp_ssa_s129.z, fxo_tmp_ssa_s129.x))));
    uint4 fxo_ssa_10 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s135 = asuint(asfloat(((asfloat(r1.wwww) < asfloat(uint4(fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128, fxo_tmp_expr_s128)))) ? 0xffffffffu : 0u));
    r0.w = asuint(fxo_ssa_10).w;
    r1.xyz = fxo_tmp_ssa_s133.xyz;
    r1.w = fxo_tmp_ssa_s135.w;
    r2.w = asuint(fxo_tmp_ssa_s127).w;
    r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
    r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s136 = (asuint(r0.wwww) ^ asuint(r2.xxxx));
    r0.w = (uint4(fxo_tmp_expr_s136.w, fxo_tmp_expr_s136.w, fxo_tmp_expr_s136.w, fxo_tmp_expr_s136.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s137 = (asuint(r0.wwww) ^ asuint(r2.xxxx));
    r0.w = fxo_tmp_ssa_s137.w;
    r2.x = (r0.wwww >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1550 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_1550_0 = asuint((fxo_precise_1550));
            uint4 fxo_tmp_ssa_s140 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w).xxxx : float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w).xxxx));
            uint fxo_expr_93 = asuint(fxo_ssa_1550_0).x;
            uint4 fxo_ssa_1568_0 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y)) < asfloat(uint4(fxo_expr_93, fxo_expr_93, fxo_expr_93, fxo_expr_93)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1575_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.x))) != 0u ? float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).xxyx : float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).zzwz));
            uint4 fxo_ssa_1586_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.x))) != 0u ? float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).xxxy : float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).zzzw));
            uint4 fxo_tmp_ssa_s145 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).zwzz : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).zwzz));
            uint4 fxo_ssa_1608_0 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(fxo_ssa_1575_0.y, fxo_ssa_1575_0.y, fxo_ssa_1575_0.y, fxo_ssa_1575_0.z)) : asfloat(uint4(fxo_ssa_1586_0.x, fxo_ssa_1586_0.x, fxo_ssa_1586_0.x, fxo_ssa_1586_0.w))));
            uint4 fxo_tmp_ssa_s147 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).yxyy : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).yxyy));
            bool4 fxo_tmp_expr_s148 = (asfloat(r1.zzzz) >= (0.0f).xxxx);
            float4 fxo_tmp_expr_s149 = asfloat((fxo_tmp_expr_s148) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s150 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, -1.0f) : float4(0.0f, 0.0f, -1.0f, 1.0f)));
            precise float4 fxo_tmp_precise_s151 = (asfloat(uint4(r1.z, r1.z, r1.z, r1.z)) + asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
            uint fxo_tmp_expr_s153 = asuint(fxo_tmp_ssa_s152).w;
            precise float4 fxo_tmp_precise_s154 = ((-1.0f).xxxx / asfloat(uint4(fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153)));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = (asfloat(uint4(r1.y, r1.y, r1.x, r1.y)) * asfloat(uint4(r1.x, r1.y, r1.x, r1.x)));
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s155).w;
            uint fxo_tmp_expr_s159 = asuint(fxo_tmp_ssa_s157).x;
            precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159)));
            uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
            uint fxo_tmp_expr_s162 = asuint(fxo_tmp_ssa_s157).y;
            precise float4 fxo_tmp_precise_s163 = mad(asfloat(uint4(fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z)));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            precise float4 fxo_tmp_precise_s167 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
            precise float4 fxo_tmp_precise_s169 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)));
            uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
            precise float4 fxo_tmp_precise_s171 = (asfloat(uint4(r1.x, r1.x, r1.x, r1.x)) * asfloat(uint4(fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w)));
            uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
            uint4 fxo_ssa_13 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_13).w;
            r1.w = asuint(fxo_tmp_ssa_s155).w;
            r2.xy = fxo_tmp_ssa_s147.xy;
            r2.zw = fxo_tmp_ssa_s150.zw;
            r3.w = asuint(fxo_tmp_ssa_s166).w;
            r5.xy = fxo_tmp_ssa_s145.xy;
            r5.zw = fxo_ssa_1608_0.zw;
            r6.xy = asuint(fxo_tmp_ssa_s157).xy;
            r6.z = asuint(fxo_tmp_ssa_s172).z;
            r7.x = asuint(fxo_tmp_ssa_s161).x;
            r7.z = asuint(fxo_tmp_ssa_s168).z;
            r8.x = asuint(fxo_tmp_ssa_s164).x;
            r8.z = asuint(fxo_tmp_ssa_s170).z;
        }
        else {
            precise float4 fxo_precise_1564 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_1564_0 = asuint((fxo_precise_1564));
            uint4 fxo_tmp_ssa_s140 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w).xxxx : float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w).xxxx));
            uint fxo_expr_93 = asuint(fxo_ssa_1564_0).x;
            uint4 fxo_ssa_1582_0 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y)) < asfloat(uint4(fxo_expr_93, fxo_expr_93, fxo_expr_93, fxo_expr_93)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1589_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x))) != 0u ? float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).xxyx : float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).zzwz));
            uint4 fxo_ssa_1600_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x))) != 0u ? float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).xxxy : float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).zzzw));
            uint4 fxo_tmp_ssa_s145 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).zwzz : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).zwzz));
            uint4 fxo_ssa_1622_0 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(fxo_ssa_1589_0.y, fxo_ssa_1589_0.y, fxo_ssa_1589_0.y, fxo_ssa_1589_0.z)) : asfloat(uint4(fxo_ssa_1600_0.x, fxo_ssa_1600_0.x, fxo_ssa_1600_0.x, fxo_ssa_1600_0.w))));
            uint4 fxo_tmp_ssa_s147 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).yxyy : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).yxyy));
            bool4 fxo_tmp_expr_s148 = (asfloat(r1.zzzz) >= (0.0f).xxxx);
            float4 fxo_tmp_expr_s149 = asfloat((fxo_tmp_expr_s148) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s150 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, -1.0f) : float4(0.0f, 0.0f, -1.0f, 1.0f)));
            precise float4 fxo_tmp_precise_s151 = (asfloat(uint4(r1.z, r1.z, r1.z, r1.z)) + asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
            uint fxo_tmp_expr_s153 = asuint(fxo_tmp_ssa_s152).w;
            precise float4 fxo_tmp_precise_s154 = ((-1.0f).xxxx / asfloat(uint4(fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153)));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = (asfloat(uint4(r1.y, r1.y, r1.x, r1.y)) * asfloat(uint4(r1.x, r1.y, r1.x, r1.x)));
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s155).w;
            uint fxo_tmp_expr_s159 = asuint(fxo_tmp_ssa_s157).x;
            precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159)));
            uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
            uint fxo_tmp_expr_s162 = asuint(fxo_tmp_ssa_s157).y;
            precise float4 fxo_tmp_precise_s163 = mad(asfloat(uint4(fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z)));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            precise float4 fxo_tmp_precise_s167 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
            precise float4 fxo_tmp_precise_s169 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)));
            uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
            precise float4 fxo_tmp_precise_s171 = (asfloat(uint4(r1.x, r1.x, r1.x, r1.x)) * asfloat(uint4(fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w)));
            uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
            uint4 fxo_ssa_13 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_13).w;
            r1.w = asuint(fxo_tmp_ssa_s155).w;
            r2.xy = fxo_tmp_ssa_s147.xy;
            r2.zw = fxo_tmp_ssa_s150.zw;
            r3.w = asuint(fxo_tmp_ssa_s166).w;
            r5.xy = fxo_tmp_ssa_s145.xy;
            r5.zw = fxo_ssa_1622_0.zw;
            r6.xy = asuint(fxo_tmp_ssa_s157).xy;
            r6.z = asuint(fxo_tmp_ssa_s172).z;
            r7.x = asuint(fxo_tmp_ssa_s161).x;
            r7.z = asuint(fxo_tmp_ssa_s168).z;
            r8.x = asuint(fxo_tmp_ssa_s164).x;
            r8.z = asuint(fxo_tmp_ssa_s170).z;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1532 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_1532_0 = asuint((fxo_precise_1532));
            uint4 fxo_tmp_ssa_s140 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w).xxxx : float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w).xxxx));
            uint fxo_expr_93 = asuint(fxo_ssa_1532_0).x;
            uint4 fxo_ssa_1550_0 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y)) < asfloat(uint4(fxo_expr_93, fxo_expr_93, fxo_expr_93, fxo_expr_93)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1557_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1550_0.x, fxo_ssa_1550_0.x, fxo_ssa_1550_0.x, fxo_ssa_1550_0.x))) != 0u ? float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).xxyx : float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).zzwz));
            uint4 fxo_ssa_1568_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1550_0.x, fxo_ssa_1550_0.x, fxo_ssa_1550_0.x, fxo_ssa_1550_0.x))) != 0u ? float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).xxxy : float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).zzzw));
            uint4 fxo_tmp_ssa_s145 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).zwzz : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).zwzz));
            uint4 fxo_ssa_1590_0 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(fxo_ssa_1557_0.y, fxo_ssa_1557_0.y, fxo_ssa_1557_0.y, fxo_ssa_1557_0.z)) : asfloat(uint4(fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.x, fxo_ssa_1568_0.w))));
            uint4 fxo_tmp_ssa_s147 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).yxyy : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).yxyy));
            bool4 fxo_tmp_expr_s148 = (asfloat(r1.zzzz) >= (0.0f).xxxx);
            float4 fxo_tmp_expr_s149 = asfloat((fxo_tmp_expr_s148) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s150 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, -1.0f) : float4(0.0f, 0.0f, -1.0f, 1.0f)));
            precise float4 fxo_tmp_precise_s151 = (asfloat(uint4(r1.z, r1.z, r1.z, r1.z)) + asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
            uint fxo_tmp_expr_s153 = asuint(fxo_tmp_ssa_s152).w;
            precise float4 fxo_tmp_precise_s154 = ((-1.0f).xxxx / asfloat(uint4(fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153)));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = (asfloat(uint4(r1.y, r1.y, r1.x, r1.y)) * asfloat(uint4(r1.x, r1.y, r1.x, r1.x)));
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s155).w;
            uint fxo_tmp_expr_s159 = asuint(fxo_tmp_ssa_s157).x;
            precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159)));
            uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
            uint fxo_tmp_expr_s162 = asuint(fxo_tmp_ssa_s157).y;
            precise float4 fxo_tmp_precise_s163 = mad(asfloat(uint4(fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z)));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            precise float4 fxo_tmp_precise_s167 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
            precise float4 fxo_tmp_precise_s169 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)));
            uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
            precise float4 fxo_tmp_precise_s171 = (asfloat(uint4(r1.x, r1.x, r1.x, r1.x)) * asfloat(uint4(fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w)));
            uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
            uint4 fxo_ssa_13 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_13).w;
            r1.w = asuint(fxo_tmp_ssa_s155).w;
            r2.xy = fxo_tmp_ssa_s147.xy;
            r2.zw = fxo_tmp_ssa_s150.zw;
            r3.w = asuint(fxo_tmp_ssa_s166).w;
            r5.xy = fxo_tmp_ssa_s145.xy;
            r5.zw = fxo_ssa_1590_0.zw;
            r6.xy = asuint(fxo_tmp_ssa_s157).xy;
            r6.z = asuint(fxo_tmp_ssa_s172).z;
            r7.x = asuint(fxo_tmp_ssa_s161).x;
            r7.z = asuint(fxo_tmp_ssa_s168).z;
            r8.x = asuint(fxo_tmp_ssa_s164).x;
            r8.z = asuint(fxo_tmp_ssa_s170).z;
        }
        else {
            precise float4 fxo_precise_1546 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_1546_0 = asuint((fxo_precise_1546));
            uint4 fxo_tmp_ssa_s140 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_extraReflectionParams.x, g_extraReflectionParams.y, g_extraReflectionParams.z, g_extraReflectionParams.w).xxxx : float4(g_extraHitParams.x, g_extraHitParams.y, g_extraHitParams.z, g_extraHitParams.w).xxxx));
            uint fxo_expr_93 = asuint(fxo_ssa_1546_0).x;
            uint4 fxo_ssa_1564_0 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y, fxo_tmp_ssa_s140.y)) < asfloat(uint4(fxo_expr_93, fxo_expr_93, fxo_expr_93, fxo_expr_93)))) ? 0xffffffffu : 0u)));
            uint4 fxo_ssa_1571_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1564_0.x, fxo_ssa_1564_0.x, fxo_ssa_1564_0.x, fxo_ssa_1564_0.x))) != 0u ? float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).xxyx : float4(g_radiusReflectionParams.x, g_radiusReflectionParams.y, g_radiusReflectionParams.z, g_radiusReflectionParams.w).zzwz));
            uint4 fxo_ssa_1582_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1564_0.x, fxo_ssa_1564_0.x, fxo_ssa_1564_0.x, fxo_ssa_1564_0.x))) != 0u ? float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).xxxy : float4(g_radiusHitParams.x, g_radiusHitParams.y, g_radiusHitParams.z, g_radiusHitParams.w).zzzw));
            uint4 fxo_tmp_ssa_s145 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).zwzz : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).zwzz));
            uint4 fxo_ssa_1604_0 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(fxo_ssa_1571_0.y, fxo_ssa_1571_0.y, fxo_ssa_1571_0.y, fxo_ssa_1571_0.z)) : asfloat(uint4(fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.w))));
            uint4 fxo_tmp_ssa_s147 = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(g_baseReflectionParams.x, g_baseReflectionParams.y, g_baseReflectionParams.z, g_baseReflectionParams.w).yxyy : float4(g_baseHitParams.x, g_baseHitParams.y, g_baseHitParams.z, g_baseHitParams.w).yxyy));
            bool4 fxo_tmp_expr_s148 = (asfloat(r1.zzzz) >= (0.0f).xxxx);
            float4 fxo_tmp_expr_s149 = asfloat((fxo_tmp_expr_s148) ? 0xffffffffu : 0u);
            uint4 fxo_tmp_ssa_s150 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w, asuint(fxo_tmp_expr_s149).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, -1.0f) : float4(0.0f, 0.0f, -1.0f, 1.0f)));
            precise float4 fxo_tmp_precise_s151 = (asfloat(uint4(r1.z, r1.z, r1.z, r1.z)) + asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s152 = asuint((fxo_tmp_precise_s151));
            uint fxo_tmp_expr_s153 = asuint(fxo_tmp_ssa_s152).w;
            precise float4 fxo_tmp_precise_s154 = ((-1.0f).xxxx / asfloat(uint4(fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153, fxo_tmp_expr_s153)));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = (asfloat(uint4(r1.y, r1.y, r1.x, r1.y)) * asfloat(uint4(r1.x, r1.y, r1.x, r1.x)));
            uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
            uint fxo_tmp_expr_s158 = asuint(fxo_tmp_ssa_s155).w;
            uint fxo_tmp_expr_s159 = asuint(fxo_tmp_ssa_s157).x;
            precise float4 fxo_tmp_precise_s160 = (asfloat(uint4(fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158, fxo_tmp_expr_s158)) * asfloat(uint4(fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159, fxo_tmp_expr_s159)));
            uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
            uint fxo_tmp_expr_s162 = asuint(fxo_tmp_ssa_s157).y;
            precise float4 fxo_tmp_precise_s163 = mad(asfloat(uint4(fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162, fxo_tmp_expr_s162)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)));
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            precise float4 fxo_tmp_precise_s165 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z, asuint(fxo_tmp_ssa_s157).z)));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            precise float4 fxo_tmp_precise_s167 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w, asuint(fxo_tmp_ssa_s166).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w, asuint(fxo_tmp_ssa_s155).w)), (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
            precise float4 fxo_tmp_precise_s169 = (asfloat(uint4(fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z, fxo_tmp_ssa_s150.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x)));
            uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
            precise float4 fxo_tmp_precise_s171 = (asfloat(uint4(r1.x, r1.x, r1.x, r1.x)) * asfloat(uint4(fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w, fxo_tmp_ssa_s150.w)));
            uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
            uint4 fxo_ssa_13 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_13).w;
            r1.w = asuint(fxo_tmp_ssa_s155).w;
            r2.xy = fxo_tmp_ssa_s147.xy;
            r2.zw = fxo_tmp_ssa_s150.zw;
            r3.w = asuint(fxo_tmp_ssa_s166).w;
            r5.xy = fxo_tmp_ssa_s145.xy;
            r5.zw = fxo_ssa_1604_0.zw;
            r6.xy = asuint(fxo_tmp_ssa_s157).xy;
            r6.z = asuint(fxo_tmp_ssa_s172).z;
            r7.x = asuint(fxo_tmp_ssa_s161).x;
            r7.z = asuint(fxo_tmp_ssa_s168).z;
            r8.x = asuint(fxo_tmp_ssa_s164).x;
            r8.z = asuint(fxo_tmp_ssa_s170).z;
        }
    }
    r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
    uint4 fxo_expr_100 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = (uint4(fxo_expr_100.w, fxo_expr_100.w, fxo_expr_100.w, fxo_expr_100.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_ssa_14 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = fxo_ssa_14.w;
    r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1790 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1790_0 = asuint((fxo_precise_1790));
            precise float4 fxo_tmp_precise_s176 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
            precise float4 fxo_precise_1815 = mad(asfloat(uint4(asuint(fxo_ssa_1790_0).w, asuint(fxo_ssa_1790_0).w, asuint(fxo_ssa_1790_0).w, asuint(fxo_ssa_1790_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1815_0 = asuint((fxo_precise_1815));
            precise float4 fxo_tmp_expr_s180 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s181 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s180.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1824 = (asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)) * asfloat(uint4(asuint(fxo_ssa_1815_0).y, asuint(fxo_ssa_1815_0).y, asuint(fxo_ssa_1815_0).y, asuint(fxo_ssa_1815_0).y)));
            uint4 fxo_ssa_1824_0 = asuint((fxo_precise_1824));
            uint4 fxo_ssa_15 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_15).w;
            r1.w = asuint(fxo_ssa_1790_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s177).zw;
            r3.w = asuint(fxo_ssa_1824_0).w;
            r4.y = asuint(fxo_ssa_1815_0).y;
        }
        else {
            precise float4 fxo_precise_1804 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1804_0 = asuint((fxo_precise_1804));
            precise float4 fxo_tmp_precise_s176 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
            precise float4 fxo_precise_1829 = mad(asfloat(uint4(asuint(fxo_ssa_1804_0).w, asuint(fxo_ssa_1804_0).w, asuint(fxo_ssa_1804_0).w, asuint(fxo_ssa_1804_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1829_0 = asuint((fxo_precise_1829));
            precise float4 fxo_tmp_expr_s180 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s181 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s180.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1838 = (asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)) * asfloat(uint4(asuint(fxo_ssa_1829_0).y, asuint(fxo_ssa_1829_0).y, asuint(fxo_ssa_1829_0).y, asuint(fxo_ssa_1829_0).y)));
            uint4 fxo_ssa_1838_0 = asuint((fxo_precise_1838));
            uint4 fxo_ssa_15 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_15).w;
            r1.w = asuint(fxo_ssa_1804_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s177).zw;
            r3.w = asuint(fxo_ssa_1838_0).w;
            r4.y = asuint(fxo_ssa_1829_0).y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1772 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1772_0 = asuint((fxo_precise_1772));
            precise float4 fxo_tmp_precise_s176 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
            precise float4 fxo_precise_1797 = mad(asfloat(uint4(asuint(fxo_ssa_1772_0).w, asuint(fxo_ssa_1772_0).w, asuint(fxo_ssa_1772_0).w, asuint(fxo_ssa_1772_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1797_0 = asuint((fxo_precise_1797));
            precise float4 fxo_tmp_expr_s180 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s181 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s180.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1806 = (asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)) * asfloat(uint4(asuint(fxo_ssa_1797_0).y, asuint(fxo_ssa_1797_0).y, asuint(fxo_ssa_1797_0).y, asuint(fxo_ssa_1797_0).y)));
            uint4 fxo_ssa_1806_0 = asuint((fxo_precise_1806));
            uint4 fxo_ssa_15 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_15).w;
            r1.w = asuint(fxo_ssa_1772_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s177).zw;
            r3.w = asuint(fxo_ssa_1806_0).w;
            r4.y = asuint(fxo_ssa_1797_0).y;
        }
        else {
            precise float4 fxo_precise_1786 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_1786_0 = asuint((fxo_precise_1786));
            precise float4 fxo_tmp_precise_s176 = ((-asfloat(r5.xxxz)) + asfloat(r5.yyyw));
            uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
            precise float4 fxo_precise_1811 = mad(asfloat(uint4(asuint(fxo_ssa_1786_0).w, asuint(fxo_ssa_1786_0).w, asuint(fxo_ssa_1786_0).w, asuint(fxo_ssa_1786_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w, asuint(fxo_tmp_ssa_s177).w)), asfloat(r5.zzzz));
            uint4 fxo_ssa_1811_0 = asuint((fxo_precise_1811));
            precise float4 fxo_tmp_expr_s180 = float4(g_tangentModifier.x, g_tangentModifier.y, 0.0f, 0.0f);
            precise float4 fxo_tmp_expr_s181 = (asuint(asfloat(r4.zzzz)) != 0u ? fxo_tmp_expr_s180.yyyy : (1.0f).xxxx);
            precise float4 fxo_precise_1820 = (asfloat(uint4(asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w, asuint(fxo_tmp_expr_s181).w)) * asfloat(uint4(asuint(fxo_ssa_1811_0).y, asuint(fxo_ssa_1811_0).y, asuint(fxo_ssa_1811_0).y, asuint(fxo_ssa_1811_0).y)));
            uint4 fxo_ssa_1820_0 = asuint((fxo_precise_1820));
            uint4 fxo_ssa_15 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_15).w;
            r1.w = asuint(fxo_ssa_1786_0).w;
            r2.zw = asuint(fxo_tmp_ssa_s177).zw;
            r3.w = asuint(fxo_ssa_1820_0).w;
            r4.y = asuint(fxo_ssa_1811_0).y;
        }
    }
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_103 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_103.w, fxo_expr_103.w, fxo_expr_103.w, fxo_expr_103.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_expr_104 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = asuint(((uint4(fxo_expr_104.w, fxo_expr_104.w, fxo_expr_104.w, fxo_expr_104.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_105 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_ssa_16 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = fxo_ssa_16.w;
    r4.y = (r0.wwww >> ((9u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1963 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_1963_0 = asuint((fxo_precise_1963));
            precise float4 fxo_precise_1970 = (asfloat(uint4(asuint(fxo_ssa_1963_0).y, asuint(fxo_ssa_1963_0).y, asuint(fxo_ssa_1963_0).y, asuint(fxo_ssa_1963_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_1970_0 = asuint((fxo_precise_1970));
            uint4 fxo_ssa_17 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_17).w;
            r4.y = asuint(fxo_ssa_1970_0).y;
        }
        else {
            precise float4 fxo_precise_1977 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_1977_0 = asuint((fxo_precise_1977));
            precise float4 fxo_precise_1984 = (asfloat(uint4(asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).y, asuint(fxo_ssa_1977_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_1984_0 = asuint((fxo_precise_1984));
            uint4 fxo_ssa_17 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_17).w;
            r4.y = asuint(fxo_ssa_1984_0).y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_1945 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_1945_0 = asuint((fxo_precise_1945));
            precise float4 fxo_precise_1952 = (asfloat(uint4(asuint(fxo_ssa_1945_0).y, asuint(fxo_ssa_1945_0).y, asuint(fxo_ssa_1945_0).y, asuint(fxo_ssa_1945_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_1952_0 = asuint((fxo_precise_1952));
            uint4 fxo_ssa_17 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_17).w;
            r4.y = asuint(fxo_ssa_1952_0).y;
        }
        else {
            precise float4 fxo_precise_1959 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_1959_0 = asuint((fxo_precise_1959));
            precise float4 fxo_precise_1966 = (asfloat(uint4(asuint(fxo_ssa_1959_0).y, asuint(fxo_ssa_1959_0).y, asuint(fxo_ssa_1959_0).y, asuint(fxo_ssa_1959_0).y)) * (6.2831855f).xxxx);
            uint4 fxo_ssa_1966_0 = asuint((fxo_precise_1966));
            uint4 fxo_ssa_17 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_17).w;
            r4.y = asuint(fxo_ssa_1966_0).y;
        }
    }
    r4.z = (r0.wwww >> ((28u).xxxx & 31u)).z;
    r4.z = (asint((r4.zzzz + (4u).xxxx))).z;
    r4.z = (r0.wwww >> (r4.zzzz & 31u)).z;
    uint4 fxo_tmp_expr_s190 = (asuint(r0.wwww) ^ asuint(r4.zzzz));
    r0.w = (uint4(fxo_tmp_expr_s190.w, fxo_tmp_expr_s190.w, fxo_tmp_expr_s190.w, fxo_tmp_expr_s190.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.z = (r0.wwww >> ((22u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s191 = (asuint(r0.wwww) ^ asuint(r4.zzzz));
    r0.w = fxo_tmp_ssa_s191.w;
    r4.z = (r0.wwww >> ((9u).xxxx & 31u)).z;
    r4.z = (asint((r4.zzzz + (1065353216u).xxxx))).z;
    precise float4 fxo_tmp_precise_s192 = (asfloat(r4.zzzz) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
    uint4 fxo_tmp_ssa_s194 = asuint((max(asfloat(uint4(asuint(fxo_tmp_ssa_s193).z, asuint(fxo_tmp_ssa_s193).z, asuint(fxo_tmp_ssa_s193).z, asuint(fxo_tmp_ssa_s193).z)), (0.001f).xxxx)));
    uint4 fxo_tmp_ssa_s195 = asuint((sqrt(asfloat(uint4(fxo_tmp_ssa_s194.z, fxo_tmp_ssa_s194.z, fxo_tmp_ssa_s194.z, fxo_tmp_ssa_s194.z)))));
    precise float4 fxo_tmp_precise_s196 = (asfloat(r3.wwww) * asfloat(uint4(fxo_tmp_ssa_s195.z, fxo_tmp_ssa_s195.z, fxo_tmp_ssa_s195.z, fxo_tmp_ssa_s195.z)));
    uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
    precise float4 fxo_tmp_precise_s198 = (asfloat(uint4(asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w)) * asfloat(uint4(asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((cos(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x)));
    uint4 fxo_tmp_ssa_s199 = asuint((fxo_tmp_precise_s198));
    precise float4 fxo_tmp_precise_s200 = (asfloat(uint4(asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w, asuint(fxo_tmp_ssa_s197).w)) * asfloat(uint4(asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x, asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y))))).x)));
    uint4 fxo_tmp_ssa_s201 = asuint((fxo_tmp_precise_s200));
    uint4 fxo_ssa_19 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s202 = asuint((sin(asfloat(uint4(r4.y, r4.y, r4.y, r4.y)))));
    r0.w = asuint(fxo_ssa_19).w;
    r3.w = asuint(fxo_tmp_ssa_s197).w;
    r4.z = fxo_tmp_ssa_s195.z;
    r9.x = fxo_tmp_ssa_s202.x;
    r10.x = asuint(fxo_tmp_ssa_s199).x;
    r10.z = asuint(fxo_tmp_ssa_s201).z;
    r3.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r3.w = (asint((r3.wwww + (4u).xxxx))).w;
    r3.w = (r0.wwww >> (r3.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s203 = (asuint(r0.wwww) ^ asuint(r3.wwww));
    r0.w = (uint4(fxo_tmp_expr_s203.w, fxo_tmp_expr_s203.w, fxo_tmp_expr_s203.w, fxo_tmp_expr_s203.w) * asuint((5.638329e-29f).xxxx)).w;
    r3.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s204 = asuint((min(asfloat(r5.yyyy), asfloat(r5.xxxx))));
    precise float4 fxo_tmp_precise_s205 = mad(abs(asfloat(r2.zzzz)), asfloat(r1.wwww), asfloat(uint4(fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w, fxo_tmp_ssa_s204.w)));
    uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
    uint4 fxo_tmp_ssa_s207 = (asuint(r0.wwww) ^ asuint(r3.wwww));
    r0.w = fxo_tmp_ssa_s207.w;
    r3.w = fxo_tmp_ssa_s204.w;
    r10.y = asuint(fxo_tmp_ssa_s206).y;
    r7.w = r1.xxxx.w;
    r9.x = asuint(dot(asfloat(r10.xzyx).xyz, asfloat(r7.xzwx).xyz).xxxx).x;
    r8.y = r1.yyyy.y;
    precise float4 fxo_tmp_precise_s208 = (asfloat(r1.yzyy) * float4(-1.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
    precise float4 fxo_tmp_precise_s210 = (asfloat(uint4(r9.x, asuint(dot(asfloat(r10.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx).y, asuint(dot(asfloat(r10.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s209).x, asuint(fxo_tmp_ssa_s209).y, r6.z, asuint(fxo_tmp_ssa_s209).x)).xyz).xxxx).z, r9.x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
    uint4 fxo_ssa_22 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
    uint4 fxo_tmp_ssa_s212 = asuint(dot(asfloat(r10.xyzx).xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s209).x, asuint(fxo_tmp_ssa_s209).y, r6.z, asuint(fxo_tmp_ssa_s209).x)).xyz).xxxx);
    r0.w = asuint(fxo_ssa_22).w;
    r1.xyz = asuint(fxo_tmp_ssa_s211).xyz;
    r6.xy = asuint(fxo_tmp_ssa_s209).xy;
    r9.y = asuint(dot(asfloat(r10.xyzx).xyz, asfloat(r8.xyzx).xyz).xxxx).y;
    r9.z = fxo_tmp_ssa_s212.z;
    r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
    uint4 fxo_expr_108 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = (uint4(fxo_expr_108.w, fxo_expr_108.w, fxo_expr_108.w, fxo_expr_108.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_ssa_24 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = fxo_ssa_24.w;
    r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2295 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2295_0 = asuint((fxo_precise_2295));
            uint4 fxo_ssa_25 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_25).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2295_0).w, asuint(fxo_ssa_2295_0).w, asuint(fxo_ssa_2295_0).w, asuint(fxo_ssa_2295_0).w)))) ? 0xffffffffu : 0u)).w;
        }
        else {
            precise float4 fxo_precise_2309 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2309_0 = asuint((fxo_precise_2309));
            uint4 fxo_ssa_25 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_25).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2309_0).w, asuint(fxo_ssa_2309_0).w, asuint(fxo_ssa_2309_0).w, asuint(fxo_ssa_2309_0).w)))) ? 0xffffffffu : 0u)).w;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2277 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2277_0 = asuint((fxo_precise_2277));
            uint4 fxo_ssa_25 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_25).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2277_0).w, asuint(fxo_ssa_2277_0).w, asuint(fxo_ssa_2277_0).w, asuint(fxo_ssa_2277_0).w)))) ? 0xffffffffu : 0u)).w;
        }
        else {
            precise float4 fxo_precise_2291 = (asfloat(r1.wwww) + (-1.0f).xxxx);
            uint4 fxo_ssa_2291_0 = asuint((fxo_precise_2291));
            uint4 fxo_ssa_25 = ((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r0.w = asuint(fxo_ssa_25).w;
            r1.w = asuint(asfloat((((0.33f).xxxx < asfloat(uint4(asuint(fxo_ssa_2291_0).w, asuint(fxo_ssa_2291_0).w, asuint(fxo_ssa_2291_0).w, asuint(fxo_ssa_2291_0).w)))) ? 0xffffffffu : 0u)).w;
        }
    }
    r4.y = (r0.wwww >> ((28u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (4u).xxxx))).y;
    r4.y = (r0.wwww >> (r4.yyyy & 31u)).y;
    uint4 fxo_expr_109 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = (uint4(fxo_expr_109.w, fxo_expr_109.w, fxo_expr_109.w, fxo_expr_109.w) * asuint((5.638329e-29f).xxxx)).w;
    r4.y = (r0.wwww >> ((22u).xxxx & 31u)).y;
    uint4 fxo_ssa_26 = (asuint(r0.wwww) ^ asuint(r4.yyyy));
    r0.w = fxo_ssa_26.w;
    r4.y = (r0.wwww >> ((9u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2382 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2382_0 = asuint((fxo_precise_2382));
            uint4 fxo_ssa_2389_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2382_0).y, asuint(fxo_ssa_2382_0).y, asuint(fxo_ssa_2382_0).y, asuint(fxo_ssa_2382_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2396_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2389_0.y, fxo_ssa_2389_0.y, fxo_ssa_2389_0.y, fxo_ssa_2389_0.y)))));
            r4.y = fxo_ssa_2396_0.y;
        }
        else {
            precise float4 fxo_precise_2396 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2396_0 = asuint((fxo_precise_2396));
            uint4 fxo_ssa_2403_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2396_0).y, asuint(fxo_ssa_2396_0).y, asuint(fxo_ssa_2396_0).y, asuint(fxo_ssa_2396_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2410_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2403_0.y, fxo_ssa_2403_0.y, fxo_ssa_2403_0.y, fxo_ssa_2403_0.y)))));
            r4.y = fxo_ssa_2410_0.y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_2364 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2364_0 = asuint((fxo_precise_2364));
            uint4 fxo_ssa_2371_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2364_0).y, asuint(fxo_ssa_2364_0).y, asuint(fxo_ssa_2364_0).y, asuint(fxo_ssa_2364_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2378_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2371_0.y, fxo_ssa_2371_0.y, fxo_ssa_2371_0.y, fxo_ssa_2371_0.y)))));
            r4.y = fxo_ssa_2378_0.y;
        }
        else {
            precise float4 fxo_precise_2378 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_2378_0 = asuint((fxo_precise_2378));
            uint4 fxo_ssa_2385_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_2378_0).y, asuint(fxo_ssa_2378_0).y, asuint(fxo_ssa_2378_0).y, asuint(fxo_ssa_2378_0).y)), (0.001f).xxxx)));
            uint4 fxo_ssa_2392_0 = asuint((sqrt(asfloat(uint4(fxo_ssa_2385_0.y, fxo_ssa_2385_0.y, fxo_ssa_2385_0.y, fxo_ssa_2385_0.y)))));
            r4.y = fxo_ssa_2392_0.y;
        }
    }
    r4.z = ((r1.wwww & r4.yyyy)).z;
    precise float4 fxo_tmp_precise_s215 = (abs(asfloat(r2.zzzz)) * asfloat(r4.zzzz));
    uint4 fxo_tmp_ssa_s216 = asuint((fxo_tmp_precise_s215));
    precise float4 fxo_tmp_precise_s217 = (asfloat(uint4(asuint(fxo_tmp_ssa_s216).z, asuint(fxo_tmp_ssa_s216).z, asuint(fxo_tmp_ssa_s216).z, asuint(fxo_tmp_ssa_s216).z)) / abs(asfloat(r2.zzzz)));
    uint4 fxo_tmp_ssa_s218 = asuint((fxo_tmp_precise_s217));
    precise float4 fxo_tmp_precise_s219 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s218).x, asuint(fxo_tmp_ssa_s218).x, asuint(fxo_tmp_ssa_s218).x, asuint(fxo_tmp_ssa_s218).x)), asfloat(r2.wwww), asfloat(uint4(r5.z, r5.z, r5.z, r5.z)));
    uint4 fxo_tmp_ssa_s220 = asuint((fxo_tmp_precise_s219));
    precise float4 fxo_tmp_precise_s221 = (asfloat(uint4(r4.y, r4.y, r4.y, r4.y)) * asfloat(uint4(r5.w, r5.w, r5.w, r5.w)));
    uint4 fxo_tmp_ssa_s222 = asuint((fxo_tmp_precise_s221));
    uint4 fxo_tmp_ssa_s223 = asuint((asuint(asfloat(r1.wwww)) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s220).w, asuint(fxo_tmp_ssa_s220).w, asuint(fxo_tmp_ssa_s220).w, asuint(fxo_tmp_ssa_s220).w)) : asfloat(uint4(asuint(fxo_tmp_ssa_s222).x, asuint(fxo_tmp_ssa_s222).x, asuint(fxo_tmp_ssa_s222).x, asuint(fxo_tmp_ssa_s222).x))));
    uint4 fxo_tmp_ssa_s224 = asuint((asuint(asfloat(r1.wwww)) != 0u ? (0.0f).xxxx : (-1.0f).xxxx));
    r1.w = fxo_tmp_ssa_s223.w;
    r2.w = asuint(((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r4.z = asuint(fxo_tmp_ssa_s216).z;
    r4.w = fxo_tmp_ssa_s224.w;
    r5.x = asuint(fxo_tmp_ssa_s222).x;
    r5.x = (r2.wwww >> ((28u).xxxx & 31u)).x;
    r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
    r5.x = (r2.wwww >> (r5.xxxx & 31u)).x;
    uint4 fxo_expr_110 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    r2.w = (uint4(fxo_expr_110.w, fxo_expr_110.w, fxo_expr_110.w, fxo_expr_110.w) * asuint((5.638329e-29f).xxxx)).w;
    r5.x = (r2.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_expr_111 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    uint4 fxo_expr_112 = uint4(fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w, fxo_expr_111.w);
    uint fxo_expr_113 = (r0.wwww * fxo_expr_112).w;
    uint4 fxo_tmp_ssa_s228 = (asuint(r2.wwww) ^ asuint(r5.xxxx));
    r0.w = asuint(((uint4(fxo_expr_113, fxo_expr_113, fxo_expr_113, fxo_expr_113) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r2.w = fxo_tmp_ssa_s228.w;
    r5.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
    r5.x = (asint((r5.xxxx + (4u).xxxx))).x;
    r5.x = (r0.wwww >> (r5.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s229 = (asuint(r0.wwww) ^ asuint(r5.xxxx));
    r0.w = (uint4(fxo_tmp_expr_s229.w, fxo_tmp_expr_s229.w, fxo_tmp_expr_s229.w, fxo_tmp_expr_s229.w) * asuint((5.638329e-29f).xxxx)).w;
    r5.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s230 = (asuint(r0.wwww) ^ asuint(r5.xxxx));
    r0.w = fxo_tmp_ssa_s230.w;
    r0.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
    r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
    precise float4 fxo_tmp_precise_s231 = (asfloat(r0.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
    precise float4 fxo_tmp_precise_s233 = (asfloat(uint4(asuint(fxo_tmp_ssa_s232).w, asuint(fxo_tmp_ssa_s232).w, asuint(fxo_tmp_ssa_s232).w, asuint(fxo_tmp_ssa_s232).w)) * (6.2831855f).xxxx);
    uint4 fxo_tmp_ssa_s234 = asuint((fxo_tmp_precise_s233));
    precise float4 fxo_tmp_precise_s235 = (asfloat(r1.wwww) * asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x)));
    uint4 fxo_tmp_ssa_s236 = asuint((fxo_tmp_precise_s235));
    precise float4 fxo_tmp_precise_s237 = mad((-abs(asfloat(r2.zzzz))), asfloat(r4.wwww), asfloat(r4.zzzz));
    uint4 fxo_tmp_ssa_s238 = asuint((fxo_tmp_precise_s237));
    precise float4 fxo_tmp_precise_s239 = (asfloat(r1.wwww) * asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w, asuint(fxo_tmp_ssa_s234).w))))).x)));
    uint4 fxo_tmp_ssa_s240 = asuint((fxo_tmp_precise_s239));
    precise float4 fxo_tmp_precise_s241 = (asfloat(uint4(asuint(fxo_tmp_ssa_s236).x, asuint(fxo_tmp_ssa_s238).y, asuint(fxo_tmp_ssa_s240).z, asuint(fxo_tmp_ssa_s236).x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
    precise float4 fxo_tmp_precise_s243 = (asfloat(r3.wwww) + asfloat(uint4(asuint(fxo_tmp_ssa_s242).y, asuint(fxo_tmp_ssa_s242).y, asuint(fxo_tmp_ssa_s242).y, asuint(fxo_tmp_ssa_s242).y)));
    uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
    uint4 fxo_tmp_expr_s245 = asuint(fxo_tmp_ssa_s242);
    uint4 fxo_tmp_expr_s246 = uint4(fxo_tmp_expr_s245.x, fxo_tmp_expr_s245.z, asuint(fxo_tmp_ssa_s244).w, fxo_tmp_expr_s245.x);
    uint4 fxo_tmp_expr_s247 = asuint(dot(asfloat(fxo_tmp_expr_s246).xyz, asfloat(r7.xzwx).xyz).xxxx);
    uint4 fxo_tmp_expr_s248 = uint4(fxo_tmp_expr_s245.x, asuint(fxo_tmp_ssa_s244).w, fxo_tmp_expr_s245.z, fxo_tmp_expr_s245.x);
    precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(fxo_tmp_expr_s247.x, asuint(dot(asfloat(fxo_tmp_expr_s248).xyz, asfloat(r8.xyzx).xyz).xxxx).y, asuint(dot(asfloat(fxo_tmp_expr_s248).xyz, asfloat(r6.xyzx).xyz).xxxx).z, fxo_tmp_expr_s247.x)) + float4(g_hemisphereParams0.x, g_hemisphereParams0.y, g_hemisphereParams0.z, g_hemisphereParams0.w).xyzx);
    uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
    uint4 fxo_tmp_ssa_s251 = asuint((asuint(float4(asfloat((g_positioningMode) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != 0u ? asfloat(r1.xyzx) : asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x))));
    uint4 fxo_tmp_expr_s252 = uint4(fxo_tmp_ssa_s251.x, fxo_tmp_ssa_s251.y, fxo_tmp_ssa_s251.z, fxo_tmp_ssa_s251.x);
    float4 fxo_tmp_expr_s253 = asfloat(fxo_tmp_expr_s252);
    float4 fxo_tmp_expr_s254 = dot(fxo_tmp_expr_s253.xyz, fxo_tmp_expr_s253.xyz).xxxx;
    uint4 fxo_tmp_ssa_s255 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s254).w, asuint(fxo_tmp_expr_s254).w, asuint(fxo_tmp_expr_s254).w, asuint(fxo_tmp_expr_s254).w)))));
    precise float4 fxo_tmp_precise_s256 = (asfloat(uint4(fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w, fxo_tmp_ssa_s255.w)) * asfloat(uint4(fxo_tmp_ssa_s251.x, fxo_tmp_ssa_s251.y, fxo_tmp_ssa_s251.z, fxo_tmp_ssa_s251.x)));
    uint4 fxo_tmp_ssa_s257 = asuint((fxo_tmp_precise_s256));
    uint4 fxo_tmp_ssa_s258 = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s242).x, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s244).w, asuint(fxo_tmp_ssa_s242).x)).xyz, asfloat(r7.xzwx).xyz).xxxx);
    r0.w = fxo_tmp_ssa_s255.w;
    r1.xyz = fxo_tmp_ssa_s251.xyz;
    r5.xyz = asuint(fxo_tmp_ssa_s257).xyz;
    r5.w = asuint(fxo_tmp_ssa_s244).w;
    r7.x = fxo_tmp_ssa_s258.x;
    r7.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s242).x, asuint(fxo_tmp_ssa_s244).w, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).x)).xyz, asfloat(r8.xyzx).xyz).xxxx).y;
    r7.z = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s242).x, asuint(fxo_tmp_ssa_s244).w, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).x)).xyz, asfloat(r6.xyzx).xyz).xxxx).z;
    r9.x = asuint(fxo_tmp_ssa_s236).x;
    r9.y = asuint(fxo_tmp_ssa_s238).y;
    r9.z = asuint(fxo_tmp_ssa_s240).z;
    if (asuint((asuint(float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).zzzz)).x) != 0u) {
        r0.w = (((r4.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
        r1.w = (asint((r1.wwww + (4u).xxxx))).w;
        r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
        r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
        r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
        r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
        r6.x = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).x;
        r6.yz = (asint((r6.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
        r4.xzw = (((r6.xxyz * uint4(1664525u, 0u, 1664525u, 1664525u)) + uint4(1013904223u, 0u, 1013904223u, 1013904223u))).xzw;
        r6.x = (((r4.zzzz * r4.wwww) + r4.xxxx)).x;
        r6.y = (((r4.wwww * r6.xxxx) + r4.zzzz)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r4.wwww)).z;
        r4.xzw = (r6.xxyz >> (uint4(16u, 0u, 16u, 16u) & 31u)).xzw;
        r4.xzw = ((uint4)((asuint(r4.xxzw) ^ asuint(r6.xxyz)))).xzw;
        r6.x = (((r4.zzzz * r4.wwww) + r4.xxxx)).x;
        r6.y = (((r4.wwww * r6.xxxx) + r4.zzzz)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r4.wwww)).z;
        r4.xzw = (r6.xxyz >> (uint4(9u, 0u, 9u, 9u) & 31u)).xzw;
        r4.xzw = (asint((r4.xxzw + uint4(1065353216u, 0u, 1065353216u, 1065353216u)))).xzw;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s398 = (asfloat(r4.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s399 = asuint((fxo_tmp_precise_s398));
            r4.xzw = fxo_tmp_ssa_s399.xzw;
            precise float4 fxo_tmp_precise_s400 = mad(float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).xxxx, asfloat(r4.xxzw), asfloat(r1.xxyz));
            uint4 fxo_tmp_ssa_s401 = asuint((fxo_tmp_precise_s400));
            r4.xzw = fxo_tmp_ssa_s401.xzw;
        }
        else {
            precise float4 fxo_tmp_precise_s623 = (asfloat(r4.xxzw) + float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s624 = asuint((fxo_tmp_precise_s623));
            r4.xzw = fxo_tmp_ssa_s624.xzw;
            precise float4 fxo_tmp_precise_s625 = mad(float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).xxxx, asfloat(r4.xxzw), asfloat(r1.xxyz));
            uint4 fxo_tmp_ssa_s626 = asuint((fxo_tmp_precise_s625));
            r4.xzw = fxo_tmp_ssa_s626.xzw;
        }
        r6.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r0.w = asuint(((1.0f).xxxx)).w;
        r1.w = asuint(((0.0f).xxxx)).w;
        r2.z = asuint((float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).yyyy)).z;
        r3.w = asuint(((0.0f).xxxx)).w;
        while (true) {
            r5.w = asuint((asfloat(((asint(r3.wwww) >= asint(asuint(float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f).xxxx)))) ? 0xffffffffu : 0u))).w;
            if (asuint((r5.wwww).x) != 0u) {
                break;
            }
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s418 = (asfloat(r2.zzzz) * asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s419 = asuint((fxo_tmp_precise_s418));
                r7.xyz = fxo_tmp_ssa_s419.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s643 = (asfloat(r2.zzzz) * asfloat(r4.xzwx));
                uint4 fxo_tmp_ssa_s644 = asuint((fxo_tmp_precise_s643));
                r7.xyz = fxo_tmp_ssa_s644.xyz;
            }
            r7.xyz = asuint((floor(asfloat(r7.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s420 = mad(asfloat(r4.xzwx), asfloat(r2.zzzz), (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s421 = asuint((fxo_tmp_precise_s420));
                r8.xyz = fxo_tmp_ssa_s421.xyz;
                precise float4 fxo_tmp_precise_s422 = (asfloat(r8.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s423 = asuint((fxo_tmp_precise_s422));
                r5.w = fxo_tmp_ssa_s423.w;
                precise float4 fxo_tmp_precise_s424 = (asfloat(r7.xyzx) * float4(0.014492754f, 0.014492754f, 0.014492754f, 0.0f));
                uint4 fxo_tmp_ssa_s425 = asuint((fxo_tmp_precise_s424));
                r9.xyz = fxo_tmp_ssa_s425.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s645 = mad(asfloat(r4.xzwx), asfloat(r2.zzzz), (-asfloat(r7.xyzx)));
                uint4 fxo_tmp_ssa_s646 = asuint((fxo_tmp_precise_s645));
                r8.xyz = fxo_tmp_ssa_s646.xyz;
                precise float4 fxo_tmp_precise_s647 = (asfloat(r8.zzzz) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s648 = asuint((fxo_tmp_precise_s647));
                r5.w = fxo_tmp_ssa_s648.w;
                precise float4 fxo_tmp_precise_s649 = (asfloat(r7.xyzx) * float4(0.014492754f, 0.014492754f, 0.014492754f, 0.0f));
                uint4 fxo_tmp_ssa_s650 = asuint((fxo_tmp_precise_s649));
                r9.xyz = fxo_tmp_ssa_s650.xyz;
            }
            r9.xyz = asuint((floor(asfloat(r9.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s426 = mad((-asfloat(r9.xyzx)), float4(69.0f, 69.0f, 69.0f, 0.0f), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s427 = asuint((fxo_tmp_precise_s426));
                r7.xyz = fxo_tmp_ssa_s427.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s651 = mad((-asfloat(r9.xyzx)), float4(69.0f, 69.0f, 69.0f, 0.0f), asfloat(r7.xyzx));
                uint4 fxo_tmp_ssa_s652 = asuint((fxo_tmp_precise_s651));
                r7.xyz = fxo_tmp_ssa_s652.xyz;
            }
            r9.xyz = asuint((asfloat(((float4(67.5f, 67.5f, 67.5f, 0.0f) >= asfloat(r7.xyzx))) ? 0xffffffffu : 0u))).xyz;
            r9.xyz = ((r9.xyzx & uint4(1065353216u, 1065353216u, 1065353216u, 0u))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s428 = (asfloat(r7.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s429 = asuint((fxo_tmp_precise_s428));
                r10.xyz = fxo_tmp_ssa_s429.xyz;
                precise float4 fxo_tmp_precise_s430 = (asfloat(r9.xyzx) * asfloat(r10.xyzx));
                uint4 fxo_tmp_ssa_s431 = asuint((fxo_tmp_precise_s430));
                r9.xyz = fxo_tmp_ssa_s431.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s653 = (asfloat(r7.xyzx) + float4(1.0f, 1.0f, 1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s654 = asuint((fxo_tmp_precise_s653));
                r10.xyz = fxo_tmp_ssa_s654.xyz;
                precise float4 fxo_tmp_precise_s655 = (asfloat(r9.xyzx) * asfloat(r10.xyzx));
                uint4 fxo_tmp_ssa_s656 = asuint((fxo_tmp_precise_s655));
                r9.xyz = fxo_tmp_ssa_s656.xyz;
            }
            r10.xy = r7.xyxx.xy;
            r10.zw = r9.xxxy.zw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s432 = (asfloat(r10) + float4(50.0f, 161.0f, 50.0f, 161.0f));
                r10.xyzw = asuint((fxo_tmp_precise_s432)).xyzw;
                precise float4 fxo_tmp_precise_s433 = (asfloat(r10) * asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s433)).xyzw;
                precise float4 fxo_tmp_precise_s434 = (asfloat(r10.yyww) * asfloat(r10.xzxz));
                r10.xyzw = asuint((fxo_tmp_precise_s434)).xyzw;
                precise float4 fxo_tmp_precise_s435 = mad(asfloat(r7.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s436 = asuint((fxo_tmp_precise_s435));
                r7.xyz = fxo_tmp_ssa_s436.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s657 = (asfloat(r10) + float4(50.0f, 161.0f, 50.0f, 161.0f));
                r10.xyzw = asuint((fxo_tmp_precise_s657)).xyzw;
                precise float4 fxo_tmp_precise_s658 = (asfloat(r10) * asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s658)).xyzw;
                precise float4 fxo_tmp_precise_s659 = (asfloat(r10.yyww) * asfloat(r10.xzxz));
                r10.xyzw = asuint((fxo_tmp_precise_s659)).xyzw;
                precise float4 fxo_tmp_precise_s660 = mad(asfloat(r7.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s661 = asuint((fxo_tmp_precise_s660));
                r7.xyz = fxo_tmp_ssa_s661.xyz;
            }
            r7.xyz = asuint(((1.0f / asfloat(r7.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s437 = mad(asfloat(r9.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s438 = asuint((fxo_tmp_precise_s437));
                r9.xyz = fxo_tmp_ssa_s438.xyz;
            }
            else {
                precise float4 fxo_tmp_precise_s662 = mad(asfloat(r9.zzzz), float4(48.50039f, 65.29412f, 63.9346f, 0.0f), float4(635.2987f, 682.3575f, 668.9265f, 0.0f));
                uint4 fxo_tmp_ssa_s663 = asuint((fxo_tmp_precise_s662));
                r9.xyz = fxo_tmp_ssa_s663.xyz;
            }
            r9.xyz = asuint(((1.0f / asfloat(r9.xyzx)))).xyz;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s439 = (asfloat(r7.xxxx) * asfloat(r10));
                r11.xyzw = asuint((fxo_tmp_precise_s439)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s664 = (asfloat(r7.xxxx) * asfloat(r10));
                r11.xyzw = asuint((fxo_tmp_precise_s664)).xyzw;
            }
            r11.xyzw = asuint((frac(asfloat(r11)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s440 = (asfloat(r7.yyyy) * asfloat(r10));
                r12.xyzw = asuint((fxo_tmp_precise_s440)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s665 = (asfloat(r7.yyyy) * asfloat(r10));
                r12.xyzw = asuint((fxo_tmp_precise_s665)).xyzw;
            }
            r12.xyzw = asuint((frac(asfloat(r12)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s441 = (asfloat(r7.zzzz) * asfloat(r10));
                r7.xyzw = asuint((fxo_tmp_precise_s441)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s666 = (asfloat(r7.zzzz) * asfloat(r10));
                r7.xyzw = asuint((fxo_tmp_precise_s666)).xyzw;
            }
            r7.xyzw = asuint((frac(asfloat(r7)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s442 = (asfloat(r9.xxxx) * asfloat(r10));
                r13.xyzw = asuint((fxo_tmp_precise_s442)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s667 = (asfloat(r9.xxxx) * asfloat(r10));
                r13.xyzw = asuint((fxo_tmp_precise_s667)).xyzw;
            }
            r13.xyzw = asuint((frac(asfloat(r13)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s443 = (asfloat(r9.yyyy) * asfloat(r10));
                r14.xyzw = asuint((fxo_tmp_precise_s443)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s668 = (asfloat(r9.yyyy) * asfloat(r10));
                r14.xyzw = asuint((fxo_tmp_precise_s668)).xyzw;
            }
            r14.xyzw = asuint((frac(asfloat(r14)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s444 = (asfloat(r9.zzzz) * asfloat(r10));
                r9.xyzw = asuint((fxo_tmp_precise_s444)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s669 = (asfloat(r9.zzzz) * asfloat(r10));
                r9.xyzw = asuint((fxo_tmp_precise_s669)).xyzw;
            }
            r9.xyzw = asuint((frac(asfloat(r9)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s445 = (asfloat(r11) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r10.xyzw = asuint((fxo_tmp_precise_s445)).xyzw;
                precise float4 fxo_tmp_precise_s446 = (asfloat(r12) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r11.xyzw = asuint((fxo_tmp_precise_s446)).xyzw;
                precise float4 fxo_tmp_precise_s447 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r7.xyzw = asuint((fxo_tmp_precise_s447)).xyzw;
                precise float4 fxo_tmp_precise_s448 = (asfloat(r13) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r12.xyzw = asuint((fxo_tmp_precise_s448)).xyzw;
                precise float4 fxo_tmp_precise_s449 = (asfloat(r14) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r13.xyzw = asuint((fxo_tmp_precise_s449)).xyzw;
                precise float4 fxo_tmp_precise_s450 = (asfloat(r9) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r9.xyzw = asuint((fxo_tmp_precise_s450)).xyzw;
                precise float4 fxo_tmp_precise_s451 = (asfloat(r11) * asfloat(r11));
                r14.xyzw = asuint((fxo_tmp_precise_s451)).xyzw;
                precise float4 fxo_tmp_precise_s452 = mad(asfloat(r10), asfloat(r10), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s452)).xyzw;
                precise float4 fxo_tmp_precise_s453 = mad(asfloat(r7), asfloat(r7), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s453)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s670 = (asfloat(r11) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r10.xyzw = asuint((fxo_tmp_precise_s670)).xyzw;
                precise float4 fxo_tmp_precise_s671 = (asfloat(r12) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r11.xyzw = asuint((fxo_tmp_precise_s671)).xyzw;
                precise float4 fxo_tmp_precise_s672 = (asfloat(r7) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r7.xyzw = asuint((fxo_tmp_precise_s672)).xyzw;
                precise float4 fxo_tmp_precise_s673 = (asfloat(r13) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r12.xyzw = asuint((fxo_tmp_precise_s673)).xyzw;
                precise float4 fxo_tmp_precise_s674 = (asfloat(r14) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r13.xyzw = asuint((fxo_tmp_precise_s674)).xyzw;
                precise float4 fxo_tmp_precise_s675 = (asfloat(r9) + float4(-0.49999f, -0.49999f, -0.49999f, -0.49999f));
                r9.xyzw = asuint((fxo_tmp_precise_s675)).xyzw;
                precise float4 fxo_tmp_precise_s676 = (asfloat(r11) * asfloat(r11));
                r14.xyzw = asuint((fxo_tmp_precise_s676)).xyzw;
                precise float4 fxo_tmp_precise_s677 = mad(asfloat(r10), asfloat(r10), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s677)).xyzw;
                precise float4 fxo_tmp_precise_s678 = mad(asfloat(r7), asfloat(r7), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s678)).xyzw;
            }
            r14.xyzw = asuint((rsqrt(asfloat(r14)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s454 = (asfloat(r13) * asfloat(r13));
                r15.xyzw = asuint((fxo_tmp_precise_s454)).xyzw;
                precise float4 fxo_tmp_precise_s455 = mad(asfloat(r12), asfloat(r12), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s455)).xyzw;
                precise float4 fxo_tmp_precise_s456 = mad(asfloat(r9), asfloat(r9), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s456)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s679 = (asfloat(r13) * asfloat(r13));
                r15.xyzw = asuint((fxo_tmp_precise_s679)).xyzw;
                precise float4 fxo_tmp_precise_s680 = mad(asfloat(r12), asfloat(r12), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s680)).xyzw;
                precise float4 fxo_tmp_precise_s681 = mad(asfloat(r9), asfloat(r9), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s681)).xyzw;
            }
            r15.xyzw = asuint((rsqrt(asfloat(r15)))).xyzw;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s457 = (asfloat(r10) * asfloat(r14));
                r10.xyzw = asuint((fxo_tmp_precise_s457)).xyzw;
                precise float4 fxo_tmp_precise_s458 = (asfloat(r11) * asfloat(r14));
                r11.xyzw = asuint((fxo_tmp_precise_s458)).xyzw;
                precise float4 fxo_tmp_precise_s459 = (asfloat(r7.xywz) * asfloat(r14.xywz));
                r7.xyzw = asuint((fxo_tmp_precise_s459)).xyzw;
                precise float4 fxo_tmp_precise_s460 = (asfloat(r12) * asfloat(r15));
                r12.xyzw = asuint((fxo_tmp_precise_s460)).xyzw;
                precise float4 fxo_tmp_precise_s461 = (asfloat(r13) * asfloat(r15));
                r13.xyzw = asuint((fxo_tmp_precise_s461)).xyzw;
                precise float4 fxo_tmp_precise_s462 = (asfloat(r9.xywz) * asfloat(r15.xywz));
                r9.xyzw = asuint((fxo_tmp_precise_s462)).xyzw;
                precise float4 fxo_tmp_precise_s463 = (asfloat(r8.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s464 = asuint((fxo_tmp_precise_s463));
                r8.w = fxo_tmp_ssa_s464.w;
                precise float4 fxo_tmp_precise_s465 = (asfloat(r8.yyyy) + float4(0.0f, 0.0f, -1.0f, -1.0f));
                r14.xyzw = asuint((fxo_tmp_precise_s465)).xyzw;
                precise float4 fxo_tmp_precise_s466 = (asfloat(r11) * asfloat(r14.yyww));
                r15.xyzw = asuint((fxo_tmp_precise_s466)).xyzw;
                precise float4 fxo_tmp_precise_s467 = mad(asfloat(r8.xwxw), asfloat(r10), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s467)).xyzw;
                precise float4 fxo_tmp_precise_s468 = mad(asfloat(r8.zzzz), asfloat(r7.xywz), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s468)).xyzw;
                precise float4 fxo_tmp_precise_s469 = (asfloat(r13) * asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s469)).xyzw;
                precise float4 fxo_tmp_precise_s470 = mad(asfloat(r8.xwxw), asfloat(r12), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s470)).xyzw;
                precise float4 fxo_tmp_precise_s471 = mad(asfloat(r5.wwww), asfloat(r9.xywz), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s471)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s682 = (asfloat(r10) * asfloat(r14));
                r10.xyzw = asuint((fxo_tmp_precise_s682)).xyzw;
                precise float4 fxo_tmp_precise_s683 = (asfloat(r11) * asfloat(r14));
                r11.xyzw = asuint((fxo_tmp_precise_s683)).xyzw;
                precise float4 fxo_tmp_precise_s684 = (asfloat(r7.xywz) * asfloat(r14.xywz));
                r7.xyzw = asuint((fxo_tmp_precise_s684)).xyzw;
                precise float4 fxo_tmp_precise_s685 = (asfloat(r12) * asfloat(r15));
                r12.xyzw = asuint((fxo_tmp_precise_s685)).xyzw;
                precise float4 fxo_tmp_precise_s686 = (asfloat(r13) * asfloat(r15));
                r13.xyzw = asuint((fxo_tmp_precise_s686)).xyzw;
                precise float4 fxo_tmp_precise_s687 = (asfloat(r9.xywz) * asfloat(r15.xywz));
                r9.xyzw = asuint((fxo_tmp_precise_s687)).xyzw;
                precise float4 fxo_tmp_precise_s688 = (asfloat(r8.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s689 = asuint((fxo_tmp_precise_s688));
                r8.w = fxo_tmp_ssa_s689.w;
                precise float4 fxo_tmp_precise_s690 = (asfloat(r8.yyyy) + float4(0.0f, 0.0f, -1.0f, -1.0f));
                r14.xyzw = asuint((fxo_tmp_precise_s690)).xyzw;
                precise float4 fxo_tmp_precise_s691 = (asfloat(r11) * asfloat(r14.yyww));
                r15.xyzw = asuint((fxo_tmp_precise_s691)).xyzw;
                precise float4 fxo_tmp_precise_s692 = mad(asfloat(r8.xwxw), asfloat(r10), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s692)).xyzw;
                precise float4 fxo_tmp_precise_s693 = mad(asfloat(r8.zzzz), asfloat(r7.xywz), asfloat(r15));
                r15.xyzw = asuint((fxo_tmp_precise_s693)).xyzw;
                precise float4 fxo_tmp_precise_s694 = (asfloat(r13) * asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s694)).xyzw;
                precise float4 fxo_tmp_precise_s695 = mad(asfloat(r8.xwxw), asfloat(r12), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s695)).xyzw;
                precise float4 fxo_tmp_precise_s696 = mad(asfloat(r5.wwww), asfloat(r9.xywz), asfloat(r14));
                r14.xyzw = asuint((fxo_tmp_precise_s696)).xyzw;
            }
            r16.x = r15.xxxx.x;
            r16.y = r10.xxxx.y;
            r16.z = r11.xxxx.z;
            r16.w = r7.xxxx.w;
            r17.x = r15.yyyy.x;
            r17.y = r10.yyyy.y;
            r17.z = r11.yyyy.z;
            r17.w = r7.yyyy.w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s472 = ((-asfloat(r16)) + asfloat(r17));
                r17.xyzw = asuint((fxo_tmp_precise_s472)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s697 = ((-asfloat(r16)) + asfloat(r17));
                r17.xyzw = asuint((fxo_tmp_precise_s697)).xyzw;
            }
            r18.w = r15.zzzz.w;
            r18.x = r10.zzzz.x;
            r18.y = r11.zzzz.y;
            r18.z = r7.wwww.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s473 = ((-asfloat(r16)) + asfloat(r18.wxyz));
                r19.xyzw = asuint((fxo_tmp_precise_s473)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s698 = ((-asfloat(r16)) + asfloat(r18.wxyz));
                r19.xyzw = asuint((fxo_tmp_precise_s698)).xyzw;
            }
            r20.x = r14.xxxx.x;
            r20.y = r12.xxxx.y;
            r20.z = r13.xxxx.z;
            r20.w = r9.xxxx.w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s474 = ((-asfloat(r16)) + asfloat(r20));
                r21.xyzw = asuint((fxo_tmp_precise_s474)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s699 = ((-asfloat(r16)) + asfloat(r20));
                r21.xyzw = asuint((fxo_tmp_precise_s699)).xyzw;
            }
            r7.w = r15.wwww.w;
            r7.x = r10.wwww.x;
            r7.y = r11.wwww.y;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s475 = ((-asfloat(r18)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s475)).xyzw;
                precise float4 fxo_tmp_precise_s476 = ((-asfloat(r17.yzwx)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s476)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s700 = ((-asfloat(r18)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s700)).xyzw;
                precise float4 fxo_tmp_precise_s701 = ((-asfloat(r17.yzwx)) + asfloat(r7));
                r7.xyzw = asuint((fxo_tmp_precise_s701)).xyzw;
            }
            r10.w = r14.yyyy.w;
            r10.x = r12.yyyy.x;
            r10.y = r13.yyyy.y;
            r10.z = r9.yyyy.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s477 = ((-asfloat(r20.yzwx)) + asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s477)).xyzw;
                precise float4 fxo_tmp_precise_s478 = ((-asfloat(r17)) + asfloat(r10.wxyz));
                r11.xyzw = asuint((fxo_tmp_precise_s478)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s702 = ((-asfloat(r20.yzwx)) + asfloat(r10));
                r10.xyzw = asuint((fxo_tmp_precise_s702)).xyzw;
                precise float4 fxo_tmp_precise_s703 = ((-asfloat(r17)) + asfloat(r10.wxyz));
                r11.xyzw = asuint((fxo_tmp_precise_s703)).xyzw;
            }
            r15.w = r14.zzzz.w;
            r15.x = r12.zzzz.x;
            r15.y = r13.zzzz.y;
            r15.z = r9.wwww.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s479 = ((-asfloat(r20)) + asfloat(r15.wxyz));
                r18.xyzw = asuint((fxo_tmp_precise_s479)).xyzw;
                precise float4 fxo_tmp_precise_s480 = ((-asfloat(r19.yzxw)) + asfloat(r18.yzxw));
                r18.xyzw = asuint((fxo_tmp_precise_s480)).xyzw;
            }
            else {
                precise float4 fxo_tmp_precise_s704 = ((-asfloat(r20)) + asfloat(r15.wxyz));
                r18.xyzw = asuint((fxo_tmp_precise_s704)).xyzw;
                precise float4 fxo_tmp_precise_s705 = ((-asfloat(r19.yzxw)) + asfloat(r18.yzxw));
                r18.xyzw = asuint((fxo_tmp_precise_s705)).xyzw;
            }
            r9.w = r14.wwww.w;
            r9.x = r12.wwww.x;
            r9.y = r13.wwww.y;
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s481 = ((-asfloat(r15)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s481)).xyzw;
                    precise float4 fxo_tmp_precise_s482 = ((-asfloat(r10)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s482)).xyzw;
                    precise float4 fxo_tmp_precise_s483 = ((-asfloat(r7)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s483)).xyzw;
                    precise float4 fxo_tmp_precise_s484 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s485 = asuint((fxo_tmp_precise_s484));
                    r10.xyz = fxo_tmp_ssa_s485.xyz;
                    precise float4 fxo_precise_3678 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3678_0 = asuint((fxo_precise_3678));
                    r12.xyz = fxo_ssa_3678_0.xyz;
                    precise float4 fxo_tmp_precise_s488 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s489 = asuint((fxo_tmp_precise_s488));
                    r13.xyz = fxo_tmp_ssa_s489.xyz;
                    precise float4 fxo_tmp_precise_s490 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s491 = asuint((fxo_tmp_precise_s490));
                    r13.xyz = fxo_tmp_ssa_s491.xyz;
                    precise float4 fxo_tmp_precise_s492 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                    uint4 fxo_tmp_ssa_s493 = asuint((fxo_tmp_precise_s492));
                    r12.xyz = fxo_tmp_ssa_s493.xyz;
                    precise float4 fxo_tmp_precise_s494 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s495 = asuint((fxo_tmp_precise_s494));
                    r13.xyz = fxo_tmp_ssa_s495.xyz;
                    precise float4 fxo_tmp_precise_s496 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s497 = asuint((fxo_tmp_precise_s496));
                    r8.xyz = fxo_tmp_ssa_s497.xyz;
                    precise float4 fxo_precise_3746 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3746_0 = asuint((fxo_precise_3746));
                    r8.xyz = fxo_ssa_3746_0.xyz;
                    precise float4 fxo_tmp_precise_s498 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s499 = asuint((fxo_tmp_precise_s498));
                    r10.y = fxo_tmp_ssa_s499.y;
                    precise float4 fxo_tmp_precise_s500 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                    uint4 fxo_tmp_ssa_s501 = asuint((fxo_tmp_precise_s500));
                    r7.xyz = fxo_tmp_ssa_s501.xyz;
                    precise float4 fxo_tmp_precise_s502 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                    uint4 fxo_tmp_ssa_s503 = asuint((fxo_tmp_precise_s502));
                    r7.xyz = fxo_tmp_ssa_s503.xyz;
                    precise float4 fxo_tmp_precise_s504 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                    uint4 fxo_tmp_ssa_s505 = asuint((fxo_tmp_precise_s504));
                    r13.xyz = fxo_tmp_ssa_s505.xyz;
                    precise float4 fxo_tmp_precise_s506 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s507 = asuint((fxo_tmp_precise_s506));
                    r7.xyz = fxo_tmp_ssa_s507.xyz;
                    precise float4 fxo_tmp_precise_s508 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s509 = asuint((fxo_tmp_precise_s508));
                    r13.w = fxo_tmp_ssa_s509.w;
                    precise float4 fxo_tmp_precise_s510 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                    uint4 fxo_tmp_ssa_s511 = asuint((fxo_tmp_precise_s510));
                    r9.xyz = fxo_tmp_ssa_s511.xyz;
                    precise float4 fxo_tmp_precise_s512 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                    uint4 fxo_tmp_ssa_s513 = asuint((fxo_tmp_precise_s512));
                    r9.xyz = fxo_tmp_ssa_s513.xyz;
                    precise float4 fxo_tmp_precise_s514 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s515 = asuint((fxo_tmp_precise_s514));
                    r7.xyz = fxo_tmp_ssa_s515.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s706 = ((-asfloat(r15)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s706)).xyzw;
                    precise float4 fxo_tmp_precise_s707 = ((-asfloat(r10)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s707)).xyzw;
                    precise float4 fxo_tmp_precise_s708 = ((-asfloat(r7)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s708)).xyzw;
                    precise float4 fxo_tmp_precise_s709 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s710 = asuint((fxo_tmp_precise_s709));
                    r10.xyz = fxo_tmp_ssa_s710.xyz;
                    precise float4 fxo_precise_3692 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3692_0 = asuint((fxo_precise_3692));
                    r12.xyz = fxo_ssa_3692_0.xyz;
                    precise float4 fxo_tmp_precise_s713 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s714 = asuint((fxo_tmp_precise_s713));
                    r13.xyz = fxo_tmp_ssa_s714.xyz;
                    precise float4 fxo_tmp_precise_s715 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s716 = asuint((fxo_tmp_precise_s715));
                    r13.xyz = fxo_tmp_ssa_s716.xyz;
                    precise float4 fxo_tmp_precise_s717 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                    uint4 fxo_tmp_ssa_s718 = asuint((fxo_tmp_precise_s717));
                    r12.xyz = fxo_tmp_ssa_s718.xyz;
                    precise float4 fxo_tmp_precise_s719 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s720 = asuint((fxo_tmp_precise_s719));
                    r13.xyz = fxo_tmp_ssa_s720.xyz;
                    precise float4 fxo_tmp_precise_s721 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s722 = asuint((fxo_tmp_precise_s721));
                    r8.xyz = fxo_tmp_ssa_s722.xyz;
                    precise float4 fxo_precise_3760 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3760_0 = asuint((fxo_precise_3760));
                    r8.xyz = fxo_ssa_3760_0.xyz;
                    precise float4 fxo_tmp_precise_s723 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s724 = asuint((fxo_tmp_precise_s723));
                    r10.y = fxo_tmp_ssa_s724.y;
                    precise float4 fxo_tmp_precise_s725 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                    uint4 fxo_tmp_ssa_s726 = asuint((fxo_tmp_precise_s725));
                    r7.xyz = fxo_tmp_ssa_s726.xyz;
                    precise float4 fxo_tmp_precise_s727 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                    uint4 fxo_tmp_ssa_s728 = asuint((fxo_tmp_precise_s727));
                    r7.xyz = fxo_tmp_ssa_s728.xyz;
                    precise float4 fxo_tmp_precise_s729 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                    uint4 fxo_tmp_ssa_s730 = asuint((fxo_tmp_precise_s729));
                    r13.xyz = fxo_tmp_ssa_s730.xyz;
                    precise float4 fxo_tmp_precise_s731 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s732 = asuint((fxo_tmp_precise_s731));
                    r7.xyz = fxo_tmp_ssa_s732.xyz;
                    precise float4 fxo_tmp_precise_s733 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s734 = asuint((fxo_tmp_precise_s733));
                    r13.w = fxo_tmp_ssa_s734.w;
                    precise float4 fxo_tmp_precise_s735 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                    uint4 fxo_tmp_ssa_s736 = asuint((fxo_tmp_precise_s735));
                    r9.xyz = fxo_tmp_ssa_s736.xyz;
                    precise float4 fxo_tmp_precise_s737 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                    uint4 fxo_tmp_ssa_s738 = asuint((fxo_tmp_precise_s737));
                    r9.xyz = fxo_tmp_ssa_s738.xyz;
                    precise float4 fxo_tmp_precise_s739 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s740 = asuint((fxo_tmp_precise_s739));
                    r7.xyz = fxo_tmp_ssa_s740.xyz;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s481 = ((-asfloat(r15)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s481)).xyzw;
                    precise float4 fxo_tmp_precise_s482 = ((-asfloat(r10)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s482)).xyzw;
                    precise float4 fxo_tmp_precise_s483 = ((-asfloat(r7)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s483)).xyzw;
                    precise float4 fxo_tmp_precise_s484 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s485 = asuint((fxo_tmp_precise_s484));
                    r10.xyz = fxo_tmp_ssa_s485.xyz;
                    precise float4 fxo_precise_3660 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3660_0 = asuint((fxo_precise_3660));
                    r12.xyz = fxo_ssa_3660_0.xyz;
                    precise float4 fxo_tmp_precise_s488 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s489 = asuint((fxo_tmp_precise_s488));
                    r13.xyz = fxo_tmp_ssa_s489.xyz;
                    precise float4 fxo_tmp_precise_s490 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s491 = asuint((fxo_tmp_precise_s490));
                    r13.xyz = fxo_tmp_ssa_s491.xyz;
                    precise float4 fxo_tmp_precise_s492 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                    uint4 fxo_tmp_ssa_s493 = asuint((fxo_tmp_precise_s492));
                    r12.xyz = fxo_tmp_ssa_s493.xyz;
                    precise float4 fxo_tmp_precise_s494 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s495 = asuint((fxo_tmp_precise_s494));
                    r13.xyz = fxo_tmp_ssa_s495.xyz;
                    precise float4 fxo_tmp_precise_s496 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s497 = asuint((fxo_tmp_precise_s496));
                    r8.xyz = fxo_tmp_ssa_s497.xyz;
                    precise float4 fxo_precise_3728 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3728_0 = asuint((fxo_precise_3728));
                    r8.xyz = fxo_ssa_3728_0.xyz;
                    precise float4 fxo_tmp_precise_s498 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s499 = asuint((fxo_tmp_precise_s498));
                    r10.y = fxo_tmp_ssa_s499.y;
                    precise float4 fxo_tmp_precise_s500 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                    uint4 fxo_tmp_ssa_s501 = asuint((fxo_tmp_precise_s500));
                    r7.xyz = fxo_tmp_ssa_s501.xyz;
                    precise float4 fxo_tmp_precise_s502 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                    uint4 fxo_tmp_ssa_s503 = asuint((fxo_tmp_precise_s502));
                    r7.xyz = fxo_tmp_ssa_s503.xyz;
                    precise float4 fxo_tmp_precise_s504 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                    uint4 fxo_tmp_ssa_s505 = asuint((fxo_tmp_precise_s504));
                    r13.xyz = fxo_tmp_ssa_s505.xyz;
                    precise float4 fxo_tmp_precise_s506 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s507 = asuint((fxo_tmp_precise_s506));
                    r7.xyz = fxo_tmp_ssa_s507.xyz;
                    precise float4 fxo_tmp_precise_s508 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s509 = asuint((fxo_tmp_precise_s508));
                    r13.w = fxo_tmp_ssa_s509.w;
                    precise float4 fxo_tmp_precise_s510 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                    uint4 fxo_tmp_ssa_s511 = asuint((fxo_tmp_precise_s510));
                    r9.xyz = fxo_tmp_ssa_s511.xyz;
                    precise float4 fxo_tmp_precise_s512 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                    uint4 fxo_tmp_ssa_s513 = asuint((fxo_tmp_precise_s512));
                    r9.xyz = fxo_tmp_ssa_s513.xyz;
                    precise float4 fxo_tmp_precise_s514 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s515 = asuint((fxo_tmp_precise_s514));
                    r7.xyz = fxo_tmp_ssa_s515.xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s706 = ((-asfloat(r15)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s706)).xyzw;
                    precise float4 fxo_tmp_precise_s707 = ((-asfloat(r10)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s707)).xyzw;
                    precise float4 fxo_tmp_precise_s708 = ((-asfloat(r7)) + asfloat(r9));
                    r9.xyzw = asuint((fxo_tmp_precise_s708)).xyzw;
                    precise float4 fxo_tmp_precise_s709 = (asfloat(r8.xyzx) * asfloat(r8.xyzx));
                    uint4 fxo_tmp_ssa_s710 = asuint((fxo_tmp_precise_s709));
                    r10.xyz = fxo_tmp_ssa_s710.xyz;
                    precise float4 fxo_precise_3674 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3674_0 = asuint((fxo_precise_3674));
                    r12.xyz = fxo_ssa_3674_0.xyz;
                    precise float4 fxo_tmp_precise_s713 = mad(asfloat(r8.xyzx), float4(6.0f, 6.0f, 6.0f, 0.0f), float4(-15.0f, -15.0f, -15.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s714 = asuint((fxo_tmp_precise_s713));
                    r13.xyz = fxo_tmp_ssa_s714.xyz;
                    precise float4 fxo_tmp_precise_s715 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(10.0f, 10.0f, 10.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s716 = asuint((fxo_tmp_precise_s715));
                    r13.xyz = fxo_tmp_ssa_s716.xyz;
                    precise float4 fxo_tmp_precise_s717 = (asfloat(r12.xyzx) * asfloat(r13.xyzx));
                    uint4 fxo_tmp_ssa_s718 = asuint((fxo_tmp_precise_s717));
                    r12.xyz = fxo_tmp_ssa_s718.xyz;
                    precise float4 fxo_tmp_precise_s719 = mad(asfloat(r8.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f), float4(-60.0f, -60.0f, -60.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s720 = asuint((fxo_tmp_precise_s719));
                    r13.xyz = fxo_tmp_ssa_s720.xyz;
                    precise float4 fxo_tmp_precise_s721 = mad(asfloat(r8.xyzx), asfloat(r13.xyzx), float4(30.0f, 30.0f, 30.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s722 = asuint((fxo_tmp_precise_s721));
                    r8.xyz = fxo_tmp_ssa_s722.xyz;
                    precise float4 fxo_precise_3742 = (asfloat(r8.xyzx) * asfloat(r10.xyzx));
                    uint4 fxo_ssa_3742_0 = asuint((fxo_precise_3742));
                    r8.xyz = fxo_ssa_3742_0.xyz;
                    precise float4 fxo_tmp_precise_s723 = (asfloat(r7.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s724 = asuint((fxo_tmp_precise_s723));
                    r10.y = fxo_tmp_ssa_s724.y;
                    precise float4 fxo_tmp_precise_s725 = mad(asfloat(r12.yyyy), asfloat(r7.xyzx), asfloat(r17.yzwy));
                    uint4 fxo_tmp_ssa_s726 = asuint((fxo_tmp_precise_s725));
                    r7.xyz = fxo_tmp_ssa_s726.xyz;
                    precise float4 fxo_tmp_precise_s727 = mad(asfloat(r12.xxxx), asfloat(r7.xyzx), asfloat(r16.yzwy));
                    uint4 fxo_tmp_ssa_s728 = asuint((fxo_tmp_precise_s727));
                    r7.xyz = fxo_tmp_ssa_s728.xyz;
                    precise float4 fxo_tmp_precise_s729 = mad(asfloat(r12.zzzz), asfloat(r18.xywx), asfloat(r19.yzwy));
                    uint4 fxo_tmp_ssa_s730 = asuint((fxo_tmp_precise_s729));
                    r13.xyz = fxo_tmp_ssa_s730.xyz;
                    precise float4 fxo_tmp_precise_s731 = mad(asfloat(r12.yyyy), asfloat(r13.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s732 = asuint((fxo_tmp_precise_s731));
                    r7.xyz = fxo_tmp_ssa_s732.xyz;
                    precise float4 fxo_tmp_precise_s733 = (asfloat(r9.wwww) * asfloat(r12.yyyy));
                    uint4 fxo_tmp_ssa_s734 = asuint((fxo_tmp_precise_s733));
                    r13.w = fxo_tmp_ssa_s734.w;
                    precise float4 fxo_tmp_precise_s735 = mad(asfloat(r12.yyyy), asfloat(r9.xyzx), asfloat(r11.yzwy));
                    uint4 fxo_tmp_ssa_s736 = asuint((fxo_tmp_precise_s735));
                    r9.xyz = fxo_tmp_ssa_s736.xyz;
                    precise float4 fxo_tmp_precise_s737 = mad(asfloat(r12.xxxx), asfloat(r9.xyzx), asfloat(r21.yzwy));
                    uint4 fxo_tmp_ssa_s738 = asuint((fxo_tmp_precise_s737));
                    r9.xyz = fxo_tmp_ssa_s738.xyz;
                    precise float4 fxo_tmp_precise_s739 = mad(asfloat(r12.zzzz), asfloat(r9.xyzx), asfloat(r7.xyzx));
                    uint4 fxo_tmp_ssa_s740 = asuint((fxo_tmp_precise_s739));
                    r7.xyz = fxo_tmp_ssa_s740.xyz;
                }
            }
            r13.z = r11.xxxx.z;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s516 = (asfloat(r12.zzzz) * asfloat(r13.zzzw));
                uint4 fxo_tmp_ssa_s517 = asuint((fxo_tmp_precise_s516));
                r10.zw = fxo_tmp_ssa_s517.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s741 = (asfloat(r12.zzzz) * asfloat(r13.zzzw));
                uint4 fxo_tmp_ssa_s742 = asuint((fxo_tmp_precise_s741));
                r10.zw = fxo_tmp_ssa_s742.zw;
            }
            r10.x = r17.xxxx.x;
            r5.w = asuint((dot(asfloat(r10).xyzw, asfloat(r8.xxxx).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s518 = (asfloat(r5.wwww) + asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s519 = asuint((fxo_tmp_precise_s518));
                r9.x = fxo_tmp_ssa_s519.x;
                precise float4 fxo_tmp_precise_s520 = (asfloat(r7.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s521 = asuint((fxo_tmp_precise_s520));
                r19.y = fxo_tmp_ssa_s521.y;
                precise float4 fxo_tmp_precise_s522 = (asfloat(r9.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s523 = asuint((fxo_tmp_precise_s522));
                r18.w = fxo_tmp_ssa_s523.w;
                precise float4 fxo_tmp_precise_s524 = (asfloat(r12.zzzz) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s525 = asuint((fxo_tmp_precise_s524));
                r19.zw = fxo_tmp_ssa_s525.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s743 = (asfloat(r5.wwww) + asfloat(r7.xxxx));
                uint4 fxo_tmp_ssa_s744 = asuint((fxo_tmp_precise_s743));
                r9.x = fxo_tmp_ssa_s744.x;
                precise float4 fxo_tmp_precise_s745 = (asfloat(r7.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s746 = asuint((fxo_tmp_precise_s745));
                r19.y = fxo_tmp_ssa_s746.y;
                precise float4 fxo_tmp_precise_s747 = (asfloat(r9.wwww) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s748 = asuint((fxo_tmp_precise_s747));
                r18.w = fxo_tmp_ssa_s748.w;
                precise float4 fxo_tmp_precise_s749 = (asfloat(r12.zzzz) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s750 = asuint((fxo_tmp_precise_s749));
                r19.zw = fxo_tmp_ssa_s750.zw;
            }
            r5.w = asuint((dot(asfloat(r19).xyzw, asfloat(r8.yyyy).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s526 = (asfloat(r5.wwww) + asfloat(r7.yyyy));
                uint4 fxo_tmp_ssa_s527 = asuint((fxo_tmp_precise_s526));
                r9.y = fxo_tmp_ssa_s527.y;
                precise float4 fxo_tmp_precise_s528 = (asfloat(r11.xxxx) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s529 = asuint((fxo_tmp_precise_s528));
                r21.y = fxo_tmp_ssa_s529.y;
                precise float4 fxo_tmp_precise_s530 = (asfloat(r12.yyyy) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s531 = asuint((fxo_tmp_precise_s530));
                r21.zw = fxo_tmp_ssa_s531.zw;
            }
            else {
                precise float4 fxo_tmp_precise_s751 = (asfloat(r5.wwww) + asfloat(r7.yyyy));
                uint4 fxo_tmp_ssa_s752 = asuint((fxo_tmp_precise_s751));
                r9.y = fxo_tmp_ssa_s752.y;
                precise float4 fxo_tmp_precise_s753 = (asfloat(r11.xxxx) * asfloat(r12.xxxx));
                uint4 fxo_tmp_ssa_s754 = asuint((fxo_tmp_precise_s753));
                r21.y = fxo_tmp_ssa_s754.y;
                precise float4 fxo_tmp_precise_s755 = (asfloat(r12.yyyy) * asfloat(r18.zzzw));
                uint4 fxo_tmp_ssa_s756 = asuint((fxo_tmp_precise_s755));
                r21.zw = fxo_tmp_ssa_s756.zw;
            }
            r5.w = asuint((dot(asfloat(r21).xyzw, asfloat(r8.zzzz).xyzw).xxxx)).w;
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s532 = (asfloat(r5.wwww) + asfloat(r7.zzzz));
                uint4 fxo_tmp_ssa_s533 = asuint((fxo_tmp_precise_s532));
                r9.z = fxo_tmp_ssa_s533.z;
                precise float4 fxo_tmp_precise_s534 = (asfloat(r0.wwww) * asfloat(r9.xyzx));
                uint4 fxo_tmp_ssa_s535 = asuint((fxo_tmp_precise_s534));
                r7.xyz = fxo_tmp_ssa_s535.xyz;
                precise float4 fxo_tmp_precise_s536 = mad(asfloat(r7.xyzx), float4(1.1547005f, 1.1547005f, 1.1547005f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s537 = asuint((fxo_tmp_precise_s536));
                r6.xyz = fxo_tmp_ssa_s537.xyz;
                precise float4 fxo_tmp_precise_s538 = (asfloat(r0.wwww) + asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s539 = asuint((fxo_tmp_precise_s538));
                r1.w = fxo_tmp_ssa_s539.w;
                precise float4 fxo_tmp_precise_s540 = (asfloat(r0.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).zzzz);
                uint4 fxo_tmp_ssa_s541 = asuint((fxo_tmp_precise_s540));
                r0.w = fxo_tmp_ssa_s541.w;
                precise float4 fxo_tmp_precise_s542 = (asfloat(r2.zzzz) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).wwww);
                uint4 fxo_tmp_ssa_s543 = asuint((fxo_tmp_precise_s542));
                r2.z = fxo_tmp_ssa_s543.z;
            }
            else {
                precise float4 fxo_tmp_precise_s757 = (asfloat(r5.wwww) + asfloat(r7.zzzz));
                uint4 fxo_tmp_ssa_s758 = asuint((fxo_tmp_precise_s757));
                r9.z = fxo_tmp_ssa_s758.z;
                precise float4 fxo_tmp_precise_s759 = (asfloat(r0.wwww) * asfloat(r9.xyzx));
                uint4 fxo_tmp_ssa_s760 = asuint((fxo_tmp_precise_s759));
                r7.xyz = fxo_tmp_ssa_s760.xyz;
                precise float4 fxo_tmp_precise_s761 = mad(asfloat(r7.xyzx), float4(1.1547005f, 1.1547005f, 1.1547005f, 0.0f), asfloat(r6.xyzx));
                uint4 fxo_tmp_ssa_s762 = asuint((fxo_tmp_precise_s761));
                r6.xyz = fxo_tmp_ssa_s762.xyz;
                precise float4 fxo_tmp_precise_s763 = (asfloat(r0.wwww) + asfloat(r1.wwww));
                uint4 fxo_tmp_ssa_s764 = asuint((fxo_tmp_precise_s763));
                r1.w = fxo_tmp_ssa_s764.w;
                precise float4 fxo_tmp_precise_s765 = (asfloat(r0.wwww) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).zzzz);
                uint4 fxo_tmp_ssa_s766 = asuint((fxo_tmp_precise_s765));
                r0.w = fxo_tmp_ssa_s766.w;
                precise float4 fxo_tmp_precise_s767 = (asfloat(r2.zzzz) * float4(g_noiseParameters0.x, g_noiseParameters0.y, g_noiseParameters0.z, g_noiseParameters0.w).wwww);
                uint4 fxo_tmp_ssa_s768 = asuint((fxo_tmp_precise_s767));
                r2.z = fxo_tmp_ssa_s768.z;
            }
            r3.w = (asint((r3.wwww + (1u).xxxx))).w;
        }
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s402 = (asfloat(r6.xxyz) / asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s403 = asuint((fxo_tmp_precise_s402));
            r4.xzw = fxo_tmp_ssa_s403.xzw;
        }
        else {
            precise float4 fxo_tmp_precise_s627 = (asfloat(r6.xxyz) / asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s628 = asuint((fxo_tmp_precise_s627));
            r4.xzw = fxo_tmp_ssa_s628.xzw;
        }
        r0.w = asuint((dot(asfloat(r4.xzwx).xyz, asfloat(r4.xzwx).xyz).xxxx)).w;
        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s404 = mad(asfloat(r4.xzwx), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).yyyy, asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s405 = asuint((fxo_tmp_precise_s404));
            r5.xyz = fxo_tmp_ssa_s405.xyz;
            precise float4 fxo_tmp_precise_s406 = (asfloat(r4.xzwx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s407 = asuint((fxo_tmp_precise_s406));
            r6.xyz = fxo_tmp_ssa_s407.xyz;
            precise float4 fxo_tmp_precise_s408 = (asfloat(r4.xxzw) * float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).zzzz);
            uint4 fxo_tmp_ssa_s409 = asuint((fxo_tmp_precise_s408));
            r4.xzw = fxo_tmp_ssa_s409.xzw;
            precise float4 fxo_tmp_precise_s410 = mad(asfloat(r6.xxyz), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).xxxx, asfloat(r4.xxzw));
            uint4 fxo_tmp_ssa_s411 = asuint((fxo_tmp_precise_s410));
            r4.xzw = fxo_tmp_ssa_s411.xzw;
            precise float4 fxo_tmp_precise_s412 = (asfloat(r1.xyzx) + asfloat(r4.xzwx));
            uint4 fxo_tmp_ssa_s413 = asuint((fxo_tmp_precise_s412));
            r1.xyz = fxo_tmp_ssa_s413.xyz;
            precise float4 fxo_tmp_precise_s414 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s415 = asuint((fxo_tmp_precise_s414));
            r6.x = fxo_tmp_ssa_s415.x;
        }
        else {
            precise float4 fxo_tmp_precise_s629 = mad(asfloat(r4.xzwx), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).yyyy, asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s630 = asuint((fxo_tmp_precise_s629));
            r5.xyz = fxo_tmp_ssa_s630.xyz;
            precise float4 fxo_tmp_precise_s631 = (asfloat(r4.xzwx) * asfloat(r5.xyzx));
            uint4 fxo_tmp_ssa_s632 = asuint((fxo_tmp_precise_s631));
            r6.xyz = fxo_tmp_ssa_s632.xyz;
            precise float4 fxo_tmp_precise_s633 = (asfloat(r4.xxzw) * float4(g_noiseParameters1.x, g_noiseParameters1.y, g_noiseParameters1.z, g_noiseParameters1.w).zzzz);
            uint4 fxo_tmp_ssa_s634 = asuint((fxo_tmp_precise_s633));
            r4.xzw = fxo_tmp_ssa_s634.xzw;
            precise float4 fxo_tmp_precise_s635 = mad(asfloat(r6.xxyz), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).xxxx, asfloat(r4.xxzw));
            uint4 fxo_tmp_ssa_s636 = asuint((fxo_tmp_precise_s635));
            r4.xzw = fxo_tmp_ssa_s636.xzw;
            precise float4 fxo_tmp_precise_s637 = (asfloat(r1.xyzx) + asfloat(r4.xzwx));
            uint4 fxo_tmp_ssa_s638 = asuint((fxo_tmp_precise_s637));
            r1.xyz = fxo_tmp_ssa_s638.xyz;
            precise float4 fxo_tmp_precise_s639 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s640 = asuint((fxo_tmp_precise_s639));
            r6.x = fxo_tmp_ssa_s640.x;
        }
        r6.y = asuint(((0.5f).xxxx)).y;
        r6.z = asuint((float4(asfloat(g_octaves), g_noiseSpeedInfluenceCurve, asfloat((g_useNoiseSpeedCurve) ? 0xffffffffu : 0u), 0.0f).yyyy)).z;
        r0.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r6.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s416 = mad(asfloat(r0.wwww), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).zzzz, float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).wwww);
            uint4 fxo_tmp_ssa_s417 = asuint((fxo_tmp_precise_s416));
            r0.w = fxo_tmp_ssa_s417.w;
        }
        else {
            precise float4 fxo_tmp_precise_s641 = mad(asfloat(r0.wwww), float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).zzzz, float4(g_asymmetryInfluence.x, g_asymmetryInfluence.y, g_asymmetryInfluence.z, g_asymmetryInfluence.w).wwww);
            uint4 fxo_tmp_ssa_s642 = asuint((fxo_tmp_precise_s641));
            r0.w = fxo_tmp_ssa_s642.w;
        }
    }
    else {
        r0.w = asuint(((1.0f).xxxx)).w;
    }
    precise float4 fxo_tmp_precise_s259 = (asfloat(r5.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xxyz);
    uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
    precise float4 fxo_tmp_precise_s261 = mad(asfloat(r5.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s260).x, asuint(fxo_tmp_ssa_s260).x, asuint(fxo_tmp_ssa_s260).z, asuint(fxo_tmp_ssa_s260).w)));
    uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
    precise float4 fxo_tmp_precise_s263 = mad(asfloat(r5.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s262).x, asuint(fxo_tmp_ssa_s262).x, asuint(fxo_tmp_ssa_s262).z, asuint(fxo_tmp_ssa_s262).w)));
    uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
    precise float4 fxo_tmp_precise_s265 = (asfloat(r2.yyyy) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
    precise float4 fxo_tmp_precise_s267 = mad(asfloat(uint4(r4.y, r4.y, r4.y, r4.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).w, asuint(fxo_tmp_ssa_s266).w)), (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s268 = asuint((fxo_tmp_precise_s267));
    precise float4 fxo_tmp_precise_s269 = (asfloat(uint4(asuint(fxo_tmp_ssa_s268).w, asuint(fxo_tmp_ssa_s268).w, asuint(fxo_tmp_ssa_s268).w, asuint(fxo_tmp_ssa_s268).w)) * asfloat(r2.xxxx));
    uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
    precise float4 fxo_tmp_precise_s271 = (asfloat(r0.wwww) * asfloat(uint4(asuint(fxo_tmp_ssa_s270).w, asuint(fxo_tmp_ssa_s270).w, asuint(fxo_tmp_ssa_s270).w, asuint(fxo_tmp_ssa_s270).w)));
    uint4 fxo_tmp_ssa_s272 = asuint((fxo_tmp_precise_s271));
    r0.w = asuint(fxo_tmp_ssa_s272).w;
    r1.w = asuint(((r2.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r4.xzw = asuint(fxo_tmp_ssa_s264).xzw;
    r2.x = (r1.wwww >> ((28u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
    r2.x = (r1.wwww >> (r2.xxxx & 31u)).x;
    uint4 fxo_tmp_expr_s273 = (asuint(r1.wwww) ^ asuint(r2.xxxx));
    r1.w = (uint4(fxo_tmp_expr_s273.w, fxo_tmp_expr_s273.w, fxo_tmp_expr_s273.w, fxo_tmp_expr_s273.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.x = (r1.wwww >> ((22u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s274 = (asuint(r1.wwww) ^ asuint(r2.xxxx));
    r1.w = fxo_tmp_ssa_s274.w;
    r2.x = (r1.wwww >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_4217 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4217_0 = asuint((fxo_precise_4217));
            r2.x = asuint(fxo_ssa_4217_0).x;
        }
        else {
            precise float4 fxo_precise_4231 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4231_0 = asuint((fxo_precise_4231));
            r2.x = asuint(fxo_ssa_4231_0).x;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_4199 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4199_0 = asuint((fxo_precise_4199));
            r2.x = asuint(fxo_ssa_4199_0).x;
        }
        else {
            precise float4 fxo_precise_4213 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4213_0 = asuint((fxo_precise_4213));
            r2.x = asuint(fxo_ssa_4213_0).x;
        }
    }
    if (asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s544 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
            r5.x = fxo_tmp_ssa_s545.x;
        }
        else {
            precise float4 fxo_tmp_precise_s769 = mad(asfloat(r2.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s770 = asuint((fxo_tmp_precise_s769));
            r5.x = fxo_tmp_ssa_s770.x;
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).yyyy)).z;
        r2.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
    }
    precise float4 fxo_tmp_precise_s275 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).zzzz * float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).xxxx);
    uint4 fxo_tmp_ssa_s276 = asuint((fxo_tmp_precise_s275));
    precise float4 fxo_tmp_precise_s277 = mad(float4(g_directionParams1.x, g_directionParams1.y, g_directionParams1.z, g_directionParams1.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).wwww, (-asfloat(uint4(asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y))));
    uint4 fxo_tmp_ssa_s278 = asuint((fxo_tmp_precise_s277));
    precise float4 fxo_tmp_precise_s279 = mad(asfloat(uint4(r2.x, r2.x, r2.x, r2.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s278).z, asuint(fxo_tmp_ssa_s278).z, asuint(fxo_tmp_ssa_s278).z, asuint(fxo_tmp_ssa_s278).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y, asuint(fxo_tmp_ssa_s276).y)));
    uint4 fxo_tmp_ssa_s280 = asuint((fxo_tmp_precise_s279));
    r2.x = asuint(fxo_tmp_ssa_s280).x;
    r2.y = asuint(fxo_tmp_ssa_s276).y;
    r2.z = asuint(fxo_tmp_ssa_s278).z;
    if (asuint((asuint(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s546 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s547 = asuint((fxo_tmp_precise_s546));
            r5.x = fxo_tmp_ssa_s547.x;
        }
        else {
            precise float4 fxo_tmp_precise_s771 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s772 = asuint((fxo_tmp_precise_s771));
            r5.x = fxo_tmp_ssa_s772.x;
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).wwww)).z;
        r2.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s548 = (asfloat(r2.yyyy) * asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s549 = asuint((fxo_tmp_precise_s548));
            r2.x = fxo_tmp_ssa_s549.x;
        }
        else {
            precise float4 fxo_tmp_precise_s773 = (asfloat(r2.yyyy) * asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s774 = asuint((fxo_tmp_precise_s773));
            r2.x = fxo_tmp_ssa_s774.x;
        }
    }
    precise float4 fxo_tmp_precise_s281 = (asfloat(r0.wwww) * asfloat(r2.xxxx));
    uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
    uint4 fxo_tmp_ssa_s283 = asuint((asuint(float4(asfloat((g_syncVelocityAndInertia) ? 0xffffffffu : 0u), asfloat((g_inheritSize) ? 0xffffffffu : 0u), asfloat((g_extendedEvents) ? 0xffffffffu : 0u), asfloat((g_useVelocityCurve) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(r2.wwww) : asfloat(r1.wwww)));
    r0.w = asuint(fxo_tmp_ssa_s282).w;
    r2.x = asuint(((uint4(fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x, fxo_tmp_ssa_s283.x) * (747796405u).xxxx) + (2891336453u).xxxx)).x;
    r2.y = (r2.xxxx >> ((28u).xxxx & 31u)).y;
    r2.y = (asint((r2.yyyy + (4u).xxxx))).y;
    r2.y = (r2.xxxx >> (r2.yyyy & 31u)).y;
    uint4 fxo_tmp_expr_s284 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = (uint4(fxo_tmp_expr_s284.x, fxo_tmp_expr_s284.x, fxo_tmp_expr_s284.x, fxo_tmp_expr_s284.x) * asuint((5.638329e-29f).xxxx)).x;
    r2.y = (r2.xxxx >> ((22u).xxxx & 31u)).y;
    uint4 fxo_tmp_ssa_s285 = (asuint(r2.xxxx) ^ asuint(r2.yyyy));
    r2.x = fxo_tmp_ssa_s285.x;
    r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
    r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_4428 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4428_0 = asuint((fxo_precise_4428));
            precise float4 fxo_tmp_expr_s286 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
            precise float4 fxo_tmp_precise_s287 = ((-fxo_tmp_expr_s286.xxxx) + fxo_tmp_expr_s286.yyyy);
            uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
            precise float4 fxo_precise_4445 = mad(asfloat(uint4(asuint(fxo_ssa_4428_0).x, asuint(fxo_ssa_4428_0).x, asuint(fxo_ssa_4428_0).x, asuint(fxo_ssa_4428_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y)), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
            uint4 fxo_ssa_4445_0 = asuint((fxo_precise_4445));
            uint4 fxo_tmp_ssa_s291 = ((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r1.w = asuint(fxo_tmp_ssa_s291).w;
            r2.x = asuint(fxo_ssa_4445_0).x;
            r2.y = asuint(fxo_tmp_ssa_s288).y;
        }
        else {
            precise float4 fxo_precise_4442 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4442_0 = asuint((fxo_precise_4442));
            precise float4 fxo_tmp_expr_s286 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
            precise float4 fxo_tmp_precise_s287 = ((-fxo_tmp_expr_s286.xxxx) + fxo_tmp_expr_s286.yyyy);
            uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
            precise float4 fxo_precise_4459 = mad(asfloat(uint4(asuint(fxo_ssa_4442_0).x, asuint(fxo_ssa_4442_0).x, asuint(fxo_ssa_4442_0).x, asuint(fxo_ssa_4442_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y)), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
            uint4 fxo_ssa_4459_0 = asuint((fxo_precise_4459));
            uint4 fxo_tmp_ssa_s291 = ((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r1.w = asuint(fxo_tmp_ssa_s291).w;
            r2.x = asuint(fxo_ssa_4459_0).x;
            r2.y = asuint(fxo_tmp_ssa_s288).y;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_4410 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4410_0 = asuint((fxo_precise_4410));
            precise float4 fxo_tmp_expr_s286 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
            precise float4 fxo_tmp_precise_s287 = ((-fxo_tmp_expr_s286.xxxx) + fxo_tmp_expr_s286.yyyy);
            uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
            precise float4 fxo_precise_4427 = mad(asfloat(uint4(asuint(fxo_ssa_4410_0).x, asuint(fxo_ssa_4410_0).x, asuint(fxo_ssa_4410_0).x, asuint(fxo_ssa_4410_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y)), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
            uint4 fxo_ssa_4427_0 = asuint((fxo_precise_4427));
            uint4 fxo_tmp_ssa_s291 = ((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r1.w = asuint(fxo_tmp_ssa_s291).w;
            r2.x = asuint(fxo_ssa_4427_0).x;
            r2.y = asuint(fxo_tmp_ssa_s288).y;
        }
        else {
            precise float4 fxo_precise_4424 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_ssa_4424_0 = asuint((fxo_precise_4424));
            precise float4 fxo_tmp_expr_s286 = float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w);
            precise float4 fxo_tmp_precise_s287 = ((-fxo_tmp_expr_s286.xxxx) + fxo_tmp_expr_s286.yyyy);
            uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
            precise float4 fxo_precise_4441 = mad(asfloat(uint4(asuint(fxo_ssa_4424_0).x, asuint(fxo_ssa_4424_0).x, asuint(fxo_ssa_4424_0).x, asuint(fxo_ssa_4424_0).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y, asuint(fxo_tmp_ssa_s288).y)), float4(g_inertiaMultiplier.x, g_inertiaMultiplier.y, g_inertiaMultiplier.z, g_inertiaMultiplier.w).xxxx);
            uint4 fxo_ssa_4441_0 = asuint((fxo_precise_4441));
            uint4 fxo_tmp_ssa_s291 = ((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx);
            r1.w = asuint(fxo_tmp_ssa_s291).w;
            r2.x = asuint(fxo_ssa_4441_0).x;
            r2.y = asuint(fxo_tmp_ssa_s288).y;
        }
    }
    r2.y = (r1.wwww >> ((28u).xxxx & 31u)).y;
    r2.y = (asint((r2.yyyy + (4u).xxxx))).y;
    r2.y = (r1.wwww >> (r2.yyyy & 31u)).y;
    uint4 fxo_expr_125 = (asuint(r1.wwww) ^ asuint(r2.yyyy));
    r1.w = (uint4(fxo_expr_125.w, fxo_expr_125.w, fxo_expr_125.w, fxo_expr_125.w) * asuint((5.638329e-29f).xxxx)).w;
    r2.y = (r1.wwww >> ((22u).xxxx & 31u)).y;
    precise float4 fxo_tmp_precise_s293 = (asfloat(r2.xxxx) * float4(g_inertiaTransform.x, g_inertiaTransform.y, g_inertiaTransform.z, g_inertiaTransform.w).xyzx);
    uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
    precise float4 fxo_tmp_precise_s295 = mad(asfloat(r4.xzwx), asfloat(r0.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s294).x, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).x)));
    uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
    uint4 fxo_expr_126 = (asuint(r1.wwww) ^ asuint(r2.yyyy));
    uint4 fxo_tmp_ssa_s297 = (asuint(r1.wwww) ^ asuint(r2.yyyy));
    r0.w = asuint(((uint4(fxo_expr_126.w, fxo_expr_126.w, fxo_expr_126.w, fxo_expr_126.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r1.w = fxo_tmp_ssa_s297.w;
    r2.xyz = asuint(fxo_tmp_ssa_s296).xyz;
    r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
    r1.w = (asint((r1.wwww + (4u).xxxx))).w;
    r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
    uint4 fxo_expr_127 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = (uint4(fxo_expr_127.w, fxo_expr_127.w, fxo_expr_127.w, fxo_expr_127.w) * asuint((5.638329e-29f).xxxx)).w;
    r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_expr_128 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    uint4 fxo_ssa_35 = (asuint(r0.wwww) ^ asuint(r1.wwww));
    r0.w = fxo_ssa_35.w;
    r1.w = asuint(((uint4(fxo_expr_128.w, fxo_expr_128.w, fxo_expr_128.w, fxo_expr_128.w) * (747796405u).xxxx) + (2891336453u).xxxx)).w;
    r3.w = (r1.wwww >> ((28u).xxxx & 31u)).w;
    r3.w = (asint((r3.wwww + (4u).xxxx))).w;
    r3.w = (r1.wwww >> (r3.wwww & 31u)).w;
    uint4 fxo_tmp_expr_s298 = (asuint(r1.wwww) ^ asuint(r3.wwww));
    r1.w = (uint4(fxo_tmp_expr_s298.w, fxo_tmp_expr_s298.w, fxo_tmp_expr_s298.w, fxo_tmp_expr_s298.w) * asuint((5.638329e-29f).xxxx)).w;
    r3.w = (r1.wwww >> ((22u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s299 = (asuint(r1.wwww) ^ asuint(r3.wwww));
    r1.w = fxo_tmp_ssa_s299.w;
    r3.w = (r1.wwww >> ((9u).xxxx & 31u)).w;
    r3.w = (asint((r3.wwww + (1065353216u).xxxx))).w;
    precise float4 fxo_tmp_precise_s300 = (asfloat(r3.wwww) + (-1.0f).xxxx);
    uint4 fxo_tmp_ssa_s301 = asuint((fxo_tmp_precise_s300));
    r3.w = asuint(fxo_tmp_ssa_s301).w;
    if (asuint((asuint(float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).xxxx)).x) != 0u) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s550 = mad(asfloat(r3.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s551 = asuint((fxo_tmp_precise_s550));
            r4.x = fxo_tmp_ssa_s551.x;
        }
        else {
            precise float4 fxo_tmp_precise_s775 = mad(asfloat(r3.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s776 = asuint((fxo_tmp_precise_s775));
            r4.x = fxo_tmp_ssa_s776.x;
        }
        r4.y = asuint(((0.5f).xxxx)).y;
        r4.z = asuint((float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).zzzz)).z;
        r3.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
    }
    precise float4 fxo_tmp_precise_s302 = (float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).xxxx * float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w).xxxx);
    uint4 fxo_tmp_ssa_s303 = asuint((fxo_tmp_precise_s302));
    precise float4 fxo_tmp_precise_s304 = mad(float4(g_lifetime.x, g_lifetime.y, g_lifetime.z, g_lifetime.w).yyyy, float4(g_lifeTimeModifier.x, g_lifeTimeModifier.y, g_initialSpeedModifier.x, g_initialSpeedModifier.y).yyyy, (-asfloat(uint4(asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x))));
    uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
    precise float4 fxo_tmp_precise_s306 = mad(asfloat(r3.wwww), asfloat(uint4(asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x, asuint(fxo_tmp_ssa_s303).x)));
    uint4 fxo_tmp_ssa_s307 = asuint((fxo_tmp_precise_s306));
    r3.w = asuint(fxo_tmp_ssa_s307).w;
    r4.x = asuint(fxo_tmp_ssa_s303).x;
    r4.y = asuint(fxo_tmp_ssa_s305).y;
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).xxxx)).x) != 0u) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s552 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
            r4.x = fxo_tmp_ssa_s553.x;
        }
        else {
            precise float4 fxo_tmp_precise_s777 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s778 = asuint((fxo_tmp_precise_s777));
            r4.x = fxo_tmp_ssa_s778.x;
        }
        r4.y = asuint(((0.5f).xxxx)).y;
        r4.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).xxxx)).z;
        r4.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s554 = (asfloat(r3.wwww) * asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
            r3.w = fxo_tmp_ssa_s555.w;
        }
        else {
            precise float4 fxo_tmp_precise_s779 = (asfloat(r3.wwww) * asfloat(r4.xxxx));
            uint4 fxo_tmp_ssa_s780 = asuint((fxo_tmp_precise_s779));
            r3.w = fxo_tmp_ssa_s780.w;
        }
    }
    r4.x = asuint(dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx).x;
    r4.y = asuint(asfloat((((0.5f).xxxx < float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).zzzz)) ? 0xffffffffu : 0u)).y;
    if (asuint((r4.yyyy).x) != 0u) {
        r4.y = (((r1.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).y;
        r4.z = (r4.yyyy >> ((28u).xxxx & 31u)).z;
        r4.z = (asint((r4.zzzz + (4u).xxxx))).z;
        r4.z = (r4.yyyy >> (r4.zzzz & 31u)).z;
        r4.y = ((uint4)((asuint(r4.yyyy) ^ asuint(r4.zzzz)))).y;
        r4.y = ((r4.yyyy * asuint((5.638329e-29f).xxxx))).y;
        r4.z = (r4.yyyy >> ((22u).xxxx & 31u)).z;
        r1.w = ((uint4)((asuint(r4.yyyy) ^ asuint(r4.zzzz)))).w;
        r4.y = (r1.wwww >> ((9u).xxxx & 31u)).y;
        r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
        if (AllowTinySpawn == 0) {
            precise float4 fxo_tmp_precise_s556 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s557 = asuint((fxo_tmp_precise_s556));
            r4.y = fxo_tmp_ssa_s557.y;
            precise float4 fxo_tmp_expr_s558 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
            precise float4 fxo_tmp_precise_s559 = ((-fxo_tmp_expr_s558.xxxx) + fxo_tmp_expr_s558.yyyy);
            uint4 fxo_tmp_ssa_s560 = asuint((fxo_tmp_precise_s559));
            r4.z = fxo_tmp_ssa_s560.z;
            precise float4 fxo_tmp_precise_s561 = mad(asfloat(r4.yyyy), asfloat(r4.zzzz), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
            uint4 fxo_tmp_ssa_s562 = asuint((fxo_tmp_precise_s561));
            r4.y = fxo_tmp_ssa_s562.y;
            precise float4 fxo_tmp_precise_s563 = (asfloat(r4.yyyy) * asfloat(r4.yyyy));
            uint4 fxo_tmp_ssa_s564 = asuint((fxo_tmp_precise_s563));
            r4.y = fxo_tmp_ssa_s564.y;
        }
        else {
            precise float4 fxo_tmp_precise_s781 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s782 = asuint((fxo_tmp_precise_s781));
            r4.y = fxo_tmp_ssa_s782.y;
            precise float4 fxo_tmp_expr_s783 = float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w);
            precise float4 fxo_tmp_precise_s784 = ((-fxo_tmp_expr_s783.xxxx) + fxo_tmp_expr_s783.yyyy);
            uint4 fxo_tmp_ssa_s785 = asuint((fxo_tmp_precise_s784));
            r4.z = fxo_tmp_ssa_s785.z;
            precise float4 fxo_tmp_precise_s786 = mad(asfloat(r4.yyyy), asfloat(r4.zzzz), float4(g_survivability.x, g_survivability.y, g_survivability.z, g_survivability.w).xxxx);
            uint4 fxo_tmp_ssa_s787 = asuint((fxo_tmp_precise_s786));
            r4.y = fxo_tmp_ssa_s787.y;
            precise float4 fxo_tmp_precise_s788 = (asfloat(r4.yyyy) * asfloat(r4.yyyy));
            uint4 fxo_tmp_ssa_s789 = asuint((fxo_tmp_precise_s788));
            r4.y = fxo_tmp_ssa_s789.y;
        }
        r4.y = asuint((asfloat(((asfloat(r4.xxxx) < asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
        if (asuint((r4.yyyy).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    uint fxo_atomic_previous_4919;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_4919);
                    r5.x = (fxo_atomic_previous_4919.xxxx).x;
                }
                else {
                    uint fxo_atomic_previous_4933;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_4933);
                    r5.x = (fxo_atomic_previous_4933.xxxx).x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    uint fxo_atomic_previous_4901;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_4901);
                    r5.x = (fxo_atomic_previous_4901.xxxx).x;
                }
                else {
                    uint fxo_atomic_previous_4915;
                    g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_4915);
                    r5.x = (fxo_atomic_previous_4915.xxxx).x;
                }
            }
            g_deadList[asuint(r5.xxxx).x] = asuint(r0.yyyy).x;
            return;
        }
    }
    r0.x = (asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy) << ((5u).xxxx & 31u)).x;
    if (StickToTerrain == true) {
        precise float4 fxo_tmp_precise_s308 = (asfloat(r1.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xxzx);
        uint4 fxo_tmp_ssa_s309 = asuint((fxo_tmp_precise_s308));
        precise float4 fxo_tmp_precise_s310 = mad(asfloat(r1.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).z, asuint(fxo_tmp_ssa_s309).y, asuint(fxo_tmp_ssa_s309).y)));
        uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
        precise float4 fxo_tmp_precise_s312 = mad(asfloat(uint4(r1.z, r1.z, r1.z, r1.z)), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).y, asuint(fxo_tmp_ssa_s311).x, asuint(fxo_tmp_ssa_s311).x)));
        uint4 fxo_tmp_ssa_s313 = asuint((fxo_tmp_precise_s312));
        precise float4 fxo_tmp_precise_s314 = (asfloat(uint4(asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).x, asuint(fxo_tmp_ssa_s313).y, asuint(fxo_tmp_ssa_s313).x)) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xxzx);
        uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
        uint4 fxo_tmp_ssa_s316 = asuint((max(asfloat(uint4(asuint(fxo_tmp_ssa_s315).x, asuint(fxo_tmp_ssa_s315).x, asuint(fxo_tmp_ssa_s315).z, asuint(fxo_tmp_ssa_s315).x)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxyx)));
        uint4 fxo_tmp_ssa_s317 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s316.y, fxo_tmp_ssa_s316.y, fxo_tmp_ssa_s316.z, fxo_tmp_ssa_s316.y)), float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).zzwz)));
        precise float4 fxo_tmp_precise_s318 = (asfloat(uint4(fxo_tmp_ssa_s317.y, fxo_tmp_ssa_s317.y, fxo_tmp_ssa_s317.z, fxo_tmp_ssa_s317.y)) + (-float4(g_atlasDescHM.bound.x, g_atlasDescHM.bound.y, g_atlasDescHM.bound.z, g_atlasDescHM.bound.w).xxyx));
        uint4 fxo_tmp_ssa_s319 = asuint((fxo_tmp_precise_s318));
        precise float4 fxo_tmp_precise_s320 = (asfloat(uint4(asuint(fxo_tmp_ssa_s319).y, asuint(fxo_tmp_ssa_s319).z, asuint(fxo_tmp_ssa_s319).y, asuint(fxo_tmp_ssa_s319).y)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xyxx);
        uint4 fxo_tmp_ssa_s321 = asuint((fxo_tmp_precise_s320));
        uint4 fxo_tmp_ssa_s322 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s321).x, asuint(fxo_tmp_ssa_s321).y, asuint(fxo_tmp_ssa_s321).x, asuint(fxo_tmp_ssa_s321).x)))));
        precise float4 fxo_tmp_precise_s323 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzw);
        uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
        precise float4 fxo_tmp_precise_s325 = (asfloat(uint4(asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).w)) + float4(0.0f, 0.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s326 = asuint((fxo_tmp_precise_s325));
        uint4 fxo_tmp_ssa_s327 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s322.x, fxo_tmp_ssa_s322.y, fxo_tmp_ssa_s322.x, fxo_tmp_ssa_s322.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
        uint4 fxo_tmp_ssa_s328 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s326).z, asuint(fxo_tmp_ssa_s326).w, asuint(fxo_tmp_ssa_s326).z, asuint(fxo_tmp_ssa_s326).z)), asfloat(uint4(fxo_tmp_ssa_s327.x, fxo_tmp_ssa_s327.y, fxo_tmp_ssa_s327.x, fxo_tmp_ssa_s327.x)))));
        precise float4 fxo_tmp_precise_s329 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s319).y, asuint(fxo_tmp_ssa_s319).y, asuint(fxo_tmp_ssa_s319).z, asuint(fxo_tmp_ssa_s319).y)), float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).xxyx, (-asfloat(uint4(fxo_tmp_ssa_s328.x, fxo_tmp_ssa_s328.x, fxo_tmp_ssa_s328.y, fxo_tmp_ssa_s328.x))));
        uint4 fxo_tmp_ssa_s330 = asuint((fxo_tmp_precise_s329));
        precise float4 fxo_tmp_precise_s331 = (asfloat(uint4(fxo_tmp_ssa_s328.x, fxo_tmp_ssa_s328.y, fxo_tmp_ssa_s328.x, fxo_tmp_ssa_s328.x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s332 = asuint((fxo_tmp_precise_s331));
        precise float4 fxo_tmp_precise_s333 = (asfloat(uint4(asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).y, asuint(fxo_tmp_ssa_s332).x, asuint(fxo_tmp_ssa_s332).x)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zwzz);
        uint4 fxo_tmp_ssa_s334 = asuint((fxo_tmp_precise_s333));
        uint4 fxo_tmp_ssa_s335 = asuint((tex2Dlod(atlasIndirectHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s334).x, asuint(fxo_tmp_ssa_s334).y, asuint(fxo_tmp_ssa_s334).x, asuint(fxo_tmp_ssa_s334).x)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
        precise float4 fxo_tmp_precise_s336 = (asfloat(uint4(fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w)) * float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s337 = asuint((fxo_tmp_precise_s336));
        uint4 fxo_tmp_ssa_s338 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s337).x, asuint(fxo_tmp_ssa_s337).x, asuint(fxo_tmp_ssa_s337).x, asuint(fxo_tmp_ssa_s337).x)))));
        precise float4 fxo_tmp_precise_s339 = (asfloat(uint4(fxo_tmp_ssa_s338.y, fxo_tmp_ssa_s338.y, fxo_tmp_ssa_s338.y, fxo_tmp_ssa_s338.y)) / float4(g_atlasDescHM.grid.x, g_atlasDescHM.grid.y, g_atlasDescHM.grid.z, g_atlasDescHM.grid.w).zzzz);
        uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
        precise float4 fxo_tmp_precise_s341 = (asfloat(uint4(fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w, fxo_tmp_ssa_s335.w)) + (-asfloat(uint4(asuint(fxo_tmp_ssa_s340).z, asuint(fxo_tmp_ssa_s340).z, asuint(fxo_tmp_ssa_s340).z, asuint(fxo_tmp_ssa_s340).z))));
        uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
        uint4 fxo_tmp_ssa_s343 = asuint((floor(asfloat(uint4(asuint(fxo_tmp_ssa_s342).w, asuint(fxo_tmp_ssa_s342).w, asuint(fxo_tmp_ssa_s342).w, asuint(fxo_tmp_ssa_s342).w)))));
        precise float4 fxo_tmp_precise_s344 = mad(asfloat(uint4(fxo_tmp_ssa_s343.x, fxo_tmp_ssa_s343.x, fxo_tmp_ssa_s343.x, fxo_tmp_ssa_s338.y)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww);
        uint4 fxo_tmp_ssa_s345 = asuint((fxo_tmp_precise_s344));
        precise float4 fxo_tmp_precise_s346 = (asfloat(uint4(fxo_tmp_ssa_s343.x, fxo_tmp_ssa_s338.y, asuint(fxo_tmp_ssa_s345).z, asuint(fxo_tmp_ssa_s345).w)) + float4(1.0f, 1.0f, 0.5f, 0.5f));
        precise float4 fxo_tmp_precise_s347 = (fxo_tmp_precise_s346.zzzw * float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xxxy);
        uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
        precise float4 fxo_tmp_precise_s349 = mad(asfloat(uint4(asuint(fxo_tmp_precise_s346).x, asuint(fxo_tmp_precise_s346).y, asuint(fxo_tmp_precise_s346).x, asuint(fxo_tmp_precise_s346).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).zzzz, (-float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).wwww));
        uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
        precise float4 fxo_tmp_precise_s351 = (asfloat(uint4(asuint(fxo_tmp_ssa_s350).x, asuint(fxo_tmp_ssa_s350).y, asuint(fxo_tmp_ssa_s350).x, asuint(fxo_tmp_ssa_s350).x)) + float4(-0.5f, -0.5f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
        precise float4 fxo_tmp_precise_s353 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s352).x, asuint(fxo_tmp_ssa_s352).y, asuint(fxo_tmp_ssa_s352).x, asuint(fxo_tmp_ssa_s352).x)), float4(g_atlasDescHM.tex.x, g_atlasDescHM.tex.y, g_atlasDescHM.tex.z, g_atlasDescHM.tex.w).xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).w, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z))));
        uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
        precise float4 fxo_tmp_precise_s355 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s330).y, asuint(fxo_tmp_ssa_s330).y, asuint(fxo_tmp_ssa_s330).z, asuint(fxo_tmp_ssa_s330).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s354).x, asuint(fxo_tmp_ssa_s354).x, asuint(fxo_tmp_ssa_s354).y, asuint(fxo_tmp_ssa_s354).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).z, asuint(fxo_tmp_ssa_s348).w, asuint(fxo_tmp_ssa_s348).z)));
        uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
        uint4 fxo_tmp_ssa_s357 = asuint((tex2Dlod(atlasTilesHMSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s356).y, asuint(fxo_tmp_ssa_s356).z, asuint(fxo_tmp_ssa_s356).y, asuint(fxo_tmp_ssa_s356).y)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
        precise float4 fxo_tmp_precise_s358 = (asfloat(uint4(fxo_tmp_ssa_s357.y, fxo_tmp_ssa_s357.y, fxo_tmp_ssa_s357.y, fxo_tmp_ssa_s357.y)) + float4(g_sensorSpawnChance, g_velocityDistributionCurve, g_lifetimeDistributionCurve, g_terrainOffset).wwww);
        uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
        r1.x = asuint(fxo_tmp_ssa_s315).x;
        r1.y = asuint(fxo_tmp_ssa_s359).y;
        r1.z = asuint(fxo_tmp_ssa_s315).z;
        r4.y = fxo_tmp_ssa_s357.y;
        r4.z = asuint(fxo_tmp_ssa_s356).z;
        r4.w = asuint(fxo_tmp_ssa_s342).w;
        r5.xy = asuint(fxo_tmp_ssa_s354).xy;
        r5.zw = asuint(fxo_tmp_ssa_s348).zw;
    }
    else {
        precise float4 fxo_tmp_precise_s864 = (asfloat(r1.yyyy) * float4(g_emitterModel[1][0], g_emitterModel[1][1], g_emitterModel[1][2], g_emitterModel[1][3]).xxyz);
        uint4 fxo_tmp_ssa_s865 = asuint((fxo_tmp_precise_s864));
        precise float4 fxo_tmp_precise_s866 = mad(asfloat(r1.xxxx), float4(g_emitterModel[0][0], g_emitterModel[0][1], g_emitterModel[0][2], g_emitterModel[0][3]).xxyz, asfloat(uint4(asuint(fxo_tmp_ssa_s865).y, asuint(fxo_tmp_ssa_s865).y, asuint(fxo_tmp_ssa_s865).z, asuint(fxo_tmp_ssa_s865).w)));
        uint4 fxo_tmp_ssa_s867 = asuint((fxo_tmp_precise_s866));
        precise float4 fxo_tmp_precise_s868 = mad(asfloat(r1.zzzz), float4(g_emitterModel[2][0], g_emitterModel[2][1], g_emitterModel[2][2], g_emitterModel[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s867).y, asuint(fxo_tmp_ssa_s867).z, asuint(fxo_tmp_ssa_s867).w, asuint(fxo_tmp_ssa_s867).y)));
        uint4 fxo_tmp_ssa_s869 = asuint((fxo_tmp_precise_s868));
        precise float4 fxo_tmp_precise_s870 = (asfloat(uint4(asuint(fxo_tmp_ssa_s869).x, asuint(fxo_tmp_ssa_s869).y, asuint(fxo_tmp_ssa_s869).z, asuint(fxo_tmp_ssa_s869).x)) + float4(g_emitterModel[3][0], g_emitterModel[3][1], g_emitterModel[3][2], g_emitterModel[3][3]).xyzx);
        uint4 fxo_tmp_ssa_s871 = asuint((fxo_tmp_precise_s870));
        r1.xyz = asuint(fxo_tmp_ssa_s871).xyz;
        r4.yzw = asuint(fxo_tmp_ssa_s867).yzw;
    }
    r4.y = (r0.wwww >> ((9u).xxxx & 31u)).y;
    r4.y = (asint((r4.yyyy + (1065353216u).xxxx))).y;
    if (StickToTerrain == true) {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_5242 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_5242_0 = asuint((fxo_precise_5242));
            precise float4 fxo_precise_5249 = (asfloat(uint4(asuint(fxo_ssa_5242_0).y, asuint(fxo_ssa_5242_0).y, asuint(fxo_ssa_5242_0).y, asuint(fxo_ssa_5242_0).y)) * float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w).xxyz);
            uint4 fxo_ssa_5249_0 = asuint((fxo_precise_5249));
            uint4 fxo_ssa_5257_0 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(uint4(asuint(fxo_ssa_5249_0).y, asuint(fxo_ssa_5249_0).y, asuint(fxo_ssa_5249_0).z, asuint(fxo_ssa_5249_0).w)) : float4(0.0f, 0.0f, 0.0f, 0.0f)));
            precise float4 fxo_precise_5270 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_5257_0.y, fxo_ssa_5257_0.z, fxo_ssa_5257_0.w, fxo_ssa_5257_0.y)));
            uint4 fxo_ssa_5270_0 = asuint((fxo_precise_5270));
            uint4 fxo_tmp_ssa_s365 = asuint((min(asfloat(r3.wwww), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s366 = (asfloat(uint4(fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w)) * (40.95f).xxxx);
            uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
            uint4 fxo_tmp_ssa_s368 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w))))));
            uint4 fxo_tmp_ssa_s369 = asuint((float4(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w))));
            precise float4 fxo_tmp_precise_s370 = (asfloat(uint4(fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y)) * (0.024420027f).xxxx);
            uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));
            uint4 fxo_tmp_ssa_s372 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y)), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s373 = (asfloat(uint4(fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y)) * (10485.75f).xxxx);
            uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
            uint4 fxo_tmp_ssa_s375 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y))))));
            uint4 fxo_tmp_ssa_s376 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y)) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w)) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u)))));
            uint fxo_atomic_previous_5338;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5338);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5338.xxxx).x, (fxo_atomic_previous_5338.xxxx).x, (fxo_atomic_previous_5338.xxxx).x, (fxo_atomic_previous_5338.xxxx).x)).x] = asuint(r0.yyyy).x;
            uint4 fxo_tmp_ssa_s377 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 0u, asuint(uint4(asuint(fxo_ssa_5270_0).x, asuint(fxo_ssa_5270_0).y, asuint(fxo_ssa_5270_0).z, asuint(fxo_ssa_5270_0).x)).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 4u, asuint(uint4(asuint(fxo_ssa_5270_0).x, asuint(fxo_ssa_5270_0).y, asuint(fxo_ssa_5270_0).z, asuint(fxo_ssa_5270_0).x)).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 8u, asuint(uint4(asuint(fxo_ssa_5270_0).x, asuint(fxo_ssa_5270_0).y, asuint(fxo_ssa_5270_0).z, asuint(fxo_ssa_5270_0).x)).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 0u, asuint(r2.xyzx).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 4u, asuint(r2.xyzx).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 8u, asuint(r2.xyzx).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w)).x + 0u, asuint(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w)).x);
            r1.xyz = asuint(fxo_ssa_5270_0).xyz;
            r3.w = fxo_tmp_ssa_s376.w;
            r4.yzw = fxo_tmp_ssa_s377.yzw;
            r5.x = (fxo_atomic_previous_5338.xxxx).x;
        }
        else {
            precise float4 fxo_precise_5256 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_5256_0 = asuint((fxo_precise_5256));
            precise float4 fxo_precise_5263 = (asfloat(uint4(asuint(fxo_ssa_5256_0).y, asuint(fxo_ssa_5256_0).y, asuint(fxo_ssa_5256_0).y, asuint(fxo_ssa_5256_0).y)) * float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w).xxyz);
            uint4 fxo_ssa_5263_0 = asuint((fxo_precise_5263));
            uint4 fxo_ssa_5271_0 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(uint4(asuint(fxo_ssa_5263_0).y, asuint(fxo_ssa_5263_0).y, asuint(fxo_ssa_5263_0).z, asuint(fxo_ssa_5263_0).w)) : float4(0.0f, 0.0f, 0.0f, 0.0f)));
            precise float4 fxo_precise_5284 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_5271_0.y, fxo_ssa_5271_0.z, fxo_ssa_5271_0.w, fxo_ssa_5271_0.y)));
            uint4 fxo_ssa_5284_0 = asuint((fxo_precise_5284));
            uint4 fxo_tmp_ssa_s365 = asuint((min(asfloat(r3.wwww), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s366 = (asfloat(uint4(fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w)) * (40.95f).xxxx);
            uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
            uint4 fxo_tmp_ssa_s368 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w))))));
            uint4 fxo_tmp_ssa_s369 = asuint((float4(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w))));
            precise float4 fxo_tmp_precise_s370 = (asfloat(uint4(fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y)) * (0.024420027f).xxxx);
            uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));
            uint4 fxo_tmp_ssa_s372 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y)), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s373 = (asfloat(uint4(fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y)) * (10485.75f).xxxx);
            uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
            uint4 fxo_tmp_ssa_s375 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y))))));
            uint4 fxo_tmp_ssa_s376 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y)) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w)) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u)))));
            uint fxo_atomic_previous_5352;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5352);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5352.xxxx).x, (fxo_atomic_previous_5352.xxxx).x, (fxo_atomic_previous_5352.xxxx).x, (fxo_atomic_previous_5352.xxxx).x)).x] = asuint(r0.yyyy).x;
            uint4 fxo_tmp_ssa_s377 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 0u, asuint(uint4(asuint(fxo_ssa_5284_0).x, asuint(fxo_ssa_5284_0).y, asuint(fxo_ssa_5284_0).z, asuint(fxo_ssa_5284_0).x)).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 4u, asuint(uint4(asuint(fxo_ssa_5284_0).x, asuint(fxo_ssa_5284_0).y, asuint(fxo_ssa_5284_0).z, asuint(fxo_ssa_5284_0).x)).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 8u, asuint(uint4(asuint(fxo_ssa_5284_0).x, asuint(fxo_ssa_5284_0).y, asuint(fxo_ssa_5284_0).z, asuint(fxo_ssa_5284_0).x)).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 0u, asuint(r2.xyzx).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 4u, asuint(r2.xyzx).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 8u, asuint(r2.xyzx).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w)).x + 0u, asuint(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w)).x);
            r1.xyz = asuint(fxo_ssa_5284_0).xyz;
            r3.w = fxo_tmp_ssa_s376.w;
            r4.yzw = fxo_tmp_ssa_s377.yzw;
            r5.x = (fxo_atomic_previous_5352.xxxx).x;
        }
    }
    else {
        if (AllowTinySpawn == 0) {
            precise float4 fxo_precise_4980 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_4980_0 = asuint((fxo_precise_4980));
            precise float4 fxo_precise_4987 = (asfloat(uint4(asuint(fxo_ssa_4980_0).y, asuint(fxo_ssa_4980_0).y, asuint(fxo_ssa_4980_0).y, asuint(fxo_ssa_4980_0).y)) * float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w).xxyz);
            uint4 fxo_ssa_4987_0 = asuint((fxo_precise_4987));
            uint4 fxo_ssa_4995_0 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(uint4(asuint(fxo_ssa_4987_0).y, asuint(fxo_ssa_4987_0).y, asuint(fxo_ssa_4987_0).z, asuint(fxo_ssa_4987_0).w)) : float4(0.0f, 0.0f, 0.0f, 0.0f)));
            precise float4 fxo_precise_5008 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_4995_0.y, fxo_ssa_4995_0.z, fxo_ssa_4995_0.w, fxo_ssa_4995_0.y)));
            uint4 fxo_ssa_5008_0 = asuint((fxo_precise_5008));
            uint4 fxo_tmp_ssa_s365 = asuint((min(asfloat(r3.wwww), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s366 = (asfloat(uint4(fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w)) * (40.95f).xxxx);
            uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
            uint4 fxo_tmp_ssa_s368 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w))))));
            uint4 fxo_tmp_ssa_s369 = asuint((float4(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w))));
            precise float4 fxo_tmp_precise_s370 = (asfloat(uint4(fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y)) * (0.024420027f).xxxx);
            uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));
            uint4 fxo_tmp_ssa_s372 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y)), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s373 = (asfloat(uint4(fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y)) * (10485.75f).xxxx);
            uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
            uint4 fxo_tmp_ssa_s375 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y))))));
            uint4 fxo_tmp_ssa_s376 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y)) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w)) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u)))));
            uint fxo_atomic_previous_5076;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5076);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5076.xxxx).x, (fxo_atomic_previous_5076.xxxx).x, (fxo_atomic_previous_5076.xxxx).x, (fxo_atomic_previous_5076.xxxx).x)).x] = asuint(r0.yyyy).x;
            uint4 fxo_tmp_ssa_s377 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 0u, asuint(uint4(asuint(fxo_ssa_5008_0).x, asuint(fxo_ssa_5008_0).y, asuint(fxo_ssa_5008_0).z, asuint(fxo_ssa_5008_0).x)).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 4u, asuint(uint4(asuint(fxo_ssa_5008_0).x, asuint(fxo_ssa_5008_0).y, asuint(fxo_ssa_5008_0).z, asuint(fxo_ssa_5008_0).x)).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 8u, asuint(uint4(asuint(fxo_ssa_5008_0).x, asuint(fxo_ssa_5008_0).y, asuint(fxo_ssa_5008_0).z, asuint(fxo_ssa_5008_0).x)).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 0u, asuint(r2.xyzx).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 4u, asuint(r2.xyzx).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 8u, asuint(r2.xyzx).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w)).x + 0u, asuint(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w)).x);
            r1.xyz = asuint(fxo_ssa_5008_0).xyz;
            r3.w = fxo_tmp_ssa_s376.w;
            r4.yzw = fxo_tmp_ssa_s377.yzw;
            r5.x = (fxo_atomic_previous_5076.xxxx).x;
        }
        else {
            precise float4 fxo_precise_4994 = (asfloat(r4.yyyy) + (-1.0f).xxxx);
            uint4 fxo_ssa_4994_0 = asuint((fxo_precise_4994));
            precise float4 fxo_precise_5001 = (asfloat(uint4(asuint(fxo_ssa_4994_0).y, asuint(fxo_ssa_4994_0).y, asuint(fxo_ssa_4994_0).y, asuint(fxo_ssa_4994_0).y)) * float4(g_emitterDeltaPosition.x, g_emitterDeltaPosition.y, g_emitterDeltaPosition.z, g_emitterDeltaPosition.w).xxyz);
            uint4 fxo_ssa_5001_0 = asuint((fxo_precise_5001));
            uint4 fxo_ssa_5009_0 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).xxxx) != 0u ? asfloat(uint4(asuint(fxo_ssa_5001_0).y, asuint(fxo_ssa_5001_0).y, asuint(fxo_ssa_5001_0).z, asuint(fxo_ssa_5001_0).w)) : float4(0.0f, 0.0f, 0.0f, 0.0f)));
            precise float4 fxo_precise_5022 = (asfloat(r1.xyzx) + asfloat(uint4(fxo_ssa_5009_0.y, fxo_ssa_5009_0.z, fxo_ssa_5009_0.w, fxo_ssa_5009_0.y)));
            uint4 fxo_ssa_5022_0 = asuint((fxo_precise_5022));
            uint4 fxo_tmp_ssa_s365 = asuint((min(asfloat(r3.wwww), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s366 = (asfloat(uint4(fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w, fxo_tmp_ssa_s365.w)) * (40.95f).xxxx);
            uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
            uint4 fxo_tmp_ssa_s368 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w, asuint(fxo_tmp_ssa_s367).w))))));
            uint4 fxo_tmp_ssa_s369 = asuint((float4(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w))));
            precise float4 fxo_tmp_precise_s370 = (asfloat(uint4(fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y, fxo_tmp_ssa_s369.y)) * (0.024420027f).xxxx);
            uint4 fxo_tmp_ssa_s371 = asuint((fxo_tmp_precise_s370));
            uint4 fxo_tmp_ssa_s372 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y, asuint(fxo_tmp_ssa_s371).y)), (100.0f).xxxx)));
            precise float4 fxo_tmp_precise_s373 = (asfloat(uint4(fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y, fxo_tmp_ssa_s372.y)) * (10485.75f).xxxx);
            uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
            uint4 fxo_tmp_ssa_s375 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y, asuint(fxo_tmp_ssa_s374).y))))));
            uint4 fxo_tmp_ssa_s376 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y, fxo_tmp_ssa_s375.y)) & ~(((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w, fxo_tmp_ssa_s368.w)) << (asuint((20u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((12u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((12u).xxxx), 32u) != 0u))) << (asuint((20u).xxxx) & 31u)))));
            uint fxo_atomic_previous_5090;
            g_counters.InterlockedAdd(asuint(r0.xxxx).x, asuint((1u).xxxx).x, fxo_atomic_previous_5090);
            g_aliveList[asuint(uint4((fxo_atomic_previous_5090.xxxx).x, (fxo_atomic_previous_5090.xxxx).x, (fxo_atomic_previous_5090.xxxx).x, (fxo_atomic_previous_5090.xxxx).x)).x] = asuint(r0.yyyy).x;
            uint4 fxo_tmp_ssa_s377 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxzy)));
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 0u, asuint(uint4(asuint(fxo_ssa_5022_0).x, asuint(fxo_ssa_5022_0).y, asuint(fxo_ssa_5022_0).z, asuint(fxo_ssa_5022_0).x)).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 4u, asuint(uint4(asuint(fxo_ssa_5022_0).x, asuint(fxo_ssa_5022_0).y, asuint(fxo_ssa_5022_0).z, asuint(fxo_ssa_5022_0).x)).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y, fxo_tmp_ssa_s377.y)).x + 8u, asuint(uint4(asuint(fxo_ssa_5022_0).x, asuint(fxo_ssa_5022_0).y, asuint(fxo_ssa_5022_0).z, asuint(fxo_ssa_5022_0).x)).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 0u, asuint(r2.xyzx).x);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 4u, asuint(r2.xyzx).y);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z, fxo_tmp_ssa_s377.z)).x + 8u, asuint(r2.xyzx).z);
            g_particles.Store(asuint(uint4(fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w, fxo_tmp_ssa_s377.w)).x + 0u, asuint(uint4(fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w, fxo_tmp_ssa_s376.w)).x);
            r1.xyz = asuint(fxo_ssa_5022_0).xyz;
            r3.w = fxo_tmp_ssa_s376.w;
            r4.yzw = fxo_tmp_ssa_s377.yzw;
            r5.x = (fxo_atomic_previous_5090.xxxx).x;
        }
    }
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).yyyy)).x) != 0u) {
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s565 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s566 = asuint((fxo_tmp_precise_s565));
                r5.x = fxo_tmp_ssa_s566.x;
            }
            else {
                precise float4 fxo_tmp_precise_s790 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s791 = asuint((fxo_tmp_precise_s790));
                r5.x = fxo_tmp_ssa_s791.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s872 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s873 = asuint((fxo_tmp_precise_s872));
                r5.x = fxo_tmp_ssa_s873.x;
            }
            else {
                precise float4 fxo_tmp_precise_s915 = mad(float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz, (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s916 = asuint((fxo_tmp_precise_s915));
                r5.x = fxo_tmp_ssa_s916.x;
            }
        }
        r5.y = asuint(((0.5f).xxxx)).y;
        r5.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).yyyy)).z;
        r0.x = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).x;
    }
    else {
        r0.x = asuint(((1.0f).xxxx)).x;
    }
    uint4 fxo_tmp_ssa_s378 = ((uint4)((asuint(asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).wwww)) | asuint(asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).zzzz)))));
    uint4 fxo_tmp_ssa_s379 = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).zzzz) != 0u ? asfloat(r2.wwww) : asfloat(r0.wwww)));
    uint4 fxo_tmp_ssa_s380 = asuint(((0.5f).xxxx));
    uint4 fxo_tmp_ssa_s381 = asuint((float4(asfloat((g_useLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmissionFieldsCurve) ? 0xffffffffu : 0u), asfloat((g_asymmetryEnabled) ? 0xffffffffu : 0u), 0.0f).yyyy));
    r0.w = fxo_tmp_ssa_s379.w;
    r2.w = fxo_tmp_ssa_s381.w;
    r3.w = asuint(asfloat(((asint(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) != asint((0u).xxxx))) ? 0xffffffffu : 0u)).w;
    r5.y = fxo_tmp_ssa_s380.y;
    r6.x = r1.wwww.x;
    uint4 fxo_tmp_ssa_s382 = asuint(((0.0f).xxxx));
    r4.y = fxo_tmp_ssa_s382.y;
    while (true) {
        r4.z = asuint((asfloat(((asuint(r4.yyyy) >= asuint(asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).xxxx)))) ? 0xffffffffu : 0u))).z;
        if (asuint((r4.zzzz).x) != 0u) {
            break;
        }
        r4.z = asuint((asfloat(uint4(fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].wwww)))).z;
        r4.w = asuint((asfloat(((asint(r4.zzzz) == asint(asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)))) ? 0xffffffffu : 0u))).w;
        r5.w = ((r3.wwww & r4.wwww)).w;
        r5.w = asuint((asuint(asfloat(r5.wwww)) != 0u ? asfloat(r0.wwww) : asfloat(r6.xxxx))).w;
        r5.w = (((r5.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
        r6.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
        r6.w = (asint((r6.wwww + (4u).xxxx))).w;
        r6.w = (r5.wwww >> (r6.wwww & 31u)).w;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
        r5.w = ((r5.wwww * asuint((5.638329e-29f).xxxx))).w;
        r6.w = (r5.wwww >> ((22u).xxxx & 31u)).w;
        r5.w = ((uint4)((asuint(r5.wwww) ^ asuint(r6.wwww)))).w;
        r5.w = (r5.wwww >> ((9u).xxxx & 31u)).w;
        r5.w = (asint((r5.wwww + (1065353216u).xxxx))).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s567 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s568 = asuint((fxo_tmp_precise_s567));
                r5.w = fxo_tmp_ssa_s568.w;
            }
            else {
                precise float4 fxo_tmp_precise_s792 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s793 = asuint((fxo_tmp_precise_s792));
                r5.w = fxo_tmp_ssa_s793.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s874 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s875 = asuint((fxo_tmp_precise_s874));
                r5.w = fxo_tmp_ssa_s875.w;
            }
            else {
                precise float4 fxo_tmp_precise_s917 = (asfloat(r5.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s918 = asuint((fxo_tmp_precise_s917));
                r5.w = fxo_tmp_ssa_s918.w;
            }
        }
        if (asuint((r2.wwww).x) != 0u) {
            if (StickToTerrain == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s575 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s576 = asuint((fxo_tmp_precise_s575));
                    r5.x = fxo_tmp_ssa_s576.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s800 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s801 = asuint((fxo_tmp_precise_s800));
                    r5.x = fxo_tmp_ssa_s801.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s882 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s883 = asuint((fxo_tmp_precise_s882));
                    r5.x = fxo_tmp_ssa_s883.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s925 = mad(asfloat(r5.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                    uint4 fxo_tmp_ssa_s926 = asuint((fxo_tmp_precise_s925));
                    r5.x = fxo_tmp_ssa_s926.x;
                }
            }
            r5.z = asuint((fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].zzzz)).z;
            r5.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
        }
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s569 = ((-fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].yyyy);
                uint4 fxo_tmp_ssa_s570 = asuint((fxo_tmp_precise_s569));
                r5.x = fxo_tmp_ssa_s570.x;
                precise float4 fxo_tmp_precise_s571 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx);
                uint4 fxo_tmp_ssa_s572 = asuint((fxo_tmp_precise_s571));
                r5.x = fxo_tmp_ssa_s572.x;
            }
            else {
                precise float4 fxo_tmp_precise_s794 = ((-fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].yyyy);
                uint4 fxo_tmp_ssa_s795 = asuint((fxo_tmp_precise_s794));
                r5.x = fxo_tmp_ssa_s795.x;
                precise float4 fxo_tmp_precise_s796 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx);
                uint4 fxo_tmp_ssa_s797 = asuint((fxo_tmp_precise_s796));
                r5.x = fxo_tmp_ssa_s797.x;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s876 = ((-fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].yyyy);
                uint4 fxo_tmp_ssa_s877 = asuint((fxo_tmp_precise_s876));
                r5.x = fxo_tmp_ssa_s877.x;
                precise float4 fxo_tmp_precise_s878 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx);
                uint4 fxo_tmp_ssa_s879 = asuint((fxo_tmp_precise_s878));
                r5.x = fxo_tmp_ssa_s879.x;
            }
            else {
                precise float4 fxo_tmp_precise_s919 = ((-fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx) + fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].yyyy);
                uint4 fxo_tmp_ssa_s920 = asuint((fxo_tmp_precise_s919));
                r5.x = fxo_tmp_ssa_s920.x;
                precise float4 fxo_tmp_precise_s921 = mad(asfloat(r5.wwww), asfloat(r5.xxxx), fxo_cb_0[(21 + asuint((asfloat(r4.yyyy)).x))].xxxx);
                uint4 fxo_tmp_ssa_s922 = asuint((fxo_tmp_precise_s921));
                r5.x = fxo_tmp_ssa_s922.x;
            }
        }
        r4.w = asuint((asuint(asfloat(r4.wwww)) != 0u ? asfloat(r0.xxxx) : (1.0f).xxxx)).w;
        if (StickToTerrain == true) {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s573 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s574 = asuint((fxo_tmp_precise_s573));
                r4.w = fxo_tmp_ssa_s574.w;
            }
            else {
                precise float4 fxo_tmp_precise_s798 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s799 = asuint((fxo_tmp_precise_s798));
                r4.w = fxo_tmp_ssa_s799.w;
            }
        }
        else {
            if (AllowTinySpawn == 0) {
                precise float4 fxo_tmp_precise_s880 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s881 = asuint((fxo_tmp_precise_s880));
                r4.w = fxo_tmp_ssa_s881.w;
            }
            else {
                precise float4 fxo_tmp_precise_s923 = (asfloat(r4.wwww) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s924 = asuint((fxo_tmp_precise_s923));
                r4.w = fxo_tmp_ssa_s924.w;
            }
        }
        r4.z = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + r4.zzzz)).z;
        g_particles.Store(asuint(r4.zzzz).x + 0u, asuint(r4.wwww).x);
        r4.z = (((r6.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).z;
        r4.w = (r4.zzzz >> ((28u).xxxx & 31u)).w;
        r4.w = (asint((r4.wwww + (4u).xxxx))).w;
        r4.w = (r4.zzzz >> (r4.wwww & 31u)).w;
        r4.z = ((uint4)((asuint(r4.zzzz) ^ asuint(r4.wwww)))).z;
        r4.z = ((r4.zzzz * asuint((5.638329e-29f).xxxx))).z;
        r4.w = (r4.zzzz >> ((22u).xxxx & 31u)).w;
        r6.x = ((uint4)((asuint(r4.zzzz) ^ asuint(r4.wwww)))).x;
        r4.y = (asint((r4.yyyy + (1u).xxxx))).y;
    }
    if (LocalSpaceParticles == true) {
        uint4 fxo_tmp_ssa_s383 = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).yyyy)));
        g_particles.Store(asuint(uint4(fxo_tmp_ssa_s383.x, fxo_tmp_ssa_s383.x, fxo_tmp_ssa_s383.x, fxo_tmp_ssa_s383.x)).x + 0u, asuint(asuint(float4(asfloat(g_emitterId), 0.0f, 0.0f, 0.0f).xxxx)).x);
        r0.x = fxo_tmp_ssa_s383.x;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        r6.yz = (asint((r6.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
        r5.xyzw = (((r6.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
        r6.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
        r6.y = (((r5.zzzz * r6.xxxx) + r5.yyyy)).y;
        r6.z = (((r6.xxxx * r6.yyyy) + r5.zzzz)).z;
        r4.yzw = (r6.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
        r4.yzw = ((uint4)((asuint(r4.yyzw) ^ asuint(r6.xxyz)))).yzw;
        r5.x = (((r4.zzzz * r4.wwww) + r4.yyyy)).x;
        r5.y = (((r4.wwww * r5.xxxx) + r4.zzzz)).y;
        r5.z = (((r5.xxxx * r5.yyyy) + r4.wwww)).z;
        r4.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
        r4.yzw = (asint((r4.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s577 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s578 = asuint((fxo_tmp_precise_s577));
                    r4.yzw = fxo_tmp_ssa_s578.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s802 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s803 = asuint((fxo_tmp_precise_s802));
                    r4.yzw = fxo_tmp_ssa_s803.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s833 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s834 = asuint((fxo_tmp_precise_s833));
                    r4.yzw = fxo_tmp_ssa_s834.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s577 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s578 = asuint((fxo_tmp_precise_s577));
                    r4.yzw = fxo_tmp_ssa_s578.yzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s884 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s885 = asuint((fxo_tmp_precise_s884));
                    r4.yzw = fxo_tmp_ssa_s885.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s927 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s928 = asuint((fxo_tmp_precise_s927));
                    r4.yzw = fxo_tmp_ssa_s928.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s958 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s959 = asuint((fxo_tmp_precise_s958));
                    r4.yzw = fxo_tmp_ssa_s959.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s884 = (asfloat(r4.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                    uint4 fxo_tmp_ssa_s885 = asuint((fxo_tmp_precise_s884));
                    r4.yzw = fxo_tmp_ssa_s885.yzw;
                }
            }
        }
        r4.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r4.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
        r0.x = asuint((dot(asfloat(r4.yzwy).xyz, asfloat(r4.yzwy).xyz).xxxx)).x;
        r0.w = asuint((asfloat(((asfloat(r0.xxxx) < (1e-07f).xxxx)) ? 0xffffffffu : 0u))).w;
        r0.x = asuint((rsqrt(asfloat(r0.xxxx)))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s579 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s580 = asuint((fxo_tmp_precise_s579));
                    r4.yzw = fxo_tmp_ssa_s580.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s804 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s805 = asuint((fxo_tmp_precise_s804));
                    r4.yzw = fxo_tmp_ssa_s805.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s835 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s836 = asuint((fxo_tmp_precise_s835));
                    r4.yzw = fxo_tmp_ssa_s836.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s579 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s580 = asuint((fxo_tmp_precise_s579));
                    r4.yzw = fxo_tmp_ssa_s580.yzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s886 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s887 = asuint((fxo_tmp_precise_s886));
                    r4.yzw = fxo_tmp_ssa_s887.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s929 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s930 = asuint((fxo_tmp_precise_s929));
                    r4.yzw = fxo_tmp_ssa_s930.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s960 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s961 = asuint((fxo_tmp_precise_s960));
                    r4.yzw = fxo_tmp_ssa_s961.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s886 = (asfloat(r0.xxxx) * asfloat(r4.yyzw));
                    uint4 fxo_tmp_ssa_s887 = asuint((fxo_tmp_precise_s886));
                    r4.yzw = fxo_tmp_ssa_s887.yzw;
                }
            }
        }
        r0.x = (r5.wwww >> ((28u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (4u).xxxx))).x;
        r0.x = (r5.wwww >> (r0.xxxx & 31u)).x;
        r0.x = ((uint4)((asuint(r5.wwww) ^ asuint(r0.xxxx)))).x;
        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
        r1.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.wwww)))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s581 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s582 = asuint((fxo_tmp_precise_s581));
                    r5.xy = fxo_tmp_ssa_s582.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s806 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s807 = asuint((fxo_tmp_precise_s806));
                    r5.xy = fxo_tmp_ssa_s807.xy;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s837 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s838 = asuint((fxo_tmp_precise_s837));
                    r5.xy = fxo_tmp_ssa_s838.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s581 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s582 = asuint((fxo_tmp_precise_s581));
                    r5.xy = fxo_tmp_ssa_s582.xy;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s888 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s889 = asuint((fxo_tmp_precise_s888));
                    r5.xy = fxo_tmp_ssa_s889.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s931 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s932 = asuint((fxo_tmp_precise_s931));
                    r5.xy = fxo_tmp_ssa_s932.xy;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s962 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s963 = asuint((fxo_tmp_precise_s962));
                    r5.xy = fxo_tmp_ssa_s963.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s888 = (float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xyxx * float4(0.017453292f, 0.017453292f, 0.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s889 = asuint((fxo_tmp_precise_s888));
                    r5.xy = fxo_tmp_ssa_s889.xy;
                }
            }
        }
        r1.w = asuint((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).wwww) != 0u ? float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww : asfloat(r5.xxxx))).w;
        r2.w = asuint((asuint(float4(asfloat(g_behaviourFieldsCount), asfloat(g_particleEmitterSeed), asfloat(g_spawnLimit), asfloat(g_overrideRotation)).wwww) != 0u ? float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww : asfloat(r5.yyyy))).w;
        r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
        r3.w = (r0.xxxx >> ((28u).xxxx & 31u)).w;
        r3.w = (asint((r3.wwww + (4u).xxxx))).w;
        r3.w = (r0.xxxx >> (r3.wwww & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.wwww)))).x;
        r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
        r3.w = (r0.xxxx >> ((22u).xxxx & 31u)).w;
        r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r3.wwww)))).x;
        r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
        r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s583 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s584 = asuint((fxo_tmp_precise_s583));
                    r0.x = fxo_tmp_ssa_s584.x;
                    precise float4 fxo_tmp_precise_s585 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s586 = asuint((fxo_tmp_precise_s585));
                    r3.w = fxo_tmp_ssa_s586.w;
                    precise float4 fxo_tmp_precise_s587 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s588 = asuint((fxo_tmp_precise_s587));
                    r3.w = fxo_tmp_ssa_s588.w;
                    precise float4 fxo_tmp_precise_s589 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s590 = asuint((fxo_tmp_precise_s589));
                    r2.w = fxo_tmp_ssa_s590.w;
                    precise float4 fxo_tmp_precise_s591 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s592 = asuint((fxo_tmp_precise_s591));
                    r0.x = fxo_tmp_ssa_s592.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s808 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s809 = asuint((fxo_tmp_precise_s808));
                    r0.x = fxo_tmp_ssa_s809.x;
                    precise float4 fxo_tmp_precise_s810 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s811 = asuint((fxo_tmp_precise_s810));
                    r3.w = fxo_tmp_ssa_s811.w;
                    precise float4 fxo_tmp_precise_s812 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s813 = asuint((fxo_tmp_precise_s812));
                    r3.w = fxo_tmp_ssa_s813.w;
                    precise float4 fxo_tmp_precise_s814 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s815 = asuint((fxo_tmp_precise_s814));
                    r2.w = fxo_tmp_ssa_s815.w;
                    precise float4 fxo_tmp_precise_s816 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s817 = asuint((fxo_tmp_precise_s816));
                    r0.x = fxo_tmp_ssa_s817.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s839 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s840 = asuint((fxo_tmp_precise_s839));
                    r0.x = fxo_tmp_ssa_s840.x;
                    precise float4 fxo_tmp_precise_s841 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
                    r3.w = fxo_tmp_ssa_s842.w;
                    precise float4 fxo_tmp_precise_s843 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s844 = asuint((fxo_tmp_precise_s843));
                    r3.w = fxo_tmp_ssa_s844.w;
                    precise float4 fxo_tmp_precise_s845 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s846 = asuint((fxo_tmp_precise_s845));
                    r2.w = fxo_tmp_ssa_s846.w;
                    precise float4 fxo_tmp_precise_s847 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s848 = asuint((fxo_tmp_precise_s847));
                    r0.x = fxo_tmp_ssa_s848.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s583 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s584 = asuint((fxo_tmp_precise_s583));
                    r0.x = fxo_tmp_ssa_s584.x;
                    precise float4 fxo_tmp_precise_s585 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s586 = asuint((fxo_tmp_precise_s585));
                    r3.w = fxo_tmp_ssa_s586.w;
                    precise float4 fxo_tmp_precise_s587 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s588 = asuint((fxo_tmp_precise_s587));
                    r3.w = fxo_tmp_ssa_s588.w;
                    precise float4 fxo_tmp_precise_s589 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s590 = asuint((fxo_tmp_precise_s589));
                    r2.w = fxo_tmp_ssa_s590.w;
                    precise float4 fxo_tmp_precise_s591 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s592 = asuint((fxo_tmp_precise_s591));
                    r0.x = fxo_tmp_ssa_s592.x;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s890 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s891 = asuint((fxo_tmp_precise_s890));
                    r0.x = fxo_tmp_ssa_s891.x;
                    precise float4 fxo_tmp_precise_s892 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s893 = asuint((fxo_tmp_precise_s892));
                    r3.w = fxo_tmp_ssa_s893.w;
                    precise float4 fxo_tmp_precise_s894 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s895 = asuint((fxo_tmp_precise_s894));
                    r3.w = fxo_tmp_ssa_s895.w;
                    precise float4 fxo_tmp_precise_s896 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s897 = asuint((fxo_tmp_precise_s896));
                    r2.w = fxo_tmp_ssa_s897.w;
                    precise float4 fxo_tmp_precise_s898 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s899 = asuint((fxo_tmp_precise_s898));
                    r0.x = fxo_tmp_ssa_s899.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s933 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s934 = asuint((fxo_tmp_precise_s933));
                    r0.x = fxo_tmp_ssa_s934.x;
                    precise float4 fxo_tmp_precise_s935 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s936 = asuint((fxo_tmp_precise_s935));
                    r3.w = fxo_tmp_ssa_s936.w;
                    precise float4 fxo_tmp_precise_s937 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s938 = asuint((fxo_tmp_precise_s937));
                    r3.w = fxo_tmp_ssa_s938.w;
                    precise float4 fxo_tmp_precise_s939 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s940 = asuint((fxo_tmp_precise_s939));
                    r2.w = fxo_tmp_ssa_s940.w;
                    precise float4 fxo_tmp_precise_s941 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s942 = asuint((fxo_tmp_precise_s941));
                    r0.x = fxo_tmp_ssa_s942.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s964 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s965 = asuint((fxo_tmp_precise_s964));
                    r0.x = fxo_tmp_ssa_s965.x;
                    precise float4 fxo_tmp_precise_s966 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s967 = asuint((fxo_tmp_precise_s966));
                    r3.w = fxo_tmp_ssa_s967.w;
                    precise float4 fxo_tmp_precise_s968 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s969 = asuint((fxo_tmp_precise_s968));
                    r3.w = fxo_tmp_ssa_s969.w;
                    precise float4 fxo_tmp_precise_s970 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s971 = asuint((fxo_tmp_precise_s970));
                    r2.w = fxo_tmp_ssa_s971.w;
                    precise float4 fxo_tmp_precise_s972 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s973 = asuint((fxo_tmp_precise_s972));
                    r0.x = fxo_tmp_ssa_s973.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s890 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s891 = asuint((fxo_tmp_precise_s890));
                    r0.x = fxo_tmp_ssa_s891.x;
                    precise float4 fxo_tmp_precise_s892 = ((-float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww) + float4(g_epicenterOffsetModifier.x, g_epicenterOffsetModifier.y, g_epicenterOffsetModifier.z, g_toAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s893 = asuint((fxo_tmp_precise_s892));
                    r3.w = fxo_tmp_ssa_s893.w;
                    precise float4 fxo_tmp_precise_s894 = mad(asfloat(r0.xxxx), asfloat(r3.wwww), float4(g_emitterSizeModifier.x, g_emitterSizeModifier.y, g_emitterSizeModifier.z, g_fromAngleModifier).wwww);
                    uint4 fxo_tmp_ssa_s895 = asuint((fxo_tmp_precise_s894));
                    r3.w = fxo_tmp_ssa_s895.w;
                    precise float4 fxo_tmp_precise_s896 = ((-asfloat(r1.wwww)) + asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s897 = asuint((fxo_tmp_precise_s896));
                    r2.w = fxo_tmp_ssa_s897.w;
                    precise float4 fxo_tmp_precise_s898 = mad(asfloat(r0.xxxx), asfloat(r2.wwww), asfloat(r1.wwww));
                    uint4 fxo_tmp_ssa_s899 = asuint((fxo_tmp_precise_s898));
                    r0.x = fxo_tmp_ssa_s899.x;
                }
            }
        }
        r5.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r0.xxxx))).y;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s593 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s594 = asuint((fxo_tmp_precise_s593));
                    r4.yzw = fxo_tmp_ssa_s594.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s818 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s819 = asuint((fxo_tmp_precise_s818));
                    r4.yzw = fxo_tmp_ssa_s819.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s849 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s850 = asuint((fxo_tmp_precise_s849));
                    r4.yzw = fxo_tmp_ssa_s850.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s593 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s594 = asuint((fxo_tmp_precise_s593));
                    r4.yzw = fxo_tmp_ssa_s594.yzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s900 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s901 = asuint((fxo_tmp_precise_s900));
                    r4.yzw = fxo_tmp_ssa_s901.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s943 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s944 = asuint((fxo_tmp_precise_s943));
                    r4.yzw = fxo_tmp_ssa_s944.yzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s974 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s975 = asuint((fxo_tmp_precise_s974));
                    r4.yzw = fxo_tmp_ssa_s975.yzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s900 = mad(asfloat(r4.yyzw), float4(0.0f, 0.5f, 0.5f, 0.5f), float4(0.0f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s901 = asuint((fxo_tmp_precise_s900));
                    r4.yzw = fxo_tmp_ssa_s901.yzw;
                }
            }
        }
        r4.yzw = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.5f, 0.5f, 0.5f) : asfloat(r4.yyzw))).yzw;
        r4.yzw = asuint((asfloat(uint4(f32tof16(asfloat(r4.yyzw).x), f32tof16(asfloat(r4.yyzw).y), f32tof16(asfloat(r4.yyzw).z), f32tof16(asfloat(r4.yyzw).w))))).yzw;
        r0.xw = (r4.yyyz << (uint4(17u, 0u, 0u, 6u) & 31u)).xw;
        r0.w = ((r0.wwww & (2096128u).xxxx)).w;
        r1.w = ((uint4)((asuint(r4.wwww) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).w;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r0.wwww) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r5.x = (asint((r0.xxxx + r1.wwww))).x;
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r5.xyxx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r5.xyxx).y);
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz)).x) != 0u) {
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).zzzz))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r3.xyzx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r3.xyzx).y);
        g_particles.Store(asuint(r0.xxxx).x + 8u, asuint(r3.xyzx).z);
        r0.x = (r0.zzzz >> ((24u).xxxx & 31u)).x;
        r0.x = asuint((float4(r0.xxxx))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s595 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s596 = asuint((fxo_tmp_precise_s595));
                    r3.x = fxo_tmp_ssa_s596.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s820 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s821 = asuint((fxo_tmp_precise_s820));
                    r3.x = fxo_tmp_ssa_s821.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s851 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s852 = asuint((fxo_tmp_precise_s851));
                    r3.x = fxo_tmp_ssa_s852.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s595 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s596 = asuint((fxo_tmp_precise_s595));
                    r3.x = fxo_tmp_ssa_s596.x;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s902 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s903 = asuint((fxo_tmp_precise_s902));
                    r3.x = fxo_tmp_ssa_s903.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s945 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s946 = asuint((fxo_tmp_precise_s945));
                    r3.x = fxo_tmp_ssa_s946.x;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s976 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s977 = asuint((fxo_tmp_precise_s976));
                    r3.x = fxo_tmp_ssa_s977.x;
                }
                else {
                    precise float4 fxo_tmp_precise_s902 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).xxxx);
                    uint4 fxo_tmp_ssa_s903 = asuint((fxo_tmp_precise_s902));
                    r3.x = fxo_tmp_ssa_s903.x;
                }
            }
        }
        r0.xw = ((uint4)((asuint(r0.zzzz) >> (asuint(uint4(16u, 0u, 0u, 8u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 0u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 0u, 8u)), 32u) != 0u))))).xw;
        r0.xw = asuint((float4(r0.xxxw))).xw;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s597 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s598 = asuint((fxo_tmp_precise_s597));
                    r3.yz = fxo_tmp_ssa_s598.yz;
                }
                else {
                    precise float4 fxo_tmp_precise_s822 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s823 = asuint((fxo_tmp_precise_s822));
                    r3.yz = fxo_tmp_ssa_s823.yz;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s853 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s854 = asuint((fxo_tmp_precise_s853));
                    r3.yz = fxo_tmp_ssa_s854.yz;
                }
                else {
                    precise float4 fxo_tmp_precise_s597 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s598 = asuint((fxo_tmp_precise_s597));
                    r3.yz = fxo_tmp_ssa_s598.yz;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s904 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s905 = asuint((fxo_tmp_precise_s904));
                    r3.yz = fxo_tmp_ssa_s905.yz;
                }
                else {
                    precise float4 fxo_tmp_precise_s947 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s948 = asuint((fxo_tmp_precise_s947));
                    r3.yz = fxo_tmp_ssa_s948.yz;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s978 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s979 = asuint((fxo_tmp_precise_s978));
                    r3.yz = fxo_tmp_ssa_s979.yz;
                }
                else {
                    precise float4 fxo_tmp_precise_s904 = (asfloat(r0.xxwx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).yyzy);
                    uint4 fxo_tmp_ssa_s905 = asuint((fxo_tmp_precise_s904));
                    r3.yz = fxo_tmp_ssa_s905.yz;
                }
            }
        }
        r0.x = ((r0.zzzz & (255u).xxxx)).x;
        r0.x = asuint((float4(r0.xxxx))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s599 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s600 = asuint((fxo_tmp_precise_s599));
                    r3.w = fxo_tmp_ssa_s600.w;
                    precise float4 fxo_tmp_precise_s601 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s601)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s824 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s825 = asuint((fxo_tmp_precise_s824));
                    r3.w = fxo_tmp_ssa_s825.w;
                    precise float4 fxo_tmp_precise_s826 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s826)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s855 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s856 = asuint((fxo_tmp_precise_s855));
                    r3.w = fxo_tmp_ssa_s856.w;
                    precise float4 fxo_tmp_precise_s857 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s857)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s599 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s600 = asuint((fxo_tmp_precise_s599));
                    r3.w = fxo_tmp_ssa_s600.w;
                    precise float4 fxo_tmp_precise_s601 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s601)).xyzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s906 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s907 = asuint((fxo_tmp_precise_s906));
                    r3.w = fxo_tmp_ssa_s907.w;
                    precise float4 fxo_tmp_precise_s908 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s908)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s949 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s950 = asuint((fxo_tmp_precise_s949));
                    r3.w = fxo_tmp_ssa_s950.w;
                    precise float4 fxo_tmp_precise_s951 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s951)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s980 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s981 = asuint((fxo_tmp_precise_s980));
                    r3.w = fxo_tmp_ssa_s981.w;
                    precise float4 fxo_tmp_precise_s982 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s982)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s906 = (asfloat(r0.xxxx) * float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w).wwww);
                    uint4 fxo_tmp_ssa_s907 = asuint((fxo_tmp_precise_s906));
                    r3.w = fxo_tmp_ssa_s907.w;
                    precise float4 fxo_tmp_precise_s908 = (asfloat(r3) * float4(0.003921569f, 0.003921569f, 0.003921569f, 0.003921569f));
                    r3.xyzw = asuint((fxo_tmp_precise_s908)).xyzw;
                }
            }
        }
        r3.xyzw = asuint((asuint(float4(asfloat((g_continuousPosition) ? 0xffffffffu : 0u), asfloat((g_injectAlbedoColor) ? 0xffffffffu : 0u), asfloat((g_syncVelocityAndSize) ? 0xffffffffu : 0u), asfloat((g_syncLifetimeAndSize) ? 0xffffffffu : 0u)).yyyy) != 0u ? asfloat(r3) : float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w))).xyzw;
    }
    else {
        r3.xyzw = asuint((float4(g_colorModifier.x, g_colorModifier.y, g_colorModifier.z, g_colorModifier.w))).xyzw;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).yyyy)).x) != 0u) {
        r0.x = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).yyyy))).x;
        g_particles.Store(asuint(r0.xxxx).x + 0u, asuint(r1.xyzx).x);
        g_particles.Store(asuint(r0.xxxx).x + 4u, asuint(r1.xyzx).y);
        g_particles.Store(asuint(r0.xxxx).x + 8u, asuint(r1.xyzx).z);
    }
    if (asuint((asuint(float4(asfloat((g_useEmitterLifetimeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterSizeCurve) ? 0xffffffffu : 0u), asfloat((g_useEmitterGradient) ? 0xffffffffu : 0u), g_emitterSpeedCurve).zzzz)).x) != 0u) {
        r1.x = asuint((float4(asfloat(g_meshSamplesCapacity), asfloat(g_numStructs), g_normalizedEmitterAge, asfloat((g_useEmitterSpeedCurve) ? 0xffffffffu : 0u)).zzzz)).x;
        r1.y = asuint(((0.5f).xxxx)).y;
        r1.z = asuint((float4(g_emitterLifetimeCurve, g_emitterSizeCurve, g_emitterGradient, 0.0f).zzzz)).z;
        r1.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s602 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s602)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s827 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s827)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s858 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s858)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s602 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s602)).xyzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s909 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s909)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s952 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s952)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s983 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s983)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s909 = (asfloat(r1) * asfloat(r3));
                    r3.xyzw = asuint((fxo_tmp_precise_s909)).xyzw;
                }
            }
        }
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)).x) != 0u) {
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s603 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s603)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s828 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s828)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s859 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s859)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s603 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s603)).xyzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s910 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s910)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s953 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s953)).xyzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s984 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s984)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s910 = (asfloat(r3) * float4(255.0f, 255.0f, 255.0f, 255.0f));
                    r1.xyzw = asuint((fxo_tmp_precise_s910)).xyzw;
                }
            }
        }
        r1.xyzw = asuint((asfloat(uint4(asfloat(r1))))).xyzw;
        r0.xz = ((uint4)((asuint(uint4(0u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u))) | ((asuint(r1.yyzy) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(8u, 0u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 0u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(16u, 0u, 8u, 0u)) & 31u))))).xz;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u))) | ((asuint(r1.xxxx) << (asuint((24u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u))))).x;
        r0.x = (asint((r0.xxxx + r0.zzzz))).x;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r1.wwww) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r0.z = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww))).z;
        g_particles.Store(asuint(r0.zzzz).x + 0u, asuint(r0.xxxx).x);
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).zzzz)).x) != 0u) {
        r0.x = asuint((rsqrt(asfloat(r4.xxxx)))).x;
        if (StickToTerrain == true) {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s604 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s605 = asuint((fxo_tmp_precise_s604));
                    r0.xzw = fxo_tmp_ssa_s605.xzw;
                    precise float4 fxo_tmp_precise_s606 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s607 = asuint((fxo_tmp_precise_s606));
                    r0.xzw = fxo_tmp_ssa_s607.xzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s829 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s830 = asuint((fxo_tmp_precise_s829));
                    r0.xzw = fxo_tmp_ssa_s830.xzw;
                    precise float4 fxo_tmp_precise_s831 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s832 = asuint((fxo_tmp_precise_s831));
                    r0.xzw = fxo_tmp_ssa_s832.xzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s860 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s861 = asuint((fxo_tmp_precise_s860));
                    r0.xzw = fxo_tmp_ssa_s861.xzw;
                    precise float4 fxo_tmp_precise_s862 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s863 = asuint((fxo_tmp_precise_s862));
                    r0.xzw = fxo_tmp_ssa_s863.xzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s604 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s605 = asuint((fxo_tmp_precise_s604));
                    r0.xzw = fxo_tmp_ssa_s605.xzw;
                    precise float4 fxo_tmp_precise_s606 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s607 = asuint((fxo_tmp_precise_s606));
                    r0.xzw = fxo_tmp_ssa_s607.xzw;
                }
            }
        }
        else {
            if (LocalSpaceParticles == true) {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s911 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s912 = asuint((fxo_tmp_precise_s911));
                    r0.xzw = fxo_tmp_ssa_s912.xzw;
                    precise float4 fxo_tmp_precise_s913 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s914 = asuint((fxo_tmp_precise_s913));
                    r0.xzw = fxo_tmp_ssa_s914.xzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s954 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s955 = asuint((fxo_tmp_precise_s954));
                    r0.xzw = fxo_tmp_ssa_s955.xzw;
                    precise float4 fxo_tmp_precise_s956 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s957 = asuint((fxo_tmp_precise_s956));
                    r0.xzw = fxo_tmp_ssa_s957.xzw;
                }
            }
            else {
                if (AllowTinySpawn == 0) {
                    precise float4 fxo_tmp_precise_s985 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s986 = asuint((fxo_tmp_precise_s985));
                    r0.xzw = fxo_tmp_ssa_s986.xzw;
                    precise float4 fxo_tmp_precise_s987 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s988 = asuint((fxo_tmp_precise_s987));
                    r0.xzw = fxo_tmp_ssa_s988.xzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s911 = (asfloat(r0.xxxx) * asfloat(r2.xxyz));
                    uint4 fxo_tmp_ssa_s912 = asuint((fxo_tmp_precise_s911));
                    r0.xzw = fxo_tmp_ssa_s912.xzw;
                    precise float4 fxo_tmp_precise_s913 = mad(asfloat(r0.xxzw), float4(0.5f, 0.0f, 0.5f, 0.5f), float4(0.5f, 0.0f, 0.5f, 0.5f));
                    uint4 fxo_tmp_ssa_s914 = asuint((fxo_tmp_precise_s913));
                    r0.xzw = fxo_tmp_ssa_s914.xzw;
                }
            }
        }
        r0.xzw = asuint((asfloat(uint4(f32tof16(asfloat(r0.xxzw).x), f32tof16(asfloat(r0.xxzw).y), f32tof16(asfloat(r0.xxzw).z), f32tof16(asfloat(r0.xxzw).w))))).xzw;
        r0.xz = (r0.xxzx << (uint4(17u, 0u, 6u, 0u) & 31u)).xz;
        r0.z = ((r0.zzzz & (2096128u).xxxx)).z;
        r0.w = ((uint4)((asuint(r0.wwww) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))))).w;
        r0.x = ((uint4)((asuint(r0.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r0.zzzz) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((21u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((21u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
        r0.x = (asint((r0.xxxx + r0.wwww))).x;
        r0.y = (((r0.yyyy * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).zzzz))).y;
        g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r0.xxxx).x);
    }
    return;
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

