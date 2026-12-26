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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_dissolveFactor < bool exposed = true; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 2, 0.01, 2}; >;
float g_dissolveEdgeThreshold < bool exposed = true; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.1;
float g_dissolveUV1OffsetX < bool exposed = true; string name = "UV1 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV1OffsetY < bool exposed = true; string name = "UV1 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetX < bool exposed = true; string name = "UV2 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetY < bool exposed = true; string name = "UV2 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float4 g_dissolveEdgeColor < bool exposed = true; string name = "Edge Color"; string groupName = "Dissolve"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_dissolveEdgeColorIntensity < bool exposed = true; string name = "Edge Color Intensity"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
bool g_edgeGradient < bool exposed = true; string name = "Edge Gradient"; string groupName = "Dissolve"; >;
bool g_MultiplyBlend < bool exposed = true; string name = "Use multiply blending"; string groupName = "Dissolve"; >;
bool g_use2ndNoiseMap < bool exposed = true; string name = "Use 2nd Noise map"; string groupName = "Dissolve"; >;
float g_dissolveMapScale < bool exposed = true; string name = "UV Dissolve Details Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float g_dissolveMapScaleUV2 < bool exposed = true; string name = "UV2 Dissolve Regions Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float4 g_rotationParams0 < bool exposed = true; string groupName = "Rotation"; string xyzName = "Axis of rotation (in respect to billboard)"; > = float4(0.0, 1.0, 0.0, 0.0);
float4 g_rotationParams1 < bool exposed = true; string groupName = "Rotation"; string xyName = "Initial angle (from / to; in degrees)"; >;
bool g_randomAngle < bool exposed = true; string groupName = "Rotation"; string name = "Random angle"; string control = "CheckBox"; >;
bool g_randomAxis < bool exposed = true; string groupName = "Rotation"; string name = "Random axis"; string control = "CheckBox"; >;
float4 g_rotationParams2 < bool exposed = true; string groupName = "Rotation"; string xyName = "Angular velocity (from / to)"; > = float4(5.0, 5.0, 0.0, 0.0);
bool g_rotate < bool exposed = true; string groupName = "Rotation"; string name = "Rotate on render"; string desc = "You may choose between rotating during render and rotating during particle system update stage 								(within behavior shaders). The first option takes less memory occupation, but lacks of curves 								functionality and VSE modifiers."; string control = "CheckBox"; >;
bool g_useRandomGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Gradient: Random color"; string control = "CheckBox"; >;
float g_randomGradientColor < string groupName = "Curves & gradients"; string name = "Gradient: Random color"; bool gradientSlice = true; >;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
float4 g_tintColor < bool exposed = true; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
bool g_useTintColor < bool exposed = true; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;
bool g_useDissolveCurve < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use curve for dissolve"; string control = "CheckBox"; >;
float g_dissolveOverLifetime < string groupName = "Curves & gradients"; string name = "Dissolve over lifetime"; bool curveSlice = true; string curveSwitch = "g_useDissolveCurve"; >;
bool g_useDualUV < bool exposed = true; string name = "Use Dual UV"; string groupName = "Dissolve"; >;
bool g_useUV1likeUV2 < bool exposed = true; string name = "Use UV1 like UV2"; string desc = "If model don't have second UV channel use this"; string groupName = "Dissolve"; >;
float g_scaleOffsetPerParticleDissolve < bool exposed = true; string name = "Dissolve UV offset per particle scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.1, 2}; > = 0.1;
float g_additionalStageDissolveFactor < bool exposed = true; string name = "Additioanl animation stage Dissolve Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.1, 2}; >;
bool g_useLifetimeForDissolve < bool exposed = true; string groupName = "Dissolve"; string name = "Use lifetime particle for animation"; string control = "CheckBox"; > = true;
bool g_useLifetimeUVOffsetForDissolve < bool exposed = true; string groupName = "Dissolve"; string name = "UV Offset animation"; string control = "CheckBox"; >;
bool g_useSizeTimeline < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use curve for size"; string control = "CheckBox"; >;
bool g_useDitherOverLifetime < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use curve for dithering"; string control = "CheckBox"; >;
bool g_useGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Use gradient"; string control = "CheckBox"; >;
bool g_useTemperatureGradient < bool exposed = true; string groupName = "Curves & gradients"; string name = "Temperature gradient"; string control = "CheckBox"; >;
float g_sizeOverLifetime < string groupName = "Curves & gradients"; string name = "Size over lifetime"; bool curveSlice = true; string curveSwitch = "g_useSizeTimeline"; >;
float g_ditheringOverLifetime < string groupName = "Curves & gradients"; string name = "Dithering over lifetime"; bool curveSlice = true; string curveSwitch = "g_useDitherOverLifetime"; >;
float g_colorOverLifetime < string groupName = "Curves & gradients"; string name = "Color over lifetime"; bool gradientSlice = true; >;
float g_colorOverTemperature < string groupName = "Curves & gradients"; string name = "Color over temperature"; bool gradientSlice = true; >;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection int g_vertexColorMode < bool exposed = true; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled', 0);
('Vertex animation deferred', 1);
('Height based alpha test', 2);
('Vertex AO', 3);
('Vertex animation forward and deferred',	4);"; > = 0 : [0, 1, 2, 3, 4];
selection bool g_applyFog < bool exposed = true; string name = "Apply Fog (Transparent surfaces only)"; string groupName = "Material Settings.Shading"; > = true : [true, false];
selection bool dissolveTestEnable < bool exposed = true; string name = "Enable Dissolve"; string desc = "Enable dissolve"; string groupName = "Dissolve"; > = false : [true, false];
selection int g_offsetPerParticleDissolve < bool exposed = true; string groupName = "Dissolve"; string name = "Dissolve per Particle"; string control = "ComboBox"; string values = "
('Same', 0);
('Per Particle', 1);
"; > = 0 : [0, 1];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared TextureCube g_PMREM : PMREM;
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
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer<uint> g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_dissolveDetailMap < bool exposed = true; string name = "Dissolve Details Map"; string groupName = "Dissolve"; >;
Texture2D g_dissolveRegionsMap < bool exposed = true; string name = "Dissolve Regions Map"; string groupName = "Dissolve"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2DArray diffuseMapArray < bool exposed = true; string name = "Albedo Map(Array)"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2DArray normalMapArray < bool exposed = true; string name = "Normal Map(Array)"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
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
SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_asmDemSampler = sampler_state
{
    Texture = g_asmDemTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_asmIndexSampler = sampler_state
{
    Texture = g_asmIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler normalSmlSampler = sampler_state
{
    Texture = normalMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float2 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float sv_target1 : SV_Target1;
    float sv_target2 : SV_Target2;
};

struct PS_OUTPUT_3
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    nointerpolation float texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    uint2 value = input.normal0 >> uint2(8u, 16u) & 255u;
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, float2(value)
        * 0.007874016 - 1.0), (float3x3)g_world));
    uint2 value1 = input.tangent0 >> uint2(8u, 16u) & 255u;
    uint2 value2 = input.binormal0 >> uint2(8u, 16u) & 255u;
    output.texcoord1 = direction;
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, float2(value1)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, float2(value2)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = input.color0;
    float factor, product, sum6;
    float2 sum5;
    float3 transformed1, product3;
    float4 transformed2, transformed3;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        factor = saturate(1.0 - input.color0.z);
        float3 sum = normalize(transformed) * length(transformed) + g_world[3].xyz;
        product = g_windParams.p1.x * 0.05;
        float sum1 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum, sum1.xxx);
        float2 sum2 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum3 = frac((frac((sum1 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum2) * 2.0) * (abs(sum2) * abs(sum2));
        float2 product2 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        product3 = direction * (input.color0.x * g_vertexAnimationParams.y);
        float3 sum4 = (product1.y + product1.x) * product3 + sum;
        float product4 = factor * (product2.y + product2.x);
        sum6 = product4 * g_vertexAnimationParams.x + sum4.y;
        sum5 = product4 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum4.xz;
        transformed2 = mul(float4(float3(sum5.x, sum6, sum5.y), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        transformed1 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        transformed3 = mul(float4(transformed1, 1.0), g_jitteredViewProjMat);
    }
    float3 value3;
    if (g_writeGBufferVelocityBranch)
    {
        float product7;
        float2 sum12;
        float3 sum11;
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            float3 transformed4 = mul(input.position0.xyz, (float3x3)g_prevWorld);
            float3 sum7 = normalize(transformed4) * length(transformed4) + g_prevWorld[3].xyz;
            float sum8 = dot(g_prevWorld[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
            float dotProduct1 = dot(sum7, sum8.xxx);
            float2 sum9 = frac((frac((dotProduct1 + g_time.y) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5)
                * 2.0 - 1.0;
            float2 sum10 = frac((frac((sum8 + g_time.y) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0
                - 1.0;
            float2 product5 = (3.0 - abs(sum9) * 2.0) * (abs(sum9) * abs(sum9));
            float2 product6 = (3.0 - abs(sum10) * 2.0) * (abs(sum10) * abs(sum10));
            sum11 = (product5.y + product5.x) * product3 + sum7;
            product7 = factor * (product6.y + product6.x);
            sum12 = g_windParams.p0.xy * product7 * g_vertexAnimationParams.x + sum11.xz;
        }
        else
        {
            value3 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw;
        }
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value3 = mul(float4(float3(sum12.x, product7 * g_vertexAnimationParams.x + sum11.y, sum12.y), 1.0),
                g_reprojectionMat).xyw;
        }
    }
    else
    {
        value3 = 0.0;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed3;
    }
    else
    {
        output.sv_position0 = transformed2;
        output.texcoord4 = float4(sum5.x, sum6, sum5.y, transformed2.w);
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord4 = float4(transformed1, transformed3.w);
    }
    output.texcoord5 = float4(value3, 0.0);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DissolveTestEnable, uniform bool DitherTestEnable, uniform int VertexColorMode,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    if (WriteGBufferVelocity)
    {
        if (VertexColorMode == 0)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value20 = min(value19.x, input.texcoord7.w);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value29 = applyOverlay ? value28.y : value28.x;
            float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value27 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value20);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value21 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value23 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value21 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value21 >= dissolveDetailMapSample.x;
                        float value24 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value21 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value21 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value21 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value21 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value21 >= dissolveDetailMapSample2.x;
                    float value26 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (VertexColorMode == 0)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value20 = min(value19.x, input.texcoord7.w);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value29 = applyOverlay ? value28.y : value28.x;
            float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value27 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value20);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value21 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value23 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value21 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value21 >= dissolveDetailMapSample.x;
                        float value24 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value21 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value21 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value21 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value21 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value21 >= dissolveDetailMapSample2.x;
                    float value26 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product4 = product3 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product3
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product1
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        uint4 r6 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;
        v6.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_lastAliveList[asuint(asuint(v6.xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s5 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzzz)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)).x)).xxyz));
        uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
        uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w, fxo_tmp_expr_s10);
        uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s8.x;
        uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
        uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
        precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)), asfloat(uint4(fxo_tmp_expr_s14.x, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.x)), asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x)));
        uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
        uint4 fxo_tmp_ssa_s17 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) : asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x))));
        uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s4.y;
        uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
        uint4 fxo_tmp_expr_s20 = (fxo_tmp_expr_s19 & (1048575u).xxxx);
        uint4 fxo_tmp_ssa_s21 = asuint((float4(uint4(fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).w;
        uint4 fxo_tmp_ssa_s29 = asuint((max(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).y;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_tmp_precise_s32 = saturate((asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w))));
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s4.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_tmp_ssa_s29.w;
        r1.xyz = fxo_tmp_ssa_s17.xyz;
        r1.w = asuint(fxo_tmp_ssa_s35).w;
        r2.x = fxo_tmp_ssa_s23.x;
        r2.y = asuint(fxo_tmp_ssa_s25).y;
        r2.z = asuint(fxo_tmp_ssa_s16).z;
        r2.w = fxo_tmp_ssa_s9.w;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s381 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s382 = asuint((fxo_tmp_precise_s381));
            r3.x = fxo_tmp_ssa_s382.x;
            r3.y = asuint(((0.5f).xxxx)).y;
            r3.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r2.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
            precise float4 fxo_tmp_precise_s383 = (asfloat(r0.zzzz) * asfloat(r2.yyyy));
            uint4 fxo_tmp_ssa_s384 = asuint((fxo_tmp_precise_s383));
            r0.z = fxo_tmp_ssa_s384.z;
        }
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r2.yz = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxyx)).yz;
            r3.xy = (r2.yyyy >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
            r3.xy = ((r3.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
            r3.xy = asuint((float4(f16tof32(asuint(r3.xyxx).x), f16tof32(asuint(r3.xyxx).y), f16tof32(asuint(r3.xyxx).z), f16tof32(asuint(r3.xyxx).w)))).xy;
            r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r3.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
            precise float4 fxo_tmp_precise_s385 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s386 = asuint((fxo_tmp_precise_s385));
            r3.xyz = fxo_tmp_ssa_s386.xyz;
            precise float4 fxo_tmp_precise_s387 = (asfloat(r2.zzzz) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s388 = asuint((fxo_tmp_precise_s387));
            r0.x = fxo_tmp_ssa_s388.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s389 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
            uint4 fxo_tmp_ssa_s390 = asuint((fxo_tmp_precise_s389));
            r2.yzw = fxo_tmp_ssa_s390.yzw;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s391 = mad(asfloat(r2.xxxx), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s392 = asuint((fxo_tmp_precise_s391));
                r0.x = fxo_tmp_ssa_s392.x;
                r0.y = ((r0.yyyy & (4293918720u).xxxx)).y;
                r0.w = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.y = (asint((r0.wwww + r0.yyyy))).y;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r3.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).x;
                r3.yz = (asint((r3.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r3.xyzw = (((r3.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
                r3.xyz = ((uint4)((asuint(r3.xyzx) ^ asuint(r5.xyzx)))).xyz;
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
                r3.xyz = (asint((r3.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
                precise float4 fxo_tmp_precise_s393 = (asfloat(r3.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));
                r3.xyz = fxo_tmp_ssa_s394.xyz;
                r3.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r3.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xyzx)).xyz;
                r0.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_tmp_precise_s395 = (asfloat(r0.yyyy) * asfloat(r3.xyzx));
                uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));
                r3.xyz = fxo_tmp_ssa_s396.xyz;
                r3.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzx))).xyz;
                r0.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
                r0.y = (r3.wwww >> (r0.yyyy & 31u)).y;
                r0.y = ((uint4)((asuint(r3.wwww) ^ asuint(r0.yyyy)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s397 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s398 = asuint((fxo_tmp_precise_s397));
                r0.w = fxo_tmp_ssa_s398.w;
                precise float4 fxo_tmp_expr_s399 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s400 = ((-fxo_tmp_expr_s399.xxxx) + fxo_tmp_expr_s399.yyyy);
                uint4 fxo_tmp_ssa_s401 = asuint((fxo_tmp_precise_s400));
                r2.x = fxo_tmp_ssa_s401.x;
                precise float4 fxo_tmp_precise_s402 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s403 = asuint((fxo_tmp_precise_s402));
                r0.w = fxo_tmp_ssa_s403.w;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                r0.y = (r0.yyyy >> ((9u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
                precise float4 fxo_tmp_precise_s404 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s405 = asuint((fxo_tmp_precise_s404));
                r0.y = fxo_tmp_ssa_s405.y;
                precise float4 fxo_tmp_precise_s406 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s407 = asuint((fxo_tmp_precise_s406));
                r2.x = fxo_tmp_ssa_s407.x;
                precise float4 fxo_tmp_expr_s408 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s409 = ((-fxo_tmp_expr_s408.xxxx) + fxo_tmp_expr_s408.yyyy);
                uint4 fxo_tmp_ssa_s410 = asuint((fxo_tmp_precise_s409));
                r3.w = fxo_tmp_ssa_s410.w;
                precise float4 fxo_tmp_precise_s411 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s412 = asuint((fxo_tmp_precise_s411));
                r0.y = fxo_tmp_ssa_s412.y;
                precise float4 fxo_tmp_precise_s413 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s414 = asuint((fxo_tmp_precise_s413));
                r0.y = fxo_tmp_ssa_s414.y;
                r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.xxxx) : asfloat(r0.yyyy))).y;
                precise float4 fxo_tmp_precise_s415 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                uint4 fxo_tmp_ssa_s416 = asuint((fxo_tmp_precise_s415));
                r0.x = fxo_tmp_ssa_s416.x;
                precise float4 fxo_tmp_precise_s417 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s418 = asuint((fxo_tmp_precise_s417));
                r0.x = fxo_tmp_ssa_s418.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s419 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s420 = asuint((fxo_tmp_precise_s419));
                r2.yzw = fxo_tmp_ssa_s420.yzw;
            }
            else {
                r2.yzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yzw;
                r4.x = asuint(((1.0f).xxxx)).x;
            }
        }
        precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
        uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
        precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
        uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
        precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
        uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
        precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
        uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
        precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
        uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
        precise float4 fxo_tmp_precise_s220 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
        uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
        uint4 fxo_tmp_ssa_s50 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s51 = asuint((float4(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.y, fxo_tmp_ssa_s50.x))));
        uint4 fxo_tmp_expr_s52 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s53 = asuint((float4(uint4(fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w))));
        precise float4 fxo_tmp_precise_s54 = mad(asfloat(uint4(fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s53.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        precise float4 fxo_tmp_precise_s222 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y)));
        uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
        precise float4 fxo_tmp_precise_s224 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).z, asuint(fxo_tmp_ssa_s223).w))));
        uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
        precise float4 fxo_tmp_precise_s226 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s225).y, asuint(fxo_tmp_ssa_s225).y, asuint(fxo_tmp_ssa_s225).z, asuint(fxo_tmp_ssa_s225).w)));
        uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
        precise float4 fxo_tmp_precise_s228 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s227).y, asuint(fxo_tmp_ssa_s227).z, asuint(fxo_tmp_ssa_s227).w, asuint(fxo_tmp_ssa_s227).y)));
        uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
        precise float4 fxo_tmp_precise_s230 = mad(asfloat(r2.zzwy), asfloat(uint4(asuint(fxo_tmp_ssa_s227).z, asuint(fxo_tmp_ssa_s227).z, asuint(fxo_tmp_ssa_s227).w, asuint(fxo_tmp_ssa_s227).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s229).x, asuint(fxo_tmp_ssa_s229).x, asuint(fxo_tmp_ssa_s229).y, asuint(fxo_tmp_ssa_s229).z))));
        uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
        precise float4 fxo_tmp_precise_s232 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s231).y, asuint(fxo_tmp_ssa_s231).z, asuint(fxo_tmp_ssa_s231).w, asuint(fxo_tmp_ssa_s231).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x)));
        uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
        precise float4 fxo_tmp_precise_s234 = saturate(((-v5.zzzz) + (1.0f).xxxx));
        uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
        uint4 fxo_tmp_expr_s236 = asuint(fxo_tmp_ssa_s221);
        uint4 fxo_tmp_expr_s237 = uint4(fxo_tmp_expr_s236.x, fxo_tmp_expr_s236.y, fxo_tmp_expr_s236.z, fxo_tmp_expr_s236.x);
        float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s237);
        float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
        uint4 fxo_ssa_1232_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x)))));
        float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s237);
        float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
        uint4 fxo_ssa_1237_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)))));
        precise float4 fxo_precise_1242 = (asfloat(uint4(asuint(fxo_tmp_ssa_s221).x, asuint(fxo_tmp_ssa_s221).y, asuint(fxo_tmp_ssa_s221).z, asuint(fxo_tmp_ssa_s221).x)) * asfloat(uint4(fxo_ssa_1237_0.x, fxo_ssa_1237_0.x, fxo_ssa_1237_0.x, fxo_ssa_1237_0.x)));
        uint4 fxo_ssa_1242_0 = asuint((fxo_precise_1242));
        precise float4 fxo_precise_1249 = mad(asfloat(uint4(asuint(fxo_ssa_1242_0).x, asuint(fxo_ssa_1242_0).y, asuint(fxo_ssa_1242_0).z, asuint(fxo_ssa_1242_0).x)), asfloat(uint4(fxo_ssa_1232_0.w, fxo_ssa_1232_0.w, fxo_ssa_1232_0.w, fxo_ssa_1232_0.w)), asfloat(r1.xyzx));
        uint4 fxo_ssa_1249_0 = asuint((fxo_precise_1249));
        precise float4 fxo_tmp_precise_s246 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
        precise float4 fxo_tmp_expr_s248 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_expr_s248).x, asuint(fxo_tmp_expr_s248).x, asuint(fxo_tmp_expr_s248).x, asuint(fxo_tmp_expr_s248).x)) + v5.yyyy);
        uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
        uint fxo_tmp_expr_s251 = asuint(fxo_tmp_ssa_s250).y;
        uint4 fxo_ssa_1283_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1249_0).x, asuint(fxo_ssa_1249_0).y, asuint(fxo_ssa_1249_0).z, asuint(fxo_ssa_1249_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s251, fxo_tmp_expr_s251, fxo_tmp_expr_s251, fxo_tmp_expr_s251)).xyz).xxxx));
        precise float4 fxo_precise_1290 = (asfloat(uint4(fxo_ssa_1283_0.x, fxo_ssa_1283_0.x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
        precise float4 fxo_precise_1298 = (fxo_precise_1290 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_1308_0 = asuint((frac(fxo_precise_1298)));
        precise float4 fxo_precise_1313 = mad(asfloat(fxo_ssa_1308_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s247).x;
        precise float4 fxo_precise_1328 = mad(fxo_precise_1313, asfloat(uint4(fxo_tmp_expr_s257, fxo_tmp_expr_s257, fxo_tmp_expr_s257, fxo_tmp_expr_s257)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_1340_0 = asuint((frac(fxo_precise_1328)));
        precise float4 fxo_precise_1345 = mad(asfloat(fxo_ssa_1340_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_1360 = (abs(fxo_precise_1345) * abs(fxo_precise_1345));
        precise float4 fxo_precise_1369 = mad((-abs(fxo_precise_1345)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_1385 = (fxo_precise_1369 * fxo_precise_1360);
        precise float4 fxo_precise_1392 = (fxo_precise_1385.ywyy + fxo_precise_1385.xzxx);
        uint4 fxo_ssa_1392_0 = asuint((fxo_precise_1392));
        precise float4 fxo_tmp_precise_s266 = (v5.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s267 = asuint((fxo_tmp_precise_s266));
        uint fxo_tmp_expr_s268 = asuint(fxo_tmp_ssa_s267).z;
        precise float4 fxo_tmp_precise_s269 = (asfloat(uint4(asuint(fxo_tmp_ssa_s233).x, asuint(fxo_tmp_ssa_s233).x, asuint(fxo_tmp_ssa_s233).y, asuint(fxo_tmp_ssa_s233).z)) * asfloat(uint4(fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268, fxo_tmp_expr_s268)));
        uint4 fxo_tmp_ssa_s270 = asuint((fxo_tmp_precise_s269));
        uint fxo_expr_23 = asuint(fxo_ssa_1392_0).x;
        precise float4 fxo_precise_1414 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s270).y, asuint(fxo_tmp_ssa_s270).z, asuint(fxo_tmp_ssa_s270).w, asuint(fxo_tmp_ssa_s270).y)), asfloat(uint4(asuint(fxo_ssa_1249_0).x, asuint(fxo_ssa_1249_0).y, asuint(fxo_ssa_1249_0).z, asuint(fxo_ssa_1249_0).x)));
        uint4 fxo_ssa_1414_0 = asuint((fxo_precise_1414));
        uint fxo_tmp_expr_s274 = asuint(fxo_tmp_ssa_s235).w;
        uint fxo_expr_25 = asuint(fxo_ssa_1392_0).y;
        precise float4 fxo_precise_1423 = (asfloat(uint4(fxo_tmp_expr_s274, fxo_tmp_expr_s274, fxo_tmp_expr_s274, fxo_tmp_expr_s274)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
        uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
        uint fxo_expr_26 = asuint(fxo_ssa_1423_0).y;
        precise float4 fxo_precise_1430 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_ssa_1430_0 = asuint((fxo_precise_1430));
        precise float4 fxo_precise_1438 = mad(asfloat(uint4(asuint(fxo_ssa_1430_0).x, asuint(fxo_ssa_1423_0).y, asuint(fxo_ssa_1430_0).z, asuint(fxo_ssa_1430_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1414_0).x, asuint(fxo_ssa_1414_0).y, asuint(fxo_ssa_1414_0).z, asuint(fxo_ssa_1414_0).x)));
        uint4 fxo_ssa_1438_0 = asuint((fxo_precise_1438));
        uint fxo_expr_27 = asuint(fxo_ssa_1438_0).y;
        precise float4 fxo_precise_1448 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint fxo_expr_28 = asuint(fxo_ssa_1438_0).x;
        precise float4 fxo_precise_1456 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1448);
        uint fxo_expr_29 = asuint(fxo_ssa_1438_0).z;
        precise float4 fxo_precise_1466 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1456);
        precise float4 fxo_precise_1476 = (fxo_precise_1466 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_1476).xyzw;
        uint4 fxo_tmp_ssa_s74 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s75 = asuint((float4(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.y, fxo_tmp_ssa_s74.x))));
        uint4 fxo_tmp_expr_s76 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s77 = asuint((float4(uint4(fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w))));
        precise float4 fxo_tmp_precise_s78 = mad(asfloat(uint4(fxo_tmp_ssa_s77.x, fxo_tmp_ssa_s75.y, fxo_tmp_ssa_s75.z, fxo_tmp_ssa_s77.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        precise float4 fxo_tmp_precise_s290 = (asfloat(uint4(asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y)) * asfloat(uint4(r2.y, r2.y, r2.z, r2.w)));
        uint4 fxo_tmp_ssa_s291 = asuint((fxo_tmp_precise_s290));
        precise float4 fxo_tmp_precise_s292 = mad(asfloat(uint4(r2.w, r2.w, r2.y, r2.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s291).y, asuint(fxo_tmp_ssa_s291).y, asuint(fxo_tmp_ssa_s291).z, asuint(fxo_tmp_ssa_s291).w))));
        uint4 fxo_tmp_ssa_s293 = asuint((fxo_tmp_precise_s292));
        precise float4 fxo_tmp_precise_s294 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).y, asuint(fxo_tmp_ssa_s293).z, asuint(fxo_tmp_ssa_s293).w)));
        uint4 fxo_tmp_ssa_s295 = asuint((fxo_tmp_precise_s294));
        precise float4 fxo_tmp_precise_s296 = (asfloat(uint4(r2.w, r2.y, r2.z, r2.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s295).y, asuint(fxo_tmp_ssa_s295).z, asuint(fxo_tmp_ssa_s295).w, asuint(fxo_tmp_ssa_s295).y)));
        uint4 fxo_tmp_ssa_s297 = asuint((fxo_tmp_precise_s296));
        precise float4 fxo_tmp_precise_s298 = mad(asfloat(uint4(r2.z, r2.z, r2.w, r2.y)), asfloat(uint4(asuint(fxo_tmp_ssa_s295).z, asuint(fxo_tmp_ssa_s295).z, asuint(fxo_tmp_ssa_s295).w, asuint(fxo_tmp_ssa_s295).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s297).x, asuint(fxo_tmp_ssa_s297).x, asuint(fxo_tmp_ssa_s297).y, asuint(fxo_tmp_ssa_s297).z))));
        uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
        precise float4 fxo_tmp_precise_s300 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s299).y, asuint(fxo_tmp_ssa_s299).z, asuint(fxo_tmp_ssa_s299).w, asuint(fxo_tmp_ssa_s299).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x)));
        o3.xyz = (fxo_tmp_precise_s300).xyz;
        uint4 fxo_tmp_ssa_s91 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s92 = asuint((float4(uint4(fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.y, fxo_tmp_ssa_s91.x))));
        uint4 fxo_tmp_expr_s93 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s94 = asuint((float4(uint4(fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w))));
        precise float4 fxo_tmp_precise_s95 = mad(asfloat(uint4(fxo_tmp_ssa_s94.x, fxo_tmp_ssa_s92.y, fxo_tmp_ssa_s92.z, fxo_tmp_ssa_s94.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s301 = (asfloat(uint4(r2.w, r2.y, r2.z, r2.w)) * fxo_tmp_precise_s95.yzwy);
        precise float4 fxo_tmp_precise_s302 = mad(asfloat(uint4(r2.z, r2.w, r2.y, r2.z)), fxo_tmp_precise_s95.zwyz, (-fxo_tmp_precise_s301));
        precise float4 fxo_tmp_precise_s303 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), fxo_tmp_precise_s95, fxo_tmp_precise_s302);
        precise float4 fxo_tmp_precise_s304 = (asfloat(uint4(r2.y, r2.z, r2.y, r2.y)) * fxo_tmp_precise_s303.zwzz);
        uint4 fxo_tmp_ssa_s305 = asuint((fxo_tmp_precise_s304));
        precise float4 fxo_tmp_precise_s306 = mad(asfloat(uint4(r2.w, r2.y, r2.w, r2.w)), fxo_tmp_precise_s303.xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s305).x, asuint(fxo_tmp_ssa_s305).y, asuint(fxo_tmp_ssa_s305).x, asuint(fxo_tmp_ssa_s305).x))));
        uint4 fxo_tmp_ssa_s307 = asuint((fxo_tmp_precise_s306));
        precise float4 fxo_tmp_precise_s308 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s307).x, asuint(fxo_tmp_ssa_s307).x, asuint(fxo_tmp_ssa_s307).y, asuint(fxo_tmp_ssa_s307).x)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s95.yyzy);
        o4.yz = (fxo_tmp_precise_s308).yz;
        uint4 fxo_tmp_ssa_s104 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1699 = (asfloat(uint4(asuint(fxo_ssa_1438_0).x, asuint(fxo_ssa_1438_0).z, asuint(fxo_ssa_1438_0).x, asuint(fxo_ssa_1438_0).z)) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w)));
        precise float4 fxo_precise_1708 = saturate((fxo_precise_1699 * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w)));
        uint4 fxo_ssa_1716_0 = asuint((max(fxo_precise_1708.ywyy, fxo_precise_1708.xzxx)));
        uint4 fxo_ssa_1723_0 = asuint((max(asfloat(uint4(fxo_ssa_1716_0.y, fxo_ssa_1716_0.y, fxo_ssa_1716_0.y, fxo_ssa_1716_0.y)), asfloat(uint4(fxo_ssa_1716_0.x, fxo_ssa_1716_0.x, fxo_ssa_1716_0.x, fxo_ssa_1716_0.x)))));
        uint fxo_expr_32 = asuint(fxo_ssa_1438_0).y;
        precise float4 fxo_precise_1730 = mad((-asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32))), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        uint4 fxo_ssa_1730_0 = asuint((fxo_precise_1730));
        uint fxo_expr_33 = asuint(fxo_ssa_1730_0).y;
        precise float4 fxo_precise_1741 = saturate((asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww));
        uint4 fxo_ssa_1741_0 = asuint((fxo_precise_1741));
        uint fxo_expr_34 = asuint(fxo_ssa_1741_0).y;
        precise float4 fxo_precise_1749 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) * asfloat(uint4(fxo_ssa_1723_0.x, fxo_ssa_1723_0.x, fxo_ssa_1723_0.x, fxo_ssa_1723_0.x)));
        uint4 fxo_ssa_1749_0 = asuint((fxo_precise_1749));
        uint fxo_expr_35 = asuint(fxo_ssa_1749_0).x;
        precise float4 fxo_precise_1763 = (asfloat(uint4(asuint(fxo_ssa_1438_0).x, asuint(fxo_ssa_1438_0).y, asuint(fxo_ssa_1438_0).z, asuint(fxo_ssa_1438_0).x)) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_ssa_1763_0 = asuint((fxo_precise_1763));
        uint4 fxo_expr_36 = asuint(fxo_ssa_1763_0);
        uint4 fxo_expr_37 = uint4(fxo_expr_36.x, fxo_expr_36.y, fxo_expr_36.z, fxo_expr_36.x);
        float4 fxo_expr_38 = asfloat(fxo_expr_37);
        float4 fxo_expr_39 = dot(fxo_expr_38.xyz, fxo_expr_38.xyz).xxxx;
        uint4 fxo_ssa_1779_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).x, asuint(fxo_expr_39).x)))));
        uint fxo_expr_40 = asuint(fxo_ssa_1763_0).y;
        uint4 fxo_expr_41 = uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40);
        float4 fxo_expr_42 = abs(asfloat(fxo_expr_41));
        bool4 fxo_expr_43 = ((0.001f).xxxx < fxo_expr_42);
        float4 fxo_expr_44 = asfloat((fxo_expr_43) ? 0xffffffffu : 0u);
        uint fxo_expr_45 = asuint(fxo_ssa_1763_0).y;
        uint4 fxo_ssa_1792_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_44).x, asuint(fxo_expr_44).x, asuint(fxo_expr_44).x, asuint(fxo_expr_44).x))) != 0u ? asfloat(uint4(fxo_expr_45, fxo_expr_45, fxo_expr_45, fxo_expr_45)) : (0.001f).xxxx));
        precise float4 fxo_precise_1801 = (asfloat(uint4(fxo_ssa_1792_0.y, fxo_ssa_1792_0.y, fxo_ssa_1792_0.y, fxo_ssa_1792_0.y)) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy);
        uint4 fxo_ssa_1801_0 = asuint((fxo_precise_1801));
        uint fxo_expr_46 = asuint(fxo_ssa_1801_0).y;
        uint4 fxo_ssa_1809_0 = asuint((exp2((-asfloat(uint4(fxo_expr_46, fxo_expr_46, fxo_expr_46, fxo_expr_46))))));
        precise float4 fxo_precise_1815 = ((-asfloat(uint4(fxo_ssa_1809_0.x, fxo_ssa_1809_0.x, fxo_ssa_1809_0.x, fxo_ssa_1809_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1815_0 = asuint((fxo_precise_1815));
        uint fxo_expr_47 = asuint(fxo_ssa_1815_0).x;
        precise float4 fxo_precise_1823 = (asfloat(uint4(fxo_expr_47, fxo_expr_47, fxo_expr_47, fxo_expr_47)) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx);
        uint4 fxo_ssa_1823_0 = asuint((fxo_precise_1823));
        uint fxo_expr_48 = asuint(fxo_ssa_1823_0).x;
        uint fxo_expr_49 = asuint(fxo_ssa_1801_0).y;
        precise float4 fxo_precise_1831 = (asfloat(uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48)) / asfloat(uint4(fxo_expr_49, fxo_expr_49, fxo_expr_49, fxo_expr_49)));
        uint4 fxo_ssa_1831_0 = asuint((fxo_precise_1831));
        precise float4 fxo_expr_50 = asfloat(fxo_expr_37);
        precise float4 fxo_expr_51 = dot(fxo_expr_50.xyz, fxo_expr_50.xyz).xxxx;
        precise float4 fxo_precise_1838 = mad(asfloat(uint4(asuint(fxo_expr_51).x, asuint(fxo_expr_51).x, asuint(fxo_expr_51).x, asuint(fxo_expr_51).x)), asfloat(uint4(fxo_ssa_1779_0.z, fxo_ssa_1779_0.z, fxo_ssa_1779_0.z, fxo_ssa_1779_0.z)), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        uint4 fxo_ssa_1838_0 = asuint((fxo_precise_1838));
        uint fxo_expr_52 = asuint(fxo_ssa_1838_0).x;
        uint4 fxo_ssa_1849_0 = asuint((max(asfloat(uint4(fxo_expr_52, fxo_expr_52, fxo_expr_52, fxo_expr_52)), (0.0f).xxxx)));
        uint fxo_expr_53 = asuint(fxo_ssa_1831_0).y;
        precise float4 fxo_precise_1856 = (asfloat(uint4(fxo_ssa_1849_0.x, fxo_ssa_1849_0.x, fxo_ssa_1849_0.x, fxo_ssa_1849_0.x)) * asfloat(uint4(fxo_expr_53, fxo_expr_53, fxo_expr_53, fxo_expr_53)));
        uint4 fxo_ssa_1856_0 = asuint((fxo_precise_1856));
        uint fxo_expr_54 = asuint(fxo_ssa_1856_0).x;
        uint4 fxo_ssa_1863_0 = asuint((exp2((-asfloat(uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54))))));
        uint4 fxo_ssa_1869_0 = asuint((min(asfloat(uint4(fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x)), (1.0f).xxxx)));
        precise float4 fxo_precise_1876 = ((-asfloat(uint4(fxo_ssa_1869_0.x, fxo_ssa_1869_0.x, fxo_ssa_1869_0.x, fxo_ssa_1869_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1876_0 = asuint((fxo_precise_1876));
        uint fxo_expr_55 = asuint(fxo_ssa_1876_0).x;
        precise float4 fxo_precise_1884 = ((-asfloat(uint4(fxo_expr_55, fxo_expr_55, fxo_expr_55, fxo_expr_55))) + (1.0f).xxxx);
        uint4 fxo_ssa_1884_0 = asuint((fxo_precise_1884));
        uint fxo_tmp_expr_s160 = fxo_tmp_ssa_s104.w;
        uint4 fxo_tmp_expr_s161 = uint4(fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160);
        uint4 fxo_expr_58 = uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35);
        uint4 fxo_expr_59 = (fxo_tmp_expr_s161 & fxo_expr_58);
        uint fxo_expr_60 = asuint(fxo_ssa_1884_0).y;
        uint fxo_expr_61 = asuint(fxo_ssa_1876_0).x;
        precise float4 fxo_precise_1892 = mad(asfloat(uint4(fxo_expr_59.w, fxo_expr_59.w, fxo_expr_59.w, fxo_expr_59.w)), asfloat(uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60)), asfloat(uint4(fxo_expr_61, fxo_expr_61, fxo_expr_61, fxo_expr_61)));
        uint4 fxo_ssa_1892_0 = asuint((fxo_precise_1892));
        uint fxo_expr_62 = asuint(fxo_ssa_1892_0).w;
        precise float4 fxo_precise_1901 = (asfloat(uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62)) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
        uint4 fxo_ssa_1901_0 = asuint((fxo_precise_1901));
        precise float4 fxo_precise_1909 = (asfloat(uint4(asuint(fxo_ssa_1901_0).x, asuint(fxo_ssa_1901_0).y, asuint(fxo_ssa_1901_0).z, asuint(fxo_ssa_1901_0).x)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy);
        uint4 fxo_ssa_1909_0 = asuint((fxo_precise_1909));
        uint fxo_expr_63 = asuint(fxo_ssa_1892_0).w;
        precise float4 fxo_precise_1917 = mad((-asfloat(uint4(fxo_expr_63, fxo_expr_63, fxo_expr_63, fxo_expr_63))), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        uint4 fxo_ssa_1917_0 = asuint((fxo_precise_1917));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1939 = mad(asfloat(uint4(asuint(fxo_ssa_1909_0).x, asuint(fxo_ssa_1909_0).y, asuint(fxo_ssa_1909_0).z, asuint(fxo_ssa_1909_0).x)), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        uint4 fxo_ssa_1939_0 = asuint((fxo_precise_1939));
        uint fxo_expr_64 = asuint(fxo_ssa_1917_0).w;
        precise float4 fxo_precise_1950 = (asfloat(uint4(fxo_expr_64, fxo_expr_64, fxo_expr_64, fxo_expr_64)) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww);
        uint4 fxo_ssa_1950_0 = asuint((fxo_precise_1950));
        o6.xyzw = (asuint(asfloat(uint4(fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1939_0).x, asuint(fxo_ssa_1939_0).y, asuint(fxo_ssa_1939_0).z, asuint(fxo_ssa_1950_0).w)) : asfloat(uint4(asuint(fxo_ssa_1909_0).x, asuint(fxo_ssa_1909_0).y, asuint(fxo_ssa_1909_0).z, asuint(fxo_ssa_1917_0).w))).xyzw;
        r0.xyz = asuint(fxo_ssa_1438_0).xyz;
        r0.w = fxo_tmp_ssa_s174.w;
        r1.xyz = asuint(fxo_ssa_1901_0).xyz;
        r2.xyz = asuint(fxo_ssa_1909_0).xyz;
        r2.w = asuint(fxo_ssa_1917_0).w;
        r3.xyz = asuint(fxo_tmp_ssa_s233).xyz;
        r3.w = fxo_ssa_1232_0.w;
        r4.xyz = asuint(fxo_ssa_1939_0).xyz;
        r4.w = asuint(fxo_ssa_1950_0).w;
        r5.xyzw = asuint(fxo_tmp_precise_s95).xyzw;
        r6.xyzw = asuint(fxo_tmp_precise_s302).xyzw;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;
        v6.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_lastAliveList[asuint(asuint(v6.xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s5 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzzz)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)).x)).xxyz));
        uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
        uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w, fxo_tmp_expr_s10);
        uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s8.x;
        uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
        uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
        precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)), asfloat(uint4(fxo_tmp_expr_s14.x, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.x)), asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x)));
        uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
        uint4 fxo_tmp_ssa_s17 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) : asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x))));
        uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s4.y;
        uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
        uint4 fxo_tmp_expr_s20 = (fxo_tmp_expr_s19 & (1048575u).xxxx);
        uint4 fxo_tmp_ssa_s21 = asuint((float4(uint4(fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).w;
        uint4 fxo_tmp_ssa_s29 = asuint((max(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).y;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_tmp_precise_s32 = saturate((asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w))));
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s4.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_tmp_ssa_s29.w;
        r1.xyz = fxo_tmp_ssa_s17.xyz;
        r1.w = asuint(fxo_tmp_ssa_s35).w;
        r2.x = fxo_tmp_ssa_s23.x;
        r2.y = asuint(fxo_tmp_ssa_s25).y;
        r2.z = asuint(fxo_tmp_ssa_s16).z;
        r2.w = fxo_tmp_ssa_s9.w;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s180 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
            r3.x = fxo_tmp_ssa_s181.x;
            r3.y = asuint(((0.5f).xxxx)).y;
            r3.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r2.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
            precise float4 fxo_tmp_precise_s182 = (asfloat(r0.zzzz) * asfloat(r2.yyyy));
            uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
            r0.z = fxo_tmp_ssa_s183.z;
        }
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r2.yz = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxyx)).yz;
            r3.xy = (r2.yyyy >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
            r3.xy = ((r3.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
            r3.xy = asuint((float4(f16tof32(asuint(r3.xyxx).x), f16tof32(asuint(r3.xyxx).y), f16tof32(asuint(r3.xyxx).z), f16tof32(asuint(r3.xyxx).w)))).xy;
            r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r3.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
            precise float4 fxo_tmp_precise_s184 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s185 = asuint((fxo_tmp_precise_s184));
            r3.xyz = fxo_tmp_ssa_s185.xyz;
            precise float4 fxo_tmp_precise_s186 = (asfloat(r2.zzzz) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
            r0.x = fxo_tmp_ssa_s187.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s188 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
            uint4 fxo_tmp_ssa_s189 = asuint((fxo_tmp_precise_s188));
            r2.yzw = fxo_tmp_ssa_s189.yzw;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s190 = mad(asfloat(r2.xxxx), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s191 = asuint((fxo_tmp_precise_s190));
                r0.x = fxo_tmp_ssa_s191.x;
                r0.y = ((r0.yyyy & (4293918720u).xxxx)).y;
                r0.w = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.y = (asint((r0.wwww + r0.yyyy))).y;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r3.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).x;
                r3.yz = (asint((r3.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r3.xyzw = (((r3.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
                r3.xyz = ((uint4)((asuint(r3.xyzx) ^ asuint(r5.xyzx)))).xyz;
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
                r3.xyz = (asint((r3.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
                precise float4 fxo_tmp_precise_s192 = (asfloat(r3.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s193 = asuint((fxo_tmp_precise_s192));
                r3.xyz = fxo_tmp_ssa_s193.xyz;
                r3.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r3.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xyzx)).xyz;
                r0.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
                r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
                precise float4 fxo_tmp_precise_s194 = (asfloat(r0.yyyy) * asfloat(r3.xyzx));
                uint4 fxo_tmp_ssa_s195 = asuint((fxo_tmp_precise_s194));
                r3.xyz = fxo_tmp_ssa_s195.xyz;
                r3.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzx))).xyz;
                r0.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
                r0.y = (r3.wwww >> (r0.yyyy & 31u)).y;
                r0.y = ((uint4)((asuint(r3.wwww) ^ asuint(r0.yyyy)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s196 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s197 = asuint((fxo_tmp_precise_s196));
                r0.w = fxo_tmp_ssa_s197.w;
                precise float4 fxo_tmp_expr_s198 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s199 = ((-fxo_tmp_expr_s198.xxxx) + fxo_tmp_expr_s198.yyyy);
                uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
                r2.x = fxo_tmp_ssa_s200.x;
                precise float4 fxo_tmp_precise_s201 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s202 = asuint((fxo_tmp_precise_s201));
                r0.w = fxo_tmp_ssa_s202.w;
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                r0.y = (r0.yyyy >> ((9u).xxxx & 31u)).y;
                r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
                precise float4 fxo_tmp_precise_s203 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s204 = asuint((fxo_tmp_precise_s203));
                r0.y = fxo_tmp_ssa_s204.y;
                precise float4 fxo_tmp_precise_s205 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s206 = asuint((fxo_tmp_precise_s205));
                r2.x = fxo_tmp_ssa_s206.x;
                precise float4 fxo_tmp_expr_s207 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s208 = ((-fxo_tmp_expr_s207.xxxx) + fxo_tmp_expr_s207.yyyy);
                uint4 fxo_tmp_ssa_s209 = asuint((fxo_tmp_precise_s208));
                r3.w = fxo_tmp_ssa_s209.w;
                precise float4 fxo_tmp_precise_s210 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s211 = asuint((fxo_tmp_precise_s210));
                r0.y = fxo_tmp_ssa_s211.y;
                precise float4 fxo_tmp_precise_s212 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s213 = asuint((fxo_tmp_precise_s212));
                r0.y = fxo_tmp_ssa_s213.y;
                r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.xxxx) : asfloat(r0.yyyy))).y;
                precise float4 fxo_tmp_precise_s214 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                r0.x = fxo_tmp_ssa_s215.x;
                precise float4 fxo_tmp_precise_s216 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                r0.x = fxo_tmp_ssa_s217.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s218 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                r2.yzw = fxo_tmp_ssa_s219.yzw;
            }
            else {
                r2.yzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yzw;
                r4.x = asuint(((1.0f).xxxx)).x;
            }
        }
        precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
        uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
        precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
        uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
        precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
        uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
        precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
        uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
        precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
        uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
        precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
        uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
        precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
        uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
        uint4 fxo_tmp_ssa_s50 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s51 = asuint((float4(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.y, fxo_tmp_ssa_s50.x))));
        uint4 fxo_tmp_expr_s52 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s53 = asuint((float4(uint4(fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w, fxo_tmp_expr_s52.w))));
        precise float4 fxo_tmp_precise_s54 = mad(asfloat(uint4(fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s53.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
        precise float4 fxo_tmp_precise_s56 = (asfloat(uint4(asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z)) * asfloat(r2.yzwy));
        uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
        precise float4 fxo_tmp_precise_s58 = mad(asfloat(r2.wyzw), asfloat(uint4(asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s57).x, asuint(fxo_tmp_ssa_s57).y, asuint(fxo_tmp_ssa_s57).z, asuint(fxo_tmp_ssa_s57).x))));
        uint4 fxo_tmp_ssa_s59 = asuint((fxo_tmp_precise_s58));
        precise float4 fxo_tmp_precise_s60 = mad(asfloat(r4.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s59).x, asuint(fxo_tmp_ssa_s59).y, asuint(fxo_tmp_ssa_s59).z, asuint(fxo_tmp_ssa_s59).x)));
        uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
        precise float4 fxo_tmp_precise_s62 = (asfloat(r2.wwyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s61).x, asuint(fxo_tmp_ssa_s61).x, asuint(fxo_tmp_ssa_s61).y, asuint(fxo_tmp_ssa_s61).z)));
        uint4 fxo_tmp_ssa_s63 = asuint((fxo_tmp_precise_s62));
        precise float4 fxo_tmp_precise_s64 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s61).y, asuint(fxo_tmp_ssa_s61).z, asuint(fxo_tmp_ssa_s61).x, asuint(fxo_tmp_ssa_s61).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s63).y, asuint(fxo_tmp_ssa_s63).z, asuint(fxo_tmp_ssa_s63).w, asuint(fxo_tmp_ssa_s63).y))));
        uint4 fxo_tmp_ssa_s65 = asuint((fxo_tmp_precise_s64));
        precise float4 fxo_tmp_precise_s66 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s65).x, asuint(fxo_tmp_ssa_s65).y, asuint(fxo_tmp_ssa_s65).z, asuint(fxo_tmp_ssa_s65).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s55).x, asuint(fxo_tmp_ssa_s55).y, asuint(fxo_tmp_ssa_s55).z, asuint(fxo_tmp_ssa_s55).x)));
        o2.xyz = (fxo_tmp_precise_s66).xyz;
        uint fxo_expr_13 = asuint(fxo_tmp_ssa_s49).y;
        precise float4 fxo_precise_1216 = (asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint fxo_tmp_expr_s69 = asuint(fxo_tmp_ssa_s49).x;
        precise float4 fxo_precise_1224 = mad(asfloat(uint4(fxo_tmp_expr_s69, fxo_tmp_expr_s69, fxo_tmp_expr_s69, fxo_tmp_expr_s69)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1216);
        uint fxo_tmp_expr_s71 = asuint(fxo_tmp_ssa_s49).z;
        precise float4 fxo_precise_1234 = mad(asfloat(uint4(fxo_tmp_expr_s71, fxo_tmp_expr_s71, fxo_tmp_expr_s71, fxo_tmp_expr_s71)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1224);
        precise float4 fxo_precise_1244 = (fxo_precise_1234 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_1244).xyzw;
        uint4 fxo_tmp_ssa_s74 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s75 = asuint((float4(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.y, fxo_tmp_ssa_s74.x))));
        uint4 fxo_tmp_expr_s76 = (asuint(v3.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s77 = asuint((float4(uint4(fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w, fxo_tmp_expr_s76.w))));
        precise float4 fxo_tmp_precise_s78 = mad(asfloat(uint4(fxo_tmp_ssa_s77.x, fxo_tmp_ssa_s75.y, fxo_tmp_ssa_s75.z, fxo_tmp_ssa_s77.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
        precise float4 fxo_tmp_precise_s80 = (asfloat(uint4(asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z)) * asfloat(r2.yzwy));
        uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
        precise float4 fxo_tmp_precise_s82 = mad(asfloat(r2.wyzw), asfloat(uint4(asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s81).x, asuint(fxo_tmp_ssa_s81).y, asuint(fxo_tmp_ssa_s81).z, asuint(fxo_tmp_ssa_s81).x))));
        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
        precise float4 fxo_tmp_precise_s84 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s83).x, asuint(fxo_tmp_ssa_s83).y, asuint(fxo_tmp_ssa_s83).z, asuint(fxo_tmp_ssa_s83).x)));
        uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
        precise float4 fxo_tmp_precise_s86 = (asfloat(r2.wwyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).y, asuint(fxo_tmp_ssa_s85).z)));
        uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
        precise float4 fxo_tmp_precise_s88 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s85).y, asuint(fxo_tmp_ssa_s85).z, asuint(fxo_tmp_ssa_s85).x, asuint(fxo_tmp_ssa_s85).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s87).y, asuint(fxo_tmp_ssa_s87).z, asuint(fxo_tmp_ssa_s87).w, asuint(fxo_tmp_ssa_s87).y))));
        uint4 fxo_tmp_ssa_s89 = asuint((fxo_tmp_precise_s88));
        precise float4 fxo_tmp_precise_s90 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s89).x, asuint(fxo_tmp_ssa_s89).y, asuint(fxo_tmp_ssa_s89).z, asuint(fxo_tmp_ssa_s89).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).y, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).x)));
        o3.xyz = (fxo_tmp_precise_s90).xyz;
        uint4 fxo_tmp_ssa_s91 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s92 = asuint((float4(uint4(fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.x, fxo_tmp_ssa_s91.y, fxo_tmp_ssa_s91.x))));
        uint4 fxo_tmp_expr_s93 = (asuint(v2.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s94 = asuint((float4(uint4(fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w, fxo_tmp_expr_s93.w))));
        precise float4 fxo_tmp_precise_s95 = mad(asfloat(uint4(fxo_tmp_ssa_s94.x, fxo_tmp_ssa_s92.y, fxo_tmp_ssa_s92.z, fxo_tmp_ssa_s94.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s96 = (asfloat(r2.wyzw) * fxo_tmp_precise_s95.yzwy);
        precise float4 fxo_tmp_precise_s97 = mad(asfloat(r2.zwyz), fxo_tmp_precise_s95.zwyz, (-fxo_tmp_precise_s96));
        precise float4 fxo_tmp_precise_s98 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), fxo_tmp_precise_s95, fxo_tmp_precise_s97);
        precise float4 fxo_tmp_precise_s99 = (asfloat(r2.yzyy) * fxo_tmp_precise_s98.zwzz);
        uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
        precise float4 fxo_tmp_precise_s101 = mad(asfloat(r2.wyww), fxo_tmp_precise_s98.xyxx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s100).x, asuint(fxo_tmp_ssa_s100).y, asuint(fxo_tmp_ssa_s100).x, asuint(fxo_tmp_ssa_s100).x))));
        uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
        precise float4 fxo_tmp_precise_s103 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).x)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s95.yyzy);
        o4.yz = (fxo_tmp_precise_s103).yz;
        uint4 fxo_tmp_ssa_s104 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).wwww)) ? 0xffffffffu : 0u)));
        precise float4 fxo_tmp_precise_s105 = (asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z)) + (-float4(g_fogParams.m_innerBB.x, g_fogParams.m_innerBB.y, g_fogParams.m_innerBB.z, g_fogParams.m_innerBB.w)));
        precise float4 fxo_tmp_precise_s106 = saturate((fxo_tmp_precise_s105 * float4(g_fogParams.m_outerBB.x, g_fogParams.m_outerBB.y, g_fogParams.m_outerBB.z, g_fogParams.m_outerBB.w)));
        uint4 fxo_tmp_ssa_s107 = asuint((max(fxo_tmp_precise_s106.ywyy, fxo_tmp_precise_s106.xzxx)));
        uint4 fxo_tmp_ssa_s108 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y)), asfloat(uint4(fxo_tmp_ssa_s107.x, fxo_tmp_ssa_s107.x, fxo_tmp_ssa_s107.x, fxo_tmp_ssa_s107.x)))));
        uint fxo_expr_18 = asuint(fxo_tmp_ssa_s49).y;
        precise float4 fxo_precise_1498 = mad((-asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18))), (0.001f).xxxx, float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).zzzz);
        uint4 fxo_ssa_1498_0 = asuint((fxo_precise_1498));
        uint fxo_expr_19 = asuint(fxo_ssa_1498_0).y;
        precise float4 fxo_precise_1509 = saturate((asfloat(uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_19)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).wwww));
        uint4 fxo_ssa_1509_0 = asuint((fxo_precise_1509));
        uint fxo_expr_20 = asuint(fxo_ssa_1509_0).y;
        precise float4 fxo_precise_1517 = (asfloat(uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20)) * asfloat(uint4(fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x, fxo_tmp_ssa_s108.x)));
        uint4 fxo_ssa_1517_0 = asuint((fxo_precise_1517));
        uint fxo_expr_21 = asuint(fxo_ssa_1517_0).x;
        precise float4 fxo_tmp_precise_s118 = (asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x)) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
        uint4 fxo_tmp_ssa_s119 = asuint((fxo_tmp_precise_s118));
        uint4 fxo_tmp_expr_s120 = asuint(fxo_tmp_ssa_s119);
        uint4 fxo_tmp_expr_s121 = uint4(fxo_tmp_expr_s120.x, fxo_tmp_expr_s120.y, fxo_tmp_expr_s120.z, fxo_tmp_expr_s120.x);
        float4 fxo_tmp_expr_s122 = asfloat(fxo_tmp_expr_s121);
        float4 fxo_tmp_expr_s123 = dot(fxo_tmp_expr_s122.xyz, fxo_tmp_expr_s122.xyz).xxxx;
        uint4 fxo_tmp_ssa_s124 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s123).x, asuint(fxo_tmp_expr_s123).x, asuint(fxo_tmp_expr_s123).x, asuint(fxo_tmp_expr_s123).x)))));
        uint fxo_expr_26 = asuint(fxo_tmp_ssa_s119).y;
        uint4 fxo_expr_27 = uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26);
        float4 fxo_expr_28 = abs(asfloat(fxo_expr_27));
        bool4 fxo_expr_29 = ((0.001f).xxxx < fxo_expr_28);
        float4 fxo_expr_30 = asfloat((fxo_expr_29) ? 0xffffffffu : 0u);
        uint fxo_expr_31 = asuint(fxo_tmp_ssa_s119).y;
        uint4 fxo_ssa_1560_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_30).x, asuint(fxo_expr_30).x, asuint(fxo_expr_30).x, asuint(fxo_expr_30).x))) != 0u ? asfloat(uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31)) : (0.001f).xxxx));
        precise float4 fxo_precise_1569 = (asfloat(uint4(fxo_ssa_1560_0.y, fxo_ssa_1560_0.y, fxo_ssa_1560_0.y, fxo_ssa_1560_0.y)) * float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).yyyy);
        uint4 fxo_ssa_1569_0 = asuint((fxo_precise_1569));
        uint fxo_expr_32 = asuint(fxo_ssa_1569_0).y;
        uint4 fxo_ssa_1577_0 = asuint((exp2((-asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32))))));
        precise float4 fxo_precise_1583 = ((-asfloat(uint4(fxo_ssa_1577_0.x, fxo_ssa_1577_0.x, fxo_ssa_1577_0.x, fxo_ssa_1577_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1583_0 = asuint((fxo_precise_1583));
        uint fxo_expr_33 = asuint(fxo_ssa_1583_0).x;
        precise float4 fxo_precise_1591 = (asfloat(uint4(fxo_expr_33, fxo_expr_33, fxo_expr_33, fxo_expr_33)) * float4(g_fogParamsView.x, g_fogParamsView.y, g_fogParamsView.z, g_fogParamsView.w).xxxx);
        uint4 fxo_ssa_1591_0 = asuint((fxo_precise_1591));
        uint fxo_expr_34 = asuint(fxo_ssa_1591_0).x;
        uint fxo_expr_35 = asuint(fxo_ssa_1569_0).y;
        precise float4 fxo_precise_1599 = (asfloat(uint4(fxo_expr_34, fxo_expr_34, fxo_expr_34, fxo_expr_34)) / asfloat(uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35)));
        uint4 fxo_ssa_1599_0 = asuint((fxo_precise_1599));
        precise float4 fxo_tmp_expr_s143 = asfloat(fxo_tmp_expr_s121);
        precise float4 fxo_tmp_expr_s144 = dot(fxo_tmp_expr_s143.xyz, fxo_tmp_expr_s143.xyz).xxxx;
        precise float4 fxo_tmp_precise_s145 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s144).x, asuint(fxo_tmp_expr_s144).x, asuint(fxo_tmp_expr_s144).x, asuint(fxo_tmp_expr_s144).x)), asfloat(uint4(fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z, fxo_tmp_ssa_s124.z)), (-float4(g_fogParams.m_densityHeightFalloffDistance.x, g_fogParams.m_densityHeightFalloffDistance.y, g_fogParams.m_densityHeightFalloffDistance.z, g_fogParams.m_densityHeightFalloffDistance.w).zzzz));
        uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
        uint fxo_tmp_expr_s147 = asuint(fxo_tmp_ssa_s146).x;
        uint4 fxo_tmp_ssa_s148 = asuint((max(asfloat(uint4(fxo_tmp_expr_s147, fxo_tmp_expr_s147, fxo_tmp_expr_s147, fxo_tmp_expr_s147)), (0.0f).xxxx)));
        uint fxo_expr_39 = asuint(fxo_ssa_1599_0).y;
        precise float4 fxo_precise_1624 = (asfloat(uint4(fxo_tmp_ssa_s148.x, fxo_tmp_ssa_s148.x, fxo_tmp_ssa_s148.x, fxo_tmp_ssa_s148.x)) * asfloat(uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39)));
        uint4 fxo_ssa_1624_0 = asuint((fxo_precise_1624));
        uint fxo_expr_40 = asuint(fxo_ssa_1624_0).x;
        uint4 fxo_ssa_1631_0 = asuint((exp2((-asfloat(uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40))))));
        uint4 fxo_ssa_1637_0 = asuint((min(asfloat(uint4(fxo_ssa_1631_0.x, fxo_ssa_1631_0.x, fxo_ssa_1631_0.x, fxo_ssa_1631_0.x)), (1.0f).xxxx)));
        precise float4 fxo_precise_1644 = ((-asfloat(uint4(fxo_ssa_1637_0.x, fxo_ssa_1637_0.x, fxo_ssa_1637_0.x, fxo_ssa_1637_0.x))) + (1.0f).xxxx);
        uint4 fxo_ssa_1644_0 = asuint((fxo_precise_1644));
        uint fxo_expr_41 = asuint(fxo_ssa_1644_0).x;
        precise float4 fxo_precise_1652 = ((-asfloat(uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41))) + (1.0f).xxxx);
        uint4 fxo_ssa_1652_0 = asuint((fxo_precise_1652));
        uint fxo_tmp_expr_s160 = fxo_tmp_ssa_s104.w;
        uint4 fxo_tmp_expr_s161 = uint4(fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160, fxo_tmp_expr_s160);
        uint4 fxo_expr_44 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21);
        uint4 fxo_expr_45 = (fxo_tmp_expr_s161 & fxo_expr_44);
        uint fxo_expr_46 = asuint(fxo_ssa_1652_0).y;
        uint fxo_expr_47 = asuint(fxo_ssa_1644_0).x;
        precise float4 fxo_precise_1660 = mad(asfloat(uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w)), asfloat(uint4(fxo_expr_46, fxo_expr_46, fxo_expr_46, fxo_expr_46)), asfloat(uint4(fxo_expr_47, fxo_expr_47, fxo_expr_47, fxo_expr_47)));
        uint4 fxo_ssa_1660_0 = asuint((fxo_precise_1660));
        uint fxo_expr_48 = asuint(fxo_ssa_1660_0).w;
        precise float4 fxo_precise_1669 = (asfloat(uint4(fxo_expr_48, fxo_expr_48, fxo_expr_48, fxo_expr_48)) * float4(g_fogParams.m_colorEdgeFog.x, g_fogParams.m_colorEdgeFog.y, g_fogParams.m_colorEdgeFog.z, g_fogParams.m_colorEdgeFog.w).xyzx);
        uint4 fxo_ssa_1669_0 = asuint((fxo_precise_1669));
        precise float4 fxo_precise_1677 = (asfloat(uint4(asuint(fxo_ssa_1669_0).x, asuint(fxo_ssa_1669_0).y, asuint(fxo_ssa_1669_0).z, asuint(fxo_ssa_1669_0).x)) * float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy);
        uint4 fxo_ssa_1677_0 = asuint((fxo_precise_1677));
        uint fxo_expr_49 = asuint(fxo_ssa_1660_0).w;
        precise float4 fxo_precise_1685 = mad((-asfloat(uint4(fxo_expr_49, fxo_expr_49, fxo_expr_49, fxo_expr_49))), float4(g_fogParams.m_scatterStartEnabled.x, g_fogParams.m_scatterStartEnabled.y, g_fogParams.m_scatterStartEnabled.z, g_fogParams.m_scatterStartEnabled.w).yyyy, (1.0f).xxxx);
        uint4 fxo_ssa_1685_0 = asuint((fxo_precise_1685));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_localFogForwardEnable.x, g_localFogForwardEnable.y, g_localFogForwardEnable.z, g_localFogForwardEnable.w).xxxx)) ? 0xffffffffu : 0u)));
        precise float4 fxo_precise_1707 = mad(asfloat(uint4(asuint(fxo_ssa_1677_0).x, asuint(fxo_ssa_1677_0).y, asuint(fxo_ssa_1677_0).z, asuint(fxo_ssa_1677_0).x)), float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww, float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).xyzx);
        uint4 fxo_ssa_1707_0 = asuint((fxo_precise_1707));
        uint fxo_expr_50 = asuint(fxo_ssa_1685_0).w;
        precise float4 fxo_precise_1718 = (asfloat(uint4(fxo_expr_50, fxo_expr_50, fxo_expr_50, fxo_expr_50)) * float4(g_localFogForwardParams.x, g_localFogForwardParams.y, g_localFogForwardParams.z, g_localFogForwardParams.w).wwww);
        uint4 fxo_ssa_1718_0 = asuint((fxo_precise_1718));
        o6.xyzw = (asuint(asfloat(uint4(fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w, fxo_tmp_ssa_s174.w))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1707_0).x, asuint(fxo_ssa_1707_0).y, asuint(fxo_ssa_1707_0).z, asuint(fxo_ssa_1718_0).w)) : asfloat(uint4(asuint(fxo_ssa_1677_0).x, asuint(fxo_ssa_1677_0).y, asuint(fxo_ssa_1677_0).z, asuint(fxo_ssa_1685_0).w))).xyzw;
        r0.xyz = asuint(fxo_tmp_ssa_s49).xyz;
        r0.w = fxo_tmp_ssa_s174.w;
        r1.xyz = asuint(fxo_ssa_1669_0).xyz;
        r2.xyz = asuint(fxo_ssa_1677_0).xyz;
        r2.w = asuint(fxo_ssa_1685_0).w;
        r3.xyz = asuint(fxo_ssa_1707_0).xyz;
        r3.w = asuint(fxo_ssa_1718_0).w;
        r4.xyzw = asuint(fxo_tmp_precise_s98).xyzw;
        r5.xyzw = asuint(fxo_tmp_precise_s97).xyzw;
    }
    else {
        o2.xyz = (asfloat(r3.xyzx)).xyz;
    }
    o4.x = (asfloat(r1.wwww)).x;
    o5.xyz = (asfloat(r0.xyzx)).xyz;
    o1.xy = (v4.xyxx).xy;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyz;
    output.texcoord2 = o3.xyz;
    output.texcoord3 = o4.xyz;
    output.texcoord4 = o5.xyz;
    output.texcoord5 = o6.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool ApplyFog)
{
    PS_OUTPUT_1 output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 product = tex2D(albedoSmlSampler, input.texcoord0) * g_tintColor;
    float3 value = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value1 = min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0);
    float3 sum2 = sqrt(1.0 - value1) * ((input7 ? 1.0 : -1.0) * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3);
    float value2 = rsqrt(dot(sum2, sum2));
    float3 direction = normalize(sum2);
    float value5;
    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value3 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value4 = condition1 ? transformed1 : transformed;
        float2 sum3 = floor(abs(value3.w)) * g_asmParams.xy * value4.xy + value3.xy;
        float sum4 = value3.z + value4.z;
        float sum5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4,
            int2(-1, 1)) + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4);
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(1, -1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(-1, -1));
        value5 = condition ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3,
            sum4, int2(1, 1)) + (asmDepthAtlasTextureSample1 + (asmDepthAtlasTextureSample + sum5))) * 0.2 : 1.0;
    }
    else
    {
        value5 = 1.0;
    }
    if (g_useGradient)
    {
        product *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord3.x, 0.5, g_colorOverLifetime), 0.0);
    }
    float product1 = value.y * value.y;
    float2 product2 = pow(value.z, g_gammaCorrection.x) * float2(0.5, 25.0);
    float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct = dot(-direction1, direction);
    float3 sum6 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction, direction2));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
    float sum7 = 1.0 - product1 * 0.5;
    float value6 = min(product2.x * product2.x * 3.2, 1.0);
    float3 sum8 = value6 * (product.xyz / (product.x + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum7, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, product2.x);
    float dotProduct3 = dot(g_sh9[0].wyz, direction);
    float dotProduct4 = dot(g_sh9[1].wyz, direction);
    float dotProduct5 = dot(g_sh9[2].wyz, direction);
    float4 product4 = direction.yzzx * direction.xyzz;
    float dotProduct6 = dot(g_sh9[3], product4);
    float dotProduct7 = dot(g_sh9[4], product4);
    float dotProduct8 = dot(g_sh9[5], product4);
    float3 product5 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float sum9 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value7 = max(sum7 * sum7 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(value.y * 0.675) * (sum6 - sum2 * value2)
        + direction, sum9 * value7);
    float3 product6 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float factor2 = saturate(value.x * 2.0);
    float power = pow(factor2 + abs(dotProduct1), exp2(product1 * 4.0 - 1.0));
    float product7 = product.x
        * (value.x * max(product5.x + dotProduct6 + (dotProduct3 + g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x);
    float product8 = product.y
        * (value.x * max(product5.y + dotProduct7 + (dotProduct4 + g_sh9[1].x), 0.0001) * g_sunLight.m_ambientTint.y);
    float product9 = product.z
        * (value.x * max(product5.z + dotProduct8 + (dotProduct5 + g_sh9[2].x), 0.0001) * g_sunLight.m_ambientTint.z);
    float factor3 = saturate(envBRDFLutSample.z - value6);
    float value8 = min(product2.y, 1.0);
    float3 product10 = blended
        * (sum8 * lerp(float3(product7, product8, product9), product6 * 0.125, saturate(factor2 + power - 1.0)))
        * value8;
    float sum10 = sum7 * sum7 + max(0.3 - sqrt(product1 * 0.5) * 1.3, 0.0);
    float value9 = max(sum10, 0.01597927);
    float product11 = value9 * value9;
    float product12 = product11 * product11;
    float sum11 = (factor1 * product12 - factor1) * factor1 + 1.0;
    float ratio = product12 / (sum11 * sum11 * 3.1415925);
    float product13 = sum10 * sum10;
    float product14 = product13 * 0.5;
    float sum12 = 1.0 - product13 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum12 + product14) * (factor * sum12 + product14) + 1.1755e-38);
    float3 sum13 = (1.0 - product2.x * sum8) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + product2.x
        * sum8;
    float sum14 = sum10 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float product15 = factor * (factor * -5.55473 - 6.98316);
    float value10 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float product16 = (sum14 * exp2(product15) + 1.0) * (sum14 * value10 + 1.0) * 0.3183099 * (1.0 - value6);
    float3 product17 = product3 * (product.xyz * (factor * product16) + factor * (value8 * (ratio1 * ratio) * sum13))
        * value5;
    float sum15 = product17.x + (product7 * factor3 + product10.x);
    float sum16 = product17.y + (product8 * factor3 + product10.y);
    float sum17 = product17.z + (product9 * factor3 + product10.z);
    if (ApplyFog)
    {
        sum15 = sum15 * input.texcoord5.w + input.texcoord5.x;
        sum16 = sum16 * input.texcoord5.w + input.texcoord5.y;
        sum17 = sum17 * input.texcoord5.w + input.texcoord5.z;
    }
    float power1 = pow(product.w, g_gammaCorrection.x);
    float product18 = sum15 * power1;
    float product19 = sum16 * power1;
    float product20 = sum17 * power1;
    float2 product21 = input.sv_position0.xy * g_screen.zw;
    float4 opticalDepthSample = g_opticalDepth.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product21, 0.0);
    float value15;
    if (opticalDepthSample.x != 0.0)
    {
        float sum18 = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
        float4 blended1 = lerp(g_moments.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product21, 0.0)
            / max(opticalDepthSample.x, 0.001), float4(0.0, 0.0675, 0.0, 0.0675), 0.01);
        float3 sum19 = blended1.zyw - blended1.xxy * blended1.yxy;
        float ratio2 = 1.0 / sum19.y;
        float product22 = ratio2 * sum19.x;
        float sum20 = sum18 - blended1.x;
        float product23 = sum19.y / dot(float2(-sum19.x, sum19.z), sum19.xy)
            * (sum18 * sum18 - (product22 * sum20 + blended1.y));
        float sum21 = sum20 * ratio2 - product22 * product23;
        float ratio3 = sum21 / product23;
        float product24 = ratio3 * -0.5;
        float value11 = sqrt(max(product24 * product24 - (1.0 - dot(float2(sum21, product23), blended1.xy))
            / product23, 0.0));
        float product25 = ratio3 * -0.5;
        float sum22 = product25 - value11;
        float sum23 = product25 + value11;
        bool condition2 = sum23 < sum18;
        bool condition3 = sum22 < sum18;
        float value12 = condition2 ? sum22 : condition3 ? sum18 : 0.0;
        int value13 = condition2 ? 1065353216 : condition3 && false ? -1 : 0;
        float value14 = condition2 ? 1.0 : condition3 ? 1.0 : 0.0;
        float sum24 = value12 * sum23 + blended1.y - blended1.x * (sum23 + value12);
        float product26 = (sum18 - sum22) * (sum23 - (condition2 ? sum18 : condition3 ? sum22 : 0.0));
        value15 = min(exp2(opticalDepthSample.x * -saturate(value14 * (sum24 / product26) + asfloat(value13))
            * 1.442695), 1.0);
    }
    else
    {
        value15 = 1.0;
    }
    output.sv_target0 = float4(value15 * (product18 * product18), value15 * (product19 * product19), value15
        * (product20 * product20), value15 * power1);
    output.sv_target1 = power1;
    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    return output;
}

