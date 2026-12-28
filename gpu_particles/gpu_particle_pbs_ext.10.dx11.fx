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
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float value20;

    if (VertexColorMode != 3)
    {
        value20 = value19.x;
    }
    else
    {
        value20 = min(value19.x, input.texcoord7.w);
    }

    float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum8 = normalMapSample.y * 2.0 - 1.0;
    float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
    float3 product3 = (input8 ? 1.0 : -1.0) * input.texcoord1;
    float3 product4 = product3 * input.texcoord2.yzx;
    float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float value29 = applyOverlay ? value28.y : value28.x;
    float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;

    output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30) * 0.003921569);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    output.sv_target1 = float4(normalize(value27 * product3
        + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product3.zxy - product4.yzx))) * 0.5 + 0.5, 1.0
        - value20);

    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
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

        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (VertexColorMode == 2)
    {
        if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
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
                    ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz, min(sum1, max(sum, 0.0))
                    / sum1) : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
            }
            else
            {
                float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                    * g_dissolveMapScale));
                float3 product1 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                float dissolveDetailMapX;

                if (g_use2ndNoiseMap)
                {
                    float product2 = input.texcoord3.x * g_dissolveUV2OffsetY;
                    float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                        : g_dissolveUV2OffsetX;
                    float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2,
                        ((g_useLifetimeUVOffsetForDissolve ? product2 : g_dissolveUV2OffsetY) + input.texcoord0.y)
                        * g_dissolveMapScaleUV2));

                    dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x * dissolveDetailMapSample1.x
                        : dissolveRegionsMapSample.x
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
                ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz, min(sum6, max(sum5, 0.0))
                / sum6) : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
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
        if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;
    uint value = g_lastAliveList[input.sv_instanceid0] * g_particleStride;
    uint3 value1 = value + g_fieldOffsets[0].xyz;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value1.x);
    uint particlesStaticSample1 = g_particlesStatic.Load(value1.y);
    uint particlesStaticSample2 = g_particlesStatic.Load(value + g_fieldOffsets[1].z);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float3 value3 = g_physicalBaseEffect ? value2
        * asfloat(0u < g_fieldOffsets[0].z ? g_particlesStatic.Load3(value1.z) : 0u) + asfloat(particlesStaticSample)
        : asfloat(particlesStaticSample);
    float value4 = float(particlesStaticSample1 >> 20u);
    float value5 = max(float(particlesStaticSample1 & 0xfffffu) * 0.000095367526 - value2, 0.0);
    float sum = 1.0 - saturate(value5 * rcp(value4 * 0.024420027));
    float particlesStaticX;

    if (g_useSizeTimeline)
    {
        particlesStaticX = asfloat(particlesStaticSample2)
            * g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x;
    }
    else
    {
        particlesStaticX = asfloat(particlesStaticSample2);
    }

    float value33;
    float3 value32;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        uint2 value6 = particlesStaticSample3.x >> uint2(17u, 6u) & 32752u;
        float product = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value7 = sin(product);

        value33 = cos(product);
        value32 = float3(value7 * (f16tof32(value6) * 2.0 - 1.0), value7
            * (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0));
    }
    else if (g_rotate)
    {
        float sum1 = value4 * 0.024420027 - value5;
        uint value8 = asuint(particlesStaticX) * 0x2c9277b5u + 0xac564b05u;
        uint value9 = (value8 ^ value8 >> (value8 >> 28u) + 4u) * 0x108ef2d9u;
        uint value10 = ((value9 ^ value9 >> 22u) + (particlesStaticSample1 & 0xfff00000u)) * 0x2c9277b5u + 0xac564b05u;
        uint value11 = (value10 ^ value10 >> (value10 >> 28u) + 4u) * 0x108ef2d9u;
        uint value12 = value11 ^ value11 >> 22u;
        uint2 value14 = (value12 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value13 = value12 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value15 = value14.x * value14.y + value13.x;
        uint value16 = value14.y * value15 + value14.x;
        uint value17 = value15 * value16 + value14.y;
        uint value18 = value16 >> 16u ^ value16;
        uint value19 = value17 >> 16u ^ value17;
        uint value20 = value18 * value19 + (value15 >> 16u ^ value15);
        uint value21 = value19 * value20 + value18;
        uint value22 = value20 >> 9u;
        uint value23 = value21 >> 9u;
        uint value24 = value20 * value21 + value19 >> 9u;
        float3 value25 = g_randomAxis
            ? float3(asfloat(value22 + 0x3f800000u) - 1.0, asfloat(value23 + 0x3f800000u) - 1.0,
            asfloat(value24 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value26 = (value13.y ^ value13.y >> (value13.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value27 = (value26 ^ value26 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value28 = (value27 ^ value27 >> (value27 >> 28u) + 4u) * 0x108ef2d9u;
        uint value29 = value28 ^ value28 >> 22u;
        float sum2 = asfloat((value29 >> 9u) + 0x3f800000u) - 1.0;
        uint value30 = value29 * 0x2c9277b5u + 0xac564b05u;
        uint value31 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;
        float sum3 = asfloat(((value31 ^ value31 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        float product1 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum2) * sum1
            + (g_randomAngle ? sum3 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum3) * 0.017453292))
            * 0.5;

        value32 = sin(product1) * (dot(value25, value25) == 0.0 ? 0.0 : normalize(value25));
        value33 = cos(product1);
    }
    else
    {
        value32 = 0.0;
        value33 = 1.0;
    }

    float2 product2 = value32.xy * input.position0.zx;
    float2 product3 = value32.xy * input.position0.yz;
    float3 product4 = value33 * input.position0.xyz;
    float sum4 = product4.y + (value32.z * input.position0.x - product2.x);
    float sum5 = product4.z + (product3.x - product2.y);
    float sum6 = product4.x + (product3.y - value32.z * input.position0.y);
    float product5 = ((value32.y * sum5 - sum4 * value32.z) * 2.0 + input.position0.x) * particlesStaticX;
    float product6 = ((value32.z * sum6 - sum5 * value32.x) * 2.0 + input.position0.y) * particlesStaticX;
    float product7 = ((value32.x * sum4 - sum6 * value32.y) * 2.0 + input.position0.z) * particlesStaticX;
    float sum10 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum11 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product8 = sum11 * value32.zx;
    float2 product9 = value32.xy * sum11;
    float2 product10 = value33 * sum11;
    float sum12 = product10.x + (value32.z * sum10 - product8.y);
    float sum13 = product10.y + (product9.x - sum10 * value32.y);
    float sum14 = value33 * sum10 + (product9.y - product8.x);
    float sum15 = (value32.y * sum13 - value32.z * sum12) * 2.0 + sum10;
    float sum16 = (value32.z * sum14 - value32.x * sum13) * 2.0 + sum11.x;
    float sum17 = (value32.x * sum12 - value32.y * sum14) * 2.0 + sum11.y;
    float sum23 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum24 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product17 = sum24 * value32.zx;
    float2 product18 = value32.xy * sum24;
    float2 product19 = value33 * sum24;
    float sum25 = product19.x + (value32.z * sum23 - product17.y);
    float sum26 = product19.y + (product18.x - sum23 * value32.y);
    float sum27 = value33 * sum23 + (product18.y - product17.x);
    float product20 = value32.z * sum25;
    float product21 = value32.x * sum26;
    float sum28 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum29 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product22 = value32.xz * sum29.yx;
    float2 product23 = value32.xy * sum29;
    float sum30 = product23.x - value32.y * sum28;
    float sum31 = value33 * sum28 + (product23.y - product22.y);
    float2 product24 = value33 * sum29;
    float sum32 = product24.x + (value32.z * sum28 - product22.x);
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;

    output.texcoord0 = input.texcoord0;
    output.texcoord1 = float3(sum15, sum16, sum17);
    output.texcoord2 = float3((value32.y * sum26 - product20) * 2.0 + sum23, (value32.z * sum27 - product21) * 2.0
        + sum24.x, (value32.x * sum25 - value32.y * sum27) * 2.0 + sum24.y);
    output.texcoord3 = float3(sum, (value32.z * sum31 - value32.x * (product24.y + sum30)) * 2.0 + sum29.x,
        (value32.x * sum32 - value32.y * sum31) * 2.0 + sum29.y);

    float sum9, sum8, sum7;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum7 = product5 + value3.x;
        sum8 = product6 + value3.y;
        sum9 = product7 + value3.z;
    }
    else
    {
        float3 sum18 = normalize(float3(product5, product6, product7)) * length(float3(product5, product6, product7))
            + value3;
        float product11 = g_windParams.p1.x * 0.05;
        float sum19 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum18, sum19.xxx);
        float2 sum20 = frac((frac((dotProduct + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 sum21 = frac((frac((sum19 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 product12 = (3.0 - abs(sum20) * 2.0) * (abs(sum20) * abs(sum20));

        if (VertexColorMode == 1)
        {
            product12 = product12.yx;
        }

        float2 product13 = (3.0 - abs(sum21) * 2.0) * (abs(sum21) * abs(sum21));
        float sum22 = product12.x + product12.y;
        float product14 = input.color0.x * g_vertexAnimationParams.y;
        float product15 = saturate(1.0 - input.color0.z) * (product13.y + product13.x);

        sum8 = product15 * g_vertexAnimationParams.x + (sum22 * (sum16 * product14) + sum18.y);

        float2 product16 = product15 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum7 = product16.x + (sum22 * (sum15 * product14) + sum18.x);
        sum9 = product16.y + (sum22 * (sum17 * product14) + sum18.z);
    }

    float2 value34 = max(saturate((sum9 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum7 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value35 = max(value34.y, value34.x);
    float sum33 = sum7 - g_cameraPos.x;
    float sum34 = sum8 - g_cameraPos.y;
    float sum35 = sum9 - g_cameraPos.z;
    float dotProduct1 = dot(float3(sum33, sum34, sum35), float3(sum33, sum34, sum35));
    float value36 = rsqrt(dotProduct1);
    float product25 = (0.001 < abs(sum34) ? sum34 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float sum36 = 1.0 - exp2(-product25);
    float value37 = min(exp2(-(max(dotProduct1 * value36 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (sum36 * g_fogParamsView.x / product25))), 1.0);

    output.sv_position0 = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    output.texcoord4 = float3(sum7, sum8, sum9);

    float blended = lerp(1.0 - value37, 1.0, condition
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum8 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * value35 : 0.0);
    float3 product26 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum37 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

    output.texcoord5 = float4(condition1 ? product26 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product26, condition1 ? sum37 * g_localFogForwardParams.w : sum37);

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

VS_OUTPUT fxo_entry5(VS_INPUT_1 input, uniform bool DissolveTestEnable, uniform int OffsetPerParticleDissolve,
    uniform int VertexColorMode)
{
    VS_OUTPUT output;
    uint lastAliveList = g_lastAliveList[input.sv_instanceid0];
    uint value = lastAliveList * g_particleStride;
    uint3 value1 = value + g_fieldOffsets[0].xyz;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value1.x);
    uint particlesStaticSample1 = g_particlesStatic.Load(value1.y);
    uint particlesStaticSample2 = g_particlesStatic.Load(value + g_fieldOffsets[1].z);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float3 value3 = g_physicalBaseEffect ? value2
        * asfloat(0u < g_fieldOffsets[0].z ? g_particlesStatic.Load3(value1.z) : 0u) + asfloat(particlesStaticSample)
        : asfloat(particlesStaticSample);
    uint2 value4 = particlesStaticSample1 & uint2(0xfffffu, 0xfff00000u);
    float value5 = float(particlesStaticSample1 >> 20u);
    float value6 = max(float(value4.x) * 0.000095367526 - value2, 0.0);
    float sum = 1.0 - saturate(value6 * rcp(value5 * 0.024420027));
    float particlesStaticX;

    if (g_useSizeTimeline)
    {
        particlesStaticX = asfloat(particlesStaticSample2)
            * g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x;
    }
    else
    {
        particlesStaticX = asfloat(particlesStaticSample2);
    }

    uint value7 = asuint(particlesStaticX) * 0x2c9277b5u + 0xac564b05u;
    uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
    uint value9 = ((value8 ^ value8 >> 22u) + value4.y) * 0x2c9277b5u + 0xac564b05u;
    uint value10 = (value9 ^ value9 >> (value9 >> 28u) + 4u) * 0x108ef2d9u;
    uint value11 = value10 ^ value10 >> 22u;
    float value34;
    float3 value33;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        uint2 value12 = particlesStaticSample3.x >> uint2(17u, 6u) & 32752u;
        float product = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value13 = sin(product);

        value34 = cos(product);
        value33 = float3((f16tof32(value12) * 2.0 - 1.0) * value13,
            (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0) * value13);
    }
    else if (g_rotate)
    {
        float sum1 = value5 * 0.024420027 - value6;
        uint2 value15 = (value11 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value14 = value11 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value16 = value15.x * value15.y + value14.x;
        uint value17 = value15.y * value16 + value15.x;
        uint value18 = value16 * value17 + value15.y;
        uint value19 = value17 >> 16u ^ value17;
        uint value20 = value18 >> 16u ^ value18;
        uint value21 = value19 * value20 + (value16 >> 16u ^ value16);
        uint value22 = value20 * value21 + value19;
        uint value23 = value21 >> 9u;
        uint value24 = value22 >> 9u;
        uint value25 = value21 * value22 + value20 >> 9u;
        float3 value26 = g_randomAxis
            ? float3(asfloat(value23 + 0x3f800000u) - 1.0, asfloat(value24 + 0x3f800000u) - 1.0,
            asfloat(value25 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value27 = (value14.y ^ value14.y >> (value14.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value28 = (value27 ^ value27 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value29 = (value28 ^ value28 >> (value28 >> 28u) + 4u) * 0x108ef2d9u;
        uint value30 = value29 ^ value29 >> 22u;
        float sum2 = asfloat((value30 >> 9u) + 0x3f800000u) - 1.0;
        uint value31 = value30 * 0x2c9277b5u + 0xac564b05u;
        uint value32 = (value31 ^ value31 >> (value31 >> 28u) + 4u) * 0x108ef2d9u;

        value11 = value32 ^ value32 >> 22u;

        float sum3 = asfloat((value11 >> 9u) + 0x3f800000u) - 1.0;
        float product1 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum2) * sum1
            + (g_randomAngle ? sum3 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum3) * 0.017453292))
            * 0.5;

        value33 = (dot(value26, value26) == 0.0 ? 0.0 : normalize(value26)) * sin(product1);
        value34 = cos(product1);
    }
    else
    {
        value33 = 0.0;
        value34 = 1.0;
    }

    float2 product2 = value33.xy * input.position0.zx;
    float2 product3 = value33.xy * input.position0.yz;
    float3 product4 = value34 * input.position0.xyz;
    float sum4 = product4.y + (value33.z * input.position0.x - product2.x);
    float sum5 = product4.z + (product3.x - product2.y);
    float sum6 = product4.x + (product3.y - value33.z * input.position0.y);
    float product5 = ((value33.y * sum5 - sum4 * value33.z) * 2.0 + input.position0.x) * particlesStaticX;
    float product6 = ((value33.z * sum6 - sum5 * value33.x) * 2.0 + input.position0.y) * particlesStaticX;
    float product7 = ((value33.x * sum4 - sum6 * value33.y) * 2.0 + input.position0.z) * particlesStaticX;
    float sum10 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum11 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product8 = sum11 * value33.zx;
    float2 product9 = value33.xy * sum11;
    float2 product10 = value34 * sum11;
    float sum12 = product10.x + (value33.z * sum10 - product8.y);
    float sum13 = product10.y + (product9.x - sum10 * value33.y);
    float sum14 = value34 * sum10 + (product9.y - product8.x);
    float sum15 = (value33.y * sum13 - sum12 * value33.z) * 2.0 + sum10;
    float sum16 = (value33.z * sum14 - sum13 * value33.x) * 2.0 + sum11.x;
    float sum17 = (value33.x * sum12 - sum14 * value33.y) * 2.0 + sum11.y;
    float3 particleGradientsXyz;

    if (g_useGradient)
    {
        particleGradientsXyz = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(sum, 0.5, g_colorOverLifetime), 0.0).xyz;
    }
    else
    {
        particleGradientsXyz = 1.0;
    }

    if (g_useTemperatureGradient)
    {
        bool condition = 0u < g_fieldOffsets[3].x;

        particleGradientsXyz *= g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(condition ? g_particlesStatic.Load(value + g_fieldOffsets[3].x) : 0u), 0.5,
            g_colorOverTemperature), 0.0).xyz;
    }

    float value37;

    if (g_useRandomGradient)
    {
        uint value35 = value11 * 0x2c9277b5u + 0xac564b05u;
        uint value36 = (value35 ^ value35 >> (value35 >> 28u) + 4u) * 0x108ef2d9u;
        float4 particleGradientsSample = g_particleGradients.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared,
            float3(asfloat(((value36 ^ value36 >> 22u) >> 9u) + 0x3f800000u) - 1.0, 0.5, g_randomGradientColor), 0.0);

        particleGradientsXyz *= particleGradientsSample.xyz;
        value37 = input.color0.w * particleGradientsSample.w;
    }
    else
    {
        value37 = input.color0.w;
    }

    bool condition1 = 0u < g_fieldOffsets[2].w;
    uint value38 = condition1 ? g_particlesStatic.Load(value + g_fieldOffsets[2].w) : 0u;
    float value39 = float(value38 >> 24u);
    float sum26 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum27 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product17 = sum27 * value33.zx;
    float2 product18 = value33.xy * sum27;
    float2 product19 = value34 * sum27;
    float sum28 = product19.x + (value33.z * sum26 - product17.y);
    float sum29 = product19.y + (product18.x - sum26 * value33.y);
    float sum30 = value34 * sum26 + (product18.y - product17.x);
    float product20 = value33.z * sum28;
    float product21 = value33.x * sum29;
    float sum31 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum32 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float2 product22 = value33.xz * sum32.yx;
    float2 product23 = value33.xy * sum32;
    float sum33 = product23.x - value33.y * sum31;
    float sum34 = value34 * sum31 + (product23.y - product22.y);
    float2 product24 = value34 * sum32;
    float sum35 = product24.x + (value33.z * sum31 - product22.x);

    output.texcoord1 = float3(sum15, sum16, sum17);
    output.texcoord2 = float3((value33.y * sum29 - product20) * 2.0 + sum26, (value33.z * sum30 - product21) * 2.0
        + sum27.x, (value33.x * sum28 - value33.y * sum30) * 2.0 + sum27.y);
    output.texcoord3 = float3(sum, (value33.z * sum34 - value33.x * (product24.y + sum33)) * 2.0 + sum32.x,
        (value33.x * sum35 - value33.y * sum34) * 2.0 + sum32.y);

    if (!DissolveTestEnable || OffsetPerParticleDissolve == 0)
    {
        output.texcoord0 = input.texcoord0;
    }
    else
    {
        output.texcoord0 = float(lastAliveList) * g_scaleOffsetPerParticleDissolve + input.texcoord0;
    }

    output.texcoord5 = 0.0;
    output.texcoord7 = float4(condition1
        ? float3(particleGradientsXyz.x * value39 * 0.003921569, particleGradientsXyz.yz
        * float2(value38 >> uint2(16u, 8u) & 255u) * 0.003921569) : particleGradientsXyz, value37);

    float sum8, sum24, sum25, sum23, sum7, sum9;
    float4 transformed, transformed1;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum7 = product5 + value3.x;
        sum8 = product6 + value3.y;
        sum9 = product7 + value3.z;
        transformed1 = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        float3 sum18 = normalize(float3(product5, product6, product7)) * length(float3(product5, product6, product7))
            + value3;
        float product11 = g_windParams.p1.x * 0.05;
        float sum19 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum18, sum19.xxx);
        float2 sum20 = frac((frac((dotProduct + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 sum21 = frac((frac((sum19 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 product12 = (3.0 - abs(sum20) * 2.0) * (abs(sum20) * abs(sum20));
        float2 product13 = (3.0 - abs(sum21) * 2.0) * (abs(sum21) * abs(sum21));
        float sum22 = product12.y + product12.x;
        float product14 = input.color0.x * g_vertexAnimationParams.y;
        float product15 = saturate(1.0 - input.color0.z) * (product13.y + product13.x);

        sum24 = product15 * g_vertexAnimationParams.x + (sum22 * (sum16 * product14) + sum18.y);

        float2 product16 = product15 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum23 = product16.x + (sum22 * (sum15 * product14) + sum18.x);
        sum25 = product16.y + (sum22 * (sum17 * product14) + sum18.z);
        transformed = mul(float4(float3(sum23, sum24, sum25), 1.0), g_jitteredViewProjMat);
        output.sv_position0 = transformed;
    }

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0 = transformed1;
        output.texcoord4 = float4(sum7, sum8, sum9, transformed1.w);
    }
    else
    {
        output.texcoord4 = float4(sum23, sum24, sum25, transformed.w);
    }

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DissolveTestEnable, uniform bool DitherTestEnable, uniform int VertexColorMode,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0);
    float3 value19 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float value20;

    if (VertexColorMode != 3)
    {
        value20 = value19.x;
    }
    else
    {
        value20 = min(value19.x, input.texcoord7.w);
    }

    float sum7 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum8 = normalMapSample.y * 2.0 - 1.0;
    float value27 = sqrt(1.0 - min(dot(float2(sum7, sum8), float2(sum7, sum8)), 1.0));
    float3 product4 = (input8 ? 1.0 : -1.0) * input.texcoord1;
    float3 product5 = product4 * input.texcoord2.yzx;
    float2 value28 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float value29 = applyOverlay ? value28.y : value28.x;
    float value30 = g_enableTerrainBlending ? value29 + 64.0 : value29;

    output.sv_target0 = float4(value19.zy, g_enableTransmission ? metallicGlossMapSample.z : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord5.w : false) ? value30 + 32.0 : value30) * 0.003921569);
    output.sv_target2.w = 0.0;

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    output.sv_target1 = float4(normalize(value27 * product4
        + (sum7 * input.texcoord2 + sum8 * (input.texcoord2.yzx * product4.zxy - product5.yzx))) * 0.5 + 0.5, 1.0
        - value20);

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

    if (VertexColorMode == 2)
    {
        if (diffuseMapSample.w + input.texcoord7.x - 1.0 < 0.0)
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
                    ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz, min(sum1, max(sum, 0.0))
                    / sum1) : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value24)) : diffuseMapSample.xyz;
            }
            else
            {
                float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2((value22 + input.texcoord0.x) * g_dissolveMapScale, (value23 + input.texcoord0.y)
                    * g_dissolveMapScale));
                float3 product2 = g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity;
                float dissolveDetailMapX;

                if (g_use2ndNoiseMap)
                {
                    float product3 = input.texcoord3.x * g_dissolveUV2OffsetY;
                    float value25 = g_useLifetimeUVOffsetForDissolve ? input.texcoord3.x * g_dissolveUV2OffsetX
                        : g_dissolveUV2OffsetX;
                    float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value25 + input.texcoord0.x) * g_dissolveMapScaleUV2,
                        ((g_useLifetimeUVOffsetForDissolve ? product3 : g_dissolveUV2OffsetY) + input.texcoord0.y)
                        * g_dissolveMapScaleUV2));

                    dissolveDetailMapX = g_MultiplyBlend ? dissolveRegionsMapSample.x * dissolveDetailMapSample1.x
                        : dissolveRegionsMapSample.x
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
                ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, diffuseMapSample.xyz, min(sum6, max(sum5, 0.0))
                / sum6) : lerp(diffuseMapSample.xyz, g_dissolveEdgeColor.xyz, value26)) : diffuseMapSample.xyz;
        }
    }
    else
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }

    float3 blended = lerp(diffuseMapXyz, g_tintColor.xyz, (g_useTintColor ? 1.0 : 0.0) * (1.0 - diffuseMapSample.w));

    if (VertexColorMode != 2)
    {
        output.sv_target2.xyz = blended * input.texcoord7.xyz;
    }
    else
    {
        output.sv_target2.xyz = blended;
    }

    if (AlphaTestEnable)
    {
        if (min(g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x, 1.0) - float(alphaReference) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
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

VS_OUTPUT_2 fxo_entry8(VS_INPUT_2 input, uniform bool DissolveTestEnable, uniform int OffsetPerParticleDissolve,
    uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    uint lastAliveList = g_lastAliveList[input.sv_instanceid0];
    uint value = lastAliveList * g_particleStride;
    uint3 value1 = value + g_fieldOffsets[0].xyz;
    uint3 particlesStaticSample = g_particlesStatic.Load3(value1.x);
    uint particlesStaticSample1 = g_particlesStatic.Load(value1.y);
    uint particlesStaticSample2 = g_particlesStatic.Load(value + g_fieldOffsets[1].z);
    float value2 = g_physicalBaseEffect ? g_physicsAccumulatedDeltaTime : 0.0;
    float3 value3 = g_physicalBaseEffect ? value2
        * asfloat(0u < g_fieldOffsets[0].z ? g_particlesStatic.Load3(value1.z) : 0u) + asfloat(particlesStaticSample)
        : asfloat(particlesStaticSample);
    float value4 = float(particlesStaticSample1 >> 20u);
    float value5 = max(float(particlesStaticSample1 & 0xfffffu) * 0.000095367526 - value2, 0.0);
    float sum = 1.0 - saturate(value5 * rcp(value4 * 0.024420027));
    float particlesStaticX;

    if (g_useSizeTimeline)
    {
        particlesStaticX = asfloat(particlesStaticSample2)
            * g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(sum * 0.984375 + 0.0078125, 0.5, g_sizeOverLifetime), 0.0).x;
    }
    else
    {
        particlesStaticX = asfloat(particlesStaticSample2);
    }

    float value33;
    float3 value32;

    if (g_fieldOffsets[0].w != 0u)
    {
        uint2 particlesStaticSample3 = g_particlesStatic.Load2(value + g_fieldOffsets[0].w);
        uint2 value6 = particlesStaticSample3.x >> uint2(17u, 6u) & 32752u;
        float product = asfloat(particlesStaticSample3.y) * 3.1415927;
        float value7 = sin(product);

        value33 = cos(product);
        value32 = float3(value7 * (f16tof32(value6) * 2.0 - 1.0), value7
            * (f16tof32(((particlesStaticSample3.x & 1023u) << 5) | 0u) * 2.0 - 1.0));
    }
    else if (g_rotate)
    {
        float sum1 = value4 * 0.024420027 - value5;
        uint value8 = asuint(particlesStaticX) * 0x2c9277b5u + 0xac564b05u;
        uint value9 = (value8 ^ value8 >> (value8 >> 28u) + 4u) * 0x108ef2d9u;
        uint value10 = ((value9 ^ value9 >> 22u) + (particlesStaticSample1 & 0xfff00000u)) * 0x2c9277b5u + 0xac564b05u;
        uint value11 = (value10 ^ value10 >> (value10 >> 28u) + 4u) * 0x108ef2d9u;
        uint value12 = value11 ^ value11 >> 22u;
        uint2 value14 = (value12 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value13 = value12 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value15 = value14.x * value14.y + value13.x;
        uint value16 = value14.y * value15 + value14.x;
        uint value17 = value15 * value16 + value14.y;
        uint value18 = value16 >> 16u ^ value16;
        uint value19 = value17 >> 16u ^ value17;
        uint value20 = value18 * value19 + (value15 >> 16u ^ value15);
        uint value21 = value19 * value20 + value18;
        uint value22 = value20 >> 9u;
        uint value23 = value21 >> 9u;
        uint value24 = value20 * value21 + value19 >> 9u;
        float3 value25 = g_randomAxis
            ? float3(asfloat(value22 + 0x3f800000u) - 1.0, asfloat(value23 + 0x3f800000u) - 1.0,
            asfloat(value24 + 0x3f800000u) - 1.0) : g_rotationParams0.xyz;
        uint value26 = (value13.y ^ value13.y >> (value13.y >> 28u) + 4u) * 0x108ef2d9u;
        uint value27 = (value26 ^ value26 >> 22u) * 0x2c9277b5u + 0xac564b05u;
        uint value28 = (value27 ^ value27 >> (value27 >> 28u) + 4u) * 0x108ef2d9u;
        uint value29 = value28 ^ value28 >> 22u;
        float sum2 = asfloat((value29 >> 9u) + 0x3f800000u) - 1.0;
        uint value30 = value29 * 0x2c9277b5u + 0xac564b05u;
        uint value31 = (value30 ^ value30 >> (value30 >> 28u) + 4u) * 0x108ef2d9u;
        float sum3 = asfloat(((value31 ^ value31 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
        float product1 = (lerp(g_rotationParams2.x, g_rotationParams2.y, sum2) * sum1
            + (g_randomAngle ? sum3 * 6.2831855 : lerp(g_rotationParams1.x, g_rotationParams1.y, sum3) * 0.017453292))
            * 0.5;

        value32 = sin(product1) * (dot(value25, value25) == 0.0 ? 0.0 : normalize(value25));
        value33 = cos(product1);
    }
    else
    {
        value32 = 0.0;
        value33 = 1.0;
    }

    float2 product2 = value32.xy * input.position0.zx;
    float2 product3 = value32.xy * input.position0.yz;
    float3 product4 = value33 * input.position0.xyz;
    float sum4 = product4.y + (value32.z * input.position0.x - product2.x);
    float sum5 = product4.z + (product3.x - product2.y);
    float sum6 = product4.x + (product3.y - value32.z * input.position0.y);
    float product5 = ((value32.y * sum5 - sum4 * value32.z) * 2.0 + input.position0.x) * particlesStaticX;
    float product6 = ((value32.z * sum6 - sum5 * value32.x) * 2.0 + input.position0.y) * particlesStaticX;
    float product7 = ((value32.x * sum4 - sum6 * value32.y) * 2.0 + input.position0.z) * particlesStaticX;

    if (!DissolveTestEnable || OffsetPerParticleDissolve == 0)
    {
        output.texcoord0 = input.texcoord0;
    }
    else
    {
        output.texcoord0 = float(lastAliveList) * g_scaleOffsetPerParticleDissolve + input.texcoord0;
    }

    output.texcoord2 = sum;

    float sum8, sum20, sum21, sum19, sum7, sum22;
    float4 transformed, transformed1;

    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        sum7 = product5 + value3.x;
        sum8 = product6 + value3.y;
        sum22 = product7 + value3.z;
        transformed1 = mul(float4(float3(sum7, sum8, sum22), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        float sum9 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float2 sum10 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
        float2 product8 = value32.xz * sum10.yx;
        float2 product9 = value32.xy * sum10;
        float2 product10 = value33 * sum10;
        float sum11 = product10.x + (value32.z * sum9 - product8.x);
        float sum12 = product10.y + (product9.x - value32.y * sum9);
        float sum13 = value33 * sum9 + (product9.y - product8.y);
        float3 sum14 = normalize(float3(product5, product6, product7)) * length(float3(product5, product6, product7))
            + value3;
        float product11 = g_windParams.p1.x * 0.05;
        float sum15 = dot(value3, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum14, sum15.xxx);
        float2 sum16 = frac((frac((dotProduct + g_particleTime) * float2(1.975, 0.793)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 sum17 = frac((frac((sum15 + g_particleTime) * float2(0.375, 0.193)) * 2.0 - 1.0) * product11 + 0.5)
            * 2.0 - 1.0;
        float2 product12 = (3.0 - abs(sum16) * 2.0) * (abs(sum16) * abs(sum16));

        if (VertexColorMode == 1)
        {
            product12 = product12.yx;
        }

        float2 product13 = (3.0 - abs(sum17) * 2.0) * (abs(sum17) * abs(sum17));
        float sum18 = product12.x + product12.y;
        float product14 = input.color0.x * g_vertexAnimationParams.y;
        float product15 = saturate(1.0 - input.color0.z) * (product13.y + product13.x);

        sum20 = product15 * g_vertexAnimationParams.x
            + (sum18 * (((value32.z * sum13 - value32.x * sum12) * 2.0 + sum10.x) * product14) + sum14.y);

        float2 product16 = product15 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        sum19 = product16.x + (sum18 * (((value32.y * sum12 - value32.z * sum11) * 2.0 + sum9) * product14) + sum14.x);
        sum21 = product16.y + (sum18 * (((value32.x * sum11 - value32.y * sum13) * 2.0 + sum10.y) * product14)
            + sum14.z);
        transformed = mul(float4(float3(sum19, sum20, sum21), 1.0), g_jitteredViewProjMat);
    }

    if (ShadowAlgo == 0)
    {
        float2 value34;

        if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
        {
            value34 = transformed1.zw;
        }
        else
        {
            value34 = transformed.zw;
        }

        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * value34.y + value34.x;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0.z = transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.sv_position0.xyw = transformed.xyw;
    }
    else
    {
        output.sv_position0.xyw = transformed1.xyw;
    }

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord1.xyz = mul(float4(float3(sum7, sum8, sum22), 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum19, sum20, sum21), 1.0), g_asmIndexTexMat).xyz;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.texcoord1.w = transformed.z;
    }
    else
    {
        output.texcoord1.w = transformed1.z;
    }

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