PS_OUTPUT_2 fxo_entry4(VS_OUTPUT_1 input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool ApplyFog)
{
    PS_OUTPUT_2 output;
    float product = tex2D(albedoSmlSampler, input.texcoord0).w * g_tintColor.w;
    if (g_useGradient)
    {
        product *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord3.x, 0.5, g_colorOverLifetime), 0.0).w;
    }
    float power = pow(product, g_gammaCorrection.x);
    float product1 = log2(1.0 - min(power, 0.9980469)) * 0.6931472;
    float sum = log2(max(input.sv_position0.w, 0.1) * 10.0) * 0.15051499 - 1.0;
    float product2 = sum * sum;
    output.sv_target0 = float4(-product1 * sum, -product1 * product2, -product1 * (sum * product2), -product1
        * (product2 * product2));
    output.sv_target1 = -product1;
    output.sv_target2 = 1.0;
    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    if (power - 0.00001 < 0.0)
    {
        discard;
    }
    return output;
}

VS_OUTPUT fxo_entry5(VS_INPUT_1 input, uniform bool DissolveTestEnable, uniform int OffsetPerParticleDissolve, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        uint4 r8 = 0u;

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;
        v6.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_lastAliveList[asuint(asuint(v6.xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s5 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzzz)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)).x)).xxyz));
        uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
        uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w, fxo_tmp_expr_s10);
        uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s8.x;
        uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
        uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
        precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)), asfloat(uint4(fxo_tmp_expr_s14.x, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.x)), asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x)));
        uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
        uint4 fxo_tmp_ssa_s17 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) : asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x))));
        uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s4.y;
        uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
        uint4 fxo_tmp_expr_s20 = (fxo_tmp_expr_s19 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_tmp_ssa_s21 = asuint((float4(uint4(fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).w;
        uint4 fxo_tmp_ssa_s29 = asuint((max(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_tmp_precise_s32 = saturate((asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w))));
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_tmp_ssa_s29.w;
        r1.xyz = fxo_tmp_ssa_s17.xyz;
        r1.w = asuint(fxo_tmp_ssa_s33).w;
        r2.x = asuint(fxo_tmp_ssa_s25).x;
        r2.y = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) & uint4(1048575u, 4293918720u, 0u, 0u)).y;
        r2.z = asuint(fxo_tmp_ssa_s16).z;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_tmp_ssa_s35).x;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s326 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s327 = asuint((fxo_tmp_precise_s326));
            r4.x = fxo_tmp_ssa_s327.x;
            r4.y = asuint(((0.5f).xxxx)).y;
            r4.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s328 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s329 = asuint((fxo_tmp_precise_s328));
            r0.z = fxo_tmp_ssa_s329.z;
        }
        int4 fxo_expr_10 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_11 = (fxo_expr_10 + (2891336453u).xxxx);
        uint4 fxo_ssa_332_0 = (uint4(fxo_expr_11.w, fxo_expr_11.w, fxo_expr_11.w, fxo_expr_11.w) >> ((28u).xxxx & 31u));
        int4 fxo_expr_12 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint fxo_expr_14 = fxo_ssa_332_0.x;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        uint4 fxo_expr_16 = (fxo_expr_15 + (4u).xxxx);
        uint4 fxo_ssa_346_0 = (uint4(fxo_expr_13.w, fxo_expr_13.w, fxo_expr_13.w, fxo_expr_13.w) >> (uint4(asint(fxo_expr_16).x, asint(fxo_expr_16).x, asint(fxo_expr_16).x, asint(fxo_expr_16).x) & 31u));
        int4 fxo_expr_17 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_18 = (fxo_expr_17 + (2891336453u).xxxx);
        uint4 fxo_expr_19 = uint4(fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w);
        uint fxo_expr_20 = fxo_ssa_346_0.x;
        uint4 fxo_expr_21 = uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20);
        uint4 fxo_expr_22 = (asuint(fxo_expr_19) ^ asuint(fxo_expr_21));
        uint4 fxo_expr_23 = uint4(fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w);
        uint4 fxo_expr_24 = (fxo_expr_23 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_368_0 = (uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_25 = uint4(fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w);
        uint4 fxo_expr_26 = (fxo_expr_25 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_27 = uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w);
        uint fxo_expr_28 = fxo_ssa_368_0.x;
        uint4 fxo_expr_29 = uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28);
        uint4 fxo_expr_30 = (asuint(fxo_expr_27) ^ asuint(fxo_expr_29));
        uint4 fxo_expr_31 = uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w);
        uint4 fxo_tmp_expr_s55 = uint4(r2.y, r2.y, r2.y, r2.y);
        uint4 fxo_expr_33 = (fxo_expr_31 + fxo_tmp_expr_s55);
        int4 fxo_expr_34 = asint(fxo_expr_33);
        uint4 fxo_expr_35 = uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w);
        int4 fxo_expr_36 = (fxo_expr_35 * (747796405u).xxxx);
        int4 fxo_expr_37 = (fxo_expr_36 + (2891336453u).xxxx);
        uint4 fxo_ssa_398_0 = (uint4(fxo_expr_37.w, fxo_expr_37.w, fxo_expr_37.w, fxo_expr_37.w) >> ((28u).xxxx & 31u));
        int4 fxo_expr_38 = asint(fxo_expr_33);
        uint4 fxo_expr_39 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
        int4 fxo_expr_40 = (fxo_expr_39 * (747796405u).xxxx);
        int4 fxo_expr_41 = (fxo_expr_40 + (2891336453u).xxxx);
        uint fxo_expr_42 = fxo_ssa_398_0.x;
        uint4 fxo_expr_43 = uint4(fxo_expr_42, fxo_expr_42, fxo_expr_42, fxo_expr_42);
        uint4 fxo_expr_44 = (fxo_expr_43 + (4u).xxxx);
        uint4 fxo_ssa_412_0 = (uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w) >> (uint4(asint(fxo_expr_44).x, asint(fxo_expr_44).x, asint(fxo_expr_44).x, asint(fxo_expr_44).x) & 31u));
        int4 fxo_expr_45 = asint(fxo_expr_33);
        uint4 fxo_expr_46 = uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w);
        int4 fxo_expr_47 = (fxo_expr_46 * (747796405u).xxxx);
        int4 fxo_expr_48 = (fxo_expr_47 + (2891336453u).xxxx);
        uint4 fxo_expr_49 = uint4(fxo_expr_48.w, fxo_expr_48.w, fxo_expr_48.w, fxo_expr_48.w);
        uint fxo_expr_50 = fxo_ssa_412_0.x;
        uint4 fxo_expr_51 = uint4(fxo_expr_50, fxo_expr_50, fxo_expr_50, fxo_expr_50);
        uint4 fxo_expr_52 = (asuint(fxo_expr_49) ^ asuint(fxo_expr_51));
        uint4 fxo_expr_53 = uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w);
        uint4 fxo_expr_54 = (fxo_expr_53 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_434_0 = (uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_55 = uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w);
        uint4 fxo_expr_56 = (fxo_expr_55 * asuint((5.638329e-29f).xxxx));
        r1.w = (uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w) * asuint((5.638329e-29f).xxxx)).w;
        r2.x = (asuint(uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w)) ^ asuint(uint4(fxo_ssa_434_0.x, fxo_ssa_434_0.x, fxo_ssa_434_0.x, fxo_ssa_434_0.x))).x;
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r1.w = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).w;
            r4.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.wwww).x)).xyxx)).xy;
            r4.zw = (r4.xxxx >> (uint4(0u, 0u, 17u, 6u) & 31u)).zw;
            r4.zw = ((r4.zzzw & uint4(0u, 0u, 32752u, 32752u))).zw;
            r5.xy = asuint((float4(f16tof32(asuint(r4.zwzz).x), f16tof32(asuint(r4.zwzz).y), f16tof32(asuint(r4.zwzz).z), f16tof32(asuint(r4.zwzz).w)))).xy;
            r1.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r4.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
            r5.z = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w)))).z;
            precise float4 fxo_tmp_precise_s330 = mad(asfloat(r5.xxyz), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s331 = asuint((fxo_tmp_precise_s330));
            r4.xzw = fxo_tmp_ssa_s331.xzw;
            precise float4 fxo_tmp_precise_s332 = (asfloat(r4.yyyy) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s333 = asuint((fxo_tmp_precise_s332));
            r1.w = fxo_tmp_ssa_s333.w;
            r5.x = asuint((sin(asfloat(r1.wwww)))).x;
            r6.x = asuint((cos(asfloat(r1.wwww)))).x;
            precise float4 fxo_tmp_precise_s334 = (asfloat(r4.xzwx) * asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s335 = asuint((fxo_tmp_precise_s334));
            r4.xyz = fxo_tmp_ssa_s335.xyz;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s336 = mad(asfloat(r0.yyyy), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s337 = asuint((fxo_tmp_precise_s336));
                r0.y = fxo_tmp_ssa_s337.y;
                r2.yz = (asint((r2.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r5.xyzw = (((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r7.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
                r7.y = (((r5.zzzz * r7.xxxx) + r5.yyyy)).y;
                r7.z = (((r7.xxxx * r7.yyyy) + r5.zzzz)).z;
                r2.yzw = (r7.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
                r2.yzw = ((uint4)((asuint(r2.yyzw) ^ asuint(r7.xxyz)))).yzw;
                r5.x = (((r2.zzzz * r2.wwww) + r2.yyyy)).x;
                r5.y = (((r2.wwww * r5.xxxx) + r2.zzzz)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r2.wwww)).z;
                r2.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
                r2.yzw = (asint((r2.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
                precise float4 fxo_tmp_precise_s338 = (asfloat(r2.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s339 = asuint((fxo_tmp_precise_s338));
                r2.yzw = fxo_tmp_ssa_s339.yzw;
                r2.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r2.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
                r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                r1.w = asuint((asfloat(((asfloat(r0.wwww) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_tmp_precise_s340 = (asfloat(r0.wwww) * asfloat(r2.yyzw));
                uint4 fxo_tmp_ssa_s341 = asuint((fxo_tmp_precise_s340));
                r2.yzw = fxo_tmp_ssa_s341.yzw;
                r2.yzw = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r2.yyzw))).yzw;
                r0.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r5.wwww >> (r0.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r5.wwww) ^ asuint(r0.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
                r1.w = (asint((r1.wwww + (4u).xxxx))).w;
                r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
                r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s342 = (asfloat(r1.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s343 = asuint((fxo_tmp_precise_s342));
                r1.w = fxo_tmp_ssa_s343.w;
                precise float4 fxo_tmp_expr_s344 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s345 = ((-fxo_tmp_expr_s344.xxxx) + fxo_tmp_expr_s344.yyyy);
                uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
                r3.w = fxo_tmp_ssa_s346.w;
                precise float4 fxo_tmp_precise_s347 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
                r1.w = fxo_tmp_ssa_s348.w;
                r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r3.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (4u).xxxx))).w;
                r3.w = (r0.wwww >> (r3.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r3.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r2.x = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).x;
                r0.w = (r2.xxxx >> ((9u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s349 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
                r0.w = fxo_tmp_ssa_s350.w;
                precise float4 fxo_tmp_precise_s351 = (asfloat(r0.wwww) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
                r3.w = fxo_tmp_ssa_s352.w;
                precise float4 fxo_tmp_expr_s353 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s354 = ((-fxo_tmp_expr_s353.xxxx) + fxo_tmp_expr_s353.yyyy);
                uint4 fxo_tmp_ssa_s355 = asuint((fxo_tmp_precise_s354));
                r4.w = fxo_tmp_ssa_s355.w;
                precise float4 fxo_tmp_precise_s356 = mad(asfloat(r0.wwww), asfloat(r4.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s357 = asuint((fxo_tmp_precise_s356));
                r0.w = fxo_tmp_ssa_s357.w;
                precise float4 fxo_tmp_precise_s358 = (asfloat(r0.wwww) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s359 = asuint((fxo_tmp_precise_s358));
                r0.w = fxo_tmp_ssa_s359.w;
                r0.w = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r0.wwww))).w;
                precise float4 fxo_tmp_precise_s360 = mad(asfloat(r1.wwww), asfloat(r0.yyyy), asfloat(r0.wwww));
                uint4 fxo_tmp_ssa_s361 = asuint((fxo_tmp_precise_s360));
                r0.y = fxo_tmp_ssa_s361.y;
                precise float4 fxo_tmp_precise_s362 = (asfloat(r0.yyyy) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s363 = asuint((fxo_tmp_precise_s362));
                r0.y = fxo_tmp_ssa_s363.y;
                r5.x = asuint((sin(asfloat(r0.yyyy)))).x;
                r6.x = asuint((cos(asfloat(r0.yyyy)))).x;
                precise float4 fxo_tmp_precise_s364 = (asfloat(r2.yzwy) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s365 = asuint((fxo_tmp_precise_s364));
                r4.xyz = fxo_tmp_ssa_s365.xyz;
            }
            else {
                r4.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
                r6.x = asuint(((1.0f).xxxx)).x;
            }
        }
        precise float4 fxo_tmp_precise_s73 = (asfloat(r4.xxyz) * v0.zzxy);
        uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
        precise float4 fxo_tmp_precise_s75 = mad(asfloat(r4.zzxy), v0.xxyz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s74).y, asuint(fxo_tmp_ssa_s74).y, asuint(fxo_tmp_ssa_s74).z, asuint(fxo_tmp_ssa_s74).w))));
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        precise float4 fxo_tmp_precise_s77 = mad(asfloat(r6.xxxx), v0.yyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).z, asuint(fxo_tmp_ssa_s76).w)));
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        precise float4 fxo_tmp_precise_s79 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).w, asuint(fxo_tmp_ssa_s78).y)) * asfloat(r4.zxyz));
        uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
        precise float4 fxo_tmp_precise_s81 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).w, asuint(fxo_tmp_ssa_s78).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s80).x, asuint(fxo_tmp_ssa_s80).x, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).z))));
        uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).z, asuint(fxo_tmp_ssa_s82).w)), float4(0.0f, 2.0f, 2.0f, 2.0f), v0.xxyz);
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        precise float4 fxo_tmp_precise_s247 = (asfloat(r0.zzzz) * asfloat(uint4(asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).z, asuint(fxo_tmp_ssa_s84).w)));
        uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
        uint4 fxo_tmp_ssa_s249 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s250 = asuint((float4(uint4(fxo_tmp_ssa_s249.y, fxo_tmp_ssa_s249.y, fxo_tmp_ssa_s249.z, fxo_tmp_ssa_s249.y))));
        uint4 fxo_tmp_expr_s89 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s90 = asuint((float4(uint4(fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w))));
        precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s250.y, fxo_tmp_ssa_s250.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
        uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
        precise float4 fxo_tmp_precise_s253 = (asfloat(uint4(asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).w)) * asfloat(r4.xyzx));
        uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
        precise float4 fxo_tmp_precise_s255 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x))));
        uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
        precise float4 fxo_tmp_precise_s257 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).w, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s256).x, asuint(fxo_tmp_ssa_s256).y, asuint(fxo_tmp_ssa_s256).z, asuint(fxo_tmp_ssa_s256).x)));
        uint4 fxo_tmp_ssa_s258 = asuint((fxo_tmp_precise_s257));
        precise float4 fxo_tmp_precise_s259 = (asfloat(r4.zzxy) * asfloat(uint4(asuint(fxo_tmp_ssa_s258).x, asuint(fxo_tmp_ssa_s258).x, asuint(fxo_tmp_ssa_s258).y, asuint(fxo_tmp_ssa_s258).z)));
        uint4 fxo_tmp_ssa_s260 = asuint((fxo_tmp_precise_s259));
        precise float4 fxo_tmp_precise_s261 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s258).y, asuint(fxo_tmp_ssa_s258).z, asuint(fxo_tmp_ssa_s258).x, asuint(fxo_tmp_ssa_s258).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s260).y, asuint(fxo_tmp_ssa_s260).z, asuint(fxo_tmp_ssa_s260).w, asuint(fxo_tmp_ssa_s260).y))));
        uint4 fxo_tmp_ssa_s262 = asuint((fxo_tmp_precise_s261));
        precise float4 fxo_tmp_precise_s263 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s262).x, asuint(fxo_tmp_ssa_s262).x, asuint(fxo_tmp_ssa_s262).y, asuint(fxo_tmp_ssa_s262).z)), float4(0.0f, 2.0f, 2.0f, 2.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).w)));
        uint4 fxo_tmp_ssa_s264 = asuint((fxo_tmp_precise_s263));
        precise float4 fxo_tmp_precise_s265 = saturate(((-v5.zzzz) + (1.0f).xxxx));
        uint4 fxo_tmp_ssa_s266 = asuint((fxo_tmp_precise_s265));
        uint4 fxo_tmp_expr_s267 = asuint(fxo_tmp_ssa_s248);
        uint4 fxo_tmp_expr_s268 = uint4(fxo_tmp_expr_s267.y, fxo_tmp_expr_s267.z, fxo_tmp_expr_s267.w, fxo_tmp_expr_s267.y);
        float4 fxo_expr_62 = asfloat(fxo_tmp_expr_s268);
        float4 fxo_expr_63 = dot(fxo_expr_62.xyz, fxo_expr_62.xyz).xxxx;
        uint4 fxo_ssa_1238_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_63).w, asuint(fxo_expr_63).w, asuint(fxo_expr_63).w, asuint(fxo_expr_63).w)))));
        float4 fxo_expr_64 = asfloat(fxo_tmp_expr_s268);
        float4 fxo_expr_65 = dot(fxo_expr_64.xyz, fxo_expr_64.xyz).xxxx;
        uint4 fxo_ssa_1243_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_65).w, asuint(fxo_expr_65).w, asuint(fxo_expr_65).w, asuint(fxo_expr_65).w)))));
        precise float4 fxo_precise_1248 = (asfloat(uint4(asuint(fxo_tmp_ssa_s248).y, asuint(fxo_tmp_ssa_s248).y, asuint(fxo_tmp_ssa_s248).z, asuint(fxo_tmp_ssa_s248).w)) * asfloat(uint4(fxo_ssa_1243_0.w, fxo_ssa_1243_0.w, fxo_ssa_1243_0.w, fxo_ssa_1243_0.w)));
        uint4 fxo_ssa_1248_0 = asuint((fxo_precise_1248));
        precise float4 fxo_precise_1255 = mad(asfloat(uint4(asuint(fxo_ssa_1248_0).y, asuint(fxo_ssa_1248_0).y, asuint(fxo_ssa_1248_0).z, asuint(fxo_ssa_1248_0).w)), asfloat(uint4(fxo_ssa_1238_0.w, fxo_ssa_1238_0.w, fxo_ssa_1238_0.w, fxo_ssa_1238_0.w)), asfloat(uint4(r1.x, r1.x, r1.y, r1.z)));
        uint4 fxo_ssa_1255_0 = asuint((fxo_precise_1255));
        precise float4 fxo_tmp_precise_s277 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s278 = asuint((fxo_tmp_precise_s277));
        uint4 fxo_tmp_expr_s279 = uint4(r1.x, r1.y, r1.z, r1.x);
        precise float4 fxo_tmp_expr_s280 = dot(asfloat(fxo_tmp_expr_s279).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_tmp_precise_s281 = (asfloat(uint4(asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x, asuint(fxo_tmp_expr_s280).x)) + v5.yyyy);
        uint4 fxo_tmp_ssa_s282 = asuint((fxo_tmp_precise_s281));
        uint fxo_tmp_expr_s283 = asuint(fxo_tmp_ssa_s282).y;
        uint4 fxo_ssa_1289_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1255_0).y, asuint(fxo_ssa_1255_0).z, asuint(fxo_ssa_1255_0).w, asuint(fxo_ssa_1255_0).y)).xyz, asfloat(uint4(fxo_tmp_expr_s283, fxo_tmp_expr_s283, fxo_tmp_expr_s283, fxo_tmp_expr_s283)).xyz).xxxx));
        precise float4 fxo_precise_1296 = (asfloat(uint4(fxo_ssa_1289_0.x, fxo_ssa_1289_0.x, asuint(fxo_tmp_ssa_s282).y, asuint(fxo_tmp_ssa_s282).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
        precise float4 fxo_precise_1304 = (fxo_precise_1296 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_1314_0 = asuint((frac(fxo_precise_1304)));
        precise float4 fxo_precise_1319 = mad(asfloat(fxo_ssa_1314_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        uint fxo_tmp_expr_s289 = asuint(fxo_tmp_ssa_s278).w;
        precise float4 fxo_precise_1334 = mad(fxo_precise_1319, asfloat(uint4(fxo_tmp_expr_s289, fxo_tmp_expr_s289, fxo_tmp_expr_s289, fxo_tmp_expr_s289)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_1346_0 = asuint((frac(fxo_precise_1334)));
        precise float4 fxo_precise_1351 = mad(asfloat(fxo_ssa_1346_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_1366 = (abs(fxo_precise_1351) * abs(fxo_precise_1351));
        precise float4 fxo_precise_1375 = mad((-abs(fxo_precise_1351)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_1391 = (fxo_precise_1375 * fxo_precise_1366);
        precise float4 fxo_precise_1398 = (fxo_precise_1391.ywyy + fxo_precise_1391.xzxx);
        uint4 fxo_ssa_1398_0 = asuint((fxo_precise_1398));
        precise float4 fxo_tmp_precise_s298 = (v5.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
        uint4 fxo_tmp_ssa_s299 = asuint((fxo_tmp_precise_s298));
        uint fxo_tmp_expr_s300 = asuint(fxo_tmp_ssa_s299).z;
        precise float4 fxo_tmp_precise_s301 = (asfloat(uint4(asuint(fxo_tmp_ssa_s264).y, asuint(fxo_tmp_ssa_s264).z, asuint(fxo_tmp_ssa_s264).w, asuint(fxo_tmp_ssa_s264).y)) * asfloat(uint4(fxo_tmp_expr_s300, fxo_tmp_expr_s300, fxo_tmp_expr_s300, fxo_tmp_expr_s300)));
        uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
        uint fxo_expr_71 = asuint(fxo_ssa_1398_0).x;
        precise float4 fxo_precise_1420 = mad(asfloat(uint4(fxo_expr_71, fxo_expr_71, fxo_expr_71, fxo_expr_71)), asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).z)), asfloat(uint4(asuint(fxo_ssa_1255_0).y, asuint(fxo_ssa_1255_0).y, asuint(fxo_ssa_1255_0).z, asuint(fxo_ssa_1255_0).w)));
        uint4 fxo_ssa_1420_0 = asuint((fxo_precise_1420));
        uint fxo_tmp_expr_s306 = asuint(fxo_tmp_ssa_s266).w;
        uint fxo_expr_73 = asuint(fxo_ssa_1398_0).y;
        precise float4 fxo_precise_1429 = (asfloat(uint4(fxo_tmp_expr_s306, fxo_tmp_expr_s306, fxo_tmp_expr_s306, fxo_tmp_expr_s306)) * asfloat(uint4(fxo_expr_73, fxo_expr_73, fxo_expr_73, fxo_expr_73)));
        uint4 fxo_ssa_1429_0 = asuint((fxo_precise_1429));
        uint fxo_expr_74 = asuint(fxo_ssa_1429_0).y;
        precise float4 fxo_precise_1436 = (asfloat(uint4(fxo_expr_74, fxo_expr_74, fxo_expr_74, fxo_expr_74)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_ssa_1436_0 = asuint((fxo_precise_1436));
        precise float4 fxo_precise_1444 = mad(asfloat(uint4(asuint(fxo_ssa_1436_0).x, asuint(fxo_ssa_1436_0).x, asuint(fxo_ssa_1429_0).y, asuint(fxo_ssa_1436_0).z)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1420_0).y, asuint(fxo_ssa_1420_0).y, asuint(fxo_ssa_1420_0).z, asuint(fxo_ssa_1420_0).w)));
        uint4 fxo_ssa_1444_0 = asuint((fxo_precise_1444));
        r0.yzw = asuint(fxo_ssa_1444_0).yzw;
        r1.x = asuint(fxo_ssa_1436_0).x;
        r1.y = asuint(fxo_ssa_1429_0).y;
        r1.z = asuint(fxo_ssa_1436_0).z;
        r1.w = asuint(fxo_tmp_ssa_s266).w;
        r2.yzw = asuint(fxo_tmp_ssa_s264).yzw;
        r3.w = asuint(fxo_tmp_ssa_s278).w;
        r4.w = fxo_ssa_1238_0.w;
        r5.xyz = asuint(fxo_tmp_ssa_s302).xyz;
        r5.w = asuint(fxo_precise_1391).w;
        r6.yzw = asuint(fxo_tmp_ssa_s260).yzw;
        r7.xyzw = asuint(fxo_precise_1366).xyzw;
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).yyyy)).x) != 0u) {
            r3.y = asuint(((0.5f).xxxx)).y;
            r3.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).yyyy)).z;
            r1.xyz = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyz;
        }
        else {
            r1.xyz = asuint((float4(1.0f, 1.0f, 1.0f, 0.0f))).xyz;
        }
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).zzzz)).x) != 0u) {
            r3.y = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx)))) ? 0xffffffffu : 0u))).y;
            r3.z = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx))).z;
            r3.z = asuint((asfloat(g_particlesStatic.Load4(asuint(r3.zzzz).x)).xxxx)).z;
            r5.x = ((r3.zzzz & r3.yyyy)).x;
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).zzzz)).z;
            r3.yzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).wxyz)).yzw;
            precise float4 fxo_tmp_precise_s366 = (asfloat(r1.xyzx) * asfloat(r3.yzwy));
            uint4 fxo_tmp_ssa_s367 = asuint((fxo_tmp_precise_s366));
            r1.xyz = fxo_tmp_ssa_s367.xyz;
        }
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).yyyy)).x) != 0u) {
            r2.x = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r3.y = (r2.xxxx >> ((28u).xxxx & 31u)).y;
            r3.y = (asint((r3.yyyy + (4u).xxxx))).y;
            r3.y = (r2.xxxx >> (r3.yyyy & 31u)).y;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r3.yyyy)))).x;
            r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r3.y = (r2.xxxx >> ((22u).xxxx & 31u)).y;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r3.yyyy)))).x;
            r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
            r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s368 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s369 = asuint((fxo_tmp_precise_s368));
            r5.x = fxo_tmp_ssa_s369.x;
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).zzzz)).z;
            r5.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
            r1.w = asuint((v5.wwww)).w;
            precise float4 fxo_tmp_precise_s370 = (asfloat(r1) * asfloat(r5));
            r1.xyzw = asuint((fxo_tmp_precise_s370)).xyzw;
        }
        else {
            r1.w = asuint((v5.wwww)).w;
        }
        uint4 fxo_tmp_ssa_s104 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s105 = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)));
        if (OffsetPerParticleDissolve == 0) {
            uint4 fxo_tmp_ssa_s106 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x)).x)).xxxx));
            uint fxo_expr_75 = fxo_tmp_ssa_s106.x;
            uint4 fxo_expr_76 = uint4(fxo_expr_75, fxo_expr_75, fxo_expr_75, fxo_expr_75);
            uint fxo_expr_77 = fxo_tmp_ssa_s104.x;
            uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
            uint4 fxo_expr_79 = (fxo_expr_76 & fxo_expr_78);
            uint4 fxo_ssa_1725_0 = (uint4(fxo_expr_79.x, fxo_expr_79.x, fxo_expr_79.x, fxo_expr_79.x) >> ((24u).xxxx & 31u));
            uint4 fxo_ssa_1732_0 = asuint((float4(uint4(fxo_ssa_1725_0.y, fxo_ssa_1725_0.y, fxo_ssa_1725_0.y, fxo_ssa_1725_0.y))));
            precise float4 fxo_precise_1737 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1732_0.y, fxo_ssa_1732_0.y, fxo_ssa_1732_0.y, fxo_ssa_1732_0.y)));
            uint4 fxo_ssa_1737_0 = asuint((fxo_precise_1737));
            uint fxo_expr_80 = fxo_tmp_ssa_s106.x;
            uint4 fxo_expr_81 = uint4(fxo_expr_80, fxo_expr_80, fxo_expr_80, fxo_expr_80);
            uint fxo_expr_82 = fxo_tmp_ssa_s104.x;
            uint4 fxo_expr_83 = uint4(fxo_expr_82, fxo_expr_82, fxo_expr_82, fxo_expr_82);
            uint4 fxo_expr_84 = (fxo_expr_81 & fxo_expr_83);
            uint4 fxo_ssa_1744_0 = ((uint4)((asuint(uint4(fxo_expr_84.x, fxo_expr_84.x, fxo_expr_84.x, fxo_expr_84.x)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_ssa_1759_0 = asuint((float4(uint4(fxo_ssa_1744_0.y, fxo_ssa_1744_0.y, fxo_ssa_1744_0.z, fxo_ssa_1744_0.y))));
            precise float4 fxo_precise_1764 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1759_0.y, fxo_ssa_1759_0.y, fxo_ssa_1759_0.z, fxo_ssa_1759_0.y)));
            uint4 fxo_ssa_1764_0 = asuint((fxo_precise_1764));
            precise float4 fxo_precise_1771 = (asfloat(uint4(asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1764_0).y, asuint(fxo_ssa_1764_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
            uint4 fxo_ssa_1771_0 = asuint((fxo_precise_1771));
            uint4 fxo_ssa_1781_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1771_0).y, asuint(fxo_ssa_1771_0).z, asuint(fxo_ssa_1771_0).w, asuint(fxo_ssa_1771_0).y)) : asfloat(r1.xyzx)));
            precise float4 fxo_tmp_precise_s123 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_tmp_precise_s124 = mad(asfloat(uint4(r0.y, r0.y, r0.y, r0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s123);
            precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s124);
            precise float4 fxo_tmp_precise_s126 = (fxo_tmp_precise_s125 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
            uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s130 = asuint((float4(uint4(fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x))));
            precise float4 fxo_tmp_precise_s131 = mad(asfloat(uint4(fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
            precise float4 fxo_tmp_precise_s315 = (asfloat(uint4(asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z)) * asfloat(r4.xxyz));
            uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
            precise float4 fxo_tmp_precise_s317 = mad(asfloat(r4.zzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).w))));
            uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
            precise float4 fxo_tmp_precise_s319 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).z, asuint(fxo_tmp_ssa_s318).w)));
            uint4 fxo_tmp_ssa_s320 = asuint((fxo_tmp_precise_s319));
            precise float4 fxo_tmp_precise_s321 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s320).y, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)));
            uint4 fxo_tmp_ssa_s322 = asuint((fxo_tmp_precise_s321));
            precise float4 fxo_tmp_precise_s323 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).y, asuint(fxo_tmp_ssa_s322).z))));
            uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
            precise float4 fxo_tmp_precise_s325 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s324).y, asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)));
            o2.xyz = (fxo_tmp_precise_s325).xyz;
            uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
            uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s147 = asuint((float4(uint4(fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x))));
            precise float4 fxo_tmp_precise_s148 = mad(asfloat(uint4(fxo_tmp_ssa_s147.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s147.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_tmp_precise_s149 = (asfloat(r4.zxyz) * fxo_tmp_precise_s148.yzwy);
            precise float4 fxo_tmp_precise_s150 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s148.zwyz, (-fxo_tmp_precise_s149));
            precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s148, fxo_tmp_precise_s150);
            precise float4 fxo_tmp_precise_s152 = (asfloat(r4.xxyx) * fxo_tmp_precise_s151.zzwz);
            uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
            precise float4 fxo_tmp_precise_s154 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s151.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).y))));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s148.yyzy);
            o3.yz = (fxo_tmp_precise_s156).yz;
            r0.x = (asuint(v2.xxxx) & (255u).xxxx).x;
            r1.xyz = fxo_ssa_1781_0.xyz;
            r2.x = fxo_tmp_ssa_s104.x;
            r3.yz = asuint(fxo_tmp_ssa_s155).yz;
            r3.w = asuint(fxo_tmp_ssa_s132).w;
            r5.xyzw = asuint(fxo_tmp_precise_s126).xyzw;
            r6.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
            r7.xyzw = asuint(fxo_tmp_precise_s148).xyzw;
            r8.xyzw = asuint(fxo_tmp_precise_s150).xyzw;
        }
        else {
            if (DissolveTestEnable == true) {
                uint4 fxo_tmp_ssa_s202 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y)).x)).xxxx));
                uint fxo_expr_75 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_76 = uint4(fxo_expr_75, fxo_expr_75, fxo_expr_75, fxo_expr_75);
                uint fxo_expr_77 = fxo_tmp_ssa_s202.y;
                uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
                uint4 fxo_expr_79 = (fxo_expr_76 & fxo_expr_78);
                uint4 fxo_ssa_1725_0 = (uint4(fxo_expr_79.y, fxo_expr_79.y, fxo_expr_79.y, fxo_expr_79.y) >> ((24u).xxxx & 31u));
                uint4 fxo_ssa_1732_0 = asuint((float4(uint4(fxo_ssa_1725_0.z, fxo_ssa_1725_0.z, fxo_ssa_1725_0.z, fxo_ssa_1725_0.z))));
                precise float4 fxo_precise_1737 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1732_0.z, fxo_ssa_1732_0.z, fxo_ssa_1732_0.z, fxo_ssa_1732_0.z)));
                uint4 fxo_ssa_1737_0 = asuint((fxo_precise_1737));
                uint fxo_expr_80 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_81 = uint4(fxo_expr_80, fxo_expr_80, fxo_expr_80, fxo_expr_80);
                uint fxo_expr_82 = fxo_tmp_ssa_s202.y;
                uint4 fxo_expr_83 = uint4(fxo_expr_82, fxo_expr_82, fxo_expr_82, fxo_expr_82);
                uint4 fxo_expr_84 = (fxo_expr_81 & fxo_expr_83);
                uint4 fxo_ssa_1744_0 = ((uint4)((asuint(uint4(fxo_expr_84.y, fxo_expr_84.y, fxo_expr_84.y, fxo_expr_84.y)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_ssa_1759_0 = asuint((float4(uint4(fxo_ssa_1744_0.y, fxo_ssa_1744_0.y, fxo_ssa_1744_0.z, fxo_ssa_1744_0.y))));
                precise float4 fxo_precise_1764 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1759_0.y, fxo_ssa_1759_0.y, fxo_ssa_1759_0.z, fxo_ssa_1759_0.y)));
                uint4 fxo_ssa_1764_0 = asuint((fxo_precise_1764));
                precise float4 fxo_precise_1771 = (asfloat(uint4(asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1764_0).y, asuint(fxo_ssa_1764_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
                uint4 fxo_ssa_1771_0 = asuint((fxo_precise_1771));
                uint4 fxo_ssa_1781_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1771_0).y, asuint(fxo_ssa_1771_0).z, asuint(fxo_ssa_1771_0).w, asuint(fxo_ssa_1771_0).y)) : asfloat(r1.xyzx)));
                precise float4 fxo_tmp_precise_s217 = (asfloat(r0.zzzz) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(r0.yyyy), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s217);
                precise float4 fxo_tmp_precise_s219 = mad(asfloat(r0.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s218);
                precise float4 fxo_tmp_precise_s220 = (fxo_tmp_precise_s219 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
                uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s130 = asuint((float4(uint4(fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x))));
                precise float4 fxo_tmp_precise_s131 = mad(asfloat(uint4(fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                precise float4 fxo_tmp_precise_s315 = (asfloat(uint4(asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z)) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
                precise float4 fxo_tmp_precise_s317 = mad(asfloat(r4.zzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).w))));
                uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
                precise float4 fxo_tmp_precise_s319 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).z, asuint(fxo_tmp_ssa_s318).w)));
                uint4 fxo_tmp_ssa_s320 = asuint((fxo_tmp_precise_s319));
                precise float4 fxo_tmp_precise_s321 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s320).y, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)));
                uint4 fxo_tmp_ssa_s322 = asuint((fxo_tmp_precise_s321));
                precise float4 fxo_tmp_precise_s323 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).y, asuint(fxo_tmp_ssa_s322).z))));
                uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
                precise float4 fxo_tmp_precise_s325 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s324).y, asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)));
                o2.xyz = (fxo_tmp_precise_s325).xyz;
                uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
                uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s147 = asuint((float4(uint4(fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x))));
                precise float4 fxo_tmp_precise_s148 = mad(asfloat(uint4(fxo_tmp_ssa_s147.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s147.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_tmp_precise_s149 = (asfloat(r4.zxyz) * fxo_tmp_precise_s148.yzwy);
                precise float4 fxo_tmp_precise_s150 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s148.zwyz, (-fxo_tmp_precise_s149));
                precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s148, fxo_tmp_precise_s150);
                precise float4 fxo_tmp_precise_s152 = (asfloat(r4.xxyx) * fxo_tmp_precise_s151.zzwz);
                uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
                precise float4 fxo_tmp_precise_s154 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s151.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).y))));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s148.yyzy);
                o3.yz = (fxo_tmp_precise_s156).yz;
                uint4 fxo_tmp_ssa_s245 = asuint((float4(r0.xxxx)));
                precise float4 fxo_tmp_precise_s246 = mad(asfloat(uint4(fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v4.xyxx);
                o4.xy = (fxo_tmp_precise_s246).xy;
                r0.x = fxo_tmp_ssa_s245.x;
                r1.xyz = fxo_ssa_1781_0.xyz;
                r2.x = (asuint(v2.xxxx) & (255u).xxxx).x;
                r3.yz = asuint(fxo_tmp_ssa_s155).yz;
                r3.w = asuint(fxo_tmp_ssa_s132).w;
                r5.xyzw = asuint(fxo_tmp_precise_s220).xyzw;
                r6.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
                r7.xyzw = asuint(fxo_tmp_precise_s148).xyzw;
                r8.xyzw = asuint(fxo_tmp_precise_s150).xyzw;
            }
            else {
                uint4 fxo_tmp_ssa_s106 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x)).x)).xxxx));
                uint fxo_expr_75 = fxo_tmp_ssa_s106.x;
                uint4 fxo_expr_76 = uint4(fxo_expr_75, fxo_expr_75, fxo_expr_75, fxo_expr_75);
                uint fxo_expr_77 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
                uint4 fxo_expr_79 = (fxo_expr_76 & fxo_expr_78);
                uint4 fxo_ssa_1725_0 = (uint4(fxo_expr_79.x, fxo_expr_79.x, fxo_expr_79.x, fxo_expr_79.x) >> ((24u).xxxx & 31u));
                uint4 fxo_ssa_1732_0 = asuint((float4(uint4(fxo_ssa_1725_0.y, fxo_ssa_1725_0.y, fxo_ssa_1725_0.y, fxo_ssa_1725_0.y))));
                precise float4 fxo_precise_1737 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1732_0.y, fxo_ssa_1732_0.y, fxo_ssa_1732_0.y, fxo_ssa_1732_0.y)));
                uint4 fxo_ssa_1737_0 = asuint((fxo_precise_1737));
                uint fxo_expr_80 = fxo_tmp_ssa_s106.x;
                uint4 fxo_expr_81 = uint4(fxo_expr_80, fxo_expr_80, fxo_expr_80, fxo_expr_80);
                uint fxo_expr_82 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_83 = uint4(fxo_expr_82, fxo_expr_82, fxo_expr_82, fxo_expr_82);
                uint4 fxo_expr_84 = (fxo_expr_81 & fxo_expr_83);
                uint4 fxo_ssa_1744_0 = ((uint4)((asuint(uint4(fxo_expr_84.x, fxo_expr_84.x, fxo_expr_84.x, fxo_expr_84.x)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_ssa_1759_0 = asuint((float4(uint4(fxo_ssa_1744_0.y, fxo_ssa_1744_0.y, fxo_ssa_1744_0.z, fxo_ssa_1744_0.y))));
                precise float4 fxo_precise_1764 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1759_0.y, fxo_ssa_1759_0.y, fxo_ssa_1759_0.z, fxo_ssa_1759_0.y)));
                uint4 fxo_ssa_1764_0 = asuint((fxo_precise_1764));
                precise float4 fxo_precise_1771 = (asfloat(uint4(asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1737_0).x, asuint(fxo_ssa_1764_0).y, asuint(fxo_ssa_1764_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
                uint4 fxo_ssa_1771_0 = asuint((fxo_precise_1771));
                uint4 fxo_ssa_1781_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1771_0).y, asuint(fxo_ssa_1771_0).z, asuint(fxo_ssa_1771_0).w, asuint(fxo_ssa_1771_0).y)) : asfloat(r1.xyzx)));
                precise float4 fxo_tmp_precise_s123 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_tmp_precise_s124 = mad(asfloat(uint4(r0.y, r0.y, r0.y, r0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s123);
                precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s124);
                precise float4 fxo_tmp_precise_s126 = (fxo_tmp_precise_s125 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
                uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s130 = asuint((float4(uint4(fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x))));
                precise float4 fxo_tmp_precise_s131 = mad(asfloat(uint4(fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                precise float4 fxo_tmp_precise_s315 = (asfloat(uint4(asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z)) * asfloat(r4.xxyz));
                uint4 fxo_tmp_ssa_s316 = asuint((fxo_tmp_precise_s315));
                precise float4 fxo_tmp_precise_s317 = mad(asfloat(r4.zzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).y, asuint(fxo_tmp_ssa_s316).z, asuint(fxo_tmp_ssa_s316).w))));
                uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
                precise float4 fxo_tmp_precise_s319 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).y, asuint(fxo_tmp_ssa_s318).z, asuint(fxo_tmp_ssa_s318).w)));
                uint4 fxo_tmp_ssa_s320 = asuint((fxo_tmp_precise_s319));
                precise float4 fxo_tmp_precise_s321 = (asfloat(r4.zxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s320).y, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)));
                uint4 fxo_tmp_ssa_s322 = asuint((fxo_tmp_precise_s321));
                precise float4 fxo_tmp_precise_s323 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).z, asuint(fxo_tmp_ssa_s320).w, asuint(fxo_tmp_ssa_s320).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).x, asuint(fxo_tmp_ssa_s322).y, asuint(fxo_tmp_ssa_s322).z))));
                uint4 fxo_tmp_ssa_s324 = asuint((fxo_tmp_precise_s323));
                precise float4 fxo_tmp_precise_s325 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s324).y, asuint(fxo_tmp_ssa_s324).z, asuint(fxo_tmp_ssa_s324).w, asuint(fxo_tmp_ssa_s324).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)));
                o2.xyz = (fxo_tmp_precise_s325).xyz;
                uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
                uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s147 = asuint((float4(uint4(fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x))));
                precise float4 fxo_tmp_precise_s148 = mad(asfloat(uint4(fxo_tmp_ssa_s147.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s147.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_tmp_precise_s149 = (asfloat(r4.zxyz) * fxo_tmp_precise_s148.yzwy);
                precise float4 fxo_tmp_precise_s150 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s148.zwyz, (-fxo_tmp_precise_s149));
                precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s148, fxo_tmp_precise_s150);
                precise float4 fxo_tmp_precise_s152 = (asfloat(r4.xxyx) * fxo_tmp_precise_s151.zzwz);
                uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
                precise float4 fxo_tmp_precise_s154 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s151.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).y))));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s148.yyzy);
                o3.yz = (fxo_tmp_precise_s156).yz;
                r0.x = (asuint(v2.xxxx) & (255u).xxxx).x;
                r1.xyz = fxo_ssa_1781_0.xyz;
                r2.x = fxo_tmp_ssa_s104.x;
                r3.yz = asuint(fxo_tmp_ssa_s155).yz;
                r3.w = asuint(fxo_tmp_ssa_s132).w;
                r5.xyzw = asuint(fxo_tmp_precise_s126).xyzw;
                r6.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
                r7.xyzw = asuint(fxo_tmp_precise_s148).xyzw;
                r8.xyzw = asuint(fxo_tmp_precise_s150).xyzw;
            }
        }
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {

        v0.xyzw = input.position0;
        v1.x = asfloat(input.normal0);
        v2.x = asfloat(input.binormal0);
        v3.x = asfloat(input.tangent0);
        v4.xy = input.texcoord0;
        v5.xyzw = input.color0;
        v6.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_lastAliveList[asuint(asuint(v6.xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).xyzx));
        uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s5 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
        uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)).x)).xxxx));
        uint4 fxo_tmp_ssa_s7 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
        uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzzz)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)).x)).xxyz));
        uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
        uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w, fxo_tmp_expr_s10);
        uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s8.x;
        uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
        uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
        precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)), asfloat(uint4(fxo_tmp_expr_s14.x, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.x)), asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x)));
        uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
        uint4 fxo_tmp_ssa_s17 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) : asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x))));
        uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s4.y;
        uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
        uint4 fxo_tmp_expr_s20 = (fxo_tmp_expr_s19 & uint4(1048575u, 4293918720u, 0u, 0u));
        uint4 fxo_tmp_ssa_s21 = asuint((float4(uint4(fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x, fxo_tmp_expr_s20.x))));
        uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y, fxo_tmp_ssa_s22.y))));
        precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y, fxo_tmp_ssa_s23.y)) * (0.024420027f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).w;
        uint4 fxo_tmp_ssa_s29 = asuint((max(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28)), (0.0f).xxxx)));
        uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).x;
        uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
        precise float4 fxo_tmp_precise_s32 = saturate((asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w))));
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))) + (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        r0.x = fxo_tmp_ssa_s1.x;
        r0.y = fxo_tmp_ssa_s23.y;
        r0.z = fxo_tmp_ssa_s6.z;
        r0.w = fxo_tmp_ssa_s29.w;
        r1.xyz = fxo_tmp_ssa_s17.xyz;
        r1.w = asuint(fxo_tmp_ssa_s33).w;
        r2.x = asuint(fxo_tmp_ssa_s25).x;
        r2.y = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) & uint4(1048575u, 4293918720u, 0u, 0u)).y;
        r2.z = asuint(fxo_tmp_ssa_s16).z;
        r2.w = fxo_tmp_ssa_s9.w;
        r3.x = asuint(fxo_tmp_ssa_s35).x;
        if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
            precise float4 fxo_tmp_precise_s157 = mad(asfloat(r3.xxxx), (0.984375f).xxxx, (0.0078125f).xxxx);
            uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
            r4.x = fxo_tmp_ssa_s158.x;
            r4.y = asuint(((0.5f).xxxx)).y;
            r4.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
            r1.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r4.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            precise float4 fxo_tmp_precise_s159 = (asfloat(r0.zzzz) * asfloat(r1.wwww));
            uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
            r0.z = fxo_tmp_ssa_s160.z;
        }
        int4 fxo_expr_10 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_11 = (fxo_expr_10 + (2891336453u).xxxx);
        uint4 fxo_ssa_328_0 = (uint4(fxo_expr_11.w, fxo_expr_11.w, fxo_expr_11.w, fxo_expr_11.w) >> ((28u).xxxx & 31u));
        int4 fxo_expr_12 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_13 = (fxo_expr_12 + (2891336453u).xxxx);
        uint fxo_expr_14 = fxo_ssa_328_0.x;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        uint4 fxo_expr_16 = (fxo_expr_15 + (4u).xxxx);
        uint4 fxo_ssa_342_0 = (uint4(fxo_expr_13.w, fxo_expr_13.w, fxo_expr_13.w, fxo_expr_13.w) >> (uint4(asint(fxo_expr_16).x, asint(fxo_expr_16).x, asint(fxo_expr_16).x, asint(fxo_expr_16).x) & 31u));
        int4 fxo_expr_17 = (r0.zzzz * (747796405u).xxxx);
        int4 fxo_expr_18 = (fxo_expr_17 + (2891336453u).xxxx);
        uint4 fxo_expr_19 = uint4(fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w);
        uint fxo_expr_20 = fxo_ssa_342_0.x;
        uint4 fxo_expr_21 = uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20);
        uint4 fxo_expr_22 = (asuint(fxo_expr_19) ^ asuint(fxo_expr_21));
        uint4 fxo_expr_23 = uint4(fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w);
        uint4 fxo_expr_24 = (fxo_expr_23 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_364_0 = (uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_25 = uint4(fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w, fxo_expr_22.w);
        uint4 fxo_expr_26 = (fxo_expr_25 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_expr_27 = uint4(fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w, fxo_expr_26.w);
        uint fxo_expr_28 = fxo_ssa_364_0.x;
        uint4 fxo_expr_29 = uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28);
        uint4 fxo_expr_30 = (asuint(fxo_expr_27) ^ asuint(fxo_expr_29));
        uint4 fxo_expr_31 = uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w);
        uint4 fxo_tmp_expr_s55 = uint4(r2.y, r2.y, r2.y, r2.y);
        uint4 fxo_expr_33 = (fxo_expr_31 + fxo_tmp_expr_s55);
        int4 fxo_expr_34 = asint(fxo_expr_33);
        uint4 fxo_expr_35 = uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w);
        int4 fxo_expr_36 = (fxo_expr_35 * (747796405u).xxxx);
        int4 fxo_expr_37 = (fxo_expr_36 + (2891336453u).xxxx);
        uint4 fxo_ssa_394_0 = (uint4(fxo_expr_37.w, fxo_expr_37.w, fxo_expr_37.w, fxo_expr_37.w) >> ((28u).xxxx & 31u));
        int4 fxo_expr_38 = asint(fxo_expr_33);
        uint4 fxo_expr_39 = uint4(fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w, fxo_expr_38.w);
        int4 fxo_expr_40 = (fxo_expr_39 * (747796405u).xxxx);
        int4 fxo_expr_41 = (fxo_expr_40 + (2891336453u).xxxx);
        uint fxo_expr_42 = fxo_ssa_394_0.x;
        uint4 fxo_expr_43 = uint4(fxo_expr_42, fxo_expr_42, fxo_expr_42, fxo_expr_42);
        uint4 fxo_expr_44 = (fxo_expr_43 + (4u).xxxx);
        uint4 fxo_ssa_408_0 = (uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w) >> (uint4(asint(fxo_expr_44).x, asint(fxo_expr_44).x, asint(fxo_expr_44).x, asint(fxo_expr_44).x) & 31u));
        int4 fxo_expr_45 = asint(fxo_expr_33);
        uint4 fxo_expr_46 = uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w);
        int4 fxo_expr_47 = (fxo_expr_46 * (747796405u).xxxx);
        int4 fxo_expr_48 = (fxo_expr_47 + (2891336453u).xxxx);
        uint4 fxo_expr_49 = uint4(fxo_expr_48.w, fxo_expr_48.w, fxo_expr_48.w, fxo_expr_48.w);
        uint fxo_expr_50 = fxo_ssa_408_0.x;
        uint4 fxo_expr_51 = uint4(fxo_expr_50, fxo_expr_50, fxo_expr_50, fxo_expr_50);
        uint4 fxo_expr_52 = (asuint(fxo_expr_49) ^ asuint(fxo_expr_51));
        uint4 fxo_expr_53 = uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w);
        uint4 fxo_expr_54 = (fxo_expr_53 * asuint((5.638329e-29f).xxxx));
        uint4 fxo_ssa_430_0 = (uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w) >> ((22u).xxxx & 31u));
        uint4 fxo_expr_55 = uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w);
        uint4 fxo_expr_56 = (fxo_expr_55 * asuint((5.638329e-29f).xxxx));
        r1.w = (uint4(fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w, fxo_expr_52.w) * asuint((5.638329e-29f).xxxx)).w;
        r2.x = (asuint(uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w)) ^ asuint(uint4(fxo_ssa_430_0.x, fxo_ssa_430_0.x, fxo_ssa_430_0.x, fxo_ssa_430_0.x))).x;
        if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
            r1.w = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).w;
            r4.xy = asuint((asfloat(g_particlesStatic.Load4(asuint(r1.wwww).x)).xyxx)).xy;
            r4.zw = (r4.xxxx >> (uint4(0u, 0u, 17u, 6u) & 31u)).zw;
            r4.zw = ((r4.zzzw & uint4(0u, 0u, 32752u, 32752u))).zw;
            r5.xy = asuint((float4(f16tof32(asuint(r4.zwzz).x), f16tof32(asuint(r4.zwzz).y), f16tof32(asuint(r4.zwzz).z), f16tof32(asuint(r4.zwzz).w)))).xy;
            r1.w = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r4.xxxx) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).w;
            r5.z = asuint((float4(f16tof32(asuint(r1.wwww).x), f16tof32(asuint(r1.wwww).y), f16tof32(asuint(r1.wwww).z), f16tof32(asuint(r1.wwww).w)))).z;
            precise float4 fxo_tmp_precise_s161 = mad(asfloat(r5.xxyz), float4(2.0f, 0.0f, 2.0f, 2.0f), float4(-1.0f, 0.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
            r4.xzw = fxo_tmp_ssa_s162.xzw;
            precise float4 fxo_tmp_precise_s163 = (asfloat(r4.yyyy) * (3.1415927f).xxxx);
            uint4 fxo_tmp_ssa_s164 = asuint((fxo_tmp_precise_s163));
            r1.w = fxo_tmp_ssa_s164.w;
            r5.x = asuint((sin(asfloat(r1.wwww)))).x;
            r6.x = asuint((cos(asfloat(r1.wwww)))).x;
            precise float4 fxo_tmp_precise_s165 = (asfloat(r4.xzwx) * asfloat(r5.xxxx));
            uint4 fxo_tmp_ssa_s166 = asuint((fxo_tmp_precise_s165));
            r4.xyz = fxo_tmp_ssa_s166.xyz;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
                precise float4 fxo_tmp_precise_s167 = mad(asfloat(r0.yyyy), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
                uint4 fxo_tmp_ssa_s168 = asuint((fxo_tmp_precise_s167));
                r0.y = fxo_tmp_ssa_s168.y;
                r2.yz = (asint((r2.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
                r5.xyzw = (((r2.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
                r7.x = (((r5.yyyy * r5.zzzz) + r5.xxxx)).x;
                r7.y = (((r5.zzzz * r7.xxxx) + r5.yyyy)).y;
                r7.z = (((r7.xxxx * r7.yyyy) + r5.zzzz)).z;
                r2.yzw = (r7.xxyz >> (uint4(0u, 16u, 16u, 16u) & 31u)).yzw;
                r2.yzw = ((uint4)((asuint(r2.yyzw) ^ asuint(r7.xxyz)))).yzw;
                r5.x = (((r2.zzzz * r2.wwww) + r2.yyyy)).x;
                r5.y = (((r2.wwww * r5.xxxx) + r2.zzzz)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r2.wwww)).z;
                r2.yzw = (r5.xxyz >> (uint4(0u, 9u, 9u, 9u) & 31u)).yzw;
                r2.yzw = (asint((r2.yyzw + uint4(0u, 1065353216u, 1065353216u, 1065353216u)))).yzw;
                precise float4 fxo_tmp_precise_s169 = (asfloat(r2.yyzw) + float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s170 = asuint((fxo_tmp_precise_s169));
                r2.yzw = fxo_tmp_ssa_s170.yzw;
                r2.yzw = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r2.yyzw) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xxyz)).yzw;
                r0.w = asuint((dot(asfloat(r2.yzwy).xyz, asfloat(r2.yzwy).xyz).xxxx)).w;
                r1.w = asuint((asfloat(((asfloat(r0.wwww) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
                precise float4 fxo_tmp_precise_s171 = (asfloat(r0.wwww) * asfloat(r2.yyzw));
                uint4 fxo_tmp_ssa_s172 = asuint((fxo_tmp_precise_s171));
                r2.yzw = fxo_tmp_ssa_s172.yzw;
                r2.yzw = asuint((asuint(asfloat(r1.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r2.yyzw))).yzw;
                r0.w = (r5.wwww >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r5.wwww >> (r0.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r5.wwww) ^ asuint(r0.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r1.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
                r1.w = (asint((r1.wwww + (4u).xxxx))).w;
                r1.w = (r0.wwww >> (r1.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r1.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r1.wwww)))).w;
                r1.w = (r0.wwww >> ((9u).xxxx & 31u)).w;
                r1.w = (asint((r1.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s173 = (asfloat(r1.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s174 = asuint((fxo_tmp_precise_s173));
                r1.w = fxo_tmp_ssa_s174.w;
                precise float4 fxo_tmp_expr_s175 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s176 = ((-fxo_tmp_expr_s175.xxxx) + fxo_tmp_expr_s175.yyyy);
                uint4 fxo_tmp_ssa_s177 = asuint((fxo_tmp_precise_s176));
                r3.w = fxo_tmp_ssa_s177.w;
                precise float4 fxo_tmp_precise_s178 = mad(asfloat(r1.wwww), asfloat(r3.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                uint4 fxo_tmp_ssa_s179 = asuint((fxo_tmp_precise_s178));
                r1.w = fxo_tmp_ssa_s179.w;
                r0.w = (((r0.wwww * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r3.w = (r0.wwww >> ((28u).xxxx & 31u)).w;
                r3.w = (asint((r3.wwww + (4u).xxxx))).w;
                r3.w = (r0.wwww >> (r3.wwww & 31u)).w;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r3.w = (r0.wwww >> ((22u).xxxx & 31u)).w;
                r2.x = ((uint4)((asuint(r0.wwww) ^ asuint(r3.wwww)))).x;
                r0.w = (r2.xxxx >> ((9u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                precise float4 fxo_tmp_precise_s180 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s181 = asuint((fxo_tmp_precise_s180));
                r0.w = fxo_tmp_ssa_s181.w;
                precise float4 fxo_tmp_precise_s182 = (asfloat(r0.wwww) * (6.2831855f).xxxx);
                uint4 fxo_tmp_ssa_s183 = asuint((fxo_tmp_precise_s182));
                r3.w = fxo_tmp_ssa_s183.w;
                precise float4 fxo_tmp_expr_s184 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s185 = ((-fxo_tmp_expr_s184.xxxx) + fxo_tmp_expr_s184.yyyy);
                uint4 fxo_tmp_ssa_s186 = asuint((fxo_tmp_precise_s185));
                r4.w = fxo_tmp_ssa_s186.w;
                precise float4 fxo_tmp_precise_s187 = mad(asfloat(r0.wwww), asfloat(r4.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s188 = asuint((fxo_tmp_precise_s187));
                r0.w = fxo_tmp_ssa_s188.w;
                precise float4 fxo_tmp_precise_s189 = (asfloat(r0.wwww) * (0.017453292f).xxxx);
                uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                r0.w = fxo_tmp_ssa_s190.w;
                r0.w = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r0.wwww))).w;
                precise float4 fxo_tmp_precise_s191 = mad(asfloat(r1.wwww), asfloat(r0.yyyy), asfloat(r0.wwww));
                uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
                r0.y = fxo_tmp_ssa_s192.y;
                precise float4 fxo_tmp_precise_s193 = (asfloat(r0.yyyy) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s194 = asuint((fxo_tmp_precise_s193));
                r0.y = fxo_tmp_ssa_s194.y;
                r5.x = asuint((sin(asfloat(r0.yyyy)))).x;
                r6.x = asuint((cos(asfloat(r0.yyyy)))).x;
                precise float4 fxo_tmp_precise_s195 = (asfloat(r2.yzwy) * asfloat(r5.xxxx));
                uint4 fxo_tmp_ssa_s196 = asuint((fxo_tmp_precise_s195));
                r4.xyz = fxo_tmp_ssa_s196.xyz;
            }
            else {
                r4.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
                r6.x = asuint(((1.0f).xxxx)).x;
            }
        }
        precise float4 fxo_tmp_precise_s73 = (asfloat(r4.xxyz) * v0.zzxy);
        uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
        precise float4 fxo_tmp_precise_s75 = mad(asfloat(r4.zzxy), v0.xxyz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s74).y, asuint(fxo_tmp_ssa_s74).y, asuint(fxo_tmp_ssa_s74).z, asuint(fxo_tmp_ssa_s74).w))));
        uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
        precise float4 fxo_tmp_precise_s77 = mad(asfloat(r6.xxxx), v0.yyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).y, asuint(fxo_tmp_ssa_s76).z, asuint(fxo_tmp_ssa_s76).w)));
        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
        precise float4 fxo_tmp_precise_s79 = (asfloat(uint4(asuint(fxo_tmp_ssa_s78).y, asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).w, asuint(fxo_tmp_ssa_s78).y)) * asfloat(r4.zxyz));
        uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
        precise float4 fxo_tmp_precise_s81 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).z, asuint(fxo_tmp_ssa_s78).w, asuint(fxo_tmp_ssa_s78).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s80).x, asuint(fxo_tmp_ssa_s80).x, asuint(fxo_tmp_ssa_s80).y, asuint(fxo_tmp_ssa_s80).z))));
        uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
        precise float4 fxo_tmp_precise_s83 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).z, asuint(fxo_tmp_ssa_s82).w)), float4(0.0f, 2.0f, 2.0f, 2.0f), v0.xxyz);
        uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
        precise float4 fxo_tmp_precise_s85 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).y, asuint(fxo_tmp_ssa_s84).z, asuint(fxo_tmp_ssa_s84).w)), asfloat(r0.zzzz), asfloat(r1.xxyz));
        uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
        uint4 fxo_tmp_ssa_s87 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_ssa_s88 = asuint((float4(uint4(fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s87.x))));
        uint4 fxo_tmp_expr_s89 = (asuint(v1.xxxx) & (255u).xxxx);
        uint4 fxo_tmp_ssa_s90 = asuint((float4(uint4(fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w, fxo_tmp_expr_s89.w))));
        precise float4 fxo_tmp_precise_s91 = mad(asfloat(uint4(fxo_tmp_ssa_s90.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s90.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
        precise float4 fxo_tmp_precise_s93 = (asfloat(uint4(asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y)) * asfloat(r4.xxyz));
        uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
        precise float4 fxo_tmp_precise_s95 = mad(asfloat(r4.zzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s94).y, asuint(fxo_tmp_ssa_s94).y, asuint(fxo_tmp_ssa_s94).z, asuint(fxo_tmp_ssa_s94).w))));
        uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
        precise float4 fxo_tmp_precise_s97 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x)), asfloat(uint4(asuint(fxo_tmp_ssa_s96).y, asuint(fxo_tmp_ssa_s96).y, asuint(fxo_tmp_ssa_s96).z, asuint(fxo_tmp_ssa_s96).w)));
        uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
        precise float4 fxo_tmp_precise_s99 = (asfloat(uint4(asuint(fxo_tmp_ssa_s98).y, asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).w, asuint(fxo_tmp_ssa_s98).y)) * asfloat(r4.zxyz));
        uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
        precise float4 fxo_tmp_precise_s101 = mad(asfloat(r4.yyzx), asfloat(uint4(asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).z, asuint(fxo_tmp_ssa_s98).w, asuint(fxo_tmp_ssa_s98).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s100).x, asuint(fxo_tmp_ssa_s100).x, asuint(fxo_tmp_ssa_s100).y, asuint(fxo_tmp_ssa_s100).z))));
        uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
        precise float4 fxo_tmp_precise_s103 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).w, asuint(fxo_tmp_ssa_s102).y)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s92).x, asuint(fxo_tmp_ssa_s92).y, asuint(fxo_tmp_ssa_s92).z, asuint(fxo_tmp_ssa_s92).x)));
        o1.xyz = (fxo_tmp_precise_s103).xyz;
        r0.yzw = asuint(fxo_tmp_ssa_s86).yzw;
        r1.xyz = asuint(fxo_tmp_ssa_s92).xyz;
        r1.w = (asuint(v1.xxxx) & (255u).xxxx).w;
        r2.yzw = asuint(fxo_tmp_ssa_s102).yzw;
        r5.xyz = asuint(fxo_tmp_ssa_s100).xyz;
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).yyyy)).x) != 0u) {
            r3.y = asuint(((0.5f).xxxx)).y;
            r3.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).yyyy)).z;
            r1.xyz = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyz;
        }
        else {
            r1.xyz = asuint((float4(1.0f, 1.0f, 1.0f, 0.0f))).xyz;
        }
        if (asuint((asuint(float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).zzzz)).x) != 0u) {
            r2.y = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx)))) ? 0xffffffffu : 0u))).y;
            r2.z = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[3][0]), asfloat(g_fieldOffsets[3][1]), asfloat(g_fieldOffsets[3][2]), asfloat(g_fieldOffsets[3][3])).xxxx))).z;
            r2.z = asuint((asfloat(g_particlesStatic.Load4(asuint(r2.zzzz).x)).xxxx)).z;
            r5.x = ((r2.zzzz & r2.yyyy)).x;
            r5.y = asuint(((0.5f).xxxx)).y;
            r5.z = asuint((float4(g_ditheringOverLifetime, g_colorOverLifetime, g_colorOverTemperature, 0.0f).zzzz)).z;
            r2.yzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r5.xyzx).xyz, (0.0f).xxxx.x).wxyz)).yzw;
            precise float4 fxo_tmp_precise_s197 = (asfloat(r1.xyzx) * asfloat(r2.yzwy));
            uint4 fxo_tmp_ssa_s198 = asuint((fxo_tmp_precise_s197));
            r1.xyz = fxo_tmp_ssa_s198.xyz;
        }
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).yyyy)).x) != 0u) {
            r2.x = (((r2.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r2.y = (r2.xxxx >> ((28u).xxxx & 31u)).y;
            r2.y = (asint((r2.yyyy + (4u).xxxx))).y;
            r2.y = (r2.xxxx >> (r2.yyyy & 31u)).y;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.yyyy)))).x;
            r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r2.y = (r2.xxxx >> ((22u).xxxx & 31u)).y;
            r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r2.yyyy)))).x;
            r2.x = (r2.xxxx >> ((9u).xxxx & 31u)).x;
            r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s199 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s200 = asuint((fxo_tmp_precise_s199));
            r2.x = fxo_tmp_ssa_s200.x;
            r2.y = asuint(((0.5f).xxxx)).y;
            r2.z = asuint((float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).zzzz)).z;
            r2.xyzw = asuint((g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, asfloat(r2.xyzx).xyz, (0.0f).xxxx.x).xyzw)).xyzw;
            r1.w = asuint((v5.wwww)).w;
            precise float4 fxo_tmp_precise_s201 = (asfloat(r1) * asfloat(r2));
            r1.xyzw = asuint((fxo_tmp_precise_s201)).xyzw;
        }
        else {
            r1.w = asuint((v5.wwww)).w;
        }
        uint4 fxo_tmp_ssa_s104 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)))) ? 0xffffffffu : 0u)));
        uint4 fxo_tmp_ssa_s105 = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[2][0]), asfloat(g_fieldOffsets[2][1]), asfloat(g_fieldOffsets[2][2]), asfloat(g_fieldOffsets[2][3])).wwww)));
        if (OffsetPerParticleDissolve == 0) {
            uint4 fxo_tmp_ssa_s106 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x)).x)).xxxx));
            uint fxo_expr_60 = fxo_tmp_ssa_s106.x;
            uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
            uint fxo_expr_62 = fxo_tmp_ssa_s104.x;
            uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
            uint4 fxo_expr_64 = (fxo_expr_61 & fxo_expr_63);
            uint4 fxo_ssa_1492_0 = (uint4(fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x) >> ((24u).xxxx & 31u));
            uint4 fxo_ssa_1499_0 = asuint((float4(uint4(fxo_ssa_1492_0.y, fxo_ssa_1492_0.y, fxo_ssa_1492_0.y, fxo_ssa_1492_0.y))));
            precise float4 fxo_precise_1504 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1499_0.y, fxo_ssa_1499_0.y, fxo_ssa_1499_0.y, fxo_ssa_1499_0.y)));
            uint4 fxo_ssa_1504_0 = asuint((fxo_precise_1504));
            uint fxo_expr_65 = fxo_tmp_ssa_s106.x;
            uint4 fxo_expr_66 = uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65);
            uint fxo_expr_67 = fxo_tmp_ssa_s104.x;
            uint4 fxo_expr_68 = uint4(fxo_expr_67, fxo_expr_67, fxo_expr_67, fxo_expr_67);
            uint4 fxo_expr_69 = (fxo_expr_66 & fxo_expr_68);
            uint4 fxo_ssa_1511_0 = ((uint4)((asuint(uint4(fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_ssa_1526_0 = asuint((float4(uint4(fxo_ssa_1511_0.y, fxo_ssa_1511_0.y, fxo_ssa_1511_0.z, fxo_ssa_1511_0.y))));
            precise float4 fxo_precise_1531 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1526_0.y, fxo_ssa_1526_0.y, fxo_ssa_1526_0.z, fxo_ssa_1526_0.y)));
            uint4 fxo_ssa_1531_0 = asuint((fxo_precise_1531));
            precise float4 fxo_precise_1538 = (asfloat(uint4(asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1531_0).y, asuint(fxo_ssa_1531_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
            uint4 fxo_ssa_1538_0 = asuint((fxo_precise_1538));
            uint4 fxo_ssa_1548_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1538_0).y, asuint(fxo_ssa_1538_0).z, asuint(fxo_ssa_1538_0).w, asuint(fxo_ssa_1538_0).y)) : asfloat(r1.xyzx)));
            precise float4 fxo_tmp_precise_s123 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
            precise float4 fxo_tmp_precise_s124 = mad(asfloat(uint4(r0.y, r0.y, r0.y, r0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s123);
            precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s124);
            precise float4 fxo_tmp_precise_s126 = (fxo_tmp_precise_s125 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
            uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
            uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s130 = asuint((float4(uint4(fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x))));
            precise float4 fxo_tmp_precise_s131 = mad(asfloat(uint4(fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
            uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
            precise float4 fxo_tmp_precise_s133 = (asfloat(uint4(asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w)) * asfloat(r4.xyzx));
            uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
            precise float4 fxo_tmp_precise_s135 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x))));
            uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
            precise float4 fxo_tmp_precise_s137 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s136).x, asuint(fxo_tmp_ssa_s136).y, asuint(fxo_tmp_ssa_s136).z, asuint(fxo_tmp_ssa_s136).x)));
            uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
            precise float4 fxo_tmp_precise_s139 = (asfloat(r4.zzxy) * asfloat(uint4(asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).y, asuint(fxo_tmp_ssa_s138).z)));
            uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
            precise float4 fxo_tmp_precise_s141 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s138).y, asuint(fxo_tmp_ssa_s138).z, asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s140).y, asuint(fxo_tmp_ssa_s140).z, asuint(fxo_tmp_ssa_s140).w, asuint(fxo_tmp_ssa_s140).y))));
            uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
            precise float4 fxo_tmp_precise_s143 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).z, asuint(fxo_tmp_ssa_s142).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)));
            o2.xyz = (fxo_tmp_precise_s143).xyz;
            uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
            uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
            uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
            uint4 fxo_tmp_ssa_s147 = asuint((float4(uint4(fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x))));
            precise float4 fxo_tmp_precise_s148 = mad(asfloat(uint4(fxo_tmp_ssa_s147.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s147.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
            precise float4 fxo_tmp_precise_s149 = (asfloat(r4.zxyz) * fxo_tmp_precise_s148.yzwy);
            precise float4 fxo_tmp_precise_s150 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s148.zwyz, (-fxo_tmp_precise_s149));
            precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s148, fxo_tmp_precise_s150);
            precise float4 fxo_tmp_precise_s152 = (asfloat(r4.xxyx) * fxo_tmp_precise_s151.zzwz);
            uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
            precise float4 fxo_tmp_precise_s154 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s151.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).y))));
            uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
            precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s148.yyzy);
            o3.yz = (fxo_tmp_precise_s156).yz;
            r0.x = (asuint(v2.xxxx) & (255u).xxxx).x;
            r1.xyz = fxo_ssa_1548_0.xyz;
            r2.xyzw = asuint(fxo_tmp_precise_s126).xyzw;
            r3.yz = asuint(fxo_tmp_ssa_s155).yz;
            r3.w = asuint(fxo_tmp_ssa_s132).w;
            r5.xyzw = asuint(fxo_tmp_precise_s148).xyzw;
            r6.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
            r7.xyzw = asuint(fxo_tmp_precise_s150).xyzw;
        }
        else {
            if (DissolveTestEnable == true) {
                uint4 fxo_tmp_ssa_s202 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y)).x)).xxxx));
                uint fxo_expr_60 = fxo_tmp_ssa_s202.y;
                uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
                uint fxo_expr_62 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
                uint4 fxo_expr_64 = (fxo_expr_61 & fxo_expr_63);
                uint4 fxo_ssa_1492_0 = (uint4(fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y, fxo_expr_64.y) >> ((24u).xxxx & 31u));
                uint4 fxo_ssa_1499_0 = asuint((float4(uint4(fxo_ssa_1492_0.z, fxo_ssa_1492_0.z, fxo_ssa_1492_0.z, fxo_ssa_1492_0.z))));
                precise float4 fxo_precise_1504 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1499_0.z, fxo_ssa_1499_0.z, fxo_ssa_1499_0.z, fxo_ssa_1499_0.z)));
                uint4 fxo_ssa_1504_0 = asuint((fxo_precise_1504));
                uint fxo_expr_65 = fxo_tmp_ssa_s202.y;
                uint4 fxo_expr_66 = uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65);
                uint fxo_expr_67 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_68 = uint4(fxo_expr_67, fxo_expr_67, fxo_expr_67, fxo_expr_67);
                uint4 fxo_expr_69 = (fxo_expr_66 & fxo_expr_68);
                uint4 fxo_ssa_1511_0 = ((uint4)((asuint(uint4(fxo_expr_69.y, fxo_expr_69.y, fxo_expr_69.y, fxo_expr_69.y)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_ssa_1526_0 = asuint((float4(uint4(fxo_ssa_1511_0.y, fxo_ssa_1511_0.y, fxo_ssa_1511_0.z, fxo_ssa_1511_0.y))));
                precise float4 fxo_precise_1531 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1526_0.y, fxo_ssa_1526_0.y, fxo_ssa_1526_0.z, fxo_ssa_1526_0.y)));
                uint4 fxo_ssa_1531_0 = asuint((fxo_precise_1531));
                precise float4 fxo_precise_1538 = (asfloat(uint4(asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1531_0).y, asuint(fxo_ssa_1531_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
                uint4 fxo_ssa_1538_0 = asuint((fxo_precise_1538));
                uint4 fxo_ssa_1548_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1538_0).y, asuint(fxo_ssa_1538_0).z, asuint(fxo_ssa_1538_0).w, asuint(fxo_ssa_1538_0).y)) : asfloat(r1.xyzx)));
                precise float4 fxo_tmp_precise_s217 = (asfloat(r0.zzzz) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(r0.yyyy), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s217);
                precise float4 fxo_tmp_precise_s219 = mad(asfloat(r0.wwww), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s218);
                precise float4 fxo_tmp_precise_s220 = (fxo_tmp_precise_s219 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
                uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s221 = asuint((float4(uint4(fxo_tmp_expr_s129.y, fxo_tmp_expr_s129.y, fxo_tmp_expr_s129.y, fxo_tmp_expr_s129.y))));
                precise float4 fxo_tmp_precise_s222 = mad(asfloat(uint4(fxo_tmp_ssa_s221.x, fxo_tmp_ssa_s221.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s223 = asuint((fxo_tmp_precise_s222));
                precise float4 fxo_tmp_precise_s224 = (asfloat(uint4(asuint(fxo_tmp_ssa_s223).w, asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).z, asuint(fxo_tmp_ssa_s223).w)) * asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s225 = asuint((fxo_tmp_precise_s224));
                precise float4 fxo_tmp_precise_s226 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).z, asuint(fxo_tmp_ssa_s223).w, asuint(fxo_tmp_ssa_s223).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s225).x, asuint(fxo_tmp_ssa_s225).y, asuint(fxo_tmp_ssa_s225).z, asuint(fxo_tmp_ssa_s225).x))));
                uint4 fxo_tmp_ssa_s227 = asuint((fxo_tmp_precise_s226));
                precise float4 fxo_tmp_precise_s228 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s223).z, asuint(fxo_tmp_ssa_s223).w, asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s227).x, asuint(fxo_tmp_ssa_s227).y, asuint(fxo_tmp_ssa_s227).z, asuint(fxo_tmp_ssa_s227).x)));
                uint4 fxo_tmp_ssa_s229 = asuint((fxo_tmp_precise_s228));
                precise float4 fxo_tmp_precise_s230 = (asfloat(r4.zzxy) * asfloat(uint4(asuint(fxo_tmp_ssa_s229).x, asuint(fxo_tmp_ssa_s229).x, asuint(fxo_tmp_ssa_s229).y, asuint(fxo_tmp_ssa_s229).z)));
                uint4 fxo_tmp_ssa_s231 = asuint((fxo_tmp_precise_s230));
                precise float4 fxo_tmp_precise_s232 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s229).y, asuint(fxo_tmp_ssa_s229).z, asuint(fxo_tmp_ssa_s229).x, asuint(fxo_tmp_ssa_s229).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s231).y, asuint(fxo_tmp_ssa_s231).z, asuint(fxo_tmp_ssa_s231).w, asuint(fxo_tmp_ssa_s231).y))));
                uint4 fxo_tmp_ssa_s233 = asuint((fxo_tmp_precise_s232));
                precise float4 fxo_tmp_precise_s234 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s233).x, asuint(fxo_tmp_ssa_s233).y, asuint(fxo_tmp_ssa_s233).z, asuint(fxo_tmp_ssa_s233).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s223).y, asuint(fxo_tmp_ssa_s223).z, asuint(fxo_tmp_ssa_s223).w, asuint(fxo_tmp_ssa_s223).y)));
                o2.xyz = (fxo_tmp_precise_s234).xyz;
                uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
                uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s235 = asuint((float4(uint4(fxo_tmp_expr_s146.y, fxo_tmp_expr_s146.y, fxo_tmp_expr_s146.y, fxo_tmp_expr_s146.y))));
                precise float4 fxo_tmp_precise_s236 = mad(asfloat(uint4(fxo_tmp_ssa_s235.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s235.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_tmp_precise_s237 = (asfloat(r4.zxyz) * fxo_tmp_precise_s236.yzwy);
                precise float4 fxo_tmp_precise_s238 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s236.zwyz, (-fxo_tmp_precise_s237));
                precise float4 fxo_tmp_precise_s239 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s236, fxo_tmp_precise_s238);
                precise float4 fxo_tmp_precise_s240 = (asfloat(r4.xxyx) * fxo_tmp_precise_s239.zzwz);
                uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                precise float4 fxo_tmp_precise_s242 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s239.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).y))));
                uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                precise float4 fxo_tmp_precise_s244 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s243).z, asuint(fxo_tmp_ssa_s243).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s236.yyzy);
                o3.yz = (fxo_tmp_precise_s244).yz;
                uint4 fxo_tmp_ssa_s245 = asuint((float4(r0.xxxx)));
                precise float4 fxo_tmp_precise_s246 = mad(asfloat(uint4(fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x, fxo_tmp_ssa_s245.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v4.xyxx);
                o4.xy = (fxo_tmp_precise_s246).xy;
                r0.x = fxo_tmp_ssa_s245.x;
                r1.xyz = fxo_ssa_1548_0.xyz;
                r2.xyzw = asuint(fxo_tmp_precise_s220).xyzw;
                r3.yz = asuint(fxo_tmp_ssa_s243).yz;
                r3.w = asuint(fxo_tmp_ssa_s223).w;
                r5.xyzw = asuint(fxo_tmp_precise_s236).xyzw;
                r6.xyzw = asuint(fxo_tmp_precise_s239).xyzw;
                r7.xyzw = asuint(fxo_tmp_precise_s238).xyzw;
            }
            else {
                uint4 fxo_tmp_ssa_s106 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x, fxo_tmp_ssa_s105.x)).x)).xxxx));
                uint fxo_expr_60 = fxo_tmp_ssa_s106.x;
                uint4 fxo_expr_61 = uint4(fxo_expr_60, fxo_expr_60, fxo_expr_60, fxo_expr_60);
                uint fxo_expr_62 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_63 = uint4(fxo_expr_62, fxo_expr_62, fxo_expr_62, fxo_expr_62);
                uint4 fxo_expr_64 = (fxo_expr_61 & fxo_expr_63);
                uint4 fxo_ssa_1492_0 = (uint4(fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x) >> ((24u).xxxx & 31u));
                uint4 fxo_ssa_1499_0 = asuint((float4(uint4(fxo_ssa_1492_0.y, fxo_ssa_1492_0.y, fxo_ssa_1492_0.y, fxo_ssa_1492_0.y))));
                precise float4 fxo_precise_1504 = (asfloat(r1.xxxx) * asfloat(uint4(fxo_ssa_1499_0.y, fxo_ssa_1499_0.y, fxo_ssa_1499_0.y, fxo_ssa_1499_0.y)));
                uint4 fxo_ssa_1504_0 = asuint((fxo_precise_1504));
                uint fxo_expr_65 = fxo_tmp_ssa_s106.x;
                uint4 fxo_expr_66 = uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65);
                uint fxo_expr_67 = fxo_tmp_ssa_s104.x;
                uint4 fxo_expr_68 = uint4(fxo_expr_67, fxo_expr_67, fxo_expr_67, fxo_expr_67);
                uint4 fxo_expr_69 = (fxo_expr_66 & fxo_expr_68);
                uint4 fxo_ssa_1511_0 = ((uint4)((asuint(uint4(fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x, fxo_expr_69.x)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_ssa_1526_0 = asuint((float4(uint4(fxo_ssa_1511_0.y, fxo_ssa_1511_0.y, fxo_ssa_1511_0.z, fxo_ssa_1511_0.y))));
                precise float4 fxo_precise_1531 = (asfloat(r1.yyzy) * asfloat(uint4(fxo_ssa_1526_0.y, fxo_ssa_1526_0.y, fxo_ssa_1526_0.z, fxo_ssa_1526_0.y)));
                uint4 fxo_ssa_1531_0 = asuint((fxo_precise_1531));
                precise float4 fxo_precise_1538 = (asfloat(uint4(asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1504_0).x, asuint(fxo_ssa_1531_0).y, asuint(fxo_ssa_1531_0).z)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
                uint4 fxo_ssa_1538_0 = asuint((fxo_precise_1538));
                uint4 fxo_ssa_1548_0 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x, fxo_tmp_ssa_s104.x))) != 0u ? asfloat(uint4(asuint(fxo_ssa_1538_0).y, asuint(fxo_ssa_1538_0).z, asuint(fxo_ssa_1538_0).w, asuint(fxo_ssa_1538_0).y)) : asfloat(r1.xyzx)));
                precise float4 fxo_tmp_precise_s123 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_tmp_precise_s124 = mad(asfloat(uint4(r0.y, r0.y, r0.y, r0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s123);
                precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s124);
                precise float4 fxo_tmp_precise_s126 = (fxo_tmp_precise_s125 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint4 fxo_tmp_ssa_s127 = ((uint4)((asuint(asuint(v3.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s128 = asuint((float4(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.z, fxo_tmp_ssa_s127.y))));
                uint4 fxo_tmp_expr_s129 = (asuint(v3.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s130 = asuint((float4(uint4(fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x, fxo_tmp_expr_s129.x))));
                precise float4 fxo_tmp_precise_s131 = mad(asfloat(uint4(fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s130.x, fxo_tmp_ssa_s128.y, fxo_tmp_ssa_s128.z)), float4(0.0f, 0.007874016f, 0.007874016f, 0.007874016f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                uint4 fxo_tmp_ssa_s132 = asuint((fxo_tmp_precise_s131));
                precise float4 fxo_tmp_precise_s133 = (asfloat(uint4(asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w)) * asfloat(r4.xyzx));
                uint4 fxo_tmp_ssa_s134 = asuint((fxo_tmp_precise_s133));
                precise float4 fxo_tmp_precise_s135 = mad(asfloat(r4.zxyz), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s134).x, asuint(fxo_tmp_ssa_s134).y, asuint(fxo_tmp_ssa_s134).z, asuint(fxo_tmp_ssa_s134).x))));
                uint4 fxo_tmp_ssa_s136 = asuint((fxo_tmp_precise_s135));
                precise float4 fxo_tmp_precise_s137 = mad(asfloat(r6.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s136).x, asuint(fxo_tmp_ssa_s136).y, asuint(fxo_tmp_ssa_s136).z, asuint(fxo_tmp_ssa_s136).x)));
                uint4 fxo_tmp_ssa_s138 = asuint((fxo_tmp_precise_s137));
                precise float4 fxo_tmp_precise_s139 = (asfloat(r4.zzxy) * asfloat(uint4(asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).y, asuint(fxo_tmp_ssa_s138).z)));
                uint4 fxo_tmp_ssa_s140 = asuint((fxo_tmp_precise_s139));
                precise float4 fxo_tmp_precise_s141 = mad(asfloat(r4.yzxy), asfloat(uint4(asuint(fxo_tmp_ssa_s138).y, asuint(fxo_tmp_ssa_s138).z, asuint(fxo_tmp_ssa_s138).x, asuint(fxo_tmp_ssa_s138).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s140).y, asuint(fxo_tmp_ssa_s140).z, asuint(fxo_tmp_ssa_s140).w, asuint(fxo_tmp_ssa_s140).y))));
                uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
                precise float4 fxo_tmp_precise_s143 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).z, asuint(fxo_tmp_ssa_s142).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s132).y, asuint(fxo_tmp_ssa_s132).z, asuint(fxo_tmp_ssa_s132).w, asuint(fxo_tmp_ssa_s132).y)));
                o2.xyz = (fxo_tmp_precise_s143).xyz;
                uint4 fxo_tmp_ssa_s144 = ((uint4)((asuint(asuint(v2.xxxx)) >> (asuint(uint4(0u, 8u, 16u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s145 = asuint((float4(uint4(fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.y, fxo_tmp_ssa_s144.z, fxo_tmp_ssa_s144.y))));
                uint4 fxo_tmp_expr_s146 = (asuint(v2.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s147 = asuint((float4(uint4(fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x, fxo_tmp_expr_s146.x))));
                precise float4 fxo_tmp_precise_s148 = mad(asfloat(uint4(fxo_tmp_ssa_s147.x, fxo_tmp_ssa_s145.y, fxo_tmp_ssa_s145.z, fxo_tmp_ssa_s147.w)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.007874016f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_tmp_precise_s149 = (asfloat(r4.zxyz) * fxo_tmp_precise_s148.yzwy);
                precise float4 fxo_tmp_precise_s150 = mad(asfloat(r4.yzxy), fxo_tmp_precise_s148.zwyz, (-fxo_tmp_precise_s149));
                precise float4 fxo_tmp_precise_s151 = mad(asfloat(uint4(r6.x, r6.x, r6.x, r6.x)), fxo_tmp_precise_s148, fxo_tmp_precise_s150);
                precise float4 fxo_tmp_precise_s152 = (asfloat(r4.xxyx) * fxo_tmp_precise_s151.zzwz);
                uint4 fxo_tmp_ssa_s153 = asuint((fxo_tmp_precise_s152));
                precise float4 fxo_tmp_precise_s154 = mad(asfloat(r4.zzxz), fxo_tmp_precise_s151.xxyx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).y, asuint(fxo_tmp_ssa_s153).z, asuint(fxo_tmp_ssa_s153).y))));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                precise float4 fxo_tmp_precise_s156 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).y)), float4(0.0f, 2.0f, 2.0f, 0.0f), fxo_tmp_precise_s148.yyzy);
                o3.yz = (fxo_tmp_precise_s156).yz;
                r0.x = (asuint(v2.xxxx) & (255u).xxxx).x;
                r1.xyz = fxo_ssa_1548_0.xyz;
                r2.xyzw = asuint(fxo_tmp_precise_s126).xyzw;
                r3.yz = asuint(fxo_tmp_ssa_s155).yz;
                r3.w = asuint(fxo_tmp_ssa_s132).w;
                r5.xyzw = asuint(fxo_tmp_precise_s148).xyzw;
                r6.xyzw = asuint(fxo_tmp_precise_s151).xyzw;
                r7.xyzw = asuint(fxo_tmp_precise_s150).xyzw;
            }
        }
        o0.xyzw = (asfloat(r2)).xyzw;
        o5.w = (asfloat(r2.wwww)).w;
    }
    else {
        o0.xyzw = (asfloat(r5)).xyzw;
        o5.w = (asfloat(r5.wwww)).w;
    }
    o5.xyz = (asfloat(r0.yzwy)).xyz;
    o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o7.xyzw = (asfloat(r1)).xyzw;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        if (OffsetPerParticleDissolve == 0) {
        }
        else {
            if (DissolveTestEnable == true) {
            }
            else {
            }
        }
    }
    else {
        o1.xyz = (asfloat(r2.yzwy)).xyz;
    }
    o3.x = (asfloat(r3.xxxx)).x;
    if (OffsetPerParticleDissolve == 0) {
        o4.xy = (v4.xyxx).xy;
    }
    else {
        if (DissolveTestEnable == true) {
        }
        else {
            o4.xy = (v4.xyxx).xy;
        }
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = o1.xyz;
    output.texcoord2 = o2.xyz;
    output.texcoord3 = o3.xyz;
    output.texcoord0 = o4.xy;
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.xyzw;
    output.texcoord7 = o7.xyzw;
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DissolveTestEnable, uniform bool DitherTestEnable, uniform int VertexColorMode,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    if (WriteGBufferVelocity)
    {
        if (VertexColorMode == 0)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value20 = min(value19.x, input.texcoord7.w);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value29 = applyOverlay ? value28.y : value28.x;
            float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value27 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value20);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value21 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value23 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value21 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value21 >= dissolveDetailMapSample.x;
                        float value24 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value21 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value21 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value21 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value21 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value21 >= dissolveDetailMapSample2.x;
                    float value26 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (VertexColorMode == 0)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)), 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float value20 = min(value19.x, input.texcoord7.w);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value29 = applyOverlay ? value28.y : value28.x;
            float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value27 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value20);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value21 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value23 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value21 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value21 >= dissolveDetailMapSample.x;
                        float value24 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value21 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value21 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value21 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value21 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value21 >= dissolveDetailMapSample2.x;
                    float value26 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
            float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
            float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
            float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
            float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
            float sum8 = normalMapSample.y * 2.0 - 1.0;
            float value26 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
            float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
            float3 product5 = product4 * input.texcoord2.yzx;
            float2 value27 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
            float value28 = applyOverlay ? value27.y : value27.x;
            float value29 = g_enableTerrainBlending ? value28 + 64.0 : value28;
            output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
                ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value29 + 32.0 : value29)
                * 0.003921569);
            output.sv_target1 = float4(normalize(value26 * product4
                + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5,
                1.0 - value19.x);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float product = g_ditherCoeff * 0.01;
                if (g_useDitherOverLifetime)
                {
                    product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
                }
                float2 product1 = input.sv_position0.xy * 8.0;
                float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            float3 diffuseMapXyz;
            if (DissolveTestEnable)
            {
                float value20 = g_useDissolveCurve
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(input.texcoord3.x * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
                    : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord3.x + g_additionalStageDissolveFactor
                    : g_dissolveFactor;
                float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetX
                    : g_dissolveUV1OffsetX;
                float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV1OffsetY
                    : g_dissolveUV1OffsetY;
                if (g_useDualUV)
                {
                    if (!g_useUV1likeUV2)
                    {
                        float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                            float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                            * g_dissolveMapScale));
                        float sum = dissolveDetailMapSample.x - value20 + g_dissolveEdgeThreshold;
                        if (sum < 0.0)
                        {
                            discard;
                        }
                        bool condition15 = value20 >= dissolveDetailMapSample.x;
                        float value23 = condition15 ? 1.0 : 0.0;
                        float sum1 = g_dissolveEdgeThreshold + 0.0001;
                        diffuseMapXyz = condition15
                            ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                            min(sum1, max(sum, 0.0)) / sum1)
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value23)) : diffuseMapSample.xyz;
                    }
                    else
                    {
                        float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y) * g_dissolveMapScale));
                        float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        float dissolveDetailMapX;
                        if (g_use2ndNoiseMap)
                        {
                            float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                            float value24 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                                : g_dissolveUV2OffsetX;
                            float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2((value24 + input.texcoord0.x) * g_dissolveMapScaleUV2, ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y) * g_dissolveMapScaleUV2));
                            dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x
                                * dissolveDetailMapSample1.x : dissolveRegionsMapSample.x
                                * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                        }
                        else
                        {
                            dissolveDetailMapX = dissolveDetailMapSample1.x;
                        }
                        float sum2 = dissolveDetailMapX - value20 + g_dissolveEdgeThreshold;
                        if (sum2 < 0.0)
                        {
                            discard;
                        }
                        float sum3 = g_dissolveEdgeThreshold + 0.0001;
                        float ratio = min(sum3, max(sum2, 0.0)) / sum3;
                        float3 sum4 = diffuseMapSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                        diffuseMapXyz = value20 >= dissolveDetailMapX
                            ? (g_edgeGradient ? ratio * sum4 + product2
                            : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity,
                            value20 >= dissolveDetailMapSample1.x ? 1.0 : 0.0)) : diffuseMapSample.xyz;
                    }
                }
                else
                {
                    float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value21 + input.texcoord0.x) * g_dissolveMapScale, (value22 + input.texcoord0.y)
                        * g_dissolveMapScale));
                    float sum5 = dissolveDetailMapSample2.x - value20 + g_dissolveEdgeThreshold;
                    if (sum5 < 0.0)
                    {
                        discard;
                    }
                    bool condition16 = value20 >= dissolveDetailMapSample2.x;
                    float value25 = condition16 ? 1.0 : 0.0;
                    float sum6 = g_dissolveEdgeThreshold + 0.0001;
                    diffuseMapXyz = condition16
                        ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz,
                        min(sum6, max(sum5, 0.0)) / sum6)
                        : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value25)) : diffuseMapSample.xyz;
                }
            }
            else
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }
            output.sv_target2 = float4(lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0)
                * (1.0 - diffuseMapSample.w)) * input.texcoord7.xyz, 0.0);
            if (AlphaTestEnable)
            {
                if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference)
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    return output;
}

PS_OUTPUT_3 fxo_entry7(VS_OUTPUT_1 input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool ApplyFog)
{
    PS_OUTPUT_3 output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 product = tex2D(albedoSmlSampler, input.texcoord0) * g_tintColor;
    float3 value = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value1 = min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0);
    float3 sum2 = sqrt(1.0 - value1) * ((input7 ? 1.0 : -1.0) * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3);
    float value2 = rsqrt(dot(sum2, sum2));
    float3 direction = normalize(sum2);
    float value5;
    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value3 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value4 = condition1 ? transformed1 : transformed;
        float2 sum3 = floor(abs(value3.w)) * g_asmParams.xy * value4.xy + value3.xy;
        float sum4 = value3.z + value4.z;
        float sum5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4,
            int2(-1, 1)) + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4);
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(1, -1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(-1, -1));
        value5 = condition ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3,
            sum4, int2(1, 1)) + (asmDepthAtlasTextureSample1 + (asmDepthAtlasTextureSample + sum5))) * 0.2 : 1.0;
    }
    else
    {
        value5 = 1.0;
    }
    if (g_useGradient)
    {
        product *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(input.texcoord3.x, 0.5, g_colorOverLifetime), 0.0);
    }
    float product1 = value.y * value.y;
    float2 product2 = pow(value.z, g_gammaCorrection.x) * float2(0.5, 25.0);
    float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct = dot(-direction1, direction);
    float3 sum6 = direction * -(dotProduct * 2.0) - direction1;
    float dotProduct1 = dot(direction1, direction);
    float factor = saturate(dot(direction, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction, direction2));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction2);
    float sum7 = 1.0 - product1 * 0.5;
    float value6 = min(product2.x * product2.x * 3.2, 1.0);
    float3 sum8 = value6 * (product.xyz / (product.x + 0.004) - 1.0) + 1.0;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum7, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, product2.x);
    float dotProduct3 = dot(g_sh9[0].wyz, direction);
    float dotProduct4 = dot(g_sh9[1].wyz, direction);
    float dotProduct5 = dot(g_sh9[2].wyz, direction);
    float4 product4 = direction.yzzx * direction.xyzz;
    float dotProduct6 = dot(g_sh9[3], product4);
    float dotProduct7 = dot(g_sh9[4], product4);
    float dotProduct8 = dot(g_sh9[5], product4);
    float3 product5 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);
    float sum9 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value7 = max(sum7 * sum7 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(value.y * 0.675) * (sum6 - sum2 * value2)
        + direction, sum9 * value7);
    float3 product6 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float factor2 = saturate(value.x * 2.0);
    float power = pow(factor2 + abs(dotProduct1), exp2(product1 * 4.0 - 1.0));
    float product7 = product.x
        * (value.x * max(product5.x + dotProduct6 + (dotProduct3 + g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x);
    float product8 = product.y
        * (value.x * max(product5.y + dotProduct7 + (dotProduct4 + g_sh9[1].x), 0.0001) * g_sunLight.m_ambientTint.y);
    float product9 = product.z
        * (value.x * max(product5.z + dotProduct8 + (dotProduct5 + g_sh9[2].x), 0.0001) * g_sunLight.m_ambientTint.z);
    float factor3 = saturate(envBRDFLutSample.z - value6);
    float value8 = min(product2.y, 1.0);
    float3 product10 = blended
        * (sum8 * lerp(float3(product7, product8, product9), product6 * 0.125, saturate(factor2 + power - 1.0)))
        * value8;
    float sum10 = sum7 * sum7 + max(0.3 - sqrt(product1 * 0.5) * 1.3, 0.0);
    float value9 = max(sum10, 0.01597927);
    float product11 = value9 * value9;
    float product12 = product11 * product11;
    float sum11 = (factor1 * product12 - factor1) * factor1 + 1.0;
    float ratio = product12 / (sum11 * sum11 * 3.1415925);
    float product13 = sum10 * sum10;
    float product14 = product13 * 0.5;
    float sum12 = 1.0 - product13 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum12 + product14) * (factor * sum12 + product14) + 1.1755e-38);
    float3 sum13 = (1.0 - product2.x * sum8) * exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316)) + product2.x
        * sum8;
    float sum14 = sum10 * (dotProduct2 * dotProduct2) * 2.5 - 1.0;
    float product15 = factor * (factor * -5.55473 - 6.98316);
    float value10 = exp2(abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316));
    float product16 = (sum14 * exp2(product15) + 1.0) * (sum14 * value10 + 1.0) * 0.3183099 * (1.0 - value6);
    float3 product17 = product3 * (product.xyz * (factor * product16) + factor * (value8 * (ratio1 * ratio) * sum13))
        * value5;
    float sum15 = product17.x + (product7 * factor3 + product10.x);
    float sum16 = product17.y + (product8 * factor3 + product10.y);
    float sum17 = product17.z + (product9 * factor3 + product10.z);
    if (ApplyFog)
    {
        output.sv_target0.xyz = float3(sum15 * input.texcoord5.w + input.texcoord5.x, sum16 * input.texcoord5.w
            + input.texcoord5.y, sum17 * input.texcoord5.w + input.texcoord5.z);
    }
    else
    {
        output.sv_target0.xyz = float3(sum15, sum16, sum17);
    }
    output.sv_target0.w = pow(product.w, g_gammaCorrection.x);
    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_2 fxo_entry8(VS_INPUT_2 input, uniform bool DissolveTestEnable, uniform int OffsetPerParticleDissolve, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xyzw = input.color0;
    v4.x = asfloat(input.sv_instanceid0);

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_lastAliveList[asuint(asuint(v4.xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s2 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xxyz)));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).xyzx));
    uint4 fxo_tmp_ssa_s4 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z, fxo_tmp_ssa_s2.z)).x)).xxxx));
    uint4 fxo_tmp_ssa_s5 = (((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[1][0]), asfloat(g_fieldOffsets[1][1]), asfloat(g_fieldOffsets[1][2]), asfloat(g_fieldOffsets[1][3])).zzzz)));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z)).x)).xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? float4(g_physicsAccumulatedDeltaTime, g_physicsTickTime, asfloat((g_sniperMode) ? 0xffffffffu : 0u), g_gpuParticlesPerFramepadding1).xxxx : (0.0f).xxxx));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(((asuint((0u).xxxx) < asuint(asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_particlesStatic.Load4(asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)).x)).xxyz));
    uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s9.y;
    uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.w, fxo_tmp_expr_s10);
    uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s8.x;
    uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
    uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
    precise float4 fxo_tmp_precise_s15 = mad(asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)), asfloat(uint4(fxo_tmp_expr_s14.x, fxo_tmp_expr_s14.y, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.x)), asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x)));
    uint4 fxo_tmp_ssa_s16 = asuint((fxo_tmp_precise_s15));
    uint4 fxo_tmp_ssa_s17 = asuint((asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).wwww) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s16).x, asuint(fxo_tmp_ssa_s16).y, asuint(fxo_tmp_ssa_s16).z, asuint(fxo_tmp_ssa_s16).x)) : asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.x))));
    uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s4.y;
    uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
    uint4 fxo_tmp_expr_s20 = (fxo_tmp_expr_s19 & (1048575u).xxxx);
    uint4 fxo_tmp_ssa_s21 = asuint((float4(uint4(fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w, fxo_tmp_expr_s20.w))));
    uint4 fxo_tmp_ssa_s22 = (uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y) >> ((20u).xxxx & 31u));
    uint4 fxo_tmp_ssa_s23 = asuint((float4(uint4(fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x, fxo_tmp_ssa_s22.x))));
    precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x, fxo_tmp_ssa_s23.x)) * (0.024420027f).xxxx);
    uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
    precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w, fxo_tmp_ssa_s21.w)), (9.5367526e-05f).xxxx, (-asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w))));
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    uint fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27).w;
    uint4 fxo_tmp_ssa_s29 = asuint((max(asfloat(uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28)), (0.0f).xxxx)));
    uint fxo_tmp_expr_s30 = asuint(fxo_tmp_ssa_s25).y;
    uint4 fxo_tmp_ssa_s31 = asuint(((1.0f / asfloat(uint4(fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30, fxo_tmp_expr_s30)))));
    precise float4 fxo_tmp_precise_s32 = saturate((asfloat(uint4(fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w, fxo_tmp_ssa_s29.w)) * asfloat(uint4(fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w, fxo_tmp_ssa_s31.w))));
    uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
    precise float4 fxo_tmp_precise_s34 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
    r0.x = fxo_tmp_ssa_s1.x;
    r0.y = fxo_tmp_ssa_s4.y;
    r0.z = fxo_tmp_ssa_s6.z;
    r0.w = fxo_tmp_ssa_s29.w;
    r1.xyz = fxo_tmp_ssa_s17.xyz;
    r1.w = asuint(fxo_tmp_ssa_s35).w;
    r2.x = fxo_tmp_ssa_s23.x;
    r2.y = asuint(fxo_tmp_ssa_s25).y;
    r2.z = asuint(fxo_tmp_ssa_s16).z;
    r2.w = fxo_tmp_ssa_s9.w;
    if (asuint((asuint(float4(g_additionalStageDissolveFactor, asfloat((g_useLifetimeForDissolve) ? 0xffffffffu : 0u), asfloat((g_useLifetimeUVOffsetForDissolve) ? 0xffffffffu : 0u), asfloat((g_useSizeTimeline) ? 0xffffffffu : 0u)).wwww)).x) != 0u) {
        precise float4 fxo_tmp_precise_s61 = mad(asfloat(r1.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
        uint4 fxo_tmp_ssa_s62 = asuint((fxo_tmp_precise_s61));
        r3.x = fxo_tmp_ssa_s62.x;
        r3.y = asuint(((0.5f).xxxx)).y;
        r3.z = asuint((float4(asfloat((g_useDitherOverLifetime) ? 0xffffffffu : 0u), asfloat((g_useGradient) ? 0xffffffffu : 0u), asfloat((g_useTemperatureGradient) ? 0xffffffffu : 0u), g_sizeOverLifetime).wwww)).z;
        r2.y = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r3.xyzx).xyz, (0.0f).xxxx.x).yxzw)).y;
        precise float4 fxo_tmp_precise_s63 = (asfloat(r0.zzzz) * asfloat(r2.yyyy));
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        r0.z = fxo_tmp_ssa_s64.z;
    }
    if (asuint((asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww)).x) != 0u) {
        if (OffsetPerParticleDissolve == 0) {
            r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
            r2.yz = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxyx)).yz;
        }
        else {
            if (DissolveTestEnable == true) {
                r2.y = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).y;
                r2.yz = asuint((asfloat(g_particlesStatic.Load4(asuint(r2.yyyy).x)).xxyx)).yz;
            }
            else {
                r0.x = (((r0.xxxx * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).wwww))).x;
                r2.yz = asuint((asfloat(g_particlesStatic.Load4(asuint(r0.xxxx).x)).xxyx)).yz;
            }
        }
        r3.xy = (r2.yyyy >> (uint4(17u, 6u, 0u, 0u) & 31u)).xy;
        r3.xy = ((r3.xyxx & uint4(32752u, 32752u, 0u, 0u))).xy;
        r3.xy = asuint((float4(f16tof32(asuint(r3.xyxx).x), f16tof32(asuint(r3.xyxx).y), f16tof32(asuint(r3.xyxx).z), f16tof32(asuint(r3.xyxx).w)))).xy;
        if (OffsetPerParticleDissolve == 0) {
            r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
            r3.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
        }
        else {
            if (DissolveTestEnable == true) {
                r2.y = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).y;
                r3.z = asuint((float4(f16tof32(asuint(r2.yyyy).x), f16tof32(asuint(r2.yyyy).y), f16tof32(asuint(r2.yyyy).z), f16tof32(asuint(r2.yyyy).w)))).z;
            }
            else {
                r0.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(r2.yyyy) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((10u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((10u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))))).x;
                r3.z = asuint((float4(f16tof32(asuint(r0.xxxx).x), f16tof32(asuint(r0.xxxx).y), f16tof32(asuint(r0.xxxx).z), f16tof32(asuint(r0.xxxx).w)))).z;
            }
        }
        precise float4 fxo_tmp_precise_s65 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
        r3.xyz = fxo_tmp_ssa_s66.xyz;
        precise float4 fxo_tmp_precise_s67 = (asfloat(r2.zzzz) * (3.1415927f).xxxx);
        uint4 fxo_tmp_ssa_s68 = asuint((fxo_tmp_precise_s67));
        if (OffsetPerParticleDissolve == 0) {
            r0.x = fxo_tmp_ssa_s68.x;
            r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
            r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
            precise float4 fxo_tmp_precise_s69 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
            uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
            r2.yzw = fxo_tmp_ssa_s70.yzw;
        }
        else {
            if (DissolveTestEnable == true) {
                r2.y = fxo_tmp_ssa_s68.y;
                r4.x = asuint((sin(asfloat(r2.yyyy)))).x;
                r5.x = asuint((cos(asfloat(r2.yyyy)))).x;
                precise float4 fxo_tmp_precise_s126 = (asfloat(r3.xxyz) * asfloat(r4.xxxx));
                uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
                r2.yzw = fxo_tmp_ssa_s127.yzw;
            }
            else {
                r0.x = fxo_tmp_ssa_s68.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s69 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
                r2.yzw = fxo_tmp_ssa_s70.yzw;
            }
        }
    }
    else {
        if (asuint((asuint(float4(asfloat((g_rotate) ? 0xffffffffu : 0u), asfloat((g_useRandomGradient) ? 0xffffffffu : 0u), g_randomGradientColor, 0.0f).xxxx)).x) != 0u) {
            precise float4 fxo_tmp_precise_s71 = mad(asfloat(r2.xxxx), (0.024420027f).xxxx, (-asfloat(r0.wwww)));
            uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
            if (OffsetPerParticleDissolve == 0) {
                r0.x = fxo_tmp_ssa_s72.x;
            }
            else {
                if (DissolveTestEnable == true) {
                    r0.w = fxo_tmp_ssa_s72.w;
                }
                else {
                    r0.x = fxo_tmp_ssa_s72.x;
                }
            }
            r0.y = ((r0.yyyy & (4293918720u).xxxx)).y;
            if (OffsetPerParticleDissolve == 0) {
                r0.w = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
                r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                r0.y = (asint((r0.wwww + r0.yyyy))).y;
            }
            else {
                if (DissolveTestEnable == true) {
                    r2.x = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                    r3.x = (r2.xxxx >> ((28u).xxxx & 31u)).x;
                    r3.x = (asint((r3.xxxx + (4u).xxxx))).x;
                    r3.x = (r2.xxxx >> (r3.xxxx & 31u)).x;
                    r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r3.xxxx)))).x;
                    r2.x = ((r2.xxxx * asuint((5.638329e-29f).xxxx))).x;
                    r3.x = (r2.xxxx >> ((22u).xxxx & 31u)).x;
                    r2.x = ((uint4)((asuint(r2.xxxx) ^ asuint(r3.xxxx)))).x;
                    r0.y = (asint((r0.yyyy + r2.xxxx))).y;
                }
                else {
                    r0.w = (((r0.zzzz * (747796405u).xxxx) + (2891336453u).xxxx)).w;
                    r2.x = (r0.wwww >> ((28u).xxxx & 31u)).x;
                    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                    r2.x = (r0.wwww >> (r2.xxxx & 31u)).x;
                    r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                    r0.w = ((r0.wwww * asuint((5.638329e-29f).xxxx))).w;
                    r2.x = (r0.wwww >> ((22u).xxxx & 31u)).x;
                    r0.w = ((uint4)((asuint(r0.wwww) ^ asuint(r2.xxxx)))).w;
                    r0.y = (asint((r0.wwww + r0.yyyy))).y;
                }
            }
            r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
            if (OffsetPerParticleDissolve == 0) {
                r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
            }
            else {
                if (DissolveTestEnable == true) {
                    r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                    r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                }
                else {
                    r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                    r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                }
            }
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            if (OffsetPerParticleDissolve == 0) {
                r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                r3.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).x;
            }
            else {
                if (DissolveTestEnable == true) {
                    r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                    r3.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).x;
                }
                else {
                    r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                    r3.x = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).x;
                }
            }
            r3.yz = (asint((r3.xxxx + uint4(0u, 1u, 2u, 0u)))).yz;
            r3.xyzw = (((r3.xyzx * uint4(1664525u, 1664525u, 1664525u, 747796405u)) + uint4(1013904223u, 1013904223u, 1013904223u, 2891336453u))).xyzw;
            if (OffsetPerParticleDissolve == 0) {
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
                r3.xyz = ((uint4)((asuint(r3.xyzx) ^ asuint(r5.xyzx)))).xyz;
                r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                r3.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    r4.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                    r4.y = (((r3.zzzz * r4.xxxx) + r3.yyyy)).y;
                    r4.z = (((r4.xxxx * r4.yyyy) + r3.zzzz)).z;
                    r3.xyz = (r4.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
                    r3.xyz = ((uint4)((asuint(r3.xyzx) ^ asuint(r4.xyzx)))).xyz;
                    r4.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                    r4.y = (((r3.zzzz * r4.xxxx) + r3.yyyy)).y;
                    r4.z = (((r4.xxxx * r4.yyyy) + r3.zzzz)).z;
                    r3.xyz = (r4.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
                }
                else {
                    r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                    r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                    r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                    r3.xyz = (r5.xyzx >> (uint4(16u, 16u, 16u, 0u) & 31u)).xyz;
                    r3.xyz = ((uint4)((asuint(r3.xyzx) ^ asuint(r5.xyzx)))).xyz;
                    r5.x = (((r3.yyyy * r3.zzzz) + r3.xxxx)).x;
                    r5.y = (((r3.zzzz * r5.xxxx) + r3.yyyy)).y;
                    r5.z = (((r5.xxxx * r5.yyyy) + r3.zzzz)).z;
                    r3.xyz = (r5.xyzx >> (uint4(9u, 9u, 9u, 0u) & 31u)).xyz;
                }
            }
            r3.xyz = (asint((r3.xyzx + uint4(1065353216u, 1065353216u, 1065353216u, 0u)))).xyz;
            precise float4 fxo_tmp_precise_s73 = (asfloat(r3.xyzx) + float4(-1.0f, -1.0f, -1.0f, 0.0f));
            uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
            r3.xyz = fxo_tmp_ssa_s74.xyz;
            r3.xyz = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).yyyy) != 0u ? asfloat(r3.xyzx) : float4(g_rotationParams0.x, g_rotationParams0.y, g_rotationParams0.z, g_rotationParams0.w).xyzx)).xyz;
            r0.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
            if (OffsetPerParticleDissolve == 0) {
                r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
            }
            else {
                if (DissolveTestEnable == true) {
                    r2.x = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
                }
                else {
                    r0.w = asuint((asfloat(((asfloat(r0.yyyy) == (0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
                }
            }
            r0.y = asuint((rsqrt(asfloat(r0.yyyy)))).y;
            precise float4 fxo_tmp_precise_s75 = (asfloat(r0.yyyy) * asfloat(r3.xyzx));
            uint4 fxo_tmp_ssa_s76 = asuint((fxo_tmp_precise_s75));
            r3.xyz = fxo_tmp_ssa_s76.xyz;
            if (OffsetPerParticleDissolve == 0) {
                r3.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzx))).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    r3.xyz = asuint((asuint(asfloat(r2.xxxx)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzx))).xyz;
                }
                else {
                    r3.xyz = asuint((asuint(asfloat(r0.wwww)) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(r3.xyzx))).xyz;
                }
            }
            r0.y = (r3.wwww >> ((28u).xxxx & 31u)).y;
            r0.y = (asint((r0.yyyy + (4u).xxxx))).y;
            r0.y = (r3.wwww >> (r0.yyyy & 31u)).y;
            r0.y = ((uint4)((asuint(r3.wwww) ^ asuint(r0.yyyy)))).y;
            if (VertexColorMode == 0) {
                if (ShadowAlgo == 0) {
                    if (OffsetPerParticleDissolve == 0) {
                        r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                        r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                        r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    }
                    else {
                    }
                }
                else {
                }
            }
            else {
            }
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            if (VertexColorMode == 0) {
                if (ShadowAlgo == 0) {
                    if (OffsetPerParticleDissolve == 0) {
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                        r0.w = fxo_tmp_ssa_s78.w;
                    }
                    else {
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        }
                        r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                            r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                            r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                            r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                            r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        }
                        r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                            r2.x = (r0.yyyy >> ((9u).xxxx & 31u)).x;
                            r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
                            precise float4 fxo_tmp_precise_s128 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
                            uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
                            r2.x = fxo_tmp_ssa_s129.x;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                            r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                            r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                            precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                            r0.w = fxo_tmp_ssa_s78.w;
                        }
                    }
                }
                else {
                    if (OffsetPerParticleDissolve == 0) {
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    }
                    else {
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        }
                    }
                    r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                    if (OffsetPerParticleDissolve == 0) {
                        r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                        r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    }
                    else {
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                            r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                            r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                            r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                            r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        }
                    }
                    r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                    if (OffsetPerParticleDissolve == 0) {
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                        r0.w = fxo_tmp_ssa_s78.w;
                    }
                    else {
                        if (DissolveTestEnable == true) {
                            r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                            r2.x = (r0.yyyy >> ((9u).xxxx & 31u)).x;
                            r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
                            precise float4 fxo_tmp_precise_s128 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
                            uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
                            r2.x = fxo_tmp_ssa_s129.x;
                        }
                        else {
                            r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                            r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                            r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                            r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                            precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                            uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                            r0.w = fxo_tmp_ssa_s78.w;
                        }
                    }
                }
                precise float4 fxo_tmp_expr_s79 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s80 = ((-fxo_tmp_expr_s79.xxxx) + fxo_tmp_expr_s79.yyyy);
                uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                if (OffsetPerParticleDissolve == 0) {
                    r2.x = fxo_tmp_ssa_s81.x;
                    precise float4 fxo_tmp_precise_s82 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                    uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                    r0.w = fxo_tmp_ssa_s83.w;
                }
                else {
                    if (DissolveTestEnable == true) {
                        r3.w = fxo_tmp_ssa_s81.w;
                    }
                    else {
                        r2.x = fxo_tmp_ssa_s81.x;
                        precise float4 fxo_tmp_precise_s82 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                        r0.w = fxo_tmp_ssa_s83.w;
                    }
                }
            }
            else {
                if (OffsetPerParticleDissolve == 0) {
                    r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                }
                else {
                    if (DissolveTestEnable == true) {
                        r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                    }
                    else {
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    }
                }
                r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
                if (OffsetPerParticleDissolve == 0) {
                    r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                    r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                    r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                }
                else {
                    if (DissolveTestEnable == true) {
                        r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                        r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                        r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                    }
                    else {
                        r0.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (4u).xxxx))).w;
                        r0.w = (r0.yyyy >> (r0.wwww & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    }
                }
                r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
                if (OffsetPerParticleDissolve == 0) {
                    r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                    r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                    r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                    precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                    uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                    r0.w = fxo_tmp_ssa_s78.w;
                }
                else {
                    if (DissolveTestEnable == true) {
                        r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                        r2.x = (r0.yyyy >> ((9u).xxxx & 31u)).x;
                        r2.x = (asint((r2.xxxx + (1065353216u).xxxx))).x;
                        precise float4 fxo_tmp_precise_s128 = (asfloat(r2.xxxx) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
                        r2.x = fxo_tmp_ssa_s129.x;
                    }
                    else {
                        r0.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                        r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r0.wwww)))).y;
                        r0.w = (r0.yyyy >> ((9u).xxxx & 31u)).w;
                        r0.w = (asint((r0.wwww + (1065353216u).xxxx))).w;
                        precise float4 fxo_tmp_precise_s77 = (asfloat(r0.wwww) + (-1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s78 = asuint((fxo_tmp_precise_s77));
                        r0.w = fxo_tmp_ssa_s78.w;
                    }
                }
                precise float4 fxo_tmp_expr_s79 = float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w);
                precise float4 fxo_tmp_precise_s80 = ((-fxo_tmp_expr_s79.xxxx) + fxo_tmp_expr_s79.yyyy);
                uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                if (OffsetPerParticleDissolve == 0) {
                    r2.x = fxo_tmp_ssa_s81.x;
                    precise float4 fxo_tmp_precise_s82 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                    uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                    r0.w = fxo_tmp_ssa_s83.w;
                }
                else {
                    if (DissolveTestEnable == true) {
                        r3.w = fxo_tmp_ssa_s81.w;
                    }
                    else {
                        r2.x = fxo_tmp_ssa_s81.x;
                        precise float4 fxo_tmp_precise_s82 = mad(asfloat(r0.wwww), asfloat(r2.xxxx), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                        uint4 fxo_tmp_ssa_s83 = asuint((fxo_tmp_precise_s82));
                        r0.w = fxo_tmp_ssa_s83.w;
                    }
                }
            }
            if (OffsetPerParticleDissolve == 1) {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s130 = mad(asfloat(r2.xxxx), asfloat(r3.wwww), float4(g_rotationParams2.x, g_rotationParams2.y, g_rotationParams2.z, g_rotationParams2.w).xxxx);
                    uint4 fxo_tmp_ssa_s131 = asuint((fxo_tmp_precise_s130));
                    r2.x = fxo_tmp_ssa_s131.x;
                }
            }
            r0.y = (((r0.yyyy * (747796405u).xxxx) + (2891336453u).xxxx)).y;
            if (OffsetPerParticleDissolve == 0) {
                r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
            }
            else {
                if (DissolveTestEnable == true) {
                    r3.w = (r0.yyyy >> ((28u).xxxx & 31u)).w;
                    r3.w = (asint((r3.wwww + (4u).xxxx))).w;
                    r3.w = (r0.yyyy >> (r3.wwww & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.wwww)))).y;
                }
                else {
                    r2.x = (r0.yyyy >> ((28u).xxxx & 31u)).x;
                    r2.x = (asint((r2.xxxx + (4u).xxxx))).x;
                    r2.x = (r0.yyyy >> (r2.xxxx & 31u)).x;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                }
            }
            r0.y = ((r0.yyyy * asuint((5.638329e-29f).xxxx))).y;
            if (OffsetPerParticleDissolve == 0) {
                r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
            }
            else {
                if (DissolveTestEnable == true) {
                    r3.w = (r0.yyyy >> ((22u).xxxx & 31u)).w;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r3.wwww)))).y;
                }
                else {
                    r2.x = (r0.yyyy >> ((22u).xxxx & 31u)).x;
                    r0.y = ((uint4)((asuint(r0.yyyy) ^ asuint(r2.xxxx)))).y;
                }
            }
            r0.y = (r0.yyyy >> ((9u).xxxx & 31u)).y;
            r0.y = (asint((r0.yyyy + (1065353216u).xxxx))).y;
            precise float4 fxo_tmp_precise_s84 = (asfloat(r0.yyyy) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s85 = asuint((fxo_tmp_precise_s84));
            r0.y = fxo_tmp_ssa_s85.y;
            precise float4 fxo_tmp_precise_s86 = (asfloat(r0.yyyy) * (6.2831855f).xxxx);
            uint4 fxo_tmp_ssa_s87 = asuint((fxo_tmp_precise_s86));
            if (OffsetPerParticleDissolve == 0) {
                r2.x = fxo_tmp_ssa_s87.x;
            }
            else {
                if (DissolveTestEnable == true) {
                    r3.w = fxo_tmp_ssa_s87.w;
                }
                else {
                    r2.x = fxo_tmp_ssa_s87.x;
                }
            }
            precise float4 fxo_tmp_expr_s88 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s89 = ((-fxo_tmp_expr_s88.xxxx) + fxo_tmp_expr_s88.yyyy);
            uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
            if (OffsetPerParticleDissolve == 0) {
                r3.w = fxo_tmp_ssa_s90.w;
                precise float4 fxo_tmp_precise_s91 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
                r0.y = fxo_tmp_ssa_s92.y;
            }
            else {
                if (DissolveTestEnable == true) {
                    r4.x = fxo_tmp_ssa_s90.x;
                    precise float4 fxo_tmp_precise_s132 = mad(asfloat(r0.yyyy), asfloat(r4.xxxx), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                    uint4 fxo_tmp_ssa_s133 = asuint((fxo_tmp_precise_s132));
                    r0.y = fxo_tmp_ssa_s133.y;
                }
                else {
                    r3.w = fxo_tmp_ssa_s90.w;
                    precise float4 fxo_tmp_precise_s91 = mad(asfloat(r0.yyyy), asfloat(r3.wwww), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                    uint4 fxo_tmp_ssa_s92 = asuint((fxo_tmp_precise_s91));
                    r0.y = fxo_tmp_ssa_s92.y;
                }
            }
            precise float4 fxo_tmp_precise_s93 = (asfloat(r0.yyyy) * (0.017453292f).xxxx);
            uint4 fxo_tmp_ssa_s94 = asuint((fxo_tmp_precise_s93));
            r0.y = fxo_tmp_ssa_s94.y;
            if (OffsetPerParticleDissolve == 0) {
                r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.xxxx) : asfloat(r0.yyyy))).y;
                precise float4 fxo_tmp_precise_s95 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
                r0.x = fxo_tmp_ssa_s96.x;
                precise float4 fxo_tmp_precise_s97 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
                r0.x = fxo_tmp_ssa_s98.x;
                r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
                precise float4 fxo_tmp_precise_s99 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
                uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
                r2.yzw = fxo_tmp_ssa_s100.yzw;
            }
            else {
                if (DissolveTestEnable == true) {
                    r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r3.wwww) : asfloat(r0.yyyy))).y;
                    precise float4 fxo_tmp_precise_s134 = mad(asfloat(r2.xxxx), asfloat(r0.wwww), asfloat(r0.yyyy));
                    uint4 fxo_tmp_ssa_s135 = asuint((fxo_tmp_precise_s134));
                    r0.y = fxo_tmp_ssa_s135.y;
                    precise float4 fxo_tmp_precise_s136 = (asfloat(r0.yyyy) * (0.5f).xxxx);
                    uint4 fxo_tmp_ssa_s137 = asuint((fxo_tmp_precise_s136));
                    r0.y = fxo_tmp_ssa_s137.y;
                    r2.x = asuint((sin(asfloat(r0.yyyy)))).x;
                    r5.x = asuint((cos(asfloat(r0.yyyy)))).x;
                    precise float4 fxo_tmp_precise_s138 = (asfloat(r2.xxxx) * asfloat(r3.xxyz));
                    uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
                    r2.yzw = fxo_tmp_ssa_s139.yzw;
                }
                else {
                    r0.y = asuint((asuint(float4(asfloat((g_randomAngle) ? 0xffffffffu : 0u), asfloat((g_randomAxis) ? 0xffffffffu : 0u), 0.0f, 0.0f).xxxx) != 0u ? asfloat(r2.xxxx) : asfloat(r0.yyyy))).y;
                    precise float4 fxo_tmp_precise_s95 = mad(asfloat(r0.wwww), asfloat(r0.xxxx), asfloat(r0.yyyy));
                    uint4 fxo_tmp_ssa_s96 = asuint((fxo_tmp_precise_s95));
                    r0.x = fxo_tmp_ssa_s96.x;
                    precise float4 fxo_tmp_precise_s97 = (asfloat(r0.xxxx) * (0.5f).xxxx);
                    uint4 fxo_tmp_ssa_s98 = asuint((fxo_tmp_precise_s97));
                    r0.x = fxo_tmp_ssa_s98.x;
                    r0.x = asuint((sin(asfloat(r0.xxxx)))).x;
                    r4.x = asuint((cos(asfloat(r0.xxxx)))).x;
                    precise float4 fxo_tmp_precise_s99 = (asfloat(r0.xxxx) * asfloat(r3.xxyz));
                    uint4 fxo_tmp_ssa_s100 = asuint((fxo_tmp_precise_s99));
                    r2.yzw = fxo_tmp_ssa_s100.yzw;
                }
            }
        }
        else {
            r2.yzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yzw;
            if (OffsetPerParticleDissolve == 0) {
                r4.x = asuint(((1.0f).xxxx)).x;
            }
            else {
                if (DissolveTestEnable == true) {
                    r5.x = asuint(((1.0f).xxxx)).x;
                }
                else {
                    r4.x = asuint(((1.0f).xxxx)).x;
                }
            }
        }
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        if (ShadowAlgo == 0) {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                uint fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s49).y;
                precise float4 fxo_tmp_precise_s51 = (asfloat(uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_tmp_expr_s52 = asuint(fxo_tmp_ssa_s49).x;
                precise float4 fxo_tmp_precise_s53 = mad(asfloat(uint4(fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s51);
                uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s49).z;
                precise float4 fxo_tmp_precise_s55 = mad(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s53);
                precise float4 fxo_tmp_precise_s56 = (fxo_tmp_precise_s55 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                uint fxo_tmp_expr_s59 = asuint(fxo_tmp_ssa_s58).x;
                precise float4 fxo_tmp_precise_s60 = mad(asfloat(uint4(fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59)), fxo_tmp_precise_s56.wwww, fxo_tmp_precise_s56.zzzz);
                o0.z = (fxo_tmp_precise_s60).z;
                r0.xyzw = asuint(fxo_tmp_precise_s56).xyzw;
                r1.x = asuint(fxo_tmp_ssa_s58).x;
                r2.xyzw = asuint(fxo_tmp_precise_s53).xyzw;
                r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s113 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)), asfloat(r0.zzzz), asfloat(r1.xxyz));
                    uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
                    uint fxo_tmp_expr_s115 = asuint(fxo_tmp_ssa_s114).z;
                    precise float4 fxo_tmp_precise_s116 = (asfloat(uint4(fxo_tmp_expr_s115, fxo_tmp_expr_s115, fxo_tmp_expr_s115, fxo_tmp_expr_s115)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_tmp_expr_s117 = asuint(fxo_tmp_ssa_s114).y;
                    precise float4 fxo_tmp_precise_s118 = mad(asfloat(uint4(fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s116);
                    uint fxo_tmp_expr_s119 = asuint(fxo_tmp_ssa_s114).w;
                    precise float4 fxo_tmp_precise_s120 = mad(asfloat(uint4(fxo_tmp_expr_s119, fxo_tmp_expr_s119, fxo_tmp_expr_s119, fxo_tmp_expr_s119)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s118);
                    precise float4 fxo_tmp_precise_s121 = (fxo_tmp_precise_s120 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                    uint fxo_tmp_expr_s122 = asuint(fxo_tmp_ssa_s58).y;
                    precise float4 fxo_tmp_precise_s123 = mad(asfloat(uint4(fxo_tmp_expr_s122, fxo_tmp_expr_s122, fxo_tmp_expr_s122, fxo_tmp_expr_s122)), fxo_tmp_precise_s121.wwww, fxo_tmp_precise_s121.zzzz);
                    o0.z = (fxo_tmp_precise_s123).z;
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.y = asuint(fxo_tmp_ssa_s58).y;
                    r0.zw = asuint(fxo_tmp_ssa_s114).zw;
                    r2.xyzw = asuint(fxo_tmp_precise_s121).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s106).xyz;
                    r4.xyz = asuint(fxo_tmp_ssa_s108).xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                    uint fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s49).y;
                    precise float4 fxo_tmp_precise_s51 = (asfloat(uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_tmp_expr_s52 = asuint(fxo_tmp_ssa_s49).x;
                    precise float4 fxo_tmp_precise_s53 = mad(asfloat(uint4(fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s51);
                    uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s49).z;
                    precise float4 fxo_tmp_precise_s55 = mad(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s53);
                    precise float4 fxo_tmp_precise_s56 = (fxo_tmp_precise_s55 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                    uint fxo_tmp_expr_s59 = asuint(fxo_tmp_ssa_s58).x;
                    precise float4 fxo_tmp_precise_s60 = mad(asfloat(uint4(fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59)), fxo_tmp_precise_s56.wwww, fxo_tmp_precise_s56.zzzz);
                    o0.z = (fxo_tmp_precise_s60).z;
                    r0.xyzw = asuint(fxo_tmp_precise_s56).xyzw;
                    r1.x = asuint(fxo_tmp_ssa_s58).x;
                    r2.xyzw = asuint(fxo_tmp_precise_s53).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
                }
            }
            if (OffsetPerParticleDissolve == 0) {
                o0.xyw = (asfloat(r0.xyxw)).xyw;
            }
            else {
                if (DissolveTestEnable == true) {
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                }
                else {
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                }
            }
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            if (OffsetPerParticleDissolve == 0) {
                o2.w = (asfloat(r0.zzzz)).w;
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == true) {
                    o2.w = (asfloat(r2.zzzz)).w;
                }
                else {
                    o2.w = (asfloat(r0.zzzz)).w;
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                uint fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s49).y;
                precise float4 fxo_tmp_precise_s51 = (asfloat(uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_tmp_expr_s52 = asuint(fxo_tmp_ssa_s49).x;
                precise float4 fxo_tmp_precise_s53 = mad(asfloat(uint4(fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s51);
                uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s49).z;
                precise float4 fxo_tmp_precise_s55 = mad(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s53);
                precise float4 fxo_tmp_precise_s56 = (fxo_tmp_precise_s55 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                r0.xyzw = asuint(fxo_tmp_precise_s56).xyzw;
                r2.xyzw = asuint(fxo_tmp_precise_s53).xyzw;
                r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
                o0.xyzw = (asfloat(r0)).xyzw;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s113 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)), asfloat(r0.zzzz), asfloat(r1.xxyz));
                    uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
                    uint fxo_tmp_expr_s115 = asuint(fxo_tmp_ssa_s114).z;
                    precise float4 fxo_tmp_precise_s116 = (asfloat(uint4(fxo_tmp_expr_s115, fxo_tmp_expr_s115, fxo_tmp_expr_s115, fxo_tmp_expr_s115)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_tmp_expr_s117 = asuint(fxo_tmp_ssa_s114).y;
                    precise float4 fxo_tmp_precise_s118 = mad(asfloat(uint4(fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117, fxo_tmp_expr_s117)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s116);
                    uint fxo_tmp_expr_s119 = asuint(fxo_tmp_ssa_s114).w;
                    precise float4 fxo_tmp_precise_s120 = mad(asfloat(uint4(fxo_tmp_expr_s119, fxo_tmp_expr_s119, fxo_tmp_expr_s119, fxo_tmp_expr_s119)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s118);
                    precise float4 fxo_tmp_precise_s121 = (fxo_tmp_precise_s120 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.yzw = asuint(fxo_tmp_ssa_s114).yzw;
                    r2.xyzw = asuint(fxo_tmp_precise_s121).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s106).xyz;
                    r4.xyz = asuint(fxo_tmp_ssa_s108).xyz;
                    o0.xyzw = (asfloat(r2)).xyzw;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                    uint fxo_tmp_expr_s50 = asuint(fxo_tmp_ssa_s49).y;
                    precise float4 fxo_tmp_precise_s51 = (asfloat(uint4(fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50, fxo_tmp_expr_s50)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_tmp_expr_s52 = asuint(fxo_tmp_ssa_s49).x;
                    precise float4 fxo_tmp_precise_s53 = mad(asfloat(uint4(fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52, fxo_tmp_expr_s52)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_tmp_precise_s51);
                    uint fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s49).z;
                    precise float4 fxo_tmp_precise_s55 = mad(asfloat(uint4(fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54, fxo_tmp_expr_s54)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s53);
                    precise float4 fxo_tmp_precise_s56 = (fxo_tmp_precise_s55 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    r0.xyzw = asuint(fxo_tmp_precise_s56).xyzw;
                    r2.xyzw = asuint(fxo_tmp_precise_s53).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
                    o0.xyzw = (asfloat(r0)).xyzw;
                }
            }
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            if (OffsetPerParticleDissolve == 0) {
                o2.w = (asfloat(r0.zzzz)).w;
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == true) {
                    o2.w = (asfloat(r2.zzzz)).w;
                }
                else {
                    o2.w = (asfloat(r0.zzzz)).w;
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
        else {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                uint fxo_expr_12 = asuint(fxo_tmp_ssa_s49).y;
                precise float4 fxo_precise_1092 = (asfloat(uint4(fxo_expr_12, fxo_expr_12, fxo_expr_12, fxo_expr_12)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_expr_13 = asuint(fxo_tmp_ssa_s49).x;
                precise float4 fxo_precise_1100 = mad(asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1092);
                uint fxo_expr_14 = asuint(fxo_tmp_ssa_s49).z;
                precise float4 fxo_precise_1110 = mad(asfloat(uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1100);
                precise float4 fxo_precise_1120 = (fxo_precise_1110 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint fxo_expr_15 = asuint(fxo_tmp_ssa_s49).y;
                precise float4 fxo_precise_1128 = (asfloat(uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                uint4 fxo_ssa_1128_0 = asuint((fxo_precise_1128));
                uint fxo_expr_16 = asuint(fxo_tmp_ssa_s49).x;
                precise float4 fxo_precise_1136 = mad(asfloat(uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1128_0).x, asuint(fxo_ssa_1128_0).y, asuint(fxo_ssa_1128_0).x, asuint(fxo_ssa_1128_0).z)));
                uint4 fxo_ssa_1136_0 = asuint((fxo_precise_1136));
                uint fxo_expr_17 = asuint(fxo_tmp_ssa_s49).z;
                precise float4 fxo_precise_1146 = mad(asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1136_0).x, asuint(fxo_ssa_1136_0).y, asuint(fxo_ssa_1136_0).w, asuint(fxo_ssa_1136_0).x)));
                uint4 fxo_ssa_1146_0 = asuint((fxo_precise_1146));
                precise float4 fxo_precise_1156 = (asfloat(uint4(asuint(fxo_ssa_1146_0).x, asuint(fxo_ssa_1146_0).y, asuint(fxo_ssa_1146_0).z, asuint(fxo_ssa_1146_0).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                o2.xyz = (fxo_precise_1156).xyz;
                r0.xyz = asuint(fxo_ssa_1146_0).xyz;
                r0.w = asuint(fxo_ssa_1136_0).w;
                r1.xyz = asuint(fxo_ssa_1128_0).xyz;
                r2.xyzw = asuint(fxo_precise_1120).xyzw;
                r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s113 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)), asfloat(r0.zzzz), asfloat(r1.xxyz));
                    uint4 fxo_tmp_ssa_s114 = asuint((fxo_tmp_precise_s113));
                    uint fxo_expr_12 = asuint(fxo_tmp_ssa_s114).z;
                    precise float4 fxo_precise_1092 = (asfloat(uint4(fxo_expr_12, fxo_expr_12, fxo_expr_12, fxo_expr_12)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_13 = asuint(fxo_tmp_ssa_s114).y;
                    precise float4 fxo_precise_1100 = mad(asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1092);
                    uint fxo_expr_14 = asuint(fxo_tmp_ssa_s114).w;
                    precise float4 fxo_precise_1110 = mad(asfloat(uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1100);
                    precise float4 fxo_precise_1120 = (fxo_precise_1110 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint fxo_expr_15 = asuint(fxo_tmp_ssa_s114).z;
                    precise float4 fxo_precise_1128 = (asfloat(uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                    uint4 fxo_ssa_1128_0 = asuint((fxo_precise_1128));
                    uint fxo_expr_16 = asuint(fxo_tmp_ssa_s114).y;
                    precise float4 fxo_precise_1136 = mad(asfloat(uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1128_0).x, asuint(fxo_ssa_1128_0).y, asuint(fxo_ssa_1128_0).z, asuint(fxo_ssa_1128_0).x)));
                    uint4 fxo_ssa_1136_0 = asuint((fxo_precise_1136));
                    uint fxo_expr_17 = asuint(fxo_tmp_ssa_s114).w;
                    precise float4 fxo_precise_1146 = mad(asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xxyz, asfloat(uint4(asuint(fxo_ssa_1136_0).x, asuint(fxo_ssa_1136_0).x, asuint(fxo_ssa_1136_0).y, asuint(fxo_ssa_1136_0).z)));
                    uint4 fxo_ssa_1146_0 = asuint((fxo_precise_1146));
                    precise float4 fxo_precise_1156 = (asfloat(uint4(asuint(fxo_ssa_1146_0).y, asuint(fxo_ssa_1146_0).z, asuint(fxo_ssa_1146_0).w, asuint(fxo_ssa_1146_0).y)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                    o2.xyz = (fxo_precise_1156).xyz;
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.yzw = asuint(fxo_ssa_1146_0).yzw;
                    r1.xyz = asuint(fxo_ssa_1136_0).xyz;
                    r2.xyzw = asuint(fxo_precise_1120).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s106).xyz;
                    r4.xyz = asuint(fxo_tmp_ssa_s108).xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s48 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)), asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), asfloat(r1.xyzx));
                    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                    uint fxo_expr_12 = asuint(fxo_tmp_ssa_s49).y;
                    precise float4 fxo_precise_1092 = (asfloat(uint4(fxo_expr_12, fxo_expr_12, fxo_expr_12, fxo_expr_12)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_13 = asuint(fxo_tmp_ssa_s49).x;
                    precise float4 fxo_precise_1100 = mad(asfloat(uint4(fxo_expr_13, fxo_expr_13, fxo_expr_13, fxo_expr_13)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1092);
                    uint fxo_expr_14 = asuint(fxo_tmp_ssa_s49).z;
                    precise float4 fxo_precise_1110 = mad(asfloat(uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1100);
                    precise float4 fxo_precise_1120 = (fxo_precise_1110 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint fxo_expr_15 = asuint(fxo_tmp_ssa_s49).y;
                    precise float4 fxo_precise_1128 = (asfloat(uint4(fxo_expr_15, fxo_expr_15, fxo_expr_15, fxo_expr_15)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                    uint4 fxo_ssa_1128_0 = asuint((fxo_precise_1128));
                    uint fxo_expr_16 = asuint(fxo_tmp_ssa_s49).x;
                    precise float4 fxo_precise_1136 = mad(asfloat(uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1128_0).x, asuint(fxo_ssa_1128_0).y, asuint(fxo_ssa_1128_0).x, asuint(fxo_ssa_1128_0).z)));
                    uint4 fxo_ssa_1136_0 = asuint((fxo_precise_1136));
                    uint fxo_expr_17 = asuint(fxo_tmp_ssa_s49).z;
                    precise float4 fxo_precise_1146 = mad(asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1136_0).x, asuint(fxo_ssa_1136_0).y, asuint(fxo_ssa_1136_0).w, asuint(fxo_ssa_1136_0).x)));
                    uint4 fxo_ssa_1146_0 = asuint((fxo_precise_1146));
                    precise float4 fxo_precise_1156 = (asfloat(uint4(asuint(fxo_ssa_1146_0).x, asuint(fxo_ssa_1146_0).y, asuint(fxo_ssa_1146_0).z, asuint(fxo_ssa_1146_0).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                    o2.xyz = (fxo_precise_1156).xyz;
                    r0.xyz = asuint(fxo_ssa_1146_0).xyz;
                    r0.w = asuint(fxo_ssa_1136_0).w;
                    r1.xyz = asuint(fxo_ssa_1128_0).xyz;
                    r2.xyzw = asuint(fxo_precise_1120).xyzw;
                    r3.xyz = asuint(fxo_tmp_ssa_s43).xyz;
                }
            }
            o0.xyzw = (asfloat(r2)).xyzw;
            o2.w = (asfloat(r2.zzzz)).w;
            if (OffsetPerParticleDissolve == 0) {
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == false) {
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
    }
    else {
        if (ShadowAlgo == 0) {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                uint fxo_tmp_expr_s59 = asuint(fxo_tmp_ssa_s58).x;
                precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59)), fxo_precise_1461.wwww, fxo_precise_1461.zzzz);
                o0.z = (fxo_precise_1477).z;
                r0.xyzw = asuint(fxo_precise_1461).xyzw;
                r1.x = asuint(fxo_tmp_ssa_s58).x;
                r1.y = asuint(fxo_ssa_1408_0).y;
                r1.z = asuint(fxo_ssa_1415_0).z;
                r2.xyzw = asuint(fxo_precise_1441).xyzw;
                r3.xyzw = asuint(fxo_precise_1370).xyzw;
                r4.xyzw = asuint(fxo_precise_1345).xyzw;
                r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s231 = (asfloat(r0.zzzz) * asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)));
                    uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s233 = asuint((float4(uint4(fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x))));
                    precise float4 fxo_tmp_precise_s234 = mad(asfloat(uint4(fxo_tmp_ssa_s233.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s233.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    precise float4 fxo_tmp_precise_s236 = (asfloat(uint4(r2.y, r2.z, r2.w, r2.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z)));
                    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                    precise float4 fxo_tmp_precise_s238 = mad(asfloat(uint4(r2.w, r2.y, r2.z, r2.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s237).x, asuint(fxo_tmp_ssa_s237).y, asuint(fxo_tmp_ssa_s237).z, asuint(fxo_tmp_ssa_s237).x))));
                    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                    precise float4 fxo_tmp_precise_s240 = mad(asfloat(r5.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s239).x, asuint(fxo_tmp_ssa_s239).y, asuint(fxo_tmp_ssa_s239).z, asuint(fxo_tmp_ssa_s239).x)));
                    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                    precise float4 fxo_tmp_precise_s242 = (asfloat(uint4(r2.w, r2.y, r2.z, r2.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x)));
                    uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                    precise float4 fxo_tmp_precise_s244 = mad(asfloat(uint4(r2.z, r2.w, r2.y, r2.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s243).x, asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s243).z, asuint(fxo_tmp_ssa_s243).x))));
                    uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                    precise float4 fxo_tmp_precise_s246 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s245).x, asuint(fxo_tmp_ssa_s245).y, asuint(fxo_tmp_ssa_s245).z, asuint(fxo_tmp_ssa_s245).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)));
                    uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s248 = asuint(fxo_tmp_ssa_s232);
                    uint4 fxo_tmp_expr_s249 = uint4(fxo_tmp_expr_s248.y, fxo_tmp_expr_s248.z, fxo_tmp_expr_s248.w, fxo_tmp_expr_s248.y);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).z, asuint(fxo_tmp_ssa_s232).w)) * asfloat(uint4(fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).w)), asfloat(uint4(fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y)), asfloat(r1.xxyz));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w, asuint(fxo_ssa_1234_0).y)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s263 = asuint(fxo_tmp_ssa_s187).x;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s247).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).z)), asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).w)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).w;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                    uint fxo_tmp_expr_s122 = asuint(fxo_tmp_ssa_s58).y;
                    precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_tmp_expr_s122, fxo_tmp_expr_s122, fxo_tmp_expr_s122, fxo_tmp_expr_s122)), fxo_precise_1461.wwww, fxo_precise_1461.zzzz);
                    o0.z = (fxo_precise_1477).z;
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.y = asuint(fxo_tmp_ssa_s58).y;
                    r0.zw = asuint(fxo_ssa_1423_0).zw;
                    r1.x = asuint(fxo_ssa_1415_0).x;
                    r1.y = asuint(fxo_ssa_1408_0).y;
                    r1.z = asuint(fxo_ssa_1415_0).z;
                    r2.xyzw = asuint(fxo_precise_1461).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s243).xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                    uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                    precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                    precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                    uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                    precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                    uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                    precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                    uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                    precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                    uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                    precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                    uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                    precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                    uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                    uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    precise float4 fxo_tmp_precise_s57 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
                    uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                    uint fxo_tmp_expr_s59 = asuint(fxo_tmp_ssa_s58).x;
                    precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59, fxo_tmp_expr_s59)), fxo_precise_1461.wwww, fxo_precise_1461.zzzz);
                    o0.z = (fxo_precise_1477).z;
                    r0.xyzw = asuint(fxo_precise_1461).xyzw;
                    r1.x = asuint(fxo_tmp_ssa_s58).x;
                    r1.y = asuint(fxo_ssa_1408_0).y;
                    r1.z = asuint(fxo_ssa_1415_0).z;
                    r2.xyzw = asuint(fxo_precise_1441).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
                }
            }
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                r0.xyzw = asuint(fxo_precise_1461).xyzw;
                r1.x = asuint(fxo_ssa_1415_0).x;
                r1.y = asuint(fxo_ssa_1408_0).y;
                r1.z = asuint(fxo_ssa_1415_0).z;
                r2.xyzw = asuint(fxo_precise_1441).xyzw;
                r3.xyzw = asuint(fxo_precise_1370).xyzw;
                r4.xyzw = asuint(fxo_precise_1345).xyzw;
                r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s231 = (asfloat(r0.zzzz) * asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)));
                    uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s233 = asuint((float4(uint4(fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x))));
                    precise float4 fxo_tmp_precise_s234 = mad(asfloat(uint4(fxo_tmp_ssa_s233.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s233.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    precise float4 fxo_tmp_precise_s236 = (asfloat(uint4(r2.y, r2.z, r2.w, r2.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z)));
                    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                    precise float4 fxo_tmp_precise_s238 = mad(asfloat(uint4(r2.w, r2.y, r2.z, r2.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s237).x, asuint(fxo_tmp_ssa_s237).y, asuint(fxo_tmp_ssa_s237).z, asuint(fxo_tmp_ssa_s237).x))));
                    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                    precise float4 fxo_tmp_precise_s240 = mad(asfloat(r5.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s239).x, asuint(fxo_tmp_ssa_s239).y, asuint(fxo_tmp_ssa_s239).z, asuint(fxo_tmp_ssa_s239).x)));
                    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                    precise float4 fxo_tmp_precise_s242 = (asfloat(uint4(r2.w, r2.y, r2.z, r2.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x)));
                    uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                    precise float4 fxo_tmp_precise_s244 = mad(asfloat(uint4(r2.z, r2.w, r2.y, r2.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s243).x, asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s243).z, asuint(fxo_tmp_ssa_s243).x))));
                    uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                    precise float4 fxo_tmp_precise_s246 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s245).x, asuint(fxo_tmp_ssa_s245).y, asuint(fxo_tmp_ssa_s245).z, asuint(fxo_tmp_ssa_s245).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)));
                    uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s248 = asuint(fxo_tmp_ssa_s232);
                    uint4 fxo_tmp_expr_s249 = uint4(fxo_tmp_expr_s248.y, fxo_tmp_expr_s248.z, fxo_tmp_expr_s248.w, fxo_tmp_expr_s248.y);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).z, asuint(fxo_tmp_ssa_s232).w)) * asfloat(uint4(fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).w)), asfloat(uint4(fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y)), asfloat(r1.xxyz));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w, asuint(fxo_ssa_1234_0).y)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s263 = asuint(fxo_tmp_ssa_s187).x;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s247).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).z)), asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).w)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).w;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.yzw = asuint(fxo_ssa_1423_0).yzw;
                    r1.x = asuint(fxo_ssa_1415_0).x;
                    r1.y = asuint(fxo_ssa_1408_0).y;
                    r1.z = asuint(fxo_ssa_1415_0).z;
                    r2.xyzw = asuint(fxo_precise_1461).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s243).xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                    uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                    precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                    precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                    uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                    precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                    uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                    precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                    uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                    precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                    uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                    precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                    uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                    precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                    uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                    uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    r0.xyzw = asuint(fxo_precise_1461).xyzw;
                    r1.x = asuint(fxo_ssa_1415_0).x;
                    r1.y = asuint(fxo_ssa_1408_0).y;
                    r1.z = asuint(fxo_ssa_1415_0).z;
                    r2.xyzw = asuint(fxo_precise_1441).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
                }
            }
        }
        else {
            if (OffsetPerParticleDissolve == 0) {
                precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                uint fxo_expr_30 = asuint(fxo_ssa_1423_0).y;
                precise float4 fxo_precise_1469 = (asfloat(uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                uint4 fxo_ssa_1469_0 = asuint((fxo_precise_1469));
                uint fxo_expr_31 = asuint(fxo_ssa_1423_0).x;
                precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).y, asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).z)));
                uint4 fxo_ssa_1477_0 = asuint((fxo_precise_1477));
                uint fxo_expr_32 = asuint(fxo_ssa_1423_0).z;
                precise float4 fxo_precise_1487 = mad(asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1477_0).x, asuint(fxo_ssa_1477_0).y, asuint(fxo_ssa_1477_0).w, asuint(fxo_ssa_1477_0).x)));
                uint4 fxo_ssa_1487_0 = asuint((fxo_precise_1487));
                precise float4 fxo_precise_1497 = (asfloat(uint4(asuint(fxo_ssa_1487_0).x, asuint(fxo_ssa_1487_0).y, asuint(fxo_ssa_1487_0).z, asuint(fxo_ssa_1487_0).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                o2.xyz = (fxo_precise_1497).xyz;
                r0.xyz = asuint(fxo_ssa_1487_0).xyz;
                r0.w = asuint(fxo_ssa_1477_0).w;
                r1.xyz = asuint(fxo_ssa_1469_0).xyz;
                r2.xyzw = asuint(fxo_precise_1461).xyzw;
                r3.xyzw = asuint(fxo_precise_1370).xyzw;
                r4.xyzw = asuint(fxo_precise_1345).xyzw;
                r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
            }
            else {
                if (DissolveTestEnable == true) {
                    precise float4 fxo_tmp_precise_s101 = (asfloat(r2.yzwy) * v0.zxyz);
                    uint4 fxo_tmp_ssa_s102 = asuint((fxo_tmp_precise_s101));
                    precise float4 fxo_tmp_precise_s103 = mad(asfloat(r2.wyzw), v0.xyzx, (-asfloat(uint4(asuint(fxo_tmp_ssa_s102).x, asuint(fxo_tmp_ssa_s102).y, asuint(fxo_tmp_ssa_s102).z, asuint(fxo_tmp_ssa_s102).x))));
                    uint4 fxo_tmp_ssa_s104 = asuint((fxo_tmp_precise_s103));
                    precise float4 fxo_tmp_precise_s105 = mad(asfloat(r5.xxxx), v0.yzxy, asfloat(uint4(asuint(fxo_tmp_ssa_s104).x, asuint(fxo_tmp_ssa_s104).y, asuint(fxo_tmp_ssa_s104).z, asuint(fxo_tmp_ssa_s104).x)));
                    uint4 fxo_tmp_ssa_s106 = asuint((fxo_tmp_precise_s105));
                    precise float4 fxo_tmp_precise_s107 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x)));
                    uint4 fxo_tmp_ssa_s108 = asuint((fxo_tmp_precise_s107));
                    precise float4 fxo_tmp_precise_s109 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s106).y, asuint(fxo_tmp_ssa_s106).z, asuint(fxo_tmp_ssa_s106).x, asuint(fxo_tmp_ssa_s106).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s108).x, asuint(fxo_tmp_ssa_s108).y, asuint(fxo_tmp_ssa_s108).z, asuint(fxo_tmp_ssa_s108).x))));
                    uint4 fxo_tmp_ssa_s110 = asuint((fxo_tmp_precise_s109));
                    precise float4 fxo_tmp_precise_s111 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s110).x, asuint(fxo_tmp_ssa_s110).y, asuint(fxo_tmp_ssa_s110).z, asuint(fxo_tmp_ssa_s110).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
                    uint4 fxo_tmp_ssa_s112 = asuint((fxo_tmp_precise_s111));
                    precise float4 fxo_tmp_precise_s231 = (asfloat(r0.zzzz) * asfloat(uint4(asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).x, asuint(fxo_tmp_ssa_s112).y, asuint(fxo_tmp_ssa_s112).z)));
                    uint4 fxo_tmp_ssa_s232 = asuint((fxo_tmp_precise_s231));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s233 = asuint((float4(uint4(fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x, fxo_tmp_expr_s158.x))));
                    precise float4 fxo_tmp_precise_s234 = mad(asfloat(uint4(fxo_tmp_ssa_s233.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s233.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s235 = asuint((fxo_tmp_precise_s234));
                    precise float4 fxo_tmp_precise_s236 = (asfloat(uint4(r2.y, r2.z, r2.w, r2.y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z)));
                    uint4 fxo_tmp_ssa_s237 = asuint((fxo_tmp_precise_s236));
                    precise float4 fxo_tmp_precise_s238 = mad(asfloat(uint4(r2.w, r2.y, r2.z, r2.w)), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s237).x, asuint(fxo_tmp_ssa_s237).y, asuint(fxo_tmp_ssa_s237).z, asuint(fxo_tmp_ssa_s237).x))));
                    uint4 fxo_tmp_ssa_s239 = asuint((fxo_tmp_precise_s238));
                    precise float4 fxo_tmp_precise_s240 = mad(asfloat(r5.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s239).x, asuint(fxo_tmp_ssa_s239).y, asuint(fxo_tmp_ssa_s239).z, asuint(fxo_tmp_ssa_s239).x)));
                    uint4 fxo_tmp_ssa_s241 = asuint((fxo_tmp_precise_s240));
                    precise float4 fxo_tmp_precise_s242 = (asfloat(uint4(r2.w, r2.y, r2.z, r2.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x)));
                    uint4 fxo_tmp_ssa_s243 = asuint((fxo_tmp_precise_s242));
                    precise float4 fxo_tmp_precise_s244 = mad(asfloat(uint4(r2.z, r2.w, r2.y, r2.z)), asfloat(uint4(asuint(fxo_tmp_ssa_s241).y, asuint(fxo_tmp_ssa_s241).z, asuint(fxo_tmp_ssa_s241).x, asuint(fxo_tmp_ssa_s241).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s243).x, asuint(fxo_tmp_ssa_s243).y, asuint(fxo_tmp_ssa_s243).z, asuint(fxo_tmp_ssa_s243).x))));
                    uint4 fxo_tmp_ssa_s245 = asuint((fxo_tmp_precise_s244));
                    precise float4 fxo_tmp_precise_s246 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s245).x, asuint(fxo_tmp_ssa_s245).y, asuint(fxo_tmp_ssa_s245).z, asuint(fxo_tmp_ssa_s245).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s235).x, asuint(fxo_tmp_ssa_s235).y, asuint(fxo_tmp_ssa_s235).z, asuint(fxo_tmp_ssa_s235).x)));
                    uint4 fxo_tmp_ssa_s247 = asuint((fxo_tmp_precise_s246));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s248 = asuint(fxo_tmp_ssa_s232);
                    uint4 fxo_tmp_expr_s249 = uint4(fxo_tmp_expr_s248.y, fxo_tmp_expr_s248.z, fxo_tmp_expr_s248.w, fxo_tmp_expr_s248.y);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x, asuint(fxo_expr_16).x)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s249);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).y, asuint(fxo_tmp_ssa_s232).z, asuint(fxo_tmp_ssa_s232).w)) * asfloat(uint4(fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x, fxo_ssa_1222_0.x)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).w)), asfloat(uint4(fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y, fxo_ssa_1217_0.y)), asfloat(r1.xxyz));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w, asuint(fxo_ssa_1234_0).y)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s263 = asuint(fxo_tmp_ssa_s187).x;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263, fxo_tmp_expr_s263)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s247).x, asuint(fxo_tmp_ssa_s247).y, asuint(fxo_tmp_ssa_s247).z, asuint(fxo_tmp_ssa_s247).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).z)), asfloat(uint4(asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).w)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).w)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).w;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint fxo_expr_30 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1469 = (asfloat(uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                    uint4 fxo_ssa_1469_0 = asuint((fxo_precise_1469));
                    uint fxo_expr_31 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).y, asuint(fxo_ssa_1469_0).z, asuint(fxo_ssa_1469_0).x)));
                    uint4 fxo_ssa_1477_0 = asuint((fxo_precise_1477));
                    uint fxo_expr_32 = asuint(fxo_ssa_1423_0).w;
                    precise float4 fxo_precise_1487 = mad(asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xxyz, asfloat(uint4(asuint(fxo_ssa_1477_0).x, asuint(fxo_ssa_1477_0).x, asuint(fxo_ssa_1477_0).y, asuint(fxo_ssa_1477_0).z)));
                    uint4 fxo_ssa_1487_0 = asuint((fxo_precise_1487));
                    precise float4 fxo_precise_1497 = (asfloat(uint4(asuint(fxo_ssa_1487_0).y, asuint(fxo_ssa_1487_0).z, asuint(fxo_ssa_1487_0).w, asuint(fxo_ssa_1487_0).y)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                    o2.xyz = (fxo_precise_1497).xyz;
                    uint4 fxo_tmp_ssa_s124 = asuint((float4(uint4(r0.x, r0.x, r0.x, r0.x))));
                    precise float4 fxo_tmp_precise_s125 = mad(asfloat(uint4(fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x, fxo_tmp_ssa_s124.x)), float4(g_dissolveOverLifetime, asfloat((g_useDualUV) ? 0xffffffffu : 0u), asfloat((g_useUV1likeUV2) ? 0xffffffffu : 0u), g_scaleOffsetPerParticleDissolve).wwww, v2.xyxx);
                    o1.xy = (fxo_tmp_precise_s125).xy;
                    r0.x = fxo_tmp_ssa_s124.x;
                    r0.yzw = asuint(fxo_ssa_1487_0).yzw;
                    r1.xyz = asuint(fxo_ssa_1477_0).xyz;
                    r2.xyzw = asuint(fxo_precise_1461).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s243).xyz;
                }
                else {
                    precise float4 fxo_tmp_precise_s36 = (asfloat(r2.yzyw) * v0.zxzy);
                    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                    precise float4 fxo_tmp_precise_s38 = mad(asfloat(r2.wywz), v0.xyxz, (-asfloat(uint4(asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).y, asuint(fxo_tmp_ssa_s37).x, asuint(fxo_tmp_ssa_s37).w))));
                    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                    precise float4 fxo_tmp_precise_s40 = mad(asfloat(r4.xxxx), v0.yzyx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).w)));
                    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
                    precise float4 fxo_tmp_precise_s42 = (asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).x)) * asfloat(r2.wyzw));
                    uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
                    precise float4 fxo_tmp_precise_s44 = mad(asfloat(r2.zwzy), asfloat(uint4(asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).w, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).x)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).y, asuint(fxo_tmp_ssa_s43).x, asuint(fxo_tmp_ssa_s43).z))));
                    uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                    precise float4 fxo_tmp_precise_s46 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).y, asuint(fxo_tmp_ssa_s45).x, asuint(fxo_tmp_ssa_s45).w)), float4(2.0f, 2.0f, 0.0f, 2.0f), v0.xyxz);
                    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                    precise float4 fxo_tmp_precise_s154 = (asfloat(uint4(r0.z, r0.z, r0.z, r0.z)) * asfloat(uint4(asuint(fxo_tmp_ssa_s47).x, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).w, asuint(fxo_tmp_ssa_s47).x)));
                    uint4 fxo_tmp_ssa_s155 = asuint((fxo_tmp_precise_s154));
                    uint4 fxo_tmp_ssa_s156 = ((uint4)((asuint(asuint(v1.xxxx)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
                    uint4 fxo_tmp_ssa_s157 = asuint((float4(uint4(fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.x, fxo_tmp_ssa_s156.y, fxo_tmp_ssa_s156.x))));
                    uint4 fxo_tmp_expr_s158 = (asuint(v1.xxxx) & (255u).xxxx);
                    uint4 fxo_tmp_ssa_s159 = asuint((float4(uint4(fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w, fxo_tmp_expr_s158.w))));
                    precise float4 fxo_tmp_precise_s160 = mad(asfloat(uint4(fxo_tmp_ssa_s159.x, fxo_tmp_ssa_s157.y, fxo_tmp_ssa_s157.z, fxo_tmp_ssa_s159.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
                    uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
                    precise float4 fxo_tmp_precise_s162 = (asfloat(r2.yyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)));
                    uint4 fxo_tmp_ssa_s163 = asuint((fxo_tmp_precise_s162));
                    precise float4 fxo_tmp_precise_s164 = mad(asfloat(r2.wwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).y, asuint(fxo_tmp_ssa_s163).z, asuint(fxo_tmp_ssa_s163).w))));
                    uint4 fxo_tmp_ssa_s165 = asuint((fxo_tmp_precise_s164));
                    precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(r4.x, r4.x, r4.x, r4.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s165).y, asuint(fxo_tmp_ssa_s165).z, asuint(fxo_tmp_ssa_s165).w, asuint(fxo_tmp_ssa_s165).y)));
                    uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                    precise float4 fxo_tmp_precise_s168 = (asfloat(r2.wyzw) * asfloat(uint4(asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x)));
                    uint4 fxo_tmp_ssa_s169 = asuint((fxo_tmp_precise_s168));
                    precise float4 fxo_tmp_precise_s170 = mad(asfloat(r2.zwyz), asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).x, asuint(fxo_tmp_ssa_s167).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s169).x, asuint(fxo_tmp_ssa_s169).y, asuint(fxo_tmp_ssa_s169).z, asuint(fxo_tmp_ssa_s169).x))));
                    uint4 fxo_tmp_ssa_s171 = asuint((fxo_tmp_precise_s170));
                    precise float4 fxo_tmp_precise_s172 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s171).x, asuint(fxo_tmp_ssa_s171).y, asuint(fxo_tmp_ssa_s171).z, asuint(fxo_tmp_ssa_s171).x)), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(uint4(asuint(fxo_tmp_ssa_s161).x, asuint(fxo_tmp_ssa_s161).y, asuint(fxo_tmp_ssa_s161).z, asuint(fxo_tmp_ssa_s161).x)));
                    uint4 fxo_tmp_ssa_s173 = asuint((fxo_tmp_precise_s172));
                    precise float4 fxo_tmp_precise_s174 = saturate(((-v3.zzzz) + (1.0f).xxxx));
                    uint4 fxo_tmp_ssa_s175 = asuint((fxo_tmp_precise_s174));
                    uint4 fxo_tmp_expr_s176 = asuint(fxo_tmp_ssa_s155);
                    uint4 fxo_tmp_expr_s177 = uint4(fxo_tmp_expr_s176.x, fxo_tmp_expr_s176.y, fxo_tmp_expr_s176.z, fxo_tmp_expr_s176.x);
                    float4 fxo_expr_15 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_16 = dot(fxo_expr_15.xyz, fxo_expr_15.xyz).xxxx;
                    uint4 fxo_ssa_1217_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w, asuint(fxo_expr_16).w)))));
                    float4 fxo_expr_17 = asfloat(fxo_tmp_expr_s177);
                    float4 fxo_expr_18 = dot(fxo_expr_17.xyz, fxo_expr_17.xyz).xxxx;
                    uint4 fxo_ssa_1222_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w, asuint(fxo_expr_18).w)))));
                    precise float4 fxo_precise_1227 = (asfloat(uint4(asuint(fxo_tmp_ssa_s155).x, asuint(fxo_tmp_ssa_s155).y, asuint(fxo_tmp_ssa_s155).z, asuint(fxo_tmp_ssa_s155).x)) * asfloat(uint4(fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w, fxo_ssa_1222_0.w)));
                    uint4 fxo_ssa_1227_0 = asuint((fxo_precise_1227));
                    precise float4 fxo_precise_1234 = mad(asfloat(uint4(asuint(fxo_ssa_1227_0).x, asuint(fxo_ssa_1227_0).y, asuint(fxo_ssa_1227_0).z, asuint(fxo_ssa_1227_0).x)), asfloat(uint4(fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x, fxo_ssa_1217_0.x)), asfloat(r1.xyzx));
                    uint4 fxo_ssa_1234_0 = asuint((fxo_precise_1234));
                    precise float4 fxo_tmp_precise_s186 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
                    uint4 fxo_tmp_ssa_s187 = asuint((fxo_tmp_precise_s186));
                    precise float4 fxo_tmp_expr_s188 = dot(asfloat(r1.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
                    precise float4 fxo_tmp_precise_s189 = (asfloat(uint4(asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x, asuint(fxo_tmp_expr_s188).x)) + v3.yyyy);
                    uint4 fxo_tmp_ssa_s190 = asuint((fxo_tmp_precise_s189));
                    uint fxo_tmp_expr_s191 = asuint(fxo_tmp_ssa_s190).y;
                    uint4 fxo_ssa_1268_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191, fxo_tmp_expr_s191)).xyz).xxxx));
                    precise float4 fxo_precise_1275 = (asfloat(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, asuint(fxo_tmp_ssa_s190).y, asuint(fxo_tmp_ssa_s190).y)) + float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).yyyy);
                    precise float4 fxo_precise_1283 = (fxo_precise_1275 * float4(1.975f, 0.793f, 0.375f, 0.193f));
                    uint4 fxo_ssa_1293_0 = asuint((frac(fxo_precise_1283)));
                    precise float4 fxo_precise_1298 = mad(asfloat(fxo_ssa_1293_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    uint fxo_tmp_expr_s197 = asuint(fxo_tmp_ssa_s187).w;
                    precise float4 fxo_precise_1313 = mad(fxo_precise_1298, asfloat(uint4(fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197, fxo_tmp_expr_s197)), float4(0.5f, 0.5f, 0.5f, 0.5f));
                    uint4 fxo_ssa_1325_0 = asuint((frac(fxo_precise_1313)));
                    precise float4 fxo_precise_1330 = mad(asfloat(fxo_ssa_1325_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
                    precise float4 fxo_precise_1345 = (abs(fxo_precise_1330) * abs(fxo_precise_1330));
                    precise float4 fxo_precise_1354 = mad((-abs(fxo_precise_1330)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
                    precise float4 fxo_precise_1370 = (fxo_precise_1354 * fxo_precise_1345);
                    precise float4 fxo_precise_1377 = (fxo_precise_1370.ywyy + fxo_precise_1370.xzxx);
                    uint4 fxo_ssa_1377_0 = asuint((fxo_precise_1377));
                    precise float4 fxo_tmp_precise_s206 = (v3.xxxx * float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).yyyy);
                    uint4 fxo_tmp_ssa_s207 = asuint((fxo_tmp_precise_s206));
                    uint fxo_tmp_expr_s208 = asuint(fxo_tmp_ssa_s207).z;
                    precise float4 fxo_tmp_precise_s209 = (asfloat(uint4(asuint(fxo_tmp_ssa_s173).x, asuint(fxo_tmp_ssa_s173).y, asuint(fxo_tmp_ssa_s173).z, asuint(fxo_tmp_ssa_s173).x)) * asfloat(uint4(fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208, fxo_tmp_expr_s208)));
                    uint4 fxo_tmp_ssa_s210 = asuint((fxo_tmp_precise_s209));
                    uint fxo_expr_23 = asuint(fxo_ssa_1377_0).x;
                    precise float4 fxo_precise_1399 = mad(asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(asuint(fxo_tmp_ssa_s210).x, asuint(fxo_tmp_ssa_s210).y, asuint(fxo_tmp_ssa_s210).z, asuint(fxo_tmp_ssa_s210).x)), asfloat(uint4(asuint(fxo_ssa_1234_0).x, asuint(fxo_ssa_1234_0).y, asuint(fxo_ssa_1234_0).z, asuint(fxo_ssa_1234_0).x)));
                    uint4 fxo_ssa_1399_0 = asuint((fxo_precise_1399));
                    uint fxo_tmp_expr_s214 = asuint(fxo_tmp_ssa_s175).w;
                    uint fxo_expr_25 = asuint(fxo_ssa_1377_0).y;
                    precise float4 fxo_precise_1408 = (asfloat(uint4(fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214, fxo_tmp_expr_s214)) * asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)));
                    uint4 fxo_ssa_1408_0 = asuint((fxo_precise_1408));
                    uint fxo_expr_26 = asuint(fxo_ssa_1408_0).y;
                    precise float4 fxo_precise_1415 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
                    uint4 fxo_ssa_1415_0 = asuint((fxo_precise_1415));
                    precise float4 fxo_precise_1423 = mad(asfloat(uint4(asuint(fxo_ssa_1415_0).x, asuint(fxo_ssa_1408_0).y, asuint(fxo_ssa_1415_0).z, asuint(fxo_ssa_1415_0).x)), float4(g_vertexAnimationParams.x, g_vertexAnimationParams.y, g_vertexAnimationParams.z, g_vertexAnimationParams.w).xxxx, asfloat(uint4(asuint(fxo_ssa_1399_0).x, asuint(fxo_ssa_1399_0).y, asuint(fxo_ssa_1399_0).z, asuint(fxo_ssa_1399_0).x)));
                    uint4 fxo_ssa_1423_0 = asuint((fxo_precise_1423));
                    uint fxo_expr_27 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1433 = (asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                    uint fxo_expr_28 = asuint(fxo_ssa_1423_0).x;
                    precise float4 fxo_precise_1441 = mad(asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1433);
                    uint fxo_expr_29 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1451 = mad(asfloat(uint4(fxo_expr_29, fxo_expr_29, fxo_expr_29, fxo_expr_29)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1441);
                    precise float4 fxo_precise_1461 = (fxo_precise_1451 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                    uint fxo_expr_30 = asuint(fxo_ssa_1423_0).y;
                    precise float4 fxo_precise_1469 = (asfloat(uint4(fxo_expr_30, fxo_expr_30, fxo_expr_30, fxo_expr_30)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
                    uint4 fxo_ssa_1469_0 = asuint((fxo_precise_1469));
                    uint fxo_expr_31 = asuint(fxo_ssa_1423_0).x;
                    precise float4 fxo_precise_1477 = mad(asfloat(uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).y, asuint(fxo_ssa_1469_0).x, asuint(fxo_ssa_1469_0).z)));
                    uint4 fxo_ssa_1477_0 = asuint((fxo_precise_1477));
                    uint fxo_expr_32 = asuint(fxo_ssa_1423_0).z;
                    precise float4 fxo_precise_1487 = mad(asfloat(uint4(fxo_expr_32, fxo_expr_32, fxo_expr_32, fxo_expr_32)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_ssa_1477_0).x, asuint(fxo_ssa_1477_0).y, asuint(fxo_ssa_1477_0).w, asuint(fxo_ssa_1477_0).x)));
                    uint4 fxo_ssa_1487_0 = asuint((fxo_precise_1487));
                    precise float4 fxo_precise_1497 = (asfloat(uint4(asuint(fxo_ssa_1487_0).x, asuint(fxo_ssa_1487_0).y, asuint(fxo_ssa_1487_0).z, asuint(fxo_ssa_1487_0).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
                    o2.xyz = (fxo_precise_1497).xyz;
                    r0.xyz = asuint(fxo_ssa_1487_0).xyz;
                    r0.w = asuint(fxo_ssa_1477_0).w;
                    r1.xyz = asuint(fxo_ssa_1469_0).xyz;
                    r2.xyzw = asuint(fxo_precise_1461).xyzw;
                    r3.xyzw = asuint(fxo_precise_1370).xyzw;
                    r4.xyzw = asuint(fxo_precise_1345).xyzw;
                    r5.xyz = asuint(fxo_tmp_ssa_s169).xyz;
                }
            }
        }
        if (ShadowAlgo == 0) {
            if (OffsetPerParticleDissolve == 0) {
                o0.xyw = (asfloat(r0.xyxw)).xyw;
            }
            else {
                if (DissolveTestEnable == true) {
                    o0.xyw = (asfloat(r2.xyxw)).xyw;
                }
                else {
                    o0.xyw = (asfloat(r0.xyxw)).xyw;
                }
            }
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            if (OffsetPerParticleDissolve == 0) {
                o2.w = (asfloat(r0.zzzz)).w;
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == true) {
                    o2.w = (asfloat(r2.zzzz)).w;
                }
                else {
                    o2.w = (asfloat(r0.zzzz)).w;
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            if (OffsetPerParticleDissolve == 0) {
                o0.xyzw = (asfloat(r0)).xyzw;
            }
            else {
                if (DissolveTestEnable == true) {
                    o0.xyzw = (asfloat(r2)).xyzw;
                }
                else {
                    o0.xyzw = (asfloat(r0)).xyzw;
                }
            }
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
            if (OffsetPerParticleDissolve == 0) {
                o2.w = (asfloat(r0.zzzz)).w;
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == true) {
                    o2.w = (asfloat(r2.zzzz)).w;
                }
                else {
                    o2.w = (asfloat(r0.zzzz)).w;
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
        else {
            o0.xyzw = (asfloat(r2)).xyzw;
            o2.w = (asfloat(r2.zzzz)).w;
            if (OffsetPerParticleDissolve == 0) {
                o1.xy = (v2.xyxx).xy;
            }
            else {
                if (DissolveTestEnable == false) {
                    o1.xy = (v2.xyxx).xy;
                }
            }
        }
    }
    o3.x = (asfloat(r1.wwww)).x;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = o3.x;
    return output;
}

PS_OUTPUT_3 fxo_entry9(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform bool DissolveTestEnable,
    uniform bool DitherTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_3 output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }
    float4 normalMapSample;
    if (AlphaTestEnable)
    {
        normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    }
    if (DitherTestEnable)
    {
        float product = g_ditherCoeff * 0.01;
        if (g_useDitherOverLifetime)
        {
            product *= g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(input.texcoord2 * 0.984375 + 0.0078125, 0.5, g_ditheringOverLifetime), 0.0).x;
        }
        float2 product1 = input.sv_position0.xy * 8.0;
        float4 value = product1.yyxx >= -product1.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;
        if (product - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }
    if (DissolveTestEnable)
    {
        float value19 = g_useDissolveCurve
            ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(input.texcoord2 * 0.984375 + 0.0078125, 0.5, g_dissolveOverLifetime), 0.0).x
            : g_useLifetimeForDissolve ? g_dissolveFactor * input.texcoord2 + g_additionalStageDissolveFactor
            : g_dissolveFactor;
        float value20 = g_useLifetimeUVOffsetForDissolve ? input.texcoord2 * g_dissolveUV1OffsetX
            : g_dissolveUV1OffsetX;
        float value21 = g_useLifetimeUVOffsetForDissolve ? input.texcoord2 * g_dissolveUV1OffsetY
            : g_dissolveUV1OffsetY;
        if (g_useDualUV)
        {
            if (!g_useUV1likeUV2)
            {
                float sum = value20 + input.texcoord0.x;
                float sum1 = value21 + input.texcoord0.y;
                if (g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2(sum * g_dissolveMapScale, sum1 * g_dissolveMapScale)).x - value19
                    + g_dissolveEdgeThreshold < 0.0)
                {
                    discard;
                }
            }
            else
            {
                float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2((value20 + input.texcoord0.x) * g_dissolveMapScale, (value21 + input.texcoord0.y)
                    * g_dissolveMapScale));
                float dissolveDetailMapX;
                if (g_use2ndNoiseMap)
                {
                    float product2 = input.texcoord2 * g_dissolveUV2OffsetY;
                    float value22 = g_useLifetimeUVOffsetForDissolve ? input.texcoord2 * g_dissolveUV2OffsetX
                        : g_dissolveUV2OffsetX;
                    float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value22 + input.texcoord0.x) * g_dissolveMapScaleUV2,
                        ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y)
                        * g_dissolveMapScaleUV2));
                    dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x * dissolveDetailMapSample.x
                        : dissolveRegionsMapSample.x
                        * saturate(lerp(dissolveDetailMapSample.x, 1.0, dissolveRegionsMapSample.x));
                }
                else
                {
                    dissolveDetailMapX = dissolveDetailMapSample.x;
                }
                if (dissolveDetailMapX - value19 + g_dissolveEdgeThreshold < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            float sum2 = value20 + input.texcoord0.x;
            float sum3 = value21 + input.texcoord0.y;
            if (g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                float2(sum2 * g_dissolveMapScale, sum3 * g_dissolveMapScale)).x - value19
                + g_dissolveEdgeThreshold < 0.0)
            {
                discard;
            }
        }
    }
    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }
    if (ShadowAlgo == 3)
    {
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        float2 sum4 = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
            + asmIndexTextureSample.xy;
        float sum5 = asmIndexTextureSample.z + input.texcoord1.z;
        if (sum5 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum4, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_2 fxo_entry10(VS_INPUT_3 input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = 0.0;
    float sum7;
    float2 value1, sum6;
    float3 transformed2;
    float4 transformed1, transformed3;
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float2 value = float2(input.normal0 >> uint2(8u, 16u) & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum1 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum2 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum1, sum2.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum3 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum4 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float2 product2 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float3 sum5 = (product1.y + product1.x)
            * (normalize(mul(float3(sum, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum1;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);
        sum7 = product3 * g_vertexAnimationParams.x + sum5.y;
        sum6 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum5.xz;
        transformed1 = mul(float4(float3(sum6.x, sum7, sum6.y), 1.0), g_viewProjMat);
    }
    else
    {
        transformed2 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        transformed3 = mul(float4(transformed2, 1.0), g_viewProjMat);
        if (ShadowAlgo == 0)
        {
            value1 = transformed3.zw;
        }
    }
    if (ShadowAlgo == 0)
    {
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value1 = transformed1.zw;
        }
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * value1.y + value1.x;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0.z = transformed3.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.sv_position0.xyw = transformed1.xyw;
    }
    else
    {
        output.sv_position0.xyw = transformed3.xyw;
    }
    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord1.xyz = mul(float4(transformed2, 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum6.x, sum7, sum6.y), 1.0), g_asmIndexTexMat).xyz;
    }
    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.texcoord1.w = transformed1.z;
    }
    else
    {
        output.texcoord1.w = transformed3.z;
    }
    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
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
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, dissolveTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique PARTICLE_OIT_COLOR < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry3(alphaTestEnable, g_applyFog);
    }
}

technique PARTICLE_OIT_TRANSMITTANCE < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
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
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry4(alphaTestEnable, g_applyFog);
    }
}

technique PARTICLE_OPAQUE < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 25; >
{
    pass Main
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
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry5(dissolveTestEnable, g_offsetPerParticleDissolve, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry6(alphaTestEnable, dissolveTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
    }
}

technique PARTICLE_SEMITRANSPARENT < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 26; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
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
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry7(alphaTestEnable, g_applyFog);
    }
}

technique PARTICLE_SHADOWCASTER < int fieldsMask = 67; int externalAttributes = 0; int dispatchOrderAttribute = 28; >
{
    pass Main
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 2.0 : 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = g_shadowColorWriteMask;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry8(dissolveTestEnable, g_offsetPerParticleDissolve, g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry9(alphaTestEnable, dissolveTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 2.0 : 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = g_shadowColorWriteMask;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry10(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry9(alphaTestEnable, dissolveTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

